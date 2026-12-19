package FGKit.World
{
   import flash.geom.Point;
   
   public class Parallax
   {
      
      public var Scale:Point;
      
      public var MaxLayer:int;
      
      public function Parallax(param1:Point, param2:int)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_ || Boolean(param2))
            {
               super();
               if(!_loc4_)
               {
                  break;
               }
               this.Scale = param1;
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
            }
            this.MaxLayer = param2;
            break;
         }
      }
   }
}

