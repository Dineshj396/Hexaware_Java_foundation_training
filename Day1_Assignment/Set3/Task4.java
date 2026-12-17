public class Task4{
    static class TokenQueue{
        String[] a;
        int f=0,r=-1,c=0;
        TokenQueue(int n){a=new String[n];}
        void enqueue(String v){if(c<a.length){r=(r+1)%a.length;a[r]=v;c++;}}
        String dequeue(){if(c==0)return "Empty";String v=a[f];f=(f+1)%a.length;c--;return v;}
        boolean isEmpty(){return c==0;}
    }

    static class HistoryStack{
        String[] a;
        int top=-1;
        HistoryStack(int n){a=new String[n];}
        void push(String v){if(top<a.length-1)a[++top]=v;}
        String pop(){return top==-1?"Empty":a[top--];}
        boolean isEmpty(){return top==-1;}
    }

    public static void main(String[] args){
        TokenQueue q=new TokenQueue(5);
        q.enqueue("T01-Arun");
        q.enqueue("T02-Priya");
        q.enqueue("T03-Karthik");
        while(!q.isEmpty())System.out.println("Token: "+q.dequeue());

        HistoryStack s=new HistoryStack(5);
        s.push("P101-Kavya");
        s.push("P105-Vikram");
        s.push("P109-Sneha");
        while(!s.isEmpty())System.out.println("Recent: "+s.pop());
    }
}
