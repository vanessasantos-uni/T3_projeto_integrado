
USE dbsia2;

CREATE OR REPLACE VIEW pa_ijui AS
SELECT
    dt.ano AS Ano,
    dt.mes AS Mes,
    dt.anobi AS AnoBimestre,
    dt.anotri AS AnoTrimestre,

    ca.fantasia AS Estabelecimento,
    pro.ip_dscr AS Procedimento,
    cb.ds_cbo AS Ocupacao,

    pa.pa_sexo,
    pa.pa_idade,

    pa.pa_cidpri,
    cid.cd_descr AS Diagnostico,

    mun_est.ds_nome AS MunicipioEstabelecimento,
    mun_pac.ds_nome AS MunicipioPaciente,

    pa.pa_qtdpro,
    pa.pa_qtdapr,
    pa.pa_valpro,
    pa.pa_valapr

FROM pars AS pa

LEFT JOIN cadgerrs AS ca
    ON pa.pa_coduni = ca.cnes

LEFT JOIN tb_sigtaw AS pro
    ON pa.pa_proc_id = pro.ip_cod

LEFT JOIN cbo AS cb
    ON pa.pa_cbocod = cb.cbo

LEFT JOIN s_cid AS cid
    ON pa.pa_cidpri = cid.cd_cod

LEFT JOIN tb_municip AS mun_est
    ON pa.pa_ufmun = mun_est.co_municip

LEFT JOIN tb_municip AS mun_pac
    ON pa.pa_munpcn = mun_pac.co_municip

LEFT JOIN dimtempo AS dt
    ON pa.pa_mvm = dt.anomes

WHERE pa.pa_ufmun = '431020';
