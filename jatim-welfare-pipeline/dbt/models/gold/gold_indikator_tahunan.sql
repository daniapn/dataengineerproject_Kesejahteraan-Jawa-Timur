SELECT
    kode_wilayah,
    nama_wilayah,
    tahun,
    ipm,
    persen_miskin,
    tpt,
    rls,
    round(ipm - lagInFrame(ipm) OVER w, 2) AS perubahan_ipm,
    round(persen_miskin - lagInFrame(persen_miskin) OVER w, 2) AS perubahan_miskin,
    round(tpt - lagInFrame(tpt) OVER w, 2) AS perubahan_tpt
FROM {{ ref('silver_indikator') }}
WINDOW w AS (
    PARTITION BY kode_wilayah ORDER BY tahun
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)