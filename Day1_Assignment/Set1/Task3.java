import java.util.HashSet;

public class Task3{
    static class Order{
        int id;
        String cust;
        double amt;
        String time;
        Order(int id,String cust,double amt,String time){
            this.id=id;
            this.cust=cust;
            this.amt=amt;
            this.time=time;
        }
    }

    public static void main(String[] args){
        Order[] orders={
            new Order(1001,"C101",450,"2026-10-14 10:01:10"),
            new Order(1002,"C102",1200,"2026-10-14 10:02:15"),
            new Order(1003,"C101",450,"2026-10-14 10:01:45"),
            new Order(1004,"C103",899,"2026-10-14 10:05:00"),
            new Order(1005,"C102",1200,"2026-10-14 10:02:55"),
            new Order(1006,"C101",450,"2026-10-14 10:09:10")
        };

        HashSet<String> seen=new HashSet<String>();
        for(int i=0;i<orders.length;i++){
            Order o=orders[i];
            String min=o.time.substring(0,16);
            String key=o.cust+"_"+o.amt+"_"+min;
            if(!seen.add(key))System.out.println("Dup: "+o.id);
            else System.out.println("OK: "+o.id);
        }
        System.out.println("Time: O(n), Space: O(n)");
    }
}
