// NOMBRE DEL PROGRAMA: jsRegistroDocumentos.js
// DESCRIPCIÓN: Lógica del cliente para la vista de Registro de Documentos, incluyendo modales y llenado asíncrono
// FECHA DESARROLLO: 19/04/2026

let arrRevisores = [];
let arrFirmantes = [];
let arrEmpleadosGlob = [];
let destinoActual = ''; // 'REV' o 'FIR'

// Al cargar la página, inicializamos los constructores vacíos (o se pueden precargar)
document.addEventListener("DOMContentLoaded", function () {
    renderBuilders();
});

function abrirModalEmpleados(destino) {
    destinoActual = destino;
    document.getElementById('modalEmpleados').style.display = 'flex';
    document.getElementById('txtBuscarEmpleado').value = '';
    
    // Solo cargamos a los empleados desde el Backend la primera vez que se abre
    if (arrEmpleadosGlob.length === 0) {
        document.getElementById('listaEmpleadosContainer').innerHTML = '<div style="padding: 20px; text-align: center; color: #666;">Cargando lista de personal...</div>';
        
        fetch('frmRegistroDocumentos.aspx/ObtenerEmpleados', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json'
            },
            body: JSON.stringify({})
        })
        .then(response => response.json())
        .then(data => {
            arrEmpleadosGlob = data.d;
            renderListaEmpleados(arrEmpleadosGlob);
        })
        .catch(err => {
            console.error('Error obteniendo empleados:', err);
            document.getElementById('listaEmpleadosContainer').innerHTML = '<div style="padding: 20px; text-align: center; color: #B6171E;">Error al cargar la lista.</div>';
        });
    } else {
        renderListaEmpleados(arrEmpleadosGlob);
    }
}

function renderListaEmpleados(lista) {
    const container = document.getElementById('listaEmpleadosContainer');
    container.innerHTML = '';
    
    if(lista.length === 0) {
        container.innerHTML = '<div style="padding: 20px; text-align: center; color: #666;">No se encontraron resultados...</div>';
        return;
    }

    lista.forEach(emp => {
        const div = document.createElement('div');
        div.className = 'empleado-item';
        // Pasar el objeto serializado es complejo en onclick string, usamos un handler directo:
        div.onclick = function() { agregarPersona(emp); };
        
        div.innerHTML = `
            <div class="empleado-item-name">${emp.StrNombreUsuario}</div>
            <div class="empleado-item-cargo">${emp.StrCargo} • ${emp.StrUnidadOrganica}</div>
        `;
        container.appendChild(div);
    });
}

function filtrarEmpleados() {
    const filtro = document.getElementById('txtBuscarEmpleado').value.toLowerCase();
    const filtrados = arrEmpleadosGlob.filter(emp => 
        emp.StrNombreUsuario.toLowerCase().includes(filtro) || 
        emp.StrCargo.toLowerCase().includes(filtro) ||
        emp.StrUnidadOrganica.toLowerCase().includes(filtro)
    );
    renderListaEmpleados(filtrados);
}

function cerrarModal() {
    document.getElementById('modalEmpleados').style.display = 'none';
}

function agregarPersona(emp) {
    if (destinoActual === 'REV') {
        // Evitar duplicados
        if (!arrRevisores.find(e => e.IntIDEmpleado === emp.IntIDEmpleado)) {
            arrRevisores.push(emp);
        }
    } else if (destinoActual === 'FIR') {
        // Evitar duplicados
        if (!arrFirmantes.find(e => e.IntIDEmpleado === emp.IntIDEmpleado)) {
            arrFirmantes.push(emp);
        }
    }
    
    renderBuilders();
    cerrarModal();
}

function removerPersona(destino, idEmpleado) {
    if (destino === 'REV') {
        arrRevisores = arrRevisores.filter(e => e.IntIDEmpleado !== idEmpleado);
    } else if (destino === 'FIR') {
        arrFirmantes = arrFirmantes.filter(e => e.IntIDEmpleado !== idEmpleado);
    }
    renderBuilders();
}

function renderBuilders() {
    // 1. Render Revisores
    const contRev = document.getElementById('containerRevisores');
    contRev.innerHTML = '';
    
    if(arrRevisores.length === 0) {
        contRev.innerHTML = `
            <div class="empty-card">
                <svg width="15" height="11" viewBox="0 0 15 11" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M7.5 5.5V10.5M10.5 5.5H14.5M1 5.5H5.5M7.5 1V5.5" stroke="#44474E" stroke-width="1.5" stroke-linecap="round"/>
                </svg>
                Añadir revisor...
            </div>`;
    } else {
        arrRevisores.forEach((emp, index) => {
            contRev.innerHTML += `
                <div class="person-card">
                    <div class="person-number">${index + 1}</div>
                    <div class="person-info">
                        <span class="person-name">${emp.StrNombreUsuario}</span>
                        <span class="person-role">${emp.StrCargo}</span>
                    </div>
                    <button type="button" class="btn-remove" onclick="removerPersona('REV', ${emp.IntIDEmpleado})">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#44474E" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                    </button>
                </div>
            `;
        });
    }

    // 2. Render Firmantes
    const contFir = document.getElementById('containerFirmantes');
    contFir.innerHTML = '';
    
    if(arrFirmantes.length === 0) {
        contFir.innerHTML = `
            <div class="empty-card">
                <svg width="15" height="11" viewBox="0 0 15 11" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M7.5 5.5V10.5M10.5 5.5H14.5M1 5.5H5.5M7.5 1V5.5" stroke="#44474E" stroke-width="1.5" stroke-linecap="round"/>
                </svg>
                Añadir firmante...
            </div>`;
    } else {
        arrFirmantes.forEach((emp, index) => {
            contFir.innerHTML += `
                <div class="person-card">
                    <div class="person-number highlight">${index + 1}</div>
                    <div class="person-info">
                        <span class="person-name">${emp.StrNombreUsuario}</span>
                        <span class="person-role highlight">${emp.StrCargo}</span>
                    </div>
                    <button type="button" class="btn-remove" onclick="removerPersona('FIR', ${emp.IntIDEmpleado})">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#B6171E" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                    </button>
                </div>
            `;
        });
    }
}
