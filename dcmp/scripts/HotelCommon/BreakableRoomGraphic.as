package HotelCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Graphics.MovieClipGraphic;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   
   public class BreakableRoomGraphic extends MovieClipGraphic
   {
      
      private var m_smokeAlphas:Array;
      
      private var m_smokeFrames:Array;
      
      private var s_smokeMC:MovieClipEx;
      
      public function BreakableRoomGraphic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            this.s_smokeMC = new MovieClipEx(new MegaSmoke());
            if(!(_loc2_ && _loc1_))
            {
               super();
            }
         }
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc4_:* = 0;
         var _loc5_:Number = NaN;
         if(_loc6_)
         {
            super.Update(param1);
         }
         var _loc2_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
         var _loc3_:int = this.s_smokeMC.GetRawClip().totalFrames;
         loop3:
         while(true)
         {
            while(true)
            {
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  if(this.m_smokeFrames != null)
                  {
                     break;
                  }
                  if(!(_loc7_ && Boolean(this)))
                  {
                     this.m_smokeFrames = [];
                     if(_loc7_)
                     {
                        break loop3;
                     }
                  }
               }
               this.m_smokeAlphas = [];
               if(!(_loc7_ && Boolean(this)))
               {
                  break loop3;
               }
               §§goto(addr0090);
            }
            §§push(0);
            if(_loc6_)
            {
               _loc4_ = §§pop();
               §§goto(addr01cb);
            }
            else
            {
               §§push(Number(§§pop()));
               if(!_loc6_)
               {
                  break loop5;
               }
            }
            §§push(Number(§§pop()));
            break loop5;
         }
         _loc4_ = 0;
         addr0090:
         loop0:
         while(true)
         {
            §§push(_loc4_);
            §§push(_loc2_.GetBreakPositions());
            if(!_loc7_)
            {
               if(§§pop() >= §§pop().length)
               {
                  break loop4;
               }
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     §§push(this.m_smokeFrames);
                     if(_loc6_)
                     {
                        §§pop().push(Number(Utils.RandomInt(1,_loc3_)));
                        loop9:
                        while(true)
                        {
                           §§push(this.m_smokeAlphas);
                           if(!_loc7_)
                           {
                              if(_loc2_.IsBroken(_loc4_))
                              {
                                 if(_loc6_)
                                 {
                                    addr00cb:
                                    §§push(1);
                                    if(!_loc7_)
                                    {
                                       §§push(§§pop());
                                       break loop8;
                                    }
                                    break loop7;
                                 }
                                 break loop0;
                              }
                              §§push(0);
                              if(_loc6_ || Boolean(this))
                              {
                                 §§push(§§pop());
                                 break loop8;
                              }
                              addr014d:
                              addr014d:
                              loop10:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(this.m_smokeFrames);
                                    if(_loc6_ || Boolean(this))
                                    {
                                       §§push(_loc4_);
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          §§pop()[§§pop()] = §§pop()[§§pop()] + param1 * 30;
                                          while(true)
                                          {
                                             if(int(this.m_smokeFrames[_loc4_]) > _loc3_)
                                             {
                                                §§push(this.m_smokeFrames);
                                                if(_loc7_ && Boolean(param1))
                                                {
                                                   break loop10;
                                                }
                                                §§push(_loc4_);
                                                if(!(_loc6_ || Boolean(_loc3_)))
                                                {
                                                   break loop7;
                                                }
                                                §§push(this.m_smokeFrames[_loc4_] - _loc3_);
                                                if(!_loc6_)
                                                {
                                                   break;
                                                }
                                                §§pop()[§§pop()] = §§pop();
                                             }
                                             _loc4_++;
                                             if(!_loc7_)
                                             {
                                                while(true)
                                                {
                                                   §§push(_loc4_);
                                                   §§push(this.m_smokeFrames);
                                                   if(_loc7_ && Boolean(param1))
                                                   {
                                                      break loop9;
                                                   }
                                                   if(§§pop() < §§pop().length)
                                                   {
                                                      §§push(this.m_smokeFrames);
                                                      if(_loc6_)
                                                      {
                                                         break loop0;
                                                      }
                                                      break loop10;
                                                   }
                                                   if(_loc6_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr01f3);
                                                   }
                                                }
                                                break loop4;
                                                addr01cb:
                                             }
                                             §§goto(addr01f7);
                                          }
                                          §§goto(addr0263);
                                       }
                                       §§goto(addr01b5);
                                    }
                                    §§goto(addr01b3);
                                 }
                                 §§goto(addr014d);
                              }
                           }
                           break loop10;
                        }
                        addr026e:
                        if(§§pop() >= §§pop().length)
                        {
                           return;
                        }
                        continue loop5;
                     }
                     §§goto(addr00cb);
                  }
                  §§pop().push(§§pop());
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     _loc4_++;
                     if(!_loc7_)
                     {
                        continue loop0;
                     }
                     §§goto(addr0268);
                  }
                  else
                  {
                     §§goto(addr01f3);
                  }
               }
               addr0263:
               §§pop()[§§pop()] = Utils.AdvanceNumber(this.m_smokeAlphas[_loc4_],_loc5_,param1);
               _loc4_++;
               while(true)
               {
                  _loc4_++;
               }
               addr01f3:
               _loc4_ = 0;
               addr0268:
               §§goto(addr0268);
               addr01f7:
            }
            §§goto(addr026e);
         }
         §§push(_loc4_);
         if(!(_loc6_ || Boolean(this)))
         {
            §§goto(addr01af);
         }
         §§goto(addr014d);
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc7_:Matrix = null;
         if(!_loc8_)
         {
            super.Render(param1,param2,param3);
         }
         loop1:
         while(true)
         {
            while(true)
            {
               var _loc4_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
               §§push(_loc4_ == null);
               if(_loc9_ || Boolean(param2))
               {
                  var _temp_7:* = §§pop();
                  §§push(_temp_7);
                  if(!_temp_7)
                  {
                     if(!_loc8_)
                     {
                        §§pop();
                        if(_loc8_ && Boolean(param2))
                        {
                           break;
                        }
                        §§push(this.m_smokeAlphas);
                        if(!_loc9_)
                        {
                           break loop1;
                        }
                        §§push(§§pop() == null);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!_loc8_)
                  {
                     return;
                  }
               }
               break;
            }
            §§push(_loc4_.GetBreakPositions());
            break;
         }
         var _loc5_:Array = §§pop();
         var _loc6_:int = 0;
         do
         {
            if(_loc6_ >= _loc5_.length)
            {
               break;
            }
            if(this.m_smokeAlphas[_loc6_] > 0)
            {
               if(_loc8_ && Boolean(param3))
               {
                  break;
               }
               _loc7_ = Utils.Concat(param2,param3);
               if(_loc9_)
               {
                  Utils.PreTranslateMatrix(_loc5_[_loc6_].x,_loc5_[_loc6_].y,_loc7_);
                  if(_loc8_ && Boolean(this))
                  {
                     continue;
                  }
               }
               this.s_smokeMC.Render(param1,this.m_smokeFrames[_loc6_],_loc7_,true,new ColorTransform(1,1,1,this.m_smokeAlphas[_loc6_]),null,true);
            }
         }
         while(_loc6_++, !(_loc8_ && Boolean(param1)));
      }
   }
}

