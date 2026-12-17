SELECT kode_wilayah, tahun, count() AS jumlah
FROM {{ ref('silver_indikator') }}
GROUP BY kode_wilayah, tahun
HAVING jumlah > 1