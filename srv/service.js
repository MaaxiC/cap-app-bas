const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    // CAP ya está conectado a la DB, usamos 'this.entities' directamente
    // Cambia 'sap.cap.risks' por tu namespace real que ves en schema.cds
    const { MaterialFMD_status } = this.entities; 

    this.on('READ', 'MaterialApprovalSummary', async (req) => {
        try {
            // Usamos SELECT de CAP (es más robusto)
            const rawData = await SELECT.from(MaterialFMD_status);

            const pivotedDataMap = new Map();

            rawData.forEach(row => {
                const rowKey = `${row.Evaluation_ID}|${row.Material}|${row.Plant}|${row.BPA_WF}`;

                if (!pivotedDataMap.has(rowKey)) {
                    pivotedDataMap.set(rowKey, {
                        Evaluation_ID: row.Evaluation_ID,
                        Material: row.Material,
                        Plant: row.Plant,
                        BPA_WF: row.BPA_WF,
                        SourcingStatus: null,
                        QualityStatus: null,
                        RegulatoryStatus: null,
                        WarehouseStatus: null
                    });
                }

                const consolidatedRow = pivotedDataMap.get(rowKey);

                // Mapeo según el rol
                switch (row.Approver_Role) {
                    case 'Sourcing Functional': 
                        consolidatedRow.SourcingStatus = row.Approval_Status; break;
                    case 'Quality': 
                        consolidatedRow.QualityStatus = row.Approval_Status; break;
                    case 'Franchise Regulatory': 
                        consolidatedRow.RegulatoryStatus = row.Approval_Status; break;
                    case 'Warehouse': 
                        consolidatedRow.WarehouseStatus = row.Approval_Status; break;
                }
            });

            return Array.from(pivotedDataMap.values());

        } catch (error) {
            req.error(500, `Error procesando datos: ${error.message}`);
        }
    });
});