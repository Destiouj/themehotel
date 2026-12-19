package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class MovieClipEx
   {
      
      private static var s_count:int = 0;
      
      private static var s_mb:int = 0;
      
      private static var m_baseScales:Vector.<Point>;
      
      private static var m_baseScalesCount:int = 0;
      
      private static var m_tempMatrix:Matrix;
      
      private static var s_tempRect:Rectangle;
      
      private static var s_tempPoint:Point;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      loop0:
      while(true)
      {
         if(!_loc2_)
         {
            s_count = 0;
            while(true)
            {
               if(_loc1_)
               {
                  s_mb = 0;
                  m_baseScales = new Vector.<Point>();
                  if(!(_loc2_ && Boolean(MovieClipEx)))
                  {
                     m_baseScalesCount = 0;
                     if(!(_loc1_ || _loc1_))
                     {
                        break;
                     }
                     m_tempMatrix = new Matrix();
                  }
                  s_tempRect = new Rectangle();
                  if(_loc1_)
                  {
                     s_tempPoint = new Point();
                  }
               }
               m_baseScales.push(new Point(1,1),new Point(-0.5,0.5),new Point(0.5,0.5),new Point(-1,1),new Point(-1.6,1.6),new Point(1.6,1.6));
               if(_loc1_)
               {
                  break;
               }
               break loop0;
            }
         }
         m_baseScalesCount = m_baseScales.length;
         break;
      }
      
      private var m_frameBitmaps:Dictionary;
      
      private var m_movieClip:MovieClip;
      
      private var m_localBounds:Rectangle;
      
      private var m_atlas:BitmapAtlas = null;
      
      public function MovieClipEx(param1:MovieClip, param2:BitmapAtlas = null)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc3_ && _loc3_))
            {
               this.m_frameBitmaps = new Dictionary();
               while(true)
               {
                  if(_loc4_)
                  {
                     super();
                     if(!(_loc4_ || Boolean(this)))
                     {
                        break;
                     }
                  }
                  Utils.DeepStop(param1);
                  if(!_loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            this.m_movieClip = param1;
            if(!_loc3_)
            {
               this.m_atlas = param2;
            }
            break;
         }
      }
      
      public function GetRawClip() : MovieClip
      {
         return this.m_movieClip;
      }
      
      public function GetLocalBounds(param1:Boolean = false) : Rectangle
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Rectangle = null;
         loop1:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  if(!param1)
                  {
                     return this.m_movieClip.getBounds(null);
                  }
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     if(this.m_localBounds != null)
                     {
                        break;
                     }
                     if(_loc5_ && param1)
                     {
                        break loop1;
                     }
                  }
               }
               _loc2_ = 1;
               break loop1;
            }
            return this.m_localBounds;
         }
         loop0:
         while(true)
         {
            if(_loc2_ > this.m_movieClip.totalFrames)
            {
               break loop2;
            }
            _loc3_ = this.GetCachedBitmaps(0,_loc2_);
            if(!_loc5_)
            {
               s_tempRect.x = -_loc3_.pivots[_loc2_ * 2 - 2];
               loop3:
               while(true)
               {
                  while(true)
                  {
                     if(_loc6_ || param1)
                     {
                        s_tempRect.y = -_loc3_.pivots[_loc2_ * 2 - 1];
                        if(this.m_atlas == null)
                        {
                           _loc4_ = (_loc3_.bitmaps[_loc2_ - 1] as BitmapData).rect;
                           if(_loc6_ || Boolean(this))
                           {
                              s_tempRect.width = _loc4_.width;
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 s_tempRect.height = _loc4_.height;
                              }
                           }
                           break;
                        }
                        if(!_loc6_)
                        {
                           break loop3;
                        }
                     }
                     s_tempRect.width = _loc3_.atlasRects[_loc2_ * 4 - 2];
                     s_tempRect.height = _loc3_.atlasRects[_loc2_ * 4 - 1];
                     break;
                  }
                  while(true)
                  {
                     §§push(this);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        if(_loc2_ != 1)
                        {
                           §§push(this.m_localBounds.union(s_tempRect));
                           break;
                        }
                     }
                     §§push(s_tempRect.clone());
                     break;
                  }
                  §§pop().m_localBounds = §§pop();
                  if(_loc6_ || param1)
                  {
                     break;
                  }
                  continue loop0;
               }
               _loc2_++;
            }
         }
         break loop2;
      }
      
      private function GetCachedBitmaps(param1:int, param2:int) : Object
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc4_:Object = null;
         var _loc5_:BitmapData = null;
         var _loc3_:Object = this.m_frameBitmaps[param1];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc6_ && Boolean(param1)))
               {
                  while(true)
                  {
                     if(_loc3_ == null)
                     {
                        if(_loc6_ && Boolean(param1))
                        {
                           break;
                        }
                        _loc3_ = {
                           "bitmaps":new Vector.<BitmapData>(),
                           "pivots":new Vector.<Number>()
                        };
                        if(!_loc6_)
                        {
                           _loc3_.bitmaps.length = this.m_movieClip.totalFrames;
                           _loc3_.pivots.length = this.m_movieClip.totalFrames * 2;
                           if(this.m_atlas != null)
                           {
                              _loc3_.atlasRects = new Vector.<Number>();
                              _loc3_.atlasRects.length = this.m_movieClip.totalFrames * 4;
                           }
                           this.m_frameBitmaps[param1] = _loc3_;
                        }
                     }
                     if(_loc3_.bitmaps[param2 - 1] == null)
                     {
                        if(!_loc6_)
                        {
                           break;
                        }
                        break loop0;
                     }
                     break loop1;
                  }
               }
               this.m_movieClip.gotoAndStop(param2);
               if(!(_loc6_ && Boolean(param1)))
               {
                  if(this.m_atlas != null)
                  {
                     break loop0;
                  }
                  _loc5_ = Utils.RenderMCToBitmapData(this.m_movieClip,s_tempPoint,m_baseScales[param1]);
                  while(true)
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        _loc3_.bitmaps[param2 - 1] = _loc5_;
                        if(_loc6_)
                        {
                           break;
                        }
                     }
                     _loc3_.pivots[param2 * 2 - 2] = s_tempPoint.x;
                     if(_loc7_)
                     {
                        break;
                     }
                     break loop1;
                  }
                  _loc3_.pivots[param2 * 2 - 1] = s_tempPoint.y;
                  break;
               }
               break loop0;
            }
            return _loc3_;
         }
         _loc4_ = Utils.RenderMCToAtlas(this.m_movieClip,s_tempPoint,m_baseScales[param1],this.m_atlas);
         _loc3_.bitmaps[param2 - 1] = _loc4_.bitmap;
         _loc3_.pivots[param2 * 2 - 2] = s_tempPoint.x;
         _loc3_.pivots[param2 * 2 - 1] = s_tempPoint.y;
         while(true)
         {
            if(!(_loc6_ && Boolean(this)))
            {
               _loc3_.atlasRects[param2 * 4 - 4] = _loc4_.rect.x;
               if(_loc6_)
               {
                  break;
               }
            }
            _loc3_.atlasRects[param2 * 4 - 3] = _loc4_.rect.y;
            if(!_loc6_)
            {
               _loc3_.atlasRects[param2 * 4 - 2] = _loc4_.rect.width;
               break;
            }
            addr01bc:
            break loop1;
         }
         _loc3_.atlasRects[param2 * 4 - 1] = _loc4_.rect.height;
         §§goto(addr01bc);
      }
      
      private function GetBaseScaleIndex(param1:Matrix) : int
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc5_:Point = null;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:* = Number.MAX_VALUE;
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            if(!(_loc10_ || Boolean(this)))
            {
               break;
            }
            if(§§pop() >= m_baseScalesCount)
            {
               §§push(_loc3_);
               break;
            }
            _loc5_ = m_baseScales[_loc4_];
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  §§push(Math.abs(_loc5_.x - param1.a));
                  if(!_loc9_)
                  {
                     var _temp_3:* = §§pop();
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           §§push(_temp_3);
                           §§push(_temp_3);
                           if(!_loc9_)
                           {
                              _loc6_ = §§pop();
                              loop5:
                              while(true)
                              {
                                 loop6:
                                 while(true)
                                 {
                                    §§push(0);
                                    if(!_loc9_)
                                    {
                                       while(true)
                                       {
                                          if(§§pop() < §§pop())
                                          {
                                             §§push(_loc6_);
                                             if(!(_loc10_ || Boolean(_loc2_)))
                                             {
                                                break loop6;
                                             }
                                             §§push(-§§pop());
                                             if(!_loc10_)
                                             {
                                                break;
                                             }
                                             _loc6_ = §§pop();
                                          }
                                          §§push(_loc5_.y - param1.d);
                                          if(_loc10_ || Boolean(_loc3_))
                                          {
                                             var _temp_6:* = §§pop();
                                             §§push(_temp_6);
                                             §§push(_temp_6);
                                             if(_loc10_ || Boolean(_loc3_))
                                             {
                                                _loc7_ = §§pop();
                                                break;
                                             }
                                             break loop5;
                                          }
                                          break loop4;
                                       }
                                    }
                                    if(§§pop() < §§pop())
                                    {
                                       if(_loc10_)
                                       {
                                          §§push(_loc7_);
                                          break;
                                       }
                                       break loop2;
                                    }
                                    addr00d4:
                                    §§push(_loc6_);
                                    §§push(_loc7_);
                                    if(!(_loc9_ && Boolean(_loc3_)))
                                    {
                                       addr00e8:
                                       var _temp_9:* = §§pop() + §§pop();
                                       §§push(_temp_9);
                                       §§push(_temp_9);
                                       if(!_loc9_)
                                       {
                                          break loop5;
                                       }
                                       break loop3;
                                    }
                                    break loop5;
                                 }
                                 §§push(-§§pop());
                                 if(_loc10_)
                                 {
                                    _loc7_ = §§pop();
                                    §§goto(addr00d4);
                                 }
                                 §§goto(addr00e8);
                              }
                           }
                           break loop5;
                        }
                     }
                     if(§§pop() < §§pop())
                     {
                        §§push(_loc8_);
                        break loop4;
                     }
                     break loop1;
                  }
                  _loc2_ = §§pop();
                  break;
               }
               §§push(_loc4_);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§push(int(§§pop()));
               }
               _loc3_ = §§pop();
               if(!(_loc9_ && Boolean(this)))
               {
                  break;
               }
               continue loop0;
            }
            _loc4_++;
         }
         return §§pop();
      }
      
      public function Render(param1:BitmapData, param2:int, param3:Matrix, param4:Boolean, param5:ColorTransform = null, param6:String = null, param7:Boolean = false) : void
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc8_:* = 0;
         var _loc9_:Object = null;
         loop0:
         while(true)
         {
            if(!(_loc10_ && Boolean(this)))
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     §§push(param4);
                     if(_loc11_)
                     {
                        var _temp_12:* = §§pop();
                        §§push(_temp_12);
                        §§push(_temp_12);
                        if(!_loc11_)
                        {
                           break;
                        }
                        if(!§§pop())
                        {
                           break loop1;
                        }
                     }
                     §§pop();
                     while(true)
                     {
                        if(_loc11_ || Boolean(param3))
                        {
                           addr0071:
                           §§push(this.m_atlas == null);
                           if(_loc11_)
                           {
                              var _temp_14:* = §§pop();
                              §§push(_temp_14);
                              §§push(_temp_14);
                              break loop2;
                           }
                           §§pop();
                           while(true)
                           {
                              if(_loc11_ || Boolean(param2))
                              {
                                 §§push(param5 == null);
                                 break loop1;
                              }
                              §§goto(addr024c);
                           }
                           §§goto(addr0262);
                        }
                        §§goto(addr00eb);
                     }
                  }
                  if(§§pop())
                  {
                     break;
                  }
                  if(_loc10_ && Boolean(param3))
                  {
                     break;
                  }
                  §§goto(addr0071);
               }
               if(§§pop())
               {
                  Utils.CloneMatrixInplace(param3,m_tempMatrix);
                  while(true)
                  {
                     if(param7)
                     {
                        if(!_loc11_)
                        {
                           addr0262:
                           param1.draw(this.m_movieClip,param3,param5,param6,null,true);
                           break loop0;
                        }
                        while(true)
                        {
                           §§push(this.GetBaseScaleIndex(param3));
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              §§push(int(§§pop()));
                              if(!_loc11_)
                              {
                                 break;
                              }
                           }
                           addr00cd:
                           §§push(int(§§pop()));
                           if(_loc11_)
                           {
                              break;
                           }
                        }
                        var _temp_4:* = §§pop();
                        §§push(_temp_4);
                        §§push(_temp_4);
                        if(!(_loc11_ || Boolean(this)))
                        {
                           break;
                        }
                        _loc8_ = §§pop();
                     }
                     else
                     {
                        §§push(0);
                        if(_loc11_ || Boolean(param3))
                        {
                           §§goto(addr00cd);
                        }
                     }
                     §§push(0);
                     break;
                  }
                  if(§§pop() != §§pop())
                  {
                     addr00eb:
                     Utils.PreScaleMatrix(1 / m_baseScales[_loc8_].x,1 / m_baseScales[_loc8_].y,m_tempMatrix);
                  }
                  addr010e:
                  _loc9_ = this.GetCachedBitmaps(_loc8_,param2);
                  while(true)
                  {
                     if(!(_loc10_ && Boolean(param2)))
                     {
                        Utils.PreTranslateMatrix(-_loc9_.pivots[param2 * 2 - 2],-_loc9_.pivots[param2 * 2 - 1],m_tempMatrix);
                        if(_loc11_)
                        {
                           if(this.m_atlas == null)
                           {
                              Helper.RenderBitmap(param1,_loc9_.bitmaps[param2 - 1],m_tempMatrix,param5,param6);
                              break;
                           }
                           if(_loc10_ && Boolean(param3))
                           {
                              break;
                           }
                           s_tempRect.x = _loc9_.atlasRects[param2 * 4 - 4];
                           if(!_loc10_)
                           {
                              s_tempRect.y = _loc9_.atlasRects[param2 * 4 - 3];
                           }
                        }
                        s_tempRect.width = _loc9_.atlasRects[param2 * 4 - 2];
                        if(!(_loc11_ || Boolean(param3)))
                        {
                           break;
                        }
                     }
                     s_tempRect.height = _loc9_.atlasRects[param2 * 4 - 1];
                     if(_loc11_ || Boolean(param1))
                     {
                        param1.copyPixels(_loc9_.bitmaps[param2 - 1],s_tempRect,new Point(m_tempMatrix.tx,m_tempMatrix.ty),null,null,param1.transparent);
                     }
                     break;
                  }
                  break;
               }
               if(this.m_movieClip.currentFrame != param2)
               {
                  if(_loc11_ || Boolean(param1))
                  {
                     addr024c:
                     this.m_movieClip.gotoAndStop(param2);
                  }
               }
               §§goto(addr0262);
            }
            §§goto(addr010e);
         }
      }
   }
}

