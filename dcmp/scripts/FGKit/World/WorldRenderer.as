package FGKit.World
{
   import FGKit.Camera.Camera;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class WorldRenderer
   {
      
      private static var s_scale:Point;
      
      private static var s_position:Point;
      
      private static var s_tempMatrix:Matrix;
      
      private static var nanParallaxScale:Point;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         s_scale = new Point();
         if(!_loc1_)
         {
            s_position = new Point();
            if(!_loc1_)
            {
               s_tempMatrix = new Matrix();
               if(_loc2_)
               {
                  nanParallaxScale = new Point(Number.NaN,Number.NaN);
               }
            }
         }
      }
      
      private var m_editorMode:Boolean = false;
      
      private var m_renderHiddenEntities:Boolean = false;
      
      public function WorldRenderer(param1:Boolean)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            super();
            if(_loc2_)
            {
               this.m_editorMode = param1;
            }
         }
      }
      
      private function SortByLayer(param1:Entity, param2:Entity) : int
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(param1.GetLayer());
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(§§pop() - param2.GetLayer());
         }
         var _loc3_:int = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  §§push(_loc3_);
                  if(!(_loc6_ || Boolean(param1)))
                  {
                     break loop0;
                  }
                  §§push(0);
                  if(_loc5_)
                  {
                     break;
                  }
                  if(§§pop() != §§pop())
                  {
                     if(_loc6_)
                     {
                        §§push(_loc3_);
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           return §§pop();
                        }
                        break loop0;
                     }
                  }
               }
               §§push(param1.GetY());
               if(_loc6_)
               {
                  §§push(§§pop() - param2.GetY());
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§push(§§pop() * 100);
                  }
               }
               §§push(int(§§pop()));
               break loop0;
            }
            var _loc4_:* = §§pop();
            if(_loc6_ || Boolean(this))
            {
               if(§§pop() != 0)
               {
                  if(_loc6_)
                  {
                     §§goto(addr00c3);
                  }
               }
               §§push(param1.GetX());
               if(!_loc5_)
               {
                  return §§pop() - param2.GetX();
               }
            }
            addr00c3:
            return _loc4_;
         }
         var _temp_3:* = §§pop();
         §§push(_temp_3);
         §§push(_temp_3);
         break loop1;
      }
      
      public function IsRenderHiddenEntities() : Boolean
      {
         return this.m_renderHiddenEntities;
      }
      
      public function SetRenderHiddenEntities(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_renderHiddenEntities = param1;
         }
      }
      
      public function Render(param1:World, param2:BitmapData, param3:Camera) : void
      {
         §§push(false);
         var _loc12_:Boolean = true;
         var _loc13_:* = §§pop();
         var _loc7_:Entity = null;
         var _loc8_:Graphic = null;
         var _loc9_:Point = null;
         var _loc4_:Array = param3.GetVisibleEntities(param1);
         _loc4_.sort(this.SortByLayer);
         var _loc5_:Point = nanParallaxScale;
         var _loc6_:Matrix = null;
         for each(_loc7_ in _loc4_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(_loc12_ || Boolean(this))
                     {
                        §§push(this.m_renderHiddenEntities);
                        if(!_loc13_)
                        {
                           §§push(!§§pop());
                           if(!_loc13_)
                           {
                              var _temp_3:* = §§pop();
                              §§push(_temp_3);
                              if(!_temp_3)
                              {
                                 break;
                              }
                              if(!_loc12_)
                              {
                                 break loop2;
                              }
                           }
                        }
                        §§pop();
                        if(!(_loc12_ || Boolean(param1)))
                        {
                           break loop1;
                        }
                     }
                     §§push(_loc7_.IsVisible());
                     if(!_loc13_)
                     {
                        break loop2;
                     }
                     break;
                  }
                  if(§§pop())
                  {
                     break loop1;
                  }
                  _loc8_ = _loc7_.GetGraphic();
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           loop7:
                           while(true)
                           {
                              if(_loc12_ || Boolean(this))
                              {
                                 loop8:
                                 while(true)
                                 {
                                    §§push(this.m_editorMode);
                                    if(_loc12_)
                                    {
                                       loop9:
                                       while(true)
                                       {
                                          while(true)
                                          {
                                             §§push(Boolean(§§pop()));
                                             if(!_loc13_)
                                             {
                                                var _temp_7:* = §§pop();
                                                §§push(_temp_7);
                                                if(!_temp_7)
                                                {
                                                   break;
                                                }
                                                if(_loc13_)
                                                {
                                                   break loop9;
                                                }
                                             }
                                             §§pop();
                                             if(!(_loc13_ && Boolean(param2)))
                                             {
                                                §§push(_loc7_.GetTemplate());
                                                if(!(_loc13_ && Boolean(this)))
                                                {
                                                   §§push(§§pop().GetEditorGraphic());
                                                   if(!(_loc13_ && Boolean(param3)))
                                                   {
                                                      §§push(§§pop() == null);
                                                      if(_loc12_)
                                                      {
                                                         break loop9;
                                                      }
                                                      break;
                                                   }
                                                   break loop6;
                                                }
                                                break loop7;
                                             }
                                             break loop8;
                                          }
                                       }
                                       §§push(!§§pop());
                                       break loop10;
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc13_)
                                       {
                                          break;
                                       }
                                       break loop4;
                                    }
                                    break loop5;
                                 }
                              }
                              §§push(_loc7_.GetTemplate());
                              break;
                           }
                           §§push(§§pop().GetEditorGraphic());
                           break;
                        }
                        _loc8_ = §§pop();
                        break;
                     }
                     if(_loc8_ != null)
                     {
                        break;
                     }
                     break loop1;
                  }
                  _loc9_ = _loc7_.GetParallaxScale();
                  if(!_loc9_.equals(_loc5_))
                  {
                     if(_loc13_)
                     {
                        break loop1;
                     }
                     _loc5_ = _loc9_;
                     _loc6_ = param3.GetViewMatrix(_loc9_);
                  }
                  _loc8_.Render(param2,_loc7_.GetTransform(),_loc6_);
                  break loop1;
               }
               §§push(!§§pop());
               break loop3;
            }
         }
      }
   }
}

