package Box2D.Dynamics.Joints
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   
   public class b2PrismaticJointDef extends b2JointDef
   {
      
      public var localAnchor1:b2Vec2;
      
      public var localAnchor2:b2Vec2;
      
      public var localAxis1:b2Vec2;
      
      public var referenceAngle:Number;
      
      public var enableLimit:Boolean;
      
      public var lowerTranslation:Number;
      
      public var upperTranslation:Number;
      
      public var enableMotor:Boolean;
      
      public var maxMotorForce:Number;
      
      public var motorSpeed:Number;
      
      public function b2PrismaticJointDef()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.localAnchor1 = new b2Vec2();
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.localAnchor2 = new b2Vec2();
               this.localAxis1 = new b2Vec2();
               super();
               type = b2Joint.e_prismaticJoint;
               if(_loc2_)
               {
                  this.localAxis1.Set(1,0);
                  if(_loc1_)
                  {
                     break;
                  }
                  this.referenceAngle = 0;
                  if(_loc1_)
                  {
                     break;
                  }
               }
            }
            this.enableLimit = false;
            if(_loc2_ || _loc2_)
            {
               break;
            }
            §§goto(addr0089);
         }
         this.lowerTranslation = 0;
         addr0089:
         this.upperTranslation = 0;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               this.enableMotor = false;
               if(_loc1_)
               {
                  break;
               }
            }
            this.maxMotorForce = 0;
            break;
         }
         this.motorSpeed = 0;
      }
      
      public function Initialize(param1:b2Body, param2:b2Body, param3:b2Vec2, param4:b2Vec2) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(!_loc6_)
         {
            body1 = param1;
            if(!(_loc6_ && Boolean(param3)))
            {
               body2 = param2;
            }
            this.localAnchor1 = body1.GetLocalPoint(param3);
            this.localAnchor2 = body2.GetLocalPoint(param3);
         }
         this.localAxis1 = body1.GetLocalVector(param4);
         this.referenceAngle = body2.GetAngle() - body1.GetAngle();
      }
   }
}

