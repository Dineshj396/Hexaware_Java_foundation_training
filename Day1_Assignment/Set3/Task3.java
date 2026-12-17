import java.util.HashSet;

public class Task3{
    public static void main(String[] args){
        String[][] b={
            {"P101","10:00"},
            {"P102","10:00"},
            {"P101","10:30"},
            {"P101","10:00"},
            {"P103","11:00"},
            {"P102","10:00"}
        };

        HashSet<String> set=new HashSet<String>();
        for(int i=0;i<b.length;i++){
            String key=b[i][0]+"_"+b[i][1];
            if(!set.add(key)){
                System.out.println("Double Booked: "+b[i][0]+" "+b[i][1]);
            }
            else{ 
                System.out.println("Booked: "+b[i][0]+" "+b[i][1]);
            }
        System.out.println("HashSet O(1) vs List Scan O(n)");
    }
}
}
