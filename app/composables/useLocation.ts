import { ref } from 'vue';

export function useLocation() {
  const profesiones = ref([
    "Abogado", "Contador", "Médico", "Ingeniero Civil", "Ingeniero de Sistemas", 
    "Arquitecto", "Enfermero", "Profesor", "Psicólogo", "Administrador de Empresas",
    "Economista", "Diseñador Gráfico", "Periodista", "Chef", "Electricista", 
    "Mecánico", "Policía", "Bombero", "Agricultor", "Otro"
  ]);

  const departamentos = ref<string[]>([]);
  const provincias = ref<Record<string, string[]>>({});
  const distritos = ref<Record<string, string[]>>({});

  // Datos completos de Ubigeo Perú - Departamentos y Provincias
  const ubigeoData = [
    // ========== AMAZONAS ==========
    { departamento: "Amazonas", provincia: "Chachapoyas", distrito: "Chachapoyas" },
    { departamento: "Amazonas", provincia: "Bagua", distrito: "Bagua" },
    { departamento: "Amazonas", provincia: "Bongará", distrito: "Jumbilla" },
    { departamento: "Amazonas", provincia: "Condorcanqui", distrito: "Santa María de Nieva" },
    { departamento: "Amazonas", provincia: "Luya", distrito: "Lámud" },
    { departamento: "Amazonas", provincia: "Rodríguez de Mendoza", distrito: "Mendoza" },
    { departamento: "Amazonas", provincia: "Utcubamba", distrito: "Bagua Grande" },

    // ========== ÁNCASH ==========
    { departamento: "Áncash", provincia: "Huaraz", distrito: "Huaraz" },
    { departamento: "Áncash", provincia: "Aija", distrito: "Aija" },
    { departamento: "Áncash", provincia: "Antonio Raymondi", distrito: "Llamellín" },
    { departamento: "Áncash", provincia: "Asunción", distrito: "Chacas" },
    { departamento: "Áncash", provincia: "Bolognesi", distrito: "Chiquián" },
    { departamento: "Áncash", provincia: "Carhuaz", distrito: "Carhuaz" },
    { departamento: "Áncash", provincia: "Carlos Fermín Fitzcarrald", distrito: "San Luis" },
    { departamento: "Áncash", provincia: "Casma", distrito: "Casma" },
    { departamento: "Áncash", provincia: "Corongo", distrito: "Corongo" },
    { departamento: "Áncash", provincia: "Huari", distrito: "Huari" },
    { departamento: "Áncash", provincia: "Huarmey", distrito: "Huarmey" },
    { departamento: "Áncash", provincia: "Huaylas", distrito: "Caraz" },
    { departamento: "Áncash", provincia: "Mariscal Luzuriaga", distrito: "Piscobamba" },
    { departamento: "Áncash", provincia: "Ocros", distrito: "Ocros" },
    { departamento: "Áncash", provincia: "Pallasca", distrito: "Cabana" },
    { departamento: "Áncash", provincia: "Pomabamba", distrito: "Pomabamba" },
    { departamento: "Áncash", provincia: "Recuay", distrito: "Recuay" },
    { departamento: "Áncash", provincia: "Santa", distrito: "Chimbote" },
    { departamento: "Áncash", provincia: "Sihuas", distrito: "Sihuas" },
    { departamento: "Áncash", provincia: "Yungay", distrito: "Yungay" },

    // ========== APURÍMAC ==========
    { departamento: "Apurímac", provincia: "Abancay", distrito: "Abancay" },
    { departamento: "Apurímac", provincia: "Andahuaylas", distrito: "Andahuaylas" },
    { departamento: "Apurímac", provincia: "Antabamba", distrito: "Antabamba" },
    { departamento: "Apurímac", provincia: "Aymaraes", distrito: "Chalhuanca" },
    { departamento: "Apurímac", provincia: "Cotabambas", distrito: "Tambobamba" },
    { departamento: "Apurímac", provincia: "Chincheros", distrito: "Chincheros" },
    { departamento: "Apurímac", provincia: "Grau", distrito: "Chuquibambilla" },

    // ========== AREQUIPA ==========
    { departamento: "Arequipa", provincia: "Arequipa", distrito: "Arequipa" },
    { departamento: "Arequipa", provincia: "Camaná", distrito: "Camaná" },
    { departamento: "Arequipa", provincia: "Caravelí", distrito: "Caravelí" },
    { departamento: "Arequipa", provincia: "Castilla", distrito: "Aplao" },
    { departamento: "Arequipa", provincia: "Caylloma", distrito: "Chivay" },
    { departamento: "Arequipa", provincia: "Condesuyos", distrito: "Chuquibamba" },
    { departamento: "Arequipa", provincia: "Islay", distrito: "Mollendo" },
    { departamento: "Arequipa", provincia: "La Unión", distrito: "Cotahuasi" },

    // ========== AYACUCHO ==========
    { departamento: "Ayacucho", provincia: "Huamanga", distrito: "Ayacucho" },
    { departamento: "Ayacucho", provincia: "Cangallo", distrito: "Cangallo" },
    { departamento: "Ayacucho", provincia: "Huanca Sancos", distrito: "Sancos" },
    { departamento: "Ayacucho", provincia: "Huanta", distrito: "Huanta" },
    { departamento: "Ayacucho", provincia: "La Mar", distrito: "San Miguel" },
    { departamento: "Ayacucho", provincia: "Lucanas", distrito: "Puquio" },
    { departamento: "Ayacucho", provincia: "Parinacochas", distrito: "Coracora" },
    { departamento: "Ayacucho", provincia: "Páucar del Sara Sara", distrito: "Pausa" },
    { departamento: "Ayacucho", provincia: "Sucre", distrito: "Querobamba" },
    { departamento: "Ayacucho", provincia: "Víctor Fajardo", distrito: "Huancapi" },
    { departamento: "Ayacucho", provincia: "Vilcas Huamán", distrito: "Vilcas Huamán" },

    // ========== CAJAMARCA ==========
    { departamento: "Cajamarca", provincia: "Cajamarca", distrito: "Cajamarca" },
    { departamento: "Cajamarca", provincia: "Cajabamba", distrito: "Cajabamba" },
    { departamento: "Cajamarca", provincia: "Celendín", distrito: "Celendín" },
    { departamento: "Cajamarca", provincia: "Chota", distrito: "Chota" },
    { departamento: "Cajamarca", provincia: "Contumazá", distrito: "Contumazá" },
    { departamento: "Cajamarca", provincia: "Cutervo", distrito: "Cutervo" },
    { departamento: "Cajamarca", provincia: "Hualgayoc", distrito: "Bambamarca" },
    { departamento: "Cajamarca", provincia: "Jaén", distrito: "Jaén" },
    { departamento: "Cajamarca", provincia: "San Ignacio", distrito: "San Ignacio" },
    { departamento: "Cajamarca", provincia: "San Marcos", distrito: "San Marcos" },
    { departamento: "Cajamarca", provincia: "San Miguel", distrito: "San Miguel de Pallaques" },
    { departamento: "Cajamarca", provincia: "San Pablo", distrito: "San Pablo" },
    { departamento: "Cajamarca", provincia: "Santa Cruz", distrito: "Santa Cruz de Succhabamba" },

    // ========== CALLAO ==========
    { departamento: "Callao", provincia: "Callao", distrito: "Callao" },

    // ========== CUSCO ==========
    { departamento: "Cusco", provincia: "Cusco", distrito: "Cusco" },
    { departamento: "Cusco", provincia: "Acomayo", distrito: "Acomayo" },
    { departamento: "Cusco", provincia: "Anta", distrito: "Anta" },
    { departamento: "Cusco", provincia: "Calca", distrito: "Calca" },
    { departamento: "Cusco", provincia: "Canas", distrito: "Yanaoca" },
    { departamento: "Cusco", provincia: "Canchis", distrito: "Sicuani" },
    { departamento: "Cusco", provincia: "Chumbivilcas", distrito: "Santo Tomás" },
    { departamento: "Cusco", provincia: "Espinar", distrito: "Yauri" },
    { departamento: "Cusco", provincia: "La Convención", distrito: "Quillabamba" },
    { departamento: "Cusco", provincia: "Paruro", distrito: "Paruro" },
    { departamento: "Cusco", provincia: "Paucartambo", distrito: "Paucartambo" },
    { departamento: "Cusco", provincia: "Quispicanchi", distrito: "Urcos" },
    { departamento: "Cusco", provincia: "Urubamba", distrito: "Urubamba" },

    // ========== HUANCAVELICA ==========
    { departamento: "Huancavelica", provincia: "Huancavelica", distrito: "Huancavelica" },
    { departamento: "Huancavelica", provincia: "Acobamba", distrito: "Acobamba" },
    { departamento: "Huancavelica", provincia: "Angaraes", distrito: "Lircay" },
    { departamento: "Huancavelica", provincia: "Castrovirreyna", distrito: "Castrovirreyna" },
    { departamento: "Huancavelica", provincia: "Churcampa", distrito: "Churcampa" },
    { departamento: "Huancavelica", provincia: "Huaytará", distrito: "Huaytará" },
    { departamento: "Huancavelica", provincia: "Tayacaja", distrito: "Pampas" },

    // ========== HUÁNUCO ==========
    { departamento: "Huánuco", provincia: "Huánuco", distrito: "Huánuco" },
    { departamento: "Huánuco", provincia: "Ambo", distrito: "Ambo" },
    { departamento: "Huánuco", provincia: "Dos de Mayo", distrito: "La Unión" },
    { departamento: "Huánuco", provincia: "Huacaybamba", distrito: "Huacaybamba" },
    { departamento: "Huánuco", provincia: "Huamalíes", distrito: "Llata" },
    { departamento: "Huánuco", provincia: "Leoncio Prado", distrito: "Tingo María" },
    { departamento: "Huánuco", provincia: "Marañón", distrito: "Huacrachuco" },
    { departamento: "Huánuco", provincia: "Pachitea", distrito: "Panao" },
    { departamento: "Huánuco", provincia: "Puerto Inca", distrito: "Puerto Inca" },
    { departamento: "Huánuco", provincia: "Lauricocha", distrito: "Jesús" },
    { departamento: "Huánuco", provincia: "Yarowilca", distrito: "Chavinillo" },

    // ========== ICA ==========
    { departamento: "Ica", provincia: "Ica", distrito: "Ica" },
    { departamento: "Ica", provincia: "Chincha", distrito: "Chincha Alta" },
    { departamento: "Ica", provincia: "Nazca", distrito: "Nazca" },
    { departamento: "Ica", provincia: "Palpa", distrito: "Palpa" },
    { departamento: "Ica", provincia: "Pisco", distrito: "Pisco" },

    // ========== JUNÍN ==========
    { departamento: "Junín", provincia: "Huancayo", distrito: "Huancayo" },
    { departamento: "Junín", provincia: "Concepción", distrito: "Concepción" },
    { departamento: "Junín", provincia: "Chanchamayo", distrito: "La Merced" },
    { departamento: "Junín", provincia: "Jauja", distrito: "Jauja" },
    { departamento: "Junín", provincia: "Junín", distrito: "Junín" },
    { departamento: "Junín", provincia: "Satipo", distrito: "Satipo" },
    { departamento: "Junín", provincia: "Tarma", distrito: "Tarma" },
    { departamento: "Junín", provincia: "Yauli", distrito: "La Oroya" },
    { departamento: "Junín", provincia: "Chupaca", distrito: "Chupaca" },

    // ========== LA LIBERTAD ==========
    { departamento: "La Libertad", provincia: "Trujillo", distrito: "Trujillo" },
    { departamento: "La Libertad", provincia: "Ascope", distrito: "Ascope" },
    { departamento: "La Libertad", provincia: "Bolívar", distrito: "Bolívar" },
    { departamento: "La Libertad", provincia: "Chepén", distrito: "Chepén" },
    { departamento: "La Libertad", provincia: "Gran Chimú", distrito: "Cascas" },
    { departamento: "La Libertad", provincia: "Julcán", distrito: "Julcán" },
    { departamento: "La Libertad", provincia: "Otuzco", distrito: "Otuzco" },
    { departamento: "La Libertad", provincia: "Pacasmayo", distrito: "San Pedro de Lloc" },
    { departamento: "La Libertad", provincia: "Pataz", distrito: "Tayabamba" },
    { departamento: "La Libertad", provincia: "Sánchez Carrión", distrito: "Huamachuco" },
    { departamento: "La Libertad", provincia: "Santiago de Chuco", distrito: "Santiago de Chuco" },
    { departamento: "La Libertad", provincia: "Virú", distrito: "Virú" },

    // ========== LAMBAYEQUE ==========
    { departamento: "Lambayeque", provincia: "Chiclayo", distrito: "Chiclayo" },
    { departamento: "Lambayeque", provincia: "Ferreñafe", distrito: "Ferreñafe" },
    { departamento: "Lambayeque", provincia: "Lambayeque", distrito: "Lambayeque" },

    // ========== LIMA ==========
    { departamento: "Lima", provincia: "Lima", distrito: "Lima" },
    { departamento: "Lima", provincia: "Barranca", distrito: "Barranca" },
    { departamento: "Lima", provincia: "Cajatambo", distrito: "Cajatambo" },
    { departamento: "Lima", provincia: "Canta", distrito: "Canta" },
    { departamento: "Lima", provincia: "Cañete", distrito: "San Vicente de Cañete" },
    { departamento: "Lima", provincia: "Huaral", distrito: "Huaral" },
    { departamento: "Lima", provincia: "Huarochirí", distrito: "Matucana" },
    { departamento: "Lima", provincia: "Huaura", distrito: "Huacho" },
    { departamento: "Lima", provincia: "Oyón", distrito: "Oyón" },
    { departamento: "Lima", provincia: "Yauyos", distrito: "Yauyos" },

    // ========== LORETO ==========
    { departamento: "Loreto", provincia: "Maynas", distrito: "Iquitos" },
    { departamento: "Loreto", provincia: "Alto Amazonas", distrito: "Yurimaguas" },
    { departamento: "Loreto", provincia: "Loreto", distrito: "Nauta" },
    { departamento: "Loreto", provincia: "Mariscal Ramón Castilla", distrito: "Caballococha" },
    { departamento: "Loreto", provincia: "Putumayo", distrito: "San Antonio del Estrecho" },
    { departamento: "Loreto", provincia: "Requena", distrito: "Requena" },
    { departamento: "Loreto", provincia: "Ucayali", distrito: "Contamana" },
    { departamento: "Loreto", provincia: "Datem del Marañón", distrito: "San Lorenzo" },

    // ========== MADRE DE DIOS ==========
    { departamento: "Madre de Dios", provincia: "Tambopata", distrito: "Puerto Maldonado" },
    { departamento: "Madre de Dios", provincia: "Manu", distrito: "Salvación" },
    { departamento: "Madre de Dios", provincia: "Tahuamanu", distrito: "Iñapari" },

    // ========== MOQUEGUA ==========
    { departamento: "Moquegua", provincia: "Mariscal Nieto", distrito: "Moquegua" },
    { departamento: "Moquegua", provincia: "General Sánchez Cerro", distrito: "Omate" },
    { departamento: "Moquegua", provincia: "Ilo", distrito: "Ilo" },

    // ========== PASCO ==========
    { departamento: "Pasco", provincia: "Pasco", distrito: "Cerro de Pasco" },
    { departamento: "Pasco", provincia: "Daniel Alcides Carrión", distrito: "Yanahuanca" },
    { departamento: "Pasco", provincia: "Oxapampa", distrito: "Oxapampa" },

    // ========== PIURA ==========
    { departamento: "Piura", provincia: "Piura", distrito: "Piura" },
    { departamento: "Piura", provincia: "Ayabaca", distrito: "Ayabaca" },
    { departamento: "Piura", provincia: "Huancabamba", distrito: "Huancabamba" },
    { departamento: "Piura", provincia: "Morropón", distrito: "Chulucanas" },
    { departamento: "Piura", provincia: "Paita", distrito: "Paita" },
    { departamento: "Piura", provincia: "Sechura", distrito: "Sechura" },
    { departamento: "Piura", provincia: "Sullana", distrito: "Sullana" },
    { departamento: "Piura", provincia: "Talara", distrito: "Talara" },

    // ========== PUNO ==========
    { departamento: "Puno", provincia: "Puno", distrito: "Puno" },
    { departamento: "Puno", provincia: "Azángaro", distrito: "Azángaro" },
    { departamento: "Puno", provincia: "Carabaya", distrito: "Macusani" },
    { departamento: "Puno", provincia: "Chucuito", distrito: "Juli" },
    { departamento: "Puno", provincia: "El Collao", distrito: "Ilave" },
    { departamento: "Puno", provincia: "Huancané", distrito: "Huancané" },
    { departamento: "Puno", provincia: "Lampa", distrito: "Lampa" },
    { departamento: "Puno", provincia: "Melgar", distrito: "Ayaviri" },
    { departamento: "Puno", provincia: "Moho", distrito: "Moho" },
    { departamento: "Puno", provincia: "San Antonio de Putina", distrito: "Putina" },
    { departamento: "Puno", provincia: "San Román", distrito: "Juliaca" },
    { departamento: "Puno", provincia: "Sandia", distrito: "Sandia" },
    { departamento: "Puno", provincia: "Yunguyo", distrito: "Yunguyo" },

    // ========== SAN MARTÍN ==========
    { departamento: "San Martín", provincia: "Moyobamba", distrito: "Moyobamba" },
    { departamento: "San Martín", provincia: "Bellavista", distrito: "Bellavista" },
    { departamento: "San Martín", provincia: "El Dorado", distrito: "San José de Sisa" },
    { departamento: "San Martín", provincia: "Huallaga", distrito: "Saposoa" },
    { departamento: "San Martín", provincia: "Lamas", distrito: "Lamas" },
    { departamento: "San Martín", provincia: "Mariscal Cáceres", distrito: "Juanjuí" },
    { departamento: "San Martín", provincia: "Picota", distrito: "Picota" },
    { departamento: "San Martín", provincia: "Rioja", distrito: "Rioja" },
    { departamento: "San Martín", provincia: "San Martín", distrito: "Tarapoto" },
    { departamento: "San Martín", provincia: "Tocache", distrito: "Tocache" },

    // ========== TACNA ==========
    { departamento: "Tacna", provincia: "Tacna", distrito: "Tacna" },
    { departamento: "Tacna", provincia: "Candarave", distrito: "Candarave" },
    { departamento: "Tacna", provincia: "Jorge Basadre", distrito: "Locumba" },
    { departamento: "Tacna", provincia: "Tarata", distrito: "Tarata" },

    // ========== TUMBES ==========
    { departamento: "Tumbes", provincia: "Tumbes", distrito: "Tumbes" },
    { departamento: "Tumbes", provincia: "Contralmirante Villar", distrito: "Zorritos" },
    { departamento: "Tumbes", provincia: "Zarumilla", distrito: "Zarumilla" },

    // ========== UCAYALI ==========
    { departamento: "Ucayali", provincia: "Coronel Portillo", distrito: "Pucallpa" },
    { departamento: "Ucayali", provincia: "Atalaya", distrito: "Atalaya" },
    { departamento: "Ucayali", provincia: "Padre Abad", distrito: "Aguaytía" },
    { departamento: "Ucayali", provincia: "Purús", distrito: "Espinar" }
  ];

  // Process the ubigeo data
  const processUbigeoData = () => {
    const allDepartments: Record<string, any> = {};
    const allProvinces: Record<string, any> = {};

    ubigeoData.forEach(item => {
      if (!allDepartments[item.departamento]) {
        allDepartments[item.departamento] = true;
        if (!provincias.value[item.departamento]) {
          provincias.value[item.departamento] = [];
        }
      }
      if (!allProvinces[item.provincia]) {
        allProvinces[item.provincia] = true;
        if (!distritos.value[item.provincia]) {
          distritos.value[item.provincia] = [];
        }
        if (
          Array.isArray(provincias.value[item.departamento]) &&
          !provincias.value[item.departamento]!.includes(item.provincia)
        ) {
          provincias.value[item.departamento]!.push(item.provincia);
        }
      }
   
    });

    departamentos.value = Object.keys(allDepartments).sort();
    
    // Ordenar provincias y distritos
    Object.keys(provincias.value).forEach(depto => {
      if (provincias.value[depto]) {
        provincias.value[depto].sort();
      }
    });
    Object.keys(distritos.value).forEach(prov => {
      if (distritos.value[prov]) {
        distritos.value[prov].sort();
      }
    });
  };

  // Initialize the data
  processUbigeoData();

  return {
    profesiones,
    departamentos,
    provincias,
    distritos,
  };
}