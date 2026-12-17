SELECT
    kode_wilayah,
    nama_wilayah,
    tahun,
    rank() OVER (ORDER BY persen_miskin DESC)
      + rank() OVER (ORDER BY tpt DESC)
      + rank() OVER (ORDER BY ipm ASC) AS skor_prioritas
FROM {{ ref('silver_indikator') }}
WHERE tahun = (SELECT max(tahun) FROM {{ ref('silver_indikator') }})