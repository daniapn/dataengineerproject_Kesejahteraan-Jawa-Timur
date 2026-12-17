
SELECT
    trimBoth(src.kode_wilayah) AS kode_wilayah,
    trimBoth(src.nama_wilayah) AS nama_wilayah,
    toUInt16OrZero(src.tahun) AS tahun,

    toFloat64OrNull(replaceOne(src.ipm, ',', '.')) AS ipm,

    toFloat64OrNull(
        replaceAll(replaceOne(src.persen_miskin, ',', '.'), '%', '')
    ) AS persen_miskin,

    toFloat64OrNull(
        replaceAll(replaceOne(src.tpt, ',', '.'), '%', '')
    ) AS tpt,

    toFloat64OrNull(replaceOne(src.rls, ',', '.')) AS rls

FROM {{ source('bronze', 'indikator') }} AS src

WHERE trimBoth(src.kode_wilayah) != ''

LIMIT 1 BY kode_wilayah, tahun
