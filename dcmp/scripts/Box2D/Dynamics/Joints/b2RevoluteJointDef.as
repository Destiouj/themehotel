package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   
   public class b2RevoluteJointDef extends b2JointDef
   {
      
      public var localAnchor1:b2Vec2;
      
      public var localAnchor2:b2Vec2;
      
      public var referenceAngle:Number;
      
      public var enableLimit:Boolean;
      
      public var lowerAngle:Number;
      
      public var upperAngle:Number;
      
      public var enableMotor:Boolean;
      
      public var motorSpeed:Number;
      
      public var maxMotorTorque:Number;
      
      public function b2RevoluteJointDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.localAnchor1 = new b2Vec2();
         this.localAnchor2 = new b2Vec2();
         super();
         if(!_loc1_)
         {
            type = b2Joint.e_revoluteJoint;
            this.localAnchor1.Set(0,0);
            this.localAnchor2.Set(0,0);
            this.referenceAngle = 0;
            this.lowerAngle = 0;
         }
         this.upperAngle = 0;
         if(_loc2_ || Boolean(this))
         {
            this.maxMotorTorque = 0;
            this.motorSpeed = 0;
            if(_loc2_)
            {
               this.enableLimit = false;
               if(_loc2_)
               {
                  this.enableMotor = false;
               }
            }
         }
      }
      
      public function Initialize(param1:b2Body, param2:b2Body, param3:b2Vec2) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               body1 = param1;
               if(_loc4_)
               {
                  body2 = param2;
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            this.localAnchor1 = body1.GetLocalPoint(param3);
            if(!_loc5_)
            {
               this.localAnchor2 = body2.GetLocalPoint(param3);
               if(_loc5_)
               {
                  break;
               }
            }
            this.referenceAngle = body2.GetAngle() - body1.GetAngle();
            break;
         }
      }
   }
}

