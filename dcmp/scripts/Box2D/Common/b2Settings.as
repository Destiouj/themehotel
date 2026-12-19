package Box2D.Common
{
   import Box2D.Common.Math.b2Vec2;
   
   public class b2Settings
   {
      
      public static const b2_maxProxies:int = 512;
      
      public static const b2_maxLinearCorrection:Number = 0.2;
      
      public static const b2_maxAngularCorrection:Number = 0.13962634015954636;
      
      public static const b2_maxLinearVelocity:Number = 500;
      
      public static const b2_maxLinearVelocitySquared:Number = 250000;
      
      public static const b2_maxAngularVelocity:Number = 250;
      
      public static const b2_maxAngularVelocitySquared:Number = 62500;
      
      public static const b2_contactBaumgarte:Number = 0.2;
      
      public static const b2_timeToSleep:Number = 0.5;
      
      public static const b2_linearSleepTolerance:Number = 0.01;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      
      public static const USHRT_MAX:int = 65535;
      
      public static const b2_pi:Number = Math.PI;
      
      public static const b2_maxManifoldPoints:int = 2;
      
      public static const b2_maxPolygonVertices:int = 16;
      
      if(!(_loc2_ && Boolean(_loc2_)))
      {
         b2_maxProxies = 512;
      }
      
      public static const b2_maxPairs:int = 8 * b2_maxProxies;
      
      public static const b2_linearSlop:Number = 0.005;
      
      §§push(§§findproperty(b2_angularSlop));
      §§push(2 / 180);
      if(!_loc2_)
      {
         §§push(§§pop() * b2_pi);
      }
      
      public static const b2_angularSlop:Number = §§pop();
      
      public static const b2_toiSlop:Number = 8 * b2_linearSlop;
      
      public static const b2_maxTOIContactsPerIsland:int = 32;
      
      public static const b2_velocityThreshold:Number = 1;
      
      if(!_loc2_)
      {
         b2_maxLinearCorrection = 0.2;
         §§push(§§findproperty(b2_maxAngularCorrection));
         §§push(8 / 180);
         if(!_loc2_)
         {
            §§push(§§pop() * b2_pi);
         }
         §§pop().b2_maxAngularCorrection = §§pop();
         if(_loc1_)
         {
            b2_maxLinearVelocity = 500;
            §§push(§§findproperty(b2_maxLinearVelocitySquared));
            §§push(b2_maxLinearVelocity);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop() * b2_maxLinearVelocity);
            }
            §§pop().b2_maxLinearVelocitySquared = §§pop();
            if(!_loc2_)
            {
               b2_maxAngularVelocity = 250;
               §§push(§§findproperty(b2_maxAngularVelocitySquared));
               §§push(b2_maxAngularVelocity);
               if(_loc1_ || Boolean(b2Settings))
               {
                  §§push(§§pop() * b2_maxAngularVelocity);
               }
               §§pop().b2_maxAngularVelocitySquared = §§pop();
            }
         }
         b2_contactBaumgarte = 0.2;
         b2_timeToSleep = 0.5;
         b2_linearSleepTolerance = 0.01;
      }
      
      public static const b2_angularSleepTolerance:Number = 2 / 180;
      
      public function b2Settings()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      public static function b2Assert(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:b2Vec2 = null;
         if(_loc6_)
         {
            if(!param1)
            {
               if(_loc6_ || Boolean(b2Settings))
               {
                  var _loc3_:b2Vec2 = _loc2_;
                  §§push(_loc3_.x);
                  if(!_loc5_)
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc4_:* = §§pop();
                  if(_loc6_ || Boolean(b2Settings))
                  {
                     _loc3_.x = _loc4_;
                  }
               }
            }
         }
      }
   }
}

