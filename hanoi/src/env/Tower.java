package env;

import java.util.Stack;

public class Tower {

    private Stack<Node> stack;
    private String name;

    public Tower(String name) {
        this.name = name;
        this.stack = new Stack<>();
    }

    public int size() {
        return stack.size();
    }

    public boolean isEmpty(){
        return stack.isEmpty();
    }

    public void push(Node node){
        stack.push(node);
    }

    public Node pop(){
        if (stack.isEmpty()) {
            System.out.println("stack empty");
            return null; 
        }
        else {
            return stack.pop();
        }
        
    }
}