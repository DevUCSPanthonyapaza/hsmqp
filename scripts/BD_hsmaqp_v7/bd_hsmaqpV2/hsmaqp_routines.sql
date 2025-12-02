CREATE DATABASE  IF NOT EXISTS `hsmaqp` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hsmaqp`;
-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (x86_64)
--
-- Host: localhost    Database: hsmaqp
-- ------------------------------------------------------
-- Server version	9.4.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `v_ingresos_diarios`
--

DROP TABLE IF EXISTS `v_ingresos_diarios`;
/*!50001 DROP VIEW IF EXISTS `v_ingresos_diarios`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ingresos_diarios` AS SELECT 
 1 AS `fecha`,
 1 AS `moneda`,
 1 AS `tipo_operacion`,
 1 AS `cantidad`,
 1 AS `total_dia`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_resumen_egresos`
--

DROP TABLE IF EXISTS `v_resumen_egresos`;
/*!50001 DROP VIEW IF EXISTS `v_resumen_egresos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_resumen_egresos` AS SELECT 
 1 AS `idegreso`,
 1 AS `fecha`,
 1 AS `fecha_vencimiento`,
 1 AS `tipo_documento`,
 1 AS `documento`,
 1 AS `proveedor`,
 1 AS `moneda`,
 1 AS `subtotal`,
 1 AS `igv`,
 1 AS `total`,
 1 AS `estado`,
 1 AS `saldo`,
 1 AS `tipo_gasto`,
 1 AS `categoria`,
 1 AS `total_pagado`,
 1 AS `saldo_calculado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_fiscalizacion_estadisticas`
--

DROP TABLE IF EXISTS `v_fiscalizacion_estadisticas`;
/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_estadisticas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_fiscalizacion_estadisticas` AS SELECT 
 1 AS `total_casos`,
 1 AS `casos_investigacion`,
 1 AS `casos_sancionados`,
 1 AS `casos_resueltos`,
 1 AS `casos_archivados`,
 1 AS `sanciones_vigentes`,
 1 AS `revocaciones_pendientes`,
 1 AS `casos_este_mes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_fiscalizacion_revocaciones_pendientes`
--

DROP TABLE IF EXISTS `v_fiscalizacion_revocaciones_pendientes`;
/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_revocaciones_pendientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_fiscalizacion_revocaciones_pendientes` AS SELECT 
 1 AS `id`,
 1 AS `sancion_id`,
 1 AS `hermano_id`,
 1 AS `hermano_nombre`,
 1 AS `fecha_ingreso_cuadrilla`,
 1 AS `motivo`,
 1 AS `fecha_solicitud`,
 1 AS `estado`,
 1 AS `prioridad`,
 1 AS `tipo_sancion_id`,
 1 AS `tipo_sancion`,
 1 AS `dias_pendientes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_fiscalizacion_sanciones_vigentes`
--

DROP TABLE IF EXISTS `v_fiscalizacion_sanciones_vigentes`;
/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_sanciones_vigentes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_fiscalizacion_sanciones_vigentes` AS SELECT 
 1 AS `id`,
 1 AS `tipo_sancion_id`,
 1 AS `tipo_sancion`,
 1 AS `descripcion`,
 1 AS `hermano_id`,
 1 AS `hermano_nombres`,
 1 AS `hermano_apellidos`,
 1 AS `hermano_nombre`,
 1 AS `fecha_ingreso_cuadrilla`,
 1 AS `fecha_inicio`,
 1 AS `fecha_fin`,
 1 AS `duracion_dias`,
 1 AS `dias_restantes`,
 1 AS `estado`,
 1 AS `caso_id`,
 1 AS `caso_titulo`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_ingresos_diarios`
--

/*!50001 DROP VIEW IF EXISTS `v_ingresos_diarios`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ingresos_diarios` AS select cast(`ingreso`.`fecha_emision` as date) AS `fecha`,`ingreso`.`moneda` AS `moneda`,`ingreso`.`tipo_operacion` AS `tipo_operacion`,count(0) AS `cantidad`,sum(`ingreso`.`total`) AS `total_dia` from `ingreso` where (`ingreso`.`estado` = 'ACTIVO') group by cast(`ingreso`.`fecha_emision` as date),`ingreso`.`moneda`,`ingreso`.`tipo_operacion` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resumen_egresos`
--

/*!50001 DROP VIEW IF EXISTS `v_resumen_egresos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_resumen_egresos` AS select `e`.`idegreso` AS `idegreso`,`e`.`fecha` AS `fecha`,`e`.`fecha_vencimiento` AS `fecha_vencimiento`,`e`.`tipo_documento` AS `tipo_documento`,concat(`e`.`serie`,'-',`e`.`numero`) AS `documento`,`p`.`razon_social` AS `proveedor`,`e`.`moneda` AS `moneda`,`e`.`subtotal` AS `subtotal`,`e`.`igv` AS `igv`,`e`.`total` AS `total`,`e`.`estado` AS `estado`,`e`.`saldo` AS `saldo`,`e`.`tipo_gasto` AS `tipo_gasto`,`e`.`categoria` AS `categoria`,coalesce(sum(`pg`.`monto`),0) AS `total_pagado`,(`e`.`total` - coalesce(sum(`pg`.`monto`),0)) AS `saldo_calculado` from ((`egreso` `e` left join `proveedor` `p` on((`e`.`idproveedor` = `p`.`id`))) left join `pago_egreso` `pg` on((`e`.`idegreso` = `pg`.`idegreso`))) group by `e`.`idegreso` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_fiscalizacion_estadisticas`
--

