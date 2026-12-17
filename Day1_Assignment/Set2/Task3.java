import java.util.HashMap;

public class Task3{
    static class Post{
        String id,acc,merch;
        double amt;
        int sec;
        Post(String id,String acc,double amt,String merch,int sec){
            this.id=id;
            this.acc=acc;
            this.amt=amt;
            this.merch=merch;
            this.sec=sec;
        }
    }

    public static void main(String[] args){
        Post[] p={
            new Post("TX101","A1",2500,"Amazon",36000),
            new Post("TX102","A2",400,"Uber",36010),
            new Post("TX103","A1",2500,"Amazon",36045),
            new Post("TX104","A1",2500,"Amazon",36200),
            new Post("TX105","A2",400,"Uber",36055)
        };

        HashMap<String,Integer> map=new HashMap<String,Integer>();
        for(int i=0;i<p.length;i++){
            String k=p[i].acc+"_"+p[i].amt+"_"+p[i].merch;
            if(map.containsKey(k)&&Math.abs(p[i].sec-map.get(k))<=60){
                System.out.println("Dup: "+p[i].id);
            }else{
                System.out.println("OK: "+p[i].id);
            }
            map.put(k,p[i].sec);
        }
        System.out.println("DS: HashMap gives O(1) lookup");
    }
}
