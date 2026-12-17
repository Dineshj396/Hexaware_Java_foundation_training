import java.util.LinkedList;
import java.util.Queue;
import java.util.Stack;

public class Task4{
    static class MyStack{
        String[] a;
        int top=-1;
        MyStack(int n){a=new String[n];}
        void push(String v){if(top<a.length-1)a[++top]=v;}
        String pop(){return top==-1?"Empty":a[top--];}
    }

    static class MyQueue{
        String[] a;
        int f=0,r=-1,c=0;
        MyQueue(int n){a=new String[n];}
        void enqueue(String v){if(c<a.length){r=(r+1)%a.length;a[r]=v;c++;}}
        String dequeue(){if(c==0)return "Empty";String v=a[f];f=(f+1)%a.length;c--;return v;}
        boolean isEmpty(){return c==0;}
    }

    public static void main(String[] args){
        MyStack st=new MyStack(5);
        st.push("Edit1");
        st.push("Edit2");
        System.out.println("MyStack Undo: "+st.pop());

        MyQueue q=new MyQueue(5);
        q.enqueue("Ord1");
        q.enqueue("Ord2");
        while(!q.isEmpty())System.out.println("MyQueue: "+q.dequeue());

        Stack<String> bs=new Stack<String>();
        bs.push("Edit1");
        bs.push("Edit2");
        System.out.println("BuiltIn Undo: "+bs.pop());

        Queue<String> bq=new LinkedList<String>();
        bq.add("Ord1");
        bq.add("Ord2");
        while(!bq.isEmpty())System.out.println("BuiltIn Q: "+bq.poll());

        System.out.println("Custom=fixed size, BuiltIn=dynamic size");
    }
}