/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_estadisticas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_fiscalizacion_estadisticas` AS select count(0) AS `total_casos`,sum((case when (`fiscalizacion_casos`.`estado` = 'investigacion') then 1 else 0 end)) AS `casos_investigacion`,sum((case when (`fiscalizacion_casos`.`estado` = 'sancionado') then 1 else 0 end)) AS `casos_sancionados`,sum((case when (`fiscalizacion_casos`.`estado` = 'resuelto') then 1 else 0 end)) AS `casos_resueltos`,sum((case when (`fiscalizacion_casos`.`estado` = 'archivado') then 1 else 0 end)) AS `casos_archivados`,(select count(0) from `fiscalizacion_sanciones` where (`fiscalizacion_sanciones`.`estado` = 'vigente')) AS `sanciones_vigentes`,(select count(0) from `fiscalizacion_revocaciones` where (`fiscalizacion_revocaciones`.`estado` = 'pendiente')) AS `revocaciones_pendientes`,(select count(0) from `fiscalizacion_casos` where ((`fiscalizacion_casos`.`fecha_reporte` >= (curdate() - interval 30 day)) and (`fiscalizacion_casos`.`estado` <> 'eliminado'))) AS `casos_este_mes` from `fiscalizacion_casos` where (`fiscalizacion_casos`.`estado` <> 'eliminado') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_fiscalizacion_revocaciones_pendientes`
--

/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_revocaciones_pendientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_fiscalizacion_revocaciones_pendientes` AS select `r`.`id` AS `id`,`r`.`sancion_id` AS `sancion_id`,`r`.`hermano_id` AS `hermano_id`,concat(`cd`.`nombres`,' ',`cd`.`apellidos`) AS `hermano_nombre`,`cd`.`fecha_ingreso_cuadrilla` AS `fecha_ingreso_cuadrilla`,`r`.`motivo` AS `motivo`,`r`.`fecha_solicitud` AS `fecha_solicitud`,`r`.`estado` AS `estado`,`r`.`prioridad` AS `prioridad`,`s`.`tipo_sancion_id` AS `tipo_sancion_id`,`ts`.`nombre` AS `tipo_sancion`,(to_days(curdate()) - to_days(`r`.`fecha_solicitud`)) AS `dias_pendientes` from (((`fiscalizacion_revocaciones` `r` join `colegiado_data` `cd` on((`r`.`hermano_id` = `cd`.`colegiado_id`))) join `fiscalizacion_sanciones` `s` on((`r`.`sancion_id` = `s`.`id`))) join `fiscalizacion_tipos_sancion` `ts` on((`s`.`tipo_sancion_id` = `ts`.`id`))) where (`r`.`estado` = 'pendiente') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_fiscalizacion_sanciones_vigentes`
--

/*!50001 DROP VIEW IF EXISTS `v_fiscalizacion_sanciones_vigentes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_fiscalizacion_sanciones_vigentes` AS select `s`.`id` AS `id`,`s`.`tipo_sancion_id` AS `tipo_sancion_id`,`ts`.`nombre` AS `tipo_sancion`,`s`.`descripcion` AS `descripcion`,`s`.`hermano_id` AS `hermano_id`,`cd`.`nombres` AS `hermano_nombres`,`cd`.`apellidos` AS `hermano_apellidos`,concat(`cd`.`nombres`,' ',`cd`.`apellidos`) AS `hermano_nombre`,`cd`.`fecha_ingreso_cuadrilla` AS `fecha_ingreso_cuadrilla`,`s`.`fecha_inicio` AS `fecha_inicio`,`s`.`fecha_fin` AS `fecha_fin`,`s`.`duracion_dias` AS `duracion_dias`,(to_days(`s`.`fecha_fin`) - to_days(curdate())) AS `dias_restantes`,`s`.`estado` AS `estado`,`s`.`caso_id` AS `caso_id`,`c`.`titulo` AS `caso_titulo` from (((`fiscalizacion_sanciones` `s` join `fiscalizacion_tipos_sancion` `ts` on((`s`.`tipo_sancion_id` = `ts`.`id`))) join `colegiado_data` `cd` on((`s`.`hermano_id` = `cd`.`colegiado_id`))) join `fiscalizacion_casos` `c` on((`s`.`caso_id` = `c`.`id`))) where ((`s`.`estado` = 'vigente') and (`s`.`fecha_fin` >= curdate())) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-02 18:28:38
