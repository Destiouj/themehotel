package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   
   public class b2DistanceJointDef extends b2JointDef
   {
      
      public var localAnchor1:b2Vec2;
      
      public var localAnchor2:b2Vec2;
      
      public var length:Number;
      
      public var frequencyHz:Number;
      
      public var dampingRatio:Number;
      
      public function b2DistanceJointDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_)
               {
                  this.localAnchor1 = new b2Vec2();
                  if(_loc1_ && _loc1_)
                  {
                     break;
                  }
                  this.localAnchor2 = new b2Vec2();
                  if(!(_loc2_ || Boolean(this)))
                  {
                     break loop0;
                  }
                  super();
               }
               type = b2Joint.e_distanceJoint;
               this.length = 1;
               break;
            }
            this.frequencyHz = 0;
            break;
         }
         this.dampingRatio = 0;
      }
      
      public function Initialize(param1:b2Body, param2:b2Body, param3:b2Vec2, param4:b2Vec2) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         while(true)
         {
            if(!(_loc8_ && Boolean(param1)))
            {
               body1 = param1;
               if(!_loc7_)
               {
                  break;
               }
            }
            body2 = param2;
            if(!_loc8_)
            {
               break;
            }
            §§goto(addr0052);
         }
         this.localAnchor1.SetV(body1.GetLocalPoint(param3));
         if(!_loc8_)
         {
            addr0052:
            this.localAnchor2.SetV(body2.GetLocalPoint(param4));
            §§goto(addr0062);
         }
         addr0062:
         §§push(param4.x);
         if(!(_loc8_ && Boolean(this)))
         {
            §§push(§§pop() - param3.x);
            if(_loc7_ || Boolean(param3))
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc5_:* = §§pop();
         §§push(param4.y);
         if(_loc7_)
         {
            §§push(§§pop() - param3.y);
            if(!_loc8_)
            {
               §§push(Number(§§pop()));
            }
         }
         var _loc6_:* = §§pop();
         if(!(_loc8_ && Boolean(param2)))
         {
            this.length = Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
            if(_loc7_ || Boolean(param1))
            {
               this.frequencyHz = 0;
               if(_loc7_)
               {
                  this.dampingRatio = 0;
               }
            }
         }
      }
   }
}

