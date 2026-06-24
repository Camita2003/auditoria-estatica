# Informe de Auditoría Estática IEEE 1028

## Proyecto Auditado

DemoAuditApp

## Fecha

24/06/2026

## Tipo de Auditoría

Prueba Estática basada en IEEE 1028

---

# Resumen Ejecutivo

Se realizó una auditoría estática sobre la aplicación DemoAuditApp utilizando revisión manual, análisis estático automatizado y ejecución de script PowerShell integrado al proceso DevOps.

La auditoría identificó hallazgos relacionados con seguridad, robustez, documentación y mantenibilidad.

---

# Hallazgos

## H-01 Uso de int.Parse()

### Evidencia

```csharp
int edad = int.Parse(Console.ReadLine());
```

### Riesgo

La aplicación puede generar excepciones cuando el usuario ingresa valores no numéricos.

### Severidad

Alta

---

## H-02 Falta de Validación de Entrada

### Evidencia

Uso directo de Console.ReadLine().

### Riesgo

Permite datos inválidos y comportamientos inesperados.

### Severidad

Alta

---

## H-03 Ausencia de Manejo de Excepciones

### Evidencia

No existen bloques try-catch en el código.

### Riesgo

La aplicación puede finalizar abruptamente ante errores.

### Severidad

Alta

---

## H-04 Falta de Documentación

### Evidencia

No existe archivo README.md.

### Riesgo

Dificulta el mantenimiento y la transferencia de conocimiento.

### Severidad

Media

---

# Advertencias del Compilador

## CS8604

Posible referencia nula enviada a int.Parse().

Impacto:

Puede producir errores en tiempo de ejecución.

---

# Recomendaciones

1. Reemplazar int.Parse() por int.TryParse().
2. Implementar validación de entrada.
3. Incorporar bloques try-catch.
4. Crear README.md del proyecto.
5. Agregar logging.
6. Implementar pruebas unitarias.
7. Activar .NET Analyzers en CI/CD.

---

# Conclusión

La auditoría identificó cuatro hallazgos relevantes que afectan la confiabilidad, seguridad y mantenibilidad del sistema. Se recomienda corregir los hallazgos antes de desplegar nuevas versiones en producción.
