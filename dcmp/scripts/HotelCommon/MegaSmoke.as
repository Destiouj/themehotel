package HotelCommon
{
   import Hotel.Objects.Smoke80_New;
   import flash.display.MovieClip;
   
   public class MegaSmoke extends Smoke80_New
   {
      
      private var m_smoke:MovieClip;
      
      public function MegaSmoke()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               super();
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            this.m_smoke = getChildAt(0) as MovieClip;
            break;
         }
      }
      
      override public function get totalFrames() : int
      {
         return this.m_smoke.totalFrames;
      }
      
      override public function gotoAndStop(param1:Object, param2:String = null) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.m_smoke.gotoAndStop(param1,param2);
         }
      }
   }
}

