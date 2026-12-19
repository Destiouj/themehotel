package Box2D.Collision
{
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   
   public class b2Manifold
   {
      
      public var points:Array;
      
      public var normal:b2Vec2;
      
      public var pointCount:int = 0;
      
      public function b2Manifold()
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.points = new Array(b2Settings.b2_maxManifoldPoints);
            break;
         }
         var _loc1_:int = 0;
         while(true)
         {
            if(_loc1_ >= b2Settings.b2_maxManifoldPoints)
            {
               if(!(_loc3_ && Boolean(_loc3_)))
               {
                  this.normal = new b2Vec2();
               }
               break;
            }
            this.points[_loc1_] = new b2ManifoldPoint();
            if(!_loc3_)
            {
               _loc1_++;
               if(!(_loc2_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
         }
      }
      
      public function Reset() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:int = 0;
         while(true)
         {
            if(_loc1_ >= b2Settings.b2_maxManifoldPoints)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
                  break;
               }
               this.normal.SetZero();
               if(_loc3_ || Boolean(this))
               {
                  break;
               }
            }
            else
            {
               (this.points[_loc1_] as b2ManifoldPoint).Reset();
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
               _loc1_++;
               if(_loc3_)
               {
                  continue;
               }
            }
            §§goto(addr0086);
         }
         this.pointCount = 0;
         addr0086:
      }
      
      public function Set(param1:b2Manifold) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || _loc3_)
         {
            this.pointCount = param1.pointCount;
         }
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ >= b2Settings.b2_maxManifoldPoints)
            {
               if(_loc4_ || Boolean(this))
               {
                  this.normal.SetV(param1.normal);
               }
               break;
            }
            (this.points[_loc2_] as b2ManifoldPoint).Set(param1.points[_loc2_]);
            if(!_loc3_)
            {
               _loc2_++;
               if(_loc3_)
               {
                  break;
               }
            }
         }
      }
   }
}

