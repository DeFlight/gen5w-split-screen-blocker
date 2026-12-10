#!/usr/bin/env python3
"""The NEMESIS-only version's changes, applied to a stock RightScreenHome smali tree.

porter/ is built from this. To make it again, from one car's stock app (NEMESIS Source,
tools/porter.sh; no stock code goes into this repository):

  porter.sh deodex RightScreenHome.odex u/ref/stock/RightScreenHome_smali <framework dir>
  cp -r u/ref/stock u/ref/patched
  python3 patch.py u/ref/patched/RightScreenHome_smali
  porter.sh pack --fp u porter <dir with RightScreenHome.apk> RightScreenHome   (NEMESIS 1.17.3+ porter)

NEMESIS ports these changes onto each car's own build when it installs the package.
All of them are in the split-screen app's base class (the one SplitScreenHome is built on):
  setSplitSeenShow(boolean)  opening returns at once; closing runs as stock
  show()                      returns at once: the panel's view never shows
  setButtonShow(boolean, ...) the tab is always told to hide
  canShowSSOsd(...)           always no: no pop-ups
  the tab and pop-up windows  added hidden (SS_Button_Window, SS_OSD_Window)
"""
import os
import re
import sys

HOME = "com/mobis/splitscreen/right/SplitScreenHome.smali"


def base_class(root):
    """the class SplitScreenHome is built on: the one whose parent is android.app.Service"""
    cls = HOME
    for _ in range(8):
        sup = re.search(r"^\.super L([^;]+);", open(os.path.join(root, cls)).read(), re.M).group(1)
        if sup == "android/app/Service":
            return cls
        cls = sup + ".smali"
    raise SystemExit("no base class")


def main(root):
    path = os.path.join(root, base_class(root))
    L = open(path).read().split("\n")
    desc = "L" + base_class(root)[:-6] + ";"

    def methods_with(shorty_re, text):
        """the one method matching the signature that loads this log text"""
        hits = []
        for i, l in enumerate(L):
            if l.startswith(".method") and re.search(shorty_re, l):
                j = L.index(".end method", i)
                if any(text in x for x in L[i:j]):
                    hits.append(i)
        assert len(hits) == 1, (shorty_re, text, hits)
        return hits[0]

    def named(sig):
        hits = [i for i, l in enumerate(L) if l.startswith(".method") and l.endswith(" " + sig)]
        assert len(hits) == 1, sig
        return hits[0]

    def body(i):
        j = i
        while L[j].strip() != ".prologue":
            j += 1
        return j + 1

    edits = []
    i = methods_with(r" \w+\(Z\)V$", "setSplitSeenShow mbToggle : ")
    edits.append((body(i), ["", "    # the panel never opens", "    if-eqz p1, :nso_stock", "    return-void", "    :nso_stock"]))
    i = methods_with(r" \w+\(ZZ\)Z$", "setButtonShow isOn = ")
    edits.append((body(i), ["", "    # the tab is always hidden", "    const/4 p1, 0x0"]))
    i = named("canShowSSOsd(ZZZ)Z")
    edits.append((body(i), ["", "    # no split-screen pop-ups", "    const/4 v0, 0x1", "    if-eqz v0, :nso_stock",
                            "    const/4 v0, 0x0", "    return v0", "    :nso_stock"]))
    i = named("show()V")
    edits.append((body(i), ["", "    # the panel never shows", "    const/4 v0, 0x1", "    if-eqz v0, :nso_stock",
                            "    return-void", "    :nso_stock"]))
    for title in ("SS_Button_Window", "SS_OSD_Window"):
        t = [n for n, l in enumerate(L) if '"%s"' % title in l]
        assert len(t) == 1, title
        a = next(n for n in range(t[0], len(L)) if "Landroid/view/WindowManager;->addView" in L[n])
        get = [n for n in range(t[0], a) if L[n].strip().startswith("iget-object v1, p0, " + desc)
               and L[n].rstrip().endswith(":Landroid/widget/FrameLayout;")]
        assert len(get) == 1 and any(L[n].strip().startswith("iget-object v2") for n in range(get[0] + 1, a)), title
        edits.append((get[0] + 1, ["", "    # window added hidden", "    const/16 v2, 0x8",
                                   "    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V"]))
    for at, lines in sorted(edits, reverse=True):
        L[at:at] = lines
    open(path, "w").write("\n".join(L))
    print("patched", path)


if __name__ == "__main__":
    main(sys.argv[1])
