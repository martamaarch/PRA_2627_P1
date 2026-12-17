all: bin/testListArray bin/testNode bin/testListLinked

bin/testListArray: testListArray.cpp ListArray.h List.h
	mkdir -p bin
	g++ -o bin/testListArray testListArray.cpp

bin/testNode: testNode.cpp Node.h
	mkdir -p bin
	g++ -o bin/testNode testNode.cpp

bin/testListLinked: testListLinked.cpp ListLinked.h List.h Node.h
	mkdir -p bin
	g++ -o bin/testListLinked testListLinked.cpp

all: bin/testDrawing

bin/testDrawing: testDrawing.cpp Drawing.o Circle.o Square.o Rectangle.o Shape.o Point2D.o
	mkdir -p bin
	g++ -o bin/testDrawing testDrawing.cpp Drawing.o Circle.o Square.o Rectangle.o Shape.o Point2D.o

Drawing.o: Drawing.cpp Drawing.h List.h ListLinked.h Node.h Shape.h Circle.h Square.h
	g++ -c Drawing.cpp

Circle.o: Circle.cpp Circle.h Shape.h Point2D.h
	g++ -c Circle.cpp

Square.o: Square.cpp Square.h Rectangle.h Shape.h Point2D.h
	g++ -c Square.cpp

Rectangle.o: Rectangle.cpp Rectangle.h Shape.h Point2D.h
	g++ -c Rectangle.cpp

Shape.o: Shape.cpp Shape.h Point2D.h
	g++ -c Shape.cpp

Point2D.o: Point2D.cpp Point2D.h
	g++ -c Point2D.cpp

clean:
	rm -rf *.o *.gch *.pch bin
