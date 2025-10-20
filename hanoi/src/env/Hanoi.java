package env;

import cartago.*;

public class Hanoi extends Artifact{
    private Tower A, B, C;
    private Node d1, d2, d3, d4;

    public void init(int disks){

        defineObsProperty("finished", false);

        A = new Tower("A");
        B = new Tower("B");
        C = new Tower("C");

        d1 = new Node(1);
        d2 = new Node(2);
        d3 = new Node(3);
        d4 = new Node(4);

        if (disks == 3){

            A.push(d3);
            A.push(d2);
            A.push(d1);

        } else if (disks == 4) {

            A.push(d4);
            A.push(d3);
            A.push(d2);
            A.push(d1);

        } else {
            A.push(d1);
        }
    }

    @OPERATION
    public void isFinished(){
        int total = A.size() + B.size() + C.size();

        if (C.size() == total) {
            updateObsProperty("finished", true);
        } else {
            updateObsProperty("finished", false);
        }
    }

    @OPERATION
    public void move(String from, String to){
        try{
        Tower source = getTower(from);
        Tower destination = getTower(to);

        Node node = source.pop();
        destination.push(node);

        System.out.println("[Artifact] Moved disk size " + node.getValue() + " from " + from + " to " + to);
        } catch (Exception e){
        System.out.println("[Artifact] Error moving " + e);
        }
    }

    public Tower getTower(String name){
        name = name.toUpperCase();

        if (name.equals("A")){
            return A;
        } else if (name.equals("B")){
            return B;
        } else if (name.equals("C")){
            return C;
        } else {
            System.out.println("[Artifact] Error tower name " + name);
            return null;
        }
    }
}