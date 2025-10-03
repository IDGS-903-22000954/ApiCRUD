CREATE PROCEDURE [dbo].[sp_editarEmpleado]
	@IdEmpleado int,
	@NombreCompleto varchar(50),
	@Correo varchar(50),
	@Sueldo money,
	@FechaContrato varchar(10),
	@Estatus char(1)
	As 
	begin
		set nocount on;
		set dateformat dmy

		update CATEMPLEADOS SET NOMBRECOMPLETO=@NombreCompleto, CORREO=@Correo, SUELDO=@Sueldo,
		FECHACONTRATO=CONVERT(date, @FechaContrato), ESTATUS=@Estatus
		WHERE IdEmpleado=@IdEmpleado

END


CREATE PROCEDURE [dbo].[sp_eliminarEmpleado]

@IdEMpleado int
As
Begin
	
	Set NOCOUNT ON;

	UPDATE CATEMPLEADOS SET ESTATUS='C' WHERE IDEMPLEADOS=@IdEMpleado
END



CREATE PROCEDURE [dbo].[sp_listaEmpleados]
AS
BEGIN

	SET NOCOUNT ON;

	SELECT IDEMPLEADO, NOMBRECOMPLETO, CORREO, SUELDO,
	CONVERT(char(10), FECHACONTRATO,103) AS FECHACONTRATO,ESTATUS
	FROM CATEMPLEADOS
END

CREATE PROCEDURE [dbo].[sp_obtenerEmpleado]
@IdEmpleado int
AS
BEGIN

	SET NOCOUNT ON;

	SELECT IDEMPLEADO, NOMBRECOMPLETO, CORREO, SUELDO,
	CONVERT(char(10), FECHACONTRATO,103) AS FECHACONTRATO,ESTATUS
	FROM CATEMPLEADOS WHERE IDEMPLEADO=@IdEmpleado

END