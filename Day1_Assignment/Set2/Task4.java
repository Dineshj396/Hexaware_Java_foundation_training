public class Task4{
    static class ReviewQueue{
        String[] a;
        int f=0,r=-1,c=0;
        ReviewQueue(int n){a=new String[n];}
        void enqueue(String v){if(c<a.length){r=(r+1)%a.length;a[r]=v;c++;}}
        String dequeue(){if(c==0)return "Empty";String v=a[f];f=(f+1)%a.length;c--;return v;}
        boolean isEmpty(){return c==0;}
    }

    static class AdjStack{
        String[] a;
        int top=-1;
        AdjStack(int n){a=new String[n];}
        void push(String v){if(top<a.length-1)a[++top]=v;}
        String pop(){return top==-1?"Empty":a[top--];}
    }

    public static void main(String[] args){
        ReviewQueue q=new ReviewQueue(5);
        q.enqueue("TX501");
        q.enqueue("TX502");
        q.enqueue("TX503");
        while(!q.isEmpty())System.out.println("Review: "+q.dequeue());

        AdjStack s=new AdjStack(5);
        s.push("+500 Fee");
        s.push("-200 Chargeback");
        s.push("+100 Cashback");
        System.out.println("Reverse: "+s.pop());
        System.out.println("Reverse: "+s.pop());
    }
}
