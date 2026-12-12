#!/usr/bin/env bash
# Menjalankan Notebooks/Students_ANN.ipynb dari folder yang benar.
# Notebook memakai path relatif ../Data/..., jadi HARUS dijalankan
# dari dalam folder Notebooks/.

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR/Notebooks"

# Pastikan kernel tersedia
if ! conda run -n tubes-ann jupyter kernelspec list 2>/dev/null | grep -q "tubes-ann"; then
    echo "Kernel 'tubes-ann' belum terdaftar, mendaftarkan..."
    conda run -n tubes-ann python -m ipykernel install --user \
        --name tubes-ann --display-name "Python (tubes-ann)"
fi

echo "Membuka Jupyter Notebook..."
echo "  Folder : $REPO_DIR/Notebooks"
echo "  Kernel : Python (tubes-ann)"
echo
echo "Setelah browser terbuka, pilih Students_ANN.ipynb"
echo "lalu menu: Kernel > Restart & Run All"
echo

exec conda run -n tubes-ann jupyter notebook Students_ANN.ipynb
