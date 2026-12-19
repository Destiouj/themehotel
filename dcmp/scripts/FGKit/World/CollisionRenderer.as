package FGKit.World
{
   import FGKit.Camera.Camera;
   import FGKit.Shapes.ShapeRenderer;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CollisionRenderer
   {
      
      private static var interactionColor:int = 1275068671;
      
      private static var damageColor:int = 1291780096;
      
      private static var wallColor:int = 1275133696;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      while(true)
      {
         if(_loc2_ || Boolean(CollisionRenderer))
         {
            interactionColor = 1275068671;
            if(_loc2_)
            {
               damageColor = 1291780096;
               if(_loc1_ && _loc1_)
               {
                  break;
               }
            }
         }
         wallColor = 1275133696;
         break;
      }
      
      public function CollisionRenderer()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      public function Render(param1:World, param2:BitmapData, param3:Camera) : void
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc4_:Entity = null;
         var _loc5_:Point = null;
         var _loc6_:* = 0;
         var _loc7_:Collision = null;
         loop0:
         for each(_loc4_ in param3.GetVisibleEntities(param1))
         {
            _loc5_ = _loc4_.GetParallaxScale();
            loop2:
            while(true)
            {
               if(_loc11_)
               {
                  §§push(0);
                  if(!_loc11_)
                  {
                     break;
                  }
                  _loc6_ = §§pop();
                  if(_loc10_)
                  {
                     continue loop0;
                  }
               }
               addr0062:
               while(true)
               {
                  §§push(_loc6_);
                  break loop2;
                  _loc6_++;
               }
               §§goto(addr0062);
               addr0180:
            }
            if(§§pop() >= _loc4_.GetCollisionCount())
            {
               continue;
            }
            _loc7_ = _loc4_.GetCollisionAt(_loc6_);
            §§push(_loc7_.GetTypeMask());
            if(_loc11_ || Boolean(param2))
            {
               §§push(Collision.WALL);
               if(!_loc10_)
               {
                  §§push(§§pop() & §§pop());
                  if(!_loc10_)
                  {
                     if(§§pop())
                     {
                        if(_loc11_)
                        {
                           ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,wallColor);
                           addr00cf:
                           §§push(_loc7_.GetTypeMask());
                           if(!_loc10_)
                           {
                              §§push(Collision.PLAYER_DAMAGE);
                              if(!(_loc10_ && Boolean(this)))
                              {
                                 §§push(§§pop() & §§pop());
                                 if(_loc11_)
                                 {
                                    addr00f5:
                                    if(§§pop())
                                    {
                                       ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,damageColor);
                                       if(!(_loc10_ && Boolean(param2)))
                                       {
                                          addr0127:
                                          addr014d:
                                          §§push(_loc7_.GetTypeMask());
                                          if(!_loc10_)
                                          {
                                             addr014c:
                                             addr0133:
                                             §§push(Collision.PLAYER_INTERACTION);
                                             if(_loc11_ || Boolean(param1))
                                             {
                                                addr0146:
                                                §§push(§§pop() | Collision.PLAYER);
                                             }
                                             §§push(§§pop() & §§pop());
                                          }
                                          if(§§pop())
                                          {
                                             ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,interactionColor);
                                          }
                                       }
                                       _loc6_++;
                                       §§goto(addr0180);
                                    }
                                    §§goto(addr0127);
                                 }
                                 §§goto(addr014d);
                              }
                              §§goto(addr014c);
                           }
                           §§goto(addr00f5);
                        }
                        §§goto(addr0127);
                     }
                     §§goto(addr00cf);
                  }
                  §§goto(addr0133);
               }
               §§goto(addr0146);
            }
            §§goto(addr0133);
         }
      }
   }
}

