package com.secrets_of_meditation.app

import android.graphics.*
import android.graphics.drawable.Drawable
import kotlin.math.*

// Each icon uses a 32-unit square independent of the handset's font.
class Symbol(private val index:Int, color:Int, size:Int):Drawable(){
    init{setBounds(0,0,size,size)}
    private val pen=Paint(Paint.ANTI_ALIAS_FLAG).apply{
        this.color=color;style=Paint.Style.STROKE;strokeWidth=2f
        strokeCap=Paint.Cap.ROUND;strokeJoin=Paint.Join.ROUND
    }
    override fun draw(c:Canvas){
        val saved=c.save()
        c.translate(bounds.left.toFloat(),bounds.top.toFloat())
        c.scale(bounds.width()/32f,bounds.height()/32f)
        pen.style=Paint.Style.STROKE
        when(index){
            in 0..3->{
                c.drawCircle(16f,16f,14f,pen)
                pen.style=Paint.Style.FILL
                c.drawArc(2f,2f,30f,30f,-90f,90f*(index+1),true,pen)
            }
            4->c.drawPath(Path().apply{
                moveTo(4f,28f);lineTo(6f,21f);lineTo(23f,4f);lineTo(28f,9f)
                lineTo(11f,26f);close();moveTo(20f,7f);lineTo(25f,12f)
            },pen)
            5->{
                c.drawCircle(16f,16f,12f,pen)
                pen.style=Paint.Style.FILL;c.drawArc(4f,4f,28f,28f,90f,180f,true,pen)
            }
            6->{
                pen.style=Paint.Style.FILL
                c.drawPath(Path().apply{
                    moveTo(15f,3f);cubicTo(-1f,5f,0f,28f,16f,29f)
                    quadTo(26f,29f,29f,19f);cubicTo(19f,23f,11f,14f,15f,3f)
                },pen)
            }
            7->{
                c.drawCircle(16f,16f,7f,pen)
                for(i in 0..7){
                    val x=cos(PI*i/4).toFloat();val y=sin(PI*i/4).toFloat()
                    c.drawLine(16+11*x,16+11*y,16+14*x,16+14*y,pen)
                }
            }
        }
        c.restoreToCount(saved)
    }
    override fun setAlpha(alpha:Int){pen.alpha=alpha}
    override fun setColorFilter(filter:ColorFilter?){pen.colorFilter=filter}
    @Suppress("OVERRIDE_DEPRECATION")
    override fun getOpacity()=PixelFormat.TRANSLUCENT
}
