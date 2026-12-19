package Box2D.Collision
{
   import Box2D.Common.b2Settings;
   
   public class b2Pair
   {
      
      public static var b2_tableMask:int;
      
      public static var e_pairBuffered:uint = 1;
      
      public static var e_pairRemoved:uint = 2;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      public static var b2_nullPair:uint = b2Settings.USHRT_MAX;
      
      public static var b2_nullProxy:uint = b2Settings.USHRT_MAX;
      
      public static var b2_tableCapacity:int = b2Settings.b2_maxPairs;
      
      while(true)
      {
         if(!_loc1_)
         {
            b2_tableMask = b2_tableCapacity - 1;
            if(_loc1_ && Boolean(b2Pair))
            {
               break;
            }
            e_pairBuffered = 1;
         }
         e_pairRemoved = 2;
         break;
      }
      
      public static var e_pairFinal:uint = 4;
      
      public var userData:* = null;
      
      public var proxyId1:uint;
      
      public var proxyId2:uint;
      
      public var next:uint;
      
      public var status:uint;
      
      public function b2Pair()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function SetBuffered() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.status |= e_pairBuffered;
         }
      }
      
      public function ClearBuffered() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            this.status &= ~e_pairBuffered;
         }
      }
      
      public function IsBuffered() : Boolean
      {
         return (this.status & e_pairBuffered) == e_pairBuffered;
      }
      
      public function SetRemoved() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            this.status |= e_pairRemoved;
         }
      }
      
      public function ClearRemoved() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.status &= ~e_pairRemoved;
         }
      }
      
      public function IsRemoved() : Boolean
      {
         return (this.status & e_pairRemoved) == e_pairRemoved;
      }
      
      public function SetFinal() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            this.status |= e_pairFinal;
         }
      }
      
      public function IsFinal() : Boolean
      {
         return (this.status & e_pairFinal) == e_pairFinal;
      }
   }
}

