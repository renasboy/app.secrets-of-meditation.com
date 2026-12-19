import com.secrets_of_meditation.app.Clock
fun main(){
    val c=Clock(3600000,123)
    check(c.elapsed(123)==0L)
    c.pause(1123)
    check(c.elapsed(1123999)==1000L)
    c.resume(1200000)
    check(c.elapsed(1200600)==1600L)
    check(c.elapsed(4798999)==3599999L)
    check(c.elapsed(4799000)==3600000L)
    check(c.elapsed(9999999)==3600000L)
    println("Clock passed")
}
