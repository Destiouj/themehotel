package Box2D.Collision
{
   public class b2Proxy
   {
      
      public var lowerBounds:Array;
      
      public var upperBounds:Array;
      
      public var overlapCount:uint;
      
      public var timeStamp:uint;
      
      public var userData:* = null;
      
      public function b2Proxy()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_)
            {
               this.lowerBounds = [uint(0),uint(0)];
               if(!_loc2_)
               {
                  break;
               }
            }
            this.upperBounds = [uint(0),uint(0)];
            if(!_loc1_)
            {
               break;
            }
            §§goto(addr005f);
         }
         super();
         addr005f:
      }
      
      public function GetNext() : uint
      {
         return this.lowerBounds[0];
      }
      
      public function SetNext(param1:uint) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            this.lowerBounds[0] = param1 & 0xFFFF;
         }
      }
      
      public function IsValid() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         §§push(this.overlapCount == b2BroadPhase.b2_invalid);
         if(!(_loc2_ && Boolean(this)))
         {
            return !§§pop();
         }
      }
   }
}

