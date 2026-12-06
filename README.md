# -
授权靶场。
这是一个辅助视障的实验。
在实验条件下做到全程跟随。找到最精准的组合算法视为通过。

## 实验包（Git LFS，分片）

`视觉跟随实验_精简包.zip` 原始大小 **3,300 MiB（3,461,348,468 字节）**，超过 GitHub 单文件 2 GB 上限，因此按 **1 GiB** 切分为 4 片存放在 `parts/`，全部由 Git LFS 托管。

- 原始文件 SHA256：`8FF42571BB2F099EA5B17FFED39ADCAE3D47C6A3E32F22FDD3EC6594E8015CC0`
- 分片校验值与重组命令见 `SHA256SUMS.txt`

拉取与重组：

```bash
git lfs install
git clone https://github.com/lq19923943499-arch/-.git
cd -- -
bash restore.sh                     # Windows: powershell -NoProfile -File .\restore.ps1
```

重组后整体 SHA256 应等于上面的值。
