package Box2D.Collision
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2ManifoldPoint
   {
      
      public var localPoint1:b2Vec2;
      
      public var localPoint2:b2Vec2;
      
      public var separation:Number;
      
      public var normalImpulse:Number;
      
      public var tangentImpulse:Number;
      
      public var id:b2ContactID;
      
      public function b2ManifoldPoint()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || _loc1_)
            {
               this.localPoint1 = new b2Vec2();
               if(_loc2_)
               {
                  break;
               }
            }
            this.localPoint2 = new b2Vec2();
            if(!_loc2_)
            {
               this.id = new b2ContactID();
               if(_loc1_ || Boolean(_loc2_))
               {
                  break;
               }
               §§goto(addr0067);
            }
            break;
         }
         super();
         addr0067:
      }
      
      public function Reset() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.localPoint1.SetZero();
         if(!_loc2_)
         {
            this.localPoint2.SetZero();
            this.separation = 0;
            this.normalImpulse = 0;
            while(true)
            {
               if(!(_loc2_ && _loc1_))
               {
                  this.tangentImpulse = 0;
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break;
                  }
               }
               this.id.key = 0;
               break;
            }
         }
      }
      
      public function Set(param1:b2ManifoldPoint) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         this.localPoint1.SetV(param1.localPoint1);
         if(!(_loc3_ && Boolean(param1)))
         {
            this.localPoint2.SetV(param1.localPoint2);
            this.separation = param1.separation;
            this.normalImpulse = param1.normalImpulse;
         }
         this.tangentImpulse = param1.tangentImpulse;
         if(!_loc3_)
         {
            this.id.key = param1.id.key;
         }
      }
   }
}

