package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import Hotel.Objects.Anim_Money;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class PaymentGraphic extends Graphic
   {
      
      private var m_movieClip:MovieClipEx;
      
      private var m_frame:int = 1;
      
      private var m_amountSet:Boolean = false;
      
      public function PaymentGraphic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_movieClip = new MovieClipEx(new Anim_Money());
            if(_loc1_ || _loc1_)
            {
               super();
            }
         }
      }
      
      public function SetAmount(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_amountSet = true;
            if(_loc3_)
            {
               ((this.m_movieClip.GetRawClip() as Anim_Money).money_inst.money_text as TextField).text = "$" + param1;
            }
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_movieClip.GetLocalBounds();
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(!_loc5_)
         {
            var _loc2_:PaymentGraphic = this;
            §§push(_loc2_.m_frame);
            if(!_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(_loc4_ || Boolean(this))
            {
               _loc2_.m_frame = _loc3_;
            }
            if(_loc4_)
            {
               if(this.m_frame > this.m_movieClip.GetRawClip().totalFrames)
               {
                  while(true)
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        this.m_frame = this.m_movieClip.GetRawClip().totalFrames;
                        if(!_loc4_)
                        {
                           break;
                        }
                     }
                     GetEntity().RemoveFromWorld();
                     break;
                  }
               }
            }
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               if(!this.m_amountSet)
               {
                  break;
               }
               if(!(_loc5_ || Boolean(param3)))
               {
                  break;
               }
            }
            this.m_movieClip.Render(param1,this.m_frame,Utils.Concat(param2,param3),false);
            break;
         }
      }
   }
}

