package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   
   public class Helper
   {
      
      private static var m_matrix:Matrix;
      
      private static var s_tempPoint:Point;
      
      private static var s_tempRect:Rectangle;
      
      public static const SPM_DISTORTED:int = 1;
      
      public static const SPM_ALWAYS:int = 2;
      
      public static const SPM_AUTO:int = 3;
      
      public static var SubpixelPrecisionMode:int = 1;
      
      public static const SRM_NEVER:int = 1;
      
      public static const SRM_ALWAYS:int = 2;
      
      public static const SRM_DISTORTED:int = 3;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      public static var ColorTrans:ColorTransform = null;
      
      while(true)
      {
         if(!(_loc1_ && _loc2_))
         {
            m_matrix = new Matrix();
            if(!_loc1_)
            {
               s_tempPoint = new Point();
               s_tempRect = new Rectangle();
            }
            SPM_DISTORTED = 1;
            if(_loc1_)
            {
               break;
            }
            SPM_ALWAYS = 2;
         }
         SPM_AUTO = 3;
         if(_loc2_ || _loc1_)
         {
            SubpixelPrecisionMode = SPM_DISTORTED;
            SRM_NEVER = 1;
            SRM_ALWAYS = 2;
            SRM_DISTORTED = 3;
         }
         break;
      }
      
      public static var SmoothRenderMode:int = SRM_DISTORTED;
      
      public function Helper()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public static function RenderBitmap(param1:BitmapData, param2:BitmapData, param3:Matrix, param4:ColorTransform = null, param5:String = null) : void
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:* = false;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop6:
               while(true)
               {
                  loop7:
                  while(true)
                  {
                     loop8:
                     while(true)
                     {
                        loop9:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(SubpixelPrecisionMode);
                              if(!_loc10_)
                              {
                                 var _loc9_:* = §§pop();
                                 if(_loc10_ && Boolean(param1))
                                 {
                                    break loop9;
                                 }
                                 §§push(SPM_ALWAYS);
                                 §§push(_loc9_);
                                 if(_loc10_)
                                 {
                                    break loop7;
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    §§push(0);
                                 }
                                 else
                                 {
                                    §§push(SPM_DISTORTED);
                                    §§push(_loc9_);
                                    if(!_loc11_)
                                    {
                                       break loop8;
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       §§push(1);
                                       if(!(_loc11_ || Boolean(Helper)))
                                       {
                                          break;
                                       }
                                    }
                                    else
                                    {
                                       §§push(SPM_AUTO);
                                       if(_loc11_ || Boolean(param1))
                                       {
                                          §§push(_loc9_);
                                          if(!_loc11_)
                                          {
                                             break loop7;
                                          }
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc11_ || Boolean(param3)))
                                             {
                                                break loop6;
                                             }
                                             §§push(2);
                                             if(_loc10_)
                                             {
                                                break loop1;
                                             }
                                          }
                                          else
                                          {
                                             §§push(3);
                                          }
                                       }
                                    }
                                 }
                                 if(_loc10_)
                                 {
                                    break loop0;
                                 }
                              }
                              loop11:
                              switch(§§pop())
                              {
                                 case 0:
                                    _loc7_ = true;
                                    break;
                                 case 1:
                                    var _temp_16:* = param3.a != 1;
                                    loop12:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          loop14:
                                          while(true)
                                          {
                                             loop15:
                                             while(true)
                                             {
                                                loop16:
                                                while(true)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_temp_16);
                                                      if(!_temp_16)
                                                      {
                                                         if(_loc11_ || Boolean(param3))
                                                         {
                                                            §§pop();
                                                            §§push(param3.b != 0);
                                                         }
                                                         else
                                                         {
                                                            var _temp_20:* = §§pop();
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  loop22:
                                                                  while(true)
                                                                  {
                                                                     loop23:
                                                                     while(true)
                                                                     {
                                                                        loop24:
                                                                        while(true)
                                                                        {
                                                                           §§push(_temp_20);
                                                                           §§push(_temp_20);
                                                                           if(_loc11_)
                                                                           {
                                                                              if(!§§pop())
                                                                              {
                                                                                 §§pop();
                                                                                 §§push(param3.a != 1);
                                                                              }
                                                                              var _temp_21:* = §§pop();
                                                                              while(true)
                                                                              {
                                                                                 §§push(_temp_21);
                                                                                 §§push(_temp_21);
                                                                                 if(!_loc10_)
                                                                                 {
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       addr0139:
                                                                                       §§pop();
                                                                                       §§push(param3.b != 0);
                                                                                    }
                                                                                    var _temp_22:* = §§pop();
                                                                                    §§push(_temp_22);
                                                                                    if(!_temp_22)
                                                                                    {
                                                                                       if(!_loc11_)
                                                                                       {
                                                                                          break loop3;
                                                                                       }
                                                                                       §§pop();
                                                                                       §§push(param3.c != 0);
                                                                                       if(_loc10_ && Boolean(param3))
                                                                                       {
                                                                                          break loop4;
                                                                                       }
                                                                                    }
                                                                                    var _temp_24:* = §§pop();
                                                                                    §§push(_temp_24);
                                                                                    if(!_temp_24)
                                                                                    {
                                                                                       §§pop();
                                                                                       §§push(param3.d == 1);
                                                                                       if(!(_loc11_ || Boolean(Helper)))
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       §§push(!§§pop());
                                                                                       if(_loc10_ && Boolean(param3))
                                                                                       {
                                                                                          break loop15;
                                                                                       }
                                                                                    }
                                                                                    var _temp_27:* = §§pop();
                                                                                    §§push(_temp_27);
                                                                                    §§push(_temp_27);
                                                                                    if(_loc10_)
                                                                                    {
                                                                                       break loop24;
                                                                                    }
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       if(!(_loc11_ || Boolean(param2)))
                                                                                       {
                                                                                          break loop23;
                                                                                       }
                                                                                       §§pop();
                                                                                       §§push(param4 != null);
                                                                                       if(!(_loc11_ || Boolean(param3)))
                                                                                       {
                                                                                          break loop22;
                                                                                       }
                                                                                    }
                                                                                    var _temp_30:* = §§pop();
                                                                                    §§push(_temp_30);
                                                                                    §§push(_temp_30);
                                                                                    if(!(_loc10_ && Boolean(param1)))
                                                                                    {
                                                                                       if(!§§pop())
                                                                                       {
                                                                                          §§pop();
                                                                                          §§push(param5);
                                                                                          break loop14;
                                                                                       }
                                                                                       §§goto(addr01d3);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr01e2);
                                                                              }
                                                                              §§goto(addr0208);
                                                                           }
                                                                           §§goto(addr02f9);
                                                                        }
                                                                        §§goto(addr0328);
                                                                     }
                                                                     §§goto(addr0356);
                                                                  }
                                                                  §§goto(addr033a);
                                                               }
                                                               §§goto(addr02fd);
                                                            }
                                                            §§goto(addr0314);
                                                         }
                                                      }
                                                      var _temp_32:* = §§pop();
                                                      §§push(_temp_32);
                                                      if(!_temp_32)
                                                      {
                                                         if(!(_loc10_ && Boolean(param3)))
                                                         {
                                                            §§pop();
                                                            §§push(param3.c != 0);
                                                         }
                                                      }
                                                      var _temp_34:* = §§pop();
                                                      §§push(_temp_34);
                                                      if(!_temp_34)
                                                      {
                                                         §§pop();
                                                         if(_loc10_ && Boolean(Helper))
                                                         {
                                                            break;
                                                         }
                                                         §§push(param3.d != 1);
                                                      }
                                                      var _temp_36:* = §§pop();
                                                      §§push(_temp_36);
                                                      if(!_temp_36)
                                                      {
                                                         §§pop();
                                                         if(!_loc11_)
                                                         {
                                                            break loop16;
                                                         }
                                                         §§push(param4 != null);
                                                      }
                                                      var _temp_37:* = §§pop();
                                                      §§push(_temp_37);
                                                      if(!_temp_37)
                                                      {
                                                         §§pop();
                                                         §§push(param5);
                                                         if(!_loc11_)
                                                         {
                                                            break loop14;
                                                         }
                                                         §§push(null);
                                                         if(_loc11_)
                                                         {
                                                            §§push(§§pop() != §§pop());
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr01d1);
                                                         }
                                                      }
                                                      var _temp_38:* = §§pop();
                                                      while(true)
                                                      {
                                                         §§push(_temp_38);
                                                         if(!_temp_38)
                                                         {
                                                            §§pop();
                                                            if(!_loc11_)
                                                            {
                                                               break loop12;
                                                            }
                                                            §§push(ColorTrans != null);
                                                            if(_loc10_)
                                                            {
                                                               break;
                                                            }
                                                         }
                                                         _loc7_ = §§pop();
                                                         break loop11;
                                                      }
                                                      §§goto(addr02d6);
                                                   }
                                                   §§goto(addr0320);
                                                }
                                                §§goto(addr043a);
                                             }
                                             addr01d3:
                                             var _temp_17:* = !§§pop();
                                             while(true)
                                             {
                                                §§push(_temp_17);
                                                §§push(_temp_17);
                                                if(_loc11_ || Boolean(param2))
                                                {
                                                   addr01e2:
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc11_)
                                                         {
                                                            §§pop();
                                                            §§push(ColorTrans != null);
                                                            if(!_loc11_)
                                                            {
                                                               break;
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr02fd);
                                                         }
                                                      }
                                                      addr0208:
                                                      _loc7_ = §§pop();
                                                      addr020a:
                                                      break loop11;
                                                   }
                                                   §§goto(addr0356);
                                                }
                                                else
                                                {
                                                   §§goto(addr02f9);
                                                }
                                             }
                                             §§goto(addr035d);
                                          }
                                          addr01d1:
                                          §§push(§§pop() == null);
                                          break loop15;
                                       }
                                       §§goto(addr0410);
                                    }
                                    §§goto(addr042d);
                                 case 2:
                                    §§push(Math.floor(param3.tx) != param3.tx);
                                    if(_loc11_ || Boolean(Helper))
                                    {
                                       var _temp_40:* = §§pop();
                                       §§push(_temp_40);
                                       §§push(_temp_40);
                                       if(_loc11_)
                                       {
                                          if(§§pop())
                                          {
                                             continue loop23;
                                          }
                                          if(!(_loc10_ && Boolean(param2)))
                                          {
                                             §§pop();
                                             if(_loc11_)
                                             {
                                                §§push(Math.floor(param3.ty) != param3.ty);
                                                continue loop23;
                                             }
                                             §§goto(addr01a7);
                                          }
                                          §§goto(addr01ba);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr0139);
                                    }
                                    §§goto(addr0328);
                                 default:
                                    §§goto(addr020a);
                              }
                              if(!_loc7_)
                              {
                                 s_tempPoint.x = param3.tx;
                                 break loop16;
                              }
                              if(_loc11_ || Boolean(param3))
                              {
                                 §§push(SmoothRenderMode);
                                 if(_loc10_)
                                 {
                                    break loop0;
                                 }
                                 _loc9_ = §§pop();
                                 §§push(SRM_ALWAYS);
                                 §§push(_loc9_);
                                 if(_loc11_ || Boolean(param3))
                                 {
                                    break loop8;
                                 }
                                 §§goto(addr03b8);
                              }
                              else
                              {
                                 §§goto(addr0320);
                              }
                           }
                           §§goto(addr03d9);
                        }
                        §§goto(addr03df);
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc11_ || Boolean(param1))
                        {
                           break loop6;
                        }
                        break loop9;
                     }
                     §§push(SRM_DISTORTED);
                     if(!_loc10_)
                     {
                        §§push(_loc9_);
                        if(!_loc10_)
                        {
                           addr03b8:
                           if(§§pop() === §§pop())
                           {
                              if(_loc10_)
                              {
                                 break loop9;
                              }
                              §§push(1);
                              if(_loc11_ || Boolean(param3))
                              {
                                 §§goto(addr03f7);
                              }
                           }
                           else
                           {
                              §§push(SRM_NEVER);
                           }
                           addr03d9:
                           §§push(_loc9_);
                        }
                        break;
                     }
                     break loop1;
                  }
                  if(§§pop() === §§pop())
                  {
                     addr03df:
                     §§push(2);
                     if(_loc11_)
                     {
                        break loop1;
                     }
                  }
                  else
                  {
                     §§push(3);
                  }
                  §§goto(addr03f7);
               }
               §§goto(addr03f7);
            }
            addr03f7:
            break;
         }
         loop2:
         switch(§§pop())
         {
            case 0:
               addr02d6:
               _loc8_ = true;
               param1.draw(param2,param3,param4 || ColorTrans,param5,null,_loc8_);
               addr042d:
               break;
               addr0410:
            case 1:
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Math.abs(param3.a) == 1);
                        if(!(_loc10_ && Boolean(Helper)))
                        {
                           var _temp_7:* = !§§pop();
                           addr02f9:
                           §§push(_temp_7);
                           if(!_temp_7)
                           {
                              addr02fd:
                              §§pop();
                              §§push(param3.b != 0);
                              if(_loc10_ && Boolean(param3))
                              {
                                 break;
                              }
                           }
                           addr0314:
                           var _temp_9:* = §§pop();
                           §§push(_temp_9);
                           if(_temp_9)
                           {
                              break loop4;
                           }
                           if(!_loc11_)
                           {
                              break loop3;
                           }
                        }
                        §§pop();
                        addr0320:
                        §§push(param3.c == 0);
                        break loop3;
                     }
                     addr035d:
                     §§goto(addr035e);
                  }
                  var _temp_4:* = §§pop();
                  addr0328:
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break loop5;
                  }
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     addr033a:
                     §§pop();
                     if(!(_loc11_ || Boolean(Helper)))
                     {
                        addr043a:
                        s_tempPoint.y = param3.ty;
                        param1.copyPixels(param2,param2.rect,s_tempPoint,null,null,param1.transparent);
                        break loop2;
                     }
                     addr0356:
                     §§push(Math.abs(param3.d) != 1);
                     if(_loc11_)
                     {
                        break loop5;
                     }
                     addr035e:
                     _loc8_ = §§pop();
                  }
                  else
                  {
                     addr0366:
                     _loc8_ = §§pop();
                  }
                  §§goto(addr0410);
               }
               §§push(!§§pop());
               break loop4;
            case 2:
               §§goto(addr0366);
               §§push(false);
            default:
               §§goto(addr0410);
         }
      }
      
      public static function RenderText(param1:BitmapData, param2:String, param3:TextFormat, param4:Number, param5:Number, param6:Number, param7:Number) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc8_:Matrix = new Matrix(1,0,0,1,param4,param5);
         if(!(_loc9_ && Boolean(param3)))
         {
            RenderTextEx(param1,param2,param3,_loc8_,param6,param7);
         }
      }
      
      public static function RenderTextEx(param1:BitmapData, param2:String, param3:TextFormat, param4:Matrix, param5:Number, param6:Number) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc7_:TextField = new TextField();
         while(true)
         {
            if(!_loc8_)
            {
               if(param3 != null)
               {
                  _loc7_.defaultTextFormat = param3;
                  if(!_loc9_)
                  {
                     break;
                  }
               }
            }
            _loc7_.width = param5;
            _loc7_.height = param6;
            if(_loc9_ || Boolean(param2))
            {
               _loc7_.autoSize = TextFieldAutoSize.NONE;
               _loc7_.multiline = true;
               _loc7_.wordWrap = true;
            }
            _loc7_.transform.matrix = new Matrix();
            break;
         }
         _loc7_.transform.matrix.scale(5,5);
         _loc7_.text = param2;
         param1.draw(_loc7_,param4);
      }
      
      public static function RenderThumb(param1:BitmapData, param2:Point, param3:int) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc4_)
               {
                  s_tempRect.x = param2.x - 2;
                  if(_loc4_)
                  {
                     break;
                  }
                  s_tempRect.y = param2.y - 2;
                  if(_loc4_)
                  {
                     break loop0;
                  }
               }
               s_tempRect.width = 5;
               if(!(_loc4_ && Boolean(param1)))
               {
                  s_tempRect.height = 5;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     break;
                  }
                  break loop0;
               }
               break;
            }
            Helper.RenderRect(param1,s_tempRect,param3,param3,1);
            break;
         }
      }
      
      public static function RenderEllipse(param1:BitmapData, param2:Point, param3:Point, param4:int, param5:BitmapData, param6:int, param7:int, param8:Matrix) : void
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc9_:Shape = new Shape();
         _loc9_.graphics.lineStyle(param7,Utils.GetRGB(param4),Utils.GetAlpha(param4) / 255);
         §§push(Utils.GetAlpha(param6));
         if(_loc11_)
         {
            §§push(int(§§pop()));
         }
         var _loc10_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(param5 != null)
                  {
                     if(!(_loc12_ && Boolean(param1)))
                     {
                        _loc9_.graphics.beginBitmapFill(param5);
                     }
                     else
                     {
                        _loc9_.graphics.beginFill(Utils.GetRGB(param6),_loc10_ / 255);
                        addr0092:
                        if(!(_loc11_ || Boolean(Helper)))
                        {
                           break loop0;
                        }
                     }
                     addr00c4:
                     _loc9_.graphics.drawEllipse(param2.x - param3.x,param2.y - param3.y,param3.x * 2,param3.y * 2);
                     if(_loc12_)
                     {
                        break loop0;
                     }
                     §§push(param5 == null);
                     if(!_loc12_)
                     {
                        §§push(!§§pop());
                        if(_loc11_)
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           if(_temp_4)
                           {
                              break loop1;
                           }
                           if(!(_loc11_ || Boolean(param3)))
                           {
                              break loop1;
                           }
                        }
                     }
                     §§pop();
                     if(!(_loc11_ || Boolean(param1)))
                     {
                        break loop0;
                     }
                     §§push(_loc10_);
                  }
                  else
                  {
                     §§push(_loc10_);
                     if(!_loc12_)
                     {
                        §§push(0);
                        if(!(_loc11_ || Boolean(param3)))
                        {
                           break;
                        }
                        if(§§pop() > §§pop())
                        {
                           §§goto(addr0092);
                        }
                        §§goto(addr00c4);
                     }
                  }
                  §§push(0);
                  break;
               }
               §§push(§§pop() > §§pop());
               break;
            }
            if(§§pop())
            {
               _loc9_.graphics.endFill();
            }
            break;
         }
         param1.draw(_loc9_,param8);
      }
      
      public static function RenderAxisAlignedCross(param1:BitmapData, param2:Point, param3:int, param4:uint, param5:int = 1) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         while(true)
         {
            if(!(_loc7_ && Boolean(param3)))
            {
               param1.fillRect(new Rectangle(param2.x,param2.y - param3,param5,param3 * 2),param4);
               if(_loc7_)
               {
                  break;
               }
            }
            param1.fillRect(new Rectangle(param2.x - param3,param2.y,param3 * 2,param5),param4);
            break;
         }
      }
      
      public static function RenderAxisAlignedFrameRect(param1:BitmapData, param2:Rectangle, param3:uint, param4:int = 1) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         while(true)
         {
            if(!(_loc6_ && Boolean(param1)))
            {
               param1.fillRect(new Rectangle(param2.x,param2.y,param2.width,param4),param3);
               if(!(_loc5_ || Boolean(param2)))
               {
                  break;
               }
            }
            param1.fillRect(new Rectangle(param2.x,param2.y + param2.height - (param4 - 1),param2.width,param4),param3);
            if(!(_loc6_ && Boolean(param2)))
            {
               break;
            }
            §§goto(addr00c3);
         }
         param1.fillRect(new Rectangle(param2.x,param2.y,param4,param2.height),param3);
         if(!_loc6_)
         {
            param1.fillRect(new Rectangle(param2.x + param2.width - (param4 - 1),param2.y,param4,param2.height),param3);
         }
         addr00c3:
      }
      
      public static function RenderRect(param1:BitmapData, param2:Rectangle, param3:int, param4:int, param5:Number, param6:BitmapData = null, param7:Matrix = null) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc8_:Array = [param2.topLeft,new Point(param2.right,param2.top),param2.bottomRight,new Point(param2.left,param2.bottom)];
         if(!(_loc9_ && Boolean(param1)))
         {
            RenderPolygon(param1,_loc8_,param3,param4,param5,param6,param7);
         }
      }
      
      public static function RenderPolygon(param1:BitmapData, param2:Array, param3:int, param4:int, param5:Number, param6:BitmapData = null, param7:Matrix = null, param8:Boolean = false, param9:BitmapData = null, param10:Matrix = null) : void
      {
         var _temp_1:* = true;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = _temp_1;
         var _loc14_:* = 0;
         var _loc15_:Point = null;
         var _loc16_:Point = null;
         if(_loc18_ || Boolean(Helper))
         {
            if(param2.length == 0)
            {
               if(!(_loc17_ && Boolean(param3)))
               {
                  return;
               }
            }
         }
         var _loc11_:Shape = new Shape();
         §§push(Utils.GetAlpha(param4));
         if(_loc18_)
         {
            §§push(int(§§pop()));
         }
         var _loc12_:* = §§pop();
         while(true)
         {
            if(!_loc17_)
            {
               if(param6 == null)
               {
                  if(_loc12_ > 0)
                  {
                     if(!_loc17_)
                     {
                        _loc11_.graphics.beginFill(Utils.GetRGB(param4),_loc12_ / 255);
                     }
                  }
                  break;
               }
               if(!(_loc17_ && Boolean(param2)))
               {
                  _loc11_.graphics.beginBitmapFill(param6,param10,true,true);
               }
            }
            break;
         }
         _loc11_.graphics.lineStyle(param5,Utils.GetRGB(param3),Utils.GetAlpha(param3) / 255);
         if(param9 != null)
         {
            _loc11_.graphics.lineBitmapStyle(param9,param7,true,true);
         }
         var _loc13_:Point = param7 != null ? param7.transformPoint(param2[param2.length - 1]) : param2[param2.length - 1];
         loop4:
         while(true)
         {
            loop5:
            while(true)
            {
               if(_loc18_ || Boolean(param2))
               {
                  _loc11_.graphics.moveTo(_loc13_.x,_loc13_.y);
                  while(true)
                  {
                     if(!_loc17_)
                     {
                        if(!param8)
                        {
                           §§push(0);
                           if(_loc18_)
                           {
                              _loc14_ = §§pop();
                              break loop5;
                           }
                           break loop4;
                        }
                        if(!(_loc18_ || Boolean(param2)))
                        {
                           break;
                        }
                     }
                     _loc14_ = 0;
                     break;
                  }
               }
               loop0:
               while(true)
               {
                  §§push(_loc14_);
                  if(!(_loc18_ || Boolean(param3)))
                  {
                     break loop4;
                  }
                  §§push(param2);
                  if(!(_loc17_ && Boolean(Helper)))
                  {
                     if(§§pop() >= §§pop().length)
                     {
                        §§goto(addr02cd);
                     }
                     else
                     {
                        if(param7 != null)
                        {
                           if(_loc17_)
                           {
                              break;
                           }
                           §§push(param7.transformPoint(param2[_loc14_]));
                        }
                        else
                        {
                           while(true)
                           {
                              §§push(param2);
                              if(_loc18_)
                              {
                                 §§push(_loc14_);
                                 if(!_loc17_)
                                 {
                                    addr018a:
                                    _loc15_ = §§pop()[§§pop()];
                                    while(true)
                                    {
                                       if(!_loc17_)
                                       {
                                          if(_loc14_ >= param2.length - 1)
                                          {
                                             _loc16_ = _loc15_;
                                             addr01fd:
                                             _loc11_.graphics.curveTo(_loc15_.x,_loc15_.y,_loc16_.x,_loc16_.y);
                                             if(_loc18_)
                                             {
                                                §§push(_loc14_);
                                                if(_loc18_ || Boolean(param3))
                                                {
                                                   §§push(int(§§pop() + 2));
                                                }
                                                _loc14_ = §§pop();
                                             }
                                             continue loop0;
                                          }
                                          if(!(_loc17_ && Boolean(param2)))
                                          {
                                             if(param7 == null)
                                             {
                                                §§push(param2[_loc14_ + 1]);
                                                break;
                                             }
                                          }
                                       }
                                       §§push(param7.transformPoint(param2[_loc14_ + 1]));
                                       break;
                                    }
                                    _loc16_ = §§pop();
                                    if(!(_loc18_ || Boolean(param2)))
                                    {
                                       continue loop0;
                                    }
                                    §§goto(addr01fd);
                                 }
                                 else
                                 {
                                    §§goto(addr0286);
                                 }
                              }
                              §§goto(addr0284);
                           }
                           §§goto(addr02cd);
                        }
                        §§goto(addr018a);
                     }
                  }
                  §§goto(addr02c7);
               }
               §§goto(addr0271);
            }
            while(true)
            {
               while(true)
               {
                  §§push(_loc14_);
                  if(_loc18_ || Boolean(param2))
                  {
                     break loop4;
                  }
                  break;
               }
               §§goto(addr02fc);
            }
            §§goto(addr02ff);
         }
         if(§§pop() < param2.length)
         {
            if(param7 != null)
            {
               while(true)
               {
                  §§push(param7.transformPoint(param2[_loc14_]));
                  addr028b:
                  while(true)
                  {
                     _loc15_ = §§pop();
                     if(_loc18_ || Boolean(Helper))
                     {
                        _loc11_.graphics.lineTo(_loc15_.x,_loc15_.y);
                        if(_loc17_)
                        {
                           break loop5;
                        }
                     }
                     _loc14_++;
                     break loop5;
                     §§push(§§pop()[§§pop()]);
                  }
               }
               addr02cd:
               while(true)
               {
                  §§push(param6 == null);
                  if(!(_loc17_ && Boolean(Helper)))
                  {
                     §§push(!§§pop());
                     if(!(_loc18_ || Boolean(param3)))
                     {
                        break;
                     }
                  }
                  var _temp_9:* = §§pop();
                  §§push(_temp_9);
                  if(!_temp_9)
                  {
                     if(!_loc17_)
                     {
                        break;
                     }
                  }
                  §§goto(addr02ff);
               }
               §§pop();
               addr02fc:
               addr02ff:
               if(§§pop())
               {
                  if(!(_loc17_ && Boolean(param1)))
                  {
                     _loc11_.graphics.endFill();
                  }
               }
               param1.draw(_loc11_);
               return;
               addr0271:
            }
            addr0286:
            addr0284:
            §§goto(addr028b);
            §§push(param2[_loc14_]);
         }
         §§goto(addr02cd);
      }
      
      public static function RenderPolyLine(param1:BitmapData, param2:Array, param3:int, param4:Number, param5:Matrix = null, param6:Boolean = false) : void
      {
         var _temp_1:* = true;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = _temp_1;
         var _loc9_:* = 0;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         loop2:
         while(true)
         {
            if(!(_loc12_ && Boolean(param2)))
            {
               if(param2.length == 0)
               {
                  if(_loc13_ || Boolean(Helper))
                  {
                     break;
                  }
               }
               var _loc7_:Shape = new Shape();
               _loc7_.graphics.lineStyle(param4,Utils.GetRGB(param3),Utils.GetAlpha(param3) / 255);
               while(true)
               {
                  if(_loc13_)
                  {
                     if(param5 == null)
                     {
                        §§push(param2[_loc9_]);
                        break;
                     }
                  }
                  §§push(param5.transformPoint(param2[_loc9_]));
                  break;
               }
               var _loc8_:Point = §§pop();
               while(true)
               {
                  if(!_loc12_)
                  {
                     _loc7_.graphics.moveTo(_loc8_.x,_loc8_.y);
                     if(!(_loc13_ || Boolean(param2)))
                     {
                        break;
                     }
                     if(param6)
                     {
                        if(_loc12_ && Boolean(param3))
                        {
                           break;
                        }
                     }
                     else
                     {
                        while(true)
                        {
                           §§push(1);
                           if(_loc13_)
                           {
                              addr01dc:
                              _loc9_ = §§pop();
                              if(!_loc13_)
                              {
                                 break;
                              }
                              while(true)
                              {
                              }
                              break loop2;
                              addr0243:
                           }
                           addr024c:
                           addr0246:
                           if(§§pop() < param2.length)
                           {
                              if(param5 != null)
                              {
                                 if(!(_loc12_ && Boolean(param1)))
                                 {
                                    addr0218:
                                    _loc10_ = param5.transformPoint(param2[_loc9_]);
                                    if(!_loc12_)
                                    {
                                       _loc7_.graphics.lineTo(_loc10_.x,_loc10_.y);
                                       if(_loc13_ || Boolean(Helper))
                                       {
                                          addr0241:
                                          _loc9_++;
                                       }
                                       §§goto(addr0243);
                                    }
                                    §§goto(addr0241);
                                 }
                                 §§goto(addr026f);
                              }
                              addr0213:
                              addr0211:
                              §§goto(addr0218);
                              §§push(param2[_loc9_]);
                           }
                           if(!(_loc12_ && Boolean(param1)))
                           {
                              break;
                           }
                           §§goto(addr026f);
                        }
                        §§goto(addr0268);
                     }
                  }
                  _loc9_ = 1;
                  break;
               }
               loop0:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     §§push(_loc9_);
                     if(_loc13_)
                     {
                        §§push(param2);
                        if(_loc13_ || Boolean(param2))
                        {
                           if(§§pop() < §§pop().length)
                           {
                              if(param5 != null)
                              {
                                 if(_loc12_)
                                 {
                                    break loop0;
                                 }
                                 §§push(param5.transformPoint(param2[_loc9_]));
                              }
                              else
                              {
                                 while(true)
                                 {
                                    §§push(param2);
                                    if(!_loc12_)
                                    {
                                       §§push(_loc9_);
                                       if(!(_loc12_ && Boolean(param3)))
                                       {
                                          _loc10_ = §§pop()[§§pop()];
                                          loop8:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                if(_loc13_)
                                                {
                                                   if(_loc9_ >= param2.length - 1)
                                                   {
                                                      _loc11_ = _loc10_;
                                                      break;
                                                   }
                                                   if(_loc12_)
                                                   {
                                                      break loop8;
                                                   }
                                                }
                                                if(param5 != null)
                                                {
                                                   break loop8;
                                                }
                                                §§goto(addr0164);
                                                §§push(param2[_loc9_ + 1]);
                                             }
                                             _loc7_.graphics.curveTo(_loc10_.x,_loc10_.y,_loc11_.x,_loc11_.y);
                                             if(!_loc12_)
                                             {
                                                §§push(_loc9_);
                                                if(!_loc12_)
                                                {
                                                   §§push(int(§§pop() + 2));
                                                }
                                                _loc9_ = §§pop();
                                             }
                                             continue loop6;
                                          }
                                          addr0164:
                                          _loc11_ = param5.transformPoint(param2[_loc9_ + 1]);
                                          if(_loc13_ || Boolean(param2))
                                          {
                                             break loop9;
                                          }
                                          continue loop6;
                                       }
                                       §§goto(addr0213);
                                    }
                                    §§goto(addr0211);
                                 }
                                 §§goto(addr024c);
                              }
                              continue loop8;
                           }
                           if(!_loc13_)
                           {
                              break;
                           }
                           §§goto(addr0268);
                        }
                        §§goto(addr0246);
                     }
                     else
                     {
                        §§goto(addr01dc);
                     }
                     §§goto(addr026f);
                  }
                  addr026f:
                  return;
               }
               §§goto(addr01e4);
            }
            break;
         }
      }
      
      public static function RenderLine(param1:BitmapData, param2:Point, param3:Point, param4:int, param5:Number = 1, param6:Matrix = null) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         if(!_loc7_)
         {
            RenderPolyLine(param1,[param2,param3],param4,param5,param6);
         }
      }
   }
}

