



use proyecto_nlp;


select * from noticias_analizadas_sin_keywords;
    

SELECT
  
    publish_date,
    headline_text,
    vader_compound,
    vader_label,
    cluster,
    
   
    CASE
       
        WHEN vader_label = 'negativo' AND cluster = 1 THEN 'RIESGO_FINANCIERO_LEGAL'
        
        
        WHEN vader_label = 'positivo' AND cluster = 2 THEN 'OPORTUNIDAD_PUBLICIDAD_MARCA'
        
       
        WHEN vader_compound >= 0.5 THEN 'ALTO_IMPACTO_GENERAL_POS'
        WHEN vader_compound <= -0.5 THEN 'ALTO_IMPACTO_GENERAL_NEG'
        
       
        WHEN vader_label = 'negativo' THEN 'RIESGO_MEDIO_MONITOREO'
        
       
        ELSE 'LECTURA_ESTANDAR'
    END AS PrioridadTematica,

    CASE
        WHEN vader_label = 'negativo' AND cluster = 1 THEN 'Reacción Inmediata / Consulta Legal'
        WHEN vader_label = 'positivo' AND cluster = 2 THEN 'Reforzar Marketing en Zona/Tema'
        WHEN vader_compound <= -0.5 THEN 'Alerta Ejecutiva de Riesgo'
        WHEN vader_compound >= 0.5 THEN 'Aprovechar Tendencia Positiva'
        WHEN vader_label = 'negativo' THEN 'Monitoreo de Impacto Sectorial'
        ELSE 'Archivo / Uso Informativo'
    END AS AccionRecomendada

FROM
    noticias_analizadas_sin_keywords; -- Nombre de tu tabla


