import cv2
import pytesseract
pytesseract.pytesseract.tesseract_cmd=r'C:\Program Files\Tesseract-OCR\tesseract.exe'

platecascade = cv2.CascadeClassifier("./haarcascade.xml")
minArea = 500
cap = cv2.VideoCapture(0)
count=0
while True:
    success,img=cap.read()
    imgGray=cv2.cvtColor(img,cv2.COLOR_BGR2GRAY)
    number_plate=platecascade.detectMultiScale(imgGray, 1.1,4)
    for(x,y,w,h) in number_plate:
        area=w*h
        if area>minArea:
            cv2.rectangle(img,(x,y),(x+w,y+h),(255,0,0),4)
            cv2.putText(img,"Number Plate",(x,y-2),cv2.FONT_HERSHEY_COMPLEX,1,(0,0,255),4)
            imRoi=img[y:y+h,x:x+w]
            cv2.imshow("Hello",imRoi)
    cv2.imshow("result",img)
    if cv2.waitKey(1) & 0xFF == ord('q'):
        cv2.imwrite("Z number plate/IMAGES"+str(count)+".jpg",imRoi)
        cv2.rectangle(img,(0,200),(640,300),(255,0,0),cv2.FILLED)
        cv2.putText(img,"SCAN SAVED",(15,265),cv2.FONT_HERSHEY_COMPLEX,2,(0,255,255),4)
        cv2.imshow("result",img)
        
        plate_text = pytesseract.image_to_string(r"Z number plate\IMAGES"+str(count)+".jpg")
        file_path = "plate_text.txt"

        with open('plate_text.txt', 'w') as file:
            file.write(plate_text)
        with open(file_path, "r") as file:
            lines = file.readlines()

            lines = [line.strip() for line in lines if line.strip()]

        with open(file_path, "w") as file:
            file.write("\n".join(lines))
        print(plate_text)
        count+= 1
cap.release()
cv2.destroyAllWindows()