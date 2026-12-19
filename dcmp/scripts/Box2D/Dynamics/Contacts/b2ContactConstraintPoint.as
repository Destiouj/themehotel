package Box2D.Dynamics.Contacts
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2ContactConstraintPoint
   {
      
      public var localAnchor1:b2Vec2;
      
      public var localAnchor2:b2Vec2;
      
      public var r1:b2Vec2;
      
      public var r2:b2Vec2;
      
      public var normalImpulse:Number;
      
      public var tangentImpulse:Number;
      
      public var positionImpulse:Number;
      
      public var normalMass:Number;
      
      public var tangentMass:Number;
      
      public var equalizedMass:Number;
      
      public var separation:Number;
      
      public var velocityBias:Number;
      
      public function b2ContactConstraintPoint()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_ || _loc1_)
               {
                  this.localAnchor1 = new b2Vec2();
                  if(_loc2_)
                  {
                     break;
                  }
                  this.localAnchor2 = new b2Vec2();
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break loop0;
                  }
               }
               this.r1 = new b2Vec2();
               if(_loc1_ || _loc1_)
               {
                  break loop0;
               }
               §§goto(addr007c);
            }
            super();
            §§goto(addr007c);
         }
         this.r2 = new b2Vec2();
         if(!_loc2_)
         {
            break loop1;
         }
         addr007c:
      }
   }
}

