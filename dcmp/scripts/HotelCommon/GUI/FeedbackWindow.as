package HotelCommon.GUI
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.Graphic;
   import Hotel.Objects.Comments;
   import HotelCommon.FeedbackTexts;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.PersonAppearance;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class FeedbackWindow extends Window
   {
      
      private var m_gui:Comments;
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_refreshTimer:Number = 0;
      
      public function FeedbackWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc1_)
            {
               this.m_gui = new Comments();
               if(_loc1_)
               {
                  break;
               }
            }
            this.m_gui.exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            if(_loc2_ || Boolean(this))
            {
               break;
            }
            §§goto(addr0073);
         }
         m_container.addChild(this.m_gui);
         if(!_loc1_)
         {
            addr0073:
            this.Refresh();
            §§goto(addr0078);
         }
         addr0078:
      }
      
      private function GetThumbsFrame(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(param1);
                           if(!(_loc2_ || Boolean(param1)))
                           {
                              break;
                           }
                           §§push(160);
                           if(_loc3_)
                           {
                              break loop3;
                           }
                           if(§§pop() >= §§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(6);
                                 if(_loc2_)
                                 {
                                    return §§pop();
                                 }
                                 break loop0;
                              }
                              break loop2;
                           }
                        }
                        §§push(param1);
                        if(_loc3_ && Boolean(_loc3_))
                        {
                           break;
                        }
                        §§push(130);
                        if(_loc2_)
                        {
                           break loop3;
                        }
                        §§goto(addr00f2);
                     }
                     §§push(100);
                     if(_loc2_)
                     {
                        if(§§pop() >= §§pop())
                        {
                           if(!(_loc2_ || Boolean(_loc3_)))
                           {
                              break loop6;
                           }
                           §§goto(addr00ae);
                        }
                        else
                        {
                           §§push(param1);
                           if(!(_loc2_ || Boolean(param1)))
                           {
                              break loop5;
                           }
                           §§goto(addr00cc);
                        }
                        §§goto(addr00ee);
                     }
                     §§goto(addr00f2);
                  }
                  if(§§pop() < §§pop())
                  {
                     loop5:
                     while(true)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              §§push(param1);
                              if(_loc2_)
                              {
                                 break loop4;
                              }
                              addr00cc:
                              §§push(50);
                              if(_loc2_ || Boolean(this))
                              {
                                 if(§§pop() < §§pop())
                                 {
                                    §§push(param1);
                                    break loop5;
                                 }
                                 §§push(1);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    break;
                                 }
                                 §§goto(addr011a);
                              }
                              §§goto(addr00f2);
                           }
                        }
                        §§goto(addr011a);
                     }
                     addr00f2:
                     if(§§pop() >= 20)
                     {
                        if(!_loc3_)
                        {
                           §§push(2);
                           if(_loc2_ || _loc2_)
                           {
                              break loop0;
                           }
                           addr011a:
                           return §§pop();
                        }
                     }
                     break loop6;
                  }
                  if(!(_loc3_ && Boolean(_loc3_)))
                  {
                     break;
                  }
                  addr00ae:
                  §§push(4);
                  if(_loc2_ || _loc2_)
                  {
                     break loop1;
                  }
                  addr00ee:
                  return §§pop();
               }
               §§push(5);
               if(!(_loc3_ && Boolean(param1)))
               {
                  return §§pop();
               }
               break;
            }
            return §§pop();
         }
         return §§pop();
      }
      
      private function GenerateFeedbackPerson() : Bitmap
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc7_:Graphic = null;
         var _loc1_:Entity = new Entity(EntityTemplatesManager.Instance().GetTemplateByFriendlyName("Guest"));
         var _loc2_:Graphic = _loc1_.GetGraphic();
         var _loc3_:Vector.<Entity> = this.m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Guest");
         if(_loc8_)
         {
            if(_loc3_.length > 0)
            {
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  _loc7_ = _loc3_[Utils.RandomInt(0,_loc3_.length - 1)].GetGraphic();
                  _loc2_.SetStringPropertyValue("movieClip","PersonStay");
                  _loc2_.SetIntPropertyValue("hairType",_loc7_.GetIntPropertyValue("hairType"));
                  _loc2_.SetIntPropertyValue("torsoType",_loc7_.GetIntPropertyValue("torsoType"));
                  _loc2_.SetIntPropertyValue("headType",_loc7_.GetIntPropertyValue("headType"));
                  _loc2_.SetIntPropertyValue("calfType",_loc7_.GetIntPropertyValue("calfType"));
                  _loc2_.SetIntPropertyValue("bagType",_loc7_.GetIntPropertyValue("bagType"));
               }
            }
            else
            {
               PersonAppearance.Randomize(_loc1_);
            }
         }
         var _loc4_:Rectangle = _loc2_.GetLocalBounds();
         var _loc5_:BitmapData = new BitmapData(_loc4_.width,_loc4_.height,true,0);
         var _loc6_:Matrix = new Matrix();
         _loc6_.tx = -_loc4_.x;
         if(_loc8_)
         {
            _loc6_.ty = -_loc4_.y;
            if(_loc8_)
            {
               _loc2_.Render(_loc5_,new Matrix(),_loc6_);
            }
         }
         return new Bitmap(_loc5_);
      }
      
      private function Refresh() : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc3_:TextField = null;
         var _loc4_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc7_:Object = null;
         var _loc1_:Array = this.m_gameLogic.GetGameStatus().cfeedbacks;
         if(!_loc8_)
         {
            this.m_gui.no_comments.visible = _loc1_.length == 0;
         }
         var _loc2_:int = 0;
         loop0:
         while(_loc2_ < 6)
         {
            _loc3_ = this.m_gui.getChildByName("comment_0" + _loc2_) as TextField;
            _loc4_ = this.m_gui.getChildByName("balloon_" + (_loc2_ + 1)) as MovieClip;
            _loc5_ = this.m_gui.getChildByName("guest_" + (_loc2_ + 1)) as MovieClip;
            _loc6_ = this.m_gui.getChildByName("thumbs_" + (_loc2_ + 1)) as MovieClip;
            while(true)
            {
               if(!(_loc8_ && Boolean(this)))
               {
                  if(_loc2_ < _loc1_.length)
                  {
                     if(!(_loc8_ && Boolean(_loc1_)))
                     {
                        addr00d4:
                        while(true)
                        {
                           _loc7_ = _loc1_[_loc2_];
                           if(_loc7_.person == null)
                           {
                              _loc7_.person = this.GenerateFeedbackPerson();
                              if(!(_loc9_ || Boolean(this)))
                              {
                                 break;
                              }
                           }
                           if(_loc7_.text == null)
                           {
                              _loc7_.text = FeedbackTexts.GetText(_loc7_.criterion,_loc7_.value);
                           }
                           _loc3_.visible = true;
                           _loc5_.visible = true;
                           if(!(_loc8_ && Boolean(this)))
                           {
                              _loc4_.visible = true;
                              if(!_loc8_)
                              {
                                 while(_loc5_.numChildren > 0)
                                 {
                                    _loc5_.removeChildAt(0);
                                 }
                                 if(_loc9_)
                                 {
                                    _loc3_.htmlText = _loc7_.text;
                                    if(!(_loc9_ || Boolean(_loc2_)))
                                    {
                                       continue loop0;
                                    }
                                 }
                              }
                           }
                           _loc5_.addChild(_loc7_.person);
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              _loc6_.gotoAndStop(this.GetThumbsFrame(_loc7_.value));
                              _loc6_.visible = true;
                           }
                           break;
                        }
                        break;
                     }
                     addr01c8:
                     _loc5_.visible = false;
                     if(_loc8_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc3_.visible = false;
                     if(!_loc8_)
                     {
                        _loc4_.visible = false;
                        if(_loc9_)
                        {
                           §§goto(addr01c8);
                        }
                     }
                  }
                  _loc6_.visible = false;
                  break;
               }
               §§goto(addr00d4);
            }
            _loc2_++;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this);
               §§push(this.m_refreshTimer);
               if(_loc3_)
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_refreshTimer = §§pop();
               if(!(_loc2_ && Boolean(param1)))
               {
                  if(this.m_refreshTimer <= 1)
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(this)))
                  {
                     break;
                  }
                  §§push(this);
                  §§push(this.m_refreshTimer);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop() - 1);
                  }
                  §§pop().m_refreshTimer = §§pop();
                  if(!_loc3_)
                  {
                     break;
                  }
               }
            }
            this.Refresh();
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_gui = null;
            }
         }
      }
   }
}

