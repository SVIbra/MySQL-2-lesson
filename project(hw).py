from PyQt5.QtWidgets import QApplication, QWidget, QLineEdit, QVBoxLayout, QHBoxLayout, QPushButton, QMessageBox, QFormLayout
import sys
import json


class MyAPP(QWidget):
    def __init__(self):
        super().__init__()

        self.setWindowTitle("Yangi film qo'shish ilovasi")
        self.resize(450, 350)

        self.inp_nom = QLineEdit(self)
        self.inp_rejissor = QLineEdit(self)
        self.inp_yil = QLineEdit(self)
        self.inp_janr = QLineEdit(self)

        self.btn_qoshish = QPushButton("Qo'shish", self)
        self.btn_qoshish.clicked.connect(self.saqlash)

        layout = QFormLayout()

        layout.addRow("Film nomi:", self.inp_nom)
        layout.addRow("Film rejissori:", self.inp_rejissor)
        layout.addRow("Film yili:", self.inp_yil)
        layout.addRow("Film janri:", self.inp_janr)
        layout.addRow(self.btn_qoshish)

        self.setLayout(layout)

    def saqlash(self):
        filmlar = {}

        if len(self.inp_nom.text()) == 0:
            QMessageBox.warning(
                self, "Xatolik", "Iltimos, barcha ma'lumotlarni to'ldiring!")
            return
        elif len(self.inp_rejissor.text()) == 0:
            QMessageBox.warning(
                self, "Xatolik", "Iltimos, barcha ma'lumotlarni to'ldiring!")
            return
        elif len(self.inp_yil.text()) == 0:
            QMessageBox.warning(
                self, "Xatolik", "Iltimos, barcha ma'lumotlarni to'ldiring!")
            return
        elif len(self.inp_janr.text()) == 0:
            QMessageBox.warning(
                self, "Xatolik", "Iltimos, barcha ma'lumotlarni to'ldiring!")
            return
        elif not self.inp_yil.text().isdigit():
            QMessageBox.warning(self, "Xatolik", "Yil raqam bo'lishi kerak!")
            return
        elif int(self.inp_yil.text()) <= 0 and int(self.inp_yil.text()) > 2026:
            QMessageBox.warning(self, "Xatolik", "Yil miqdorida xatolik!")
            return
        
        filmlar = {"Title": self.inp_nom.text(), "Director": self.inp_rejissor.text(), "Year": self.inp_yil.text(), "Genre": self.inp_janr.text()}
        
        try:
            with open("movies.json", "r", encoding="utf-8") as f:
                text = json.load(f)
        except:
            text = []
        with open("movies.json", "w", encoding="utf-8") as f:
            text.append(filmlar)
            json.dump(text, f, indent=4)
            QMessageBox.information(self, "Muvaffaqqiyatli", "Film muvaffaqqiyatli qo'shildi!")
            
        self.inp_nom.clear()
        self.inp_rejissor.clear()
        self.inp_yil.clear()
        self.inp_janr.clear()


app = QApplication(sys.argv)
myApp = MyAPP()
myApp.show()
sys.exit(app.exec_())
