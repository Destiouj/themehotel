package Box2D.Common
{
   import Box2D.Common.Math.b2Math;
   
   public class b2Color
   {
      
      private var _r:uint = 0;
      
      private var _g:uint = 0;
      
      private var _b:uint = 0;
      
      public function b2Color(param1:Number, param2:Number, param3:Number)
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(_loc5_ || Boolean(param2))
            {
               super();
               if(_loc4_ && Boolean(param1))
               {
                  break;
               }
            }
            this._r = uint(255 * b2Math.b2Clamp(param1,0,1));
            if(!_loc4_)
            {
               this._g = uint(255 * b2Math.b2Clamp(param2,0,1));
               if(!_loc5_)
               {
                  break;
               }
            }
            this._b = uint(255 * b2Math.b2Clamp(param3,0,1));
            break;
         }
      }
      
      public function Set(param1:Number, param2:Number, param3:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_ || Boolean(this))
            {
               this._r = uint(255 * b2Math.b2Clamp(param1,0,1));
               if(!_loc4_)
               {
                  break;
               }
            }
            this._g = uint(255 * b2Math.b2Clamp(param2,0,1));
            if(!_loc5_)
            {
               break;
            }
            §§goto(addr0091);
         }
         this._b = uint(255 * b2Math.b2Clamp(param3,0,1));
         addr0091:
      }
      
      public function set r(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this._r = uint(255 * b2Math.b2Clamp(param1,0,1));
         }
      }
      
      public function set g(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this._g = uint(255 * b2Math.b2Clamp(param1,0,1));
         }
      }
      
      public function set b(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this._b = uint(255 * b2Math.b2Clamp(param1,0,1));
         }
      }
      
      public function get color() : uint
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         §§push(this._r | this._g << 8);
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            return §§pop() | this._b << 16;
         }
      }
   }
}

