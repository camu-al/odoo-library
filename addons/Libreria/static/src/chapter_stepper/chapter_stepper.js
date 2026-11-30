/** @odoo-module **/
// Widget «chapter_stepper»: campo entero con botones −/+ que guardan solos.
// Solo se usa en la ficha de Manga/Manhua/Manhwa (libreria.manga). No afecta a Libros.
import { registry } from "@web/core/registry";
import { useInputField } from "@web/views/fields/input_field_hook";
import { useNumpadDecimal } from "@web/views/fields/numpad_decimal_hook";
import { parseInteger } from "@web/views/fields/parsers";
import { IntegerField, integerField } from "@web/views/fields/integer/integer_field";
import { useState } from "@odoo/owl";

export class ChapterStepperField extends IntegerField {
    static template = "Libreria.ChapterStepper";

    setup() {
        this.state = useState({ hasFocus: false, busy: false });
        useInputField({
            getValue: () => this.formattedValue,
            refName: "numpadDecimal",
            // Edición manual: nunca negativa.
            parse: (v) => Math.max(0, parseInteger(v)),
        });
        useNumpadDecimal();
        this._locked = false; // cerrojo síncrono: evita dobles pulsaciones antes de que Owl repinte
    }

    get current() {
        return Math.max(0, Number(this.props.record.data[this.props.name]) || 0);
    }

    get canDecrement() {
        return !this.state.busy && this.current > 0;
    }

    get canIncrement() {
        return !this.state.busy;
    }

    async step(delta) {
        if (this._locked || this.props.readonly) {
            return;
        }
        this._locked = true;
        this.state.busy = true;
        try {
            const record = this.props.record;
            const name = this.props.name;
            await record.isDirty(); // confirma lo que haya escrito a mano en el campo
            const current = this.current;
            const next = Math.max(0, current + delta);
            if (next === current) {
                return;
            }
            // Si hay cambios pendientes en OTROS campos, no los guardamos a escondidas:
            // se actualiza el valor y se deja el guardado al botón de la ficha.
            const others = Object.keys(record._changes || {}).filter((k) => k !== name);
            await record.update({ [name]: next });
            if (!record.isNew && !others.length) {
                await record.save(); // solo escribe el campo modificado
            }
        } finally {
            this._locked = false;
            this.state.busy = false;
        }
    }

    onMinus() {
        return this.step(-1);
    }

    onPlus() {
        return this.step(1);
    }
}

registry.category("fields").add("chapter_stepper", {
    ...integerField,
    component: ChapterStepperField,
    displayName: "Capítulos con − / +",
});
