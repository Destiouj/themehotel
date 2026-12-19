package FGKit
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class CrossFader
   {
      
      private var m_bitmap:Bitmap;
      
      private var m_delegate:Function;
      
      private var m_time:Number = NaN;
      
      private var m_length:Number;
      
      private var m_color:int;
      
      public function CrossFader(param1:int)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               super();
               if(!(_loc3_ || Boolean(param1)))
               {
                  break;
               }
            }
            MainTimer.Instance().AddHandler(this);
            if(!_loc2_)
            {
               break;
            }
            §§goto(addr0058);
         }
         this.m_color = param1;
         addr0058:
      }
      
      public function CrossFade(param1:Number, param2:Function) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:MainWindow = null;
         while(true)
         {
            if(_loc4_ || Boolean(_loc3_))
            {
               this.m_delegate = param2;
               if(_loc4_)
               {
                  this.m_length = param1;
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
            }
            this.m_time = 0;
            if(!(_loc5_ && Boolean(param2)))
            {
               break;
            }
            §§goto(addr00cd);
         }
         while(true)
         {
            if(this.m_bitmap == null)
            {
               if(_loc5_ && Boolean(param1))
               {
                  break;
               }
               _loc3_ = Application.Instance().GetMainWindow();
               if(!(_loc5_ && Boolean(this)))
               {
                  this.m_bitmap = new Bitmap(new BitmapData(_loc3_.GetWidth(),_loc3_.GetHeight(),false,this.m_color));
               }
            }
            this.m_bitmap.alpha = 0;
            break;
         }
         addr00cd:
      }
      
      public function IsCrossFading() : Boolean
      {
         return !isNaN(this.m_time);
      }
      
      public function Stop() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            loop0:
            while(true)
            {
               §§push(this.m_bitmap == null);
               if(!_loc1_)
               {
                  §§push(!§§pop());
                  if(!(_loc1_ && _loc2_))
                  {
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(_temp_3)
                     {
                        while(true)
                        {
                           if(!(_loc1_ && _loc2_))
                           {
                              §§pop();
                              if(_loc1_ && _loc1_)
                              {
                                 break loop0;
                              }
                              §§push(this.m_bitmap.parent == null);
                              if(_loc1_ && Boolean(this))
                              {
                                 break;
                              }
                           }
                           §§push(!§§pop());
                           break;
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this.m_bitmap.parent.removeChild(this.m_bitmap);
                     if(!_loc2_)
                     {
                        break;
                     }
                  }
               }
               this.m_time = Number.NaN;
               break;
            }
         }
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:MainWindow = null;
         var _loc3_:* = NaN;
         loop0:
         while(true)
         {
            if(_loc4_)
            {
               if(isNaN(this.m_time))
               {
                  break;
               }
            }
            _loc2_ = Application.Instance().GetMainWindow();
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(this.m_length);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(§§pop() * 0.5);
                  if(!_loc5_)
                  {
                     §§push(Number(§§pop()));
                  }
               }
               _loc3_ = §§pop();
               while(true)
               {
                  if(this.m_delegate != null)
                  {
                     if(this.m_bitmap.alpha == 1)
                     {
                        if(!_loc4_)
                        {
                           break;
                        }
                        this.m_delegate();
                        this.m_delegate = null;
                        this.m_time = 0;
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           break loop0;
                        }
                     }
                     else
                     {
                        this.m_bitmap.alpha = Math.min(this.m_time / _loc3_,1);
                        if(!_loc4_)
                        {
                           §§goto(addr00f3);
                        }
                     }
                  }
                  else if(this.m_bitmap.alpha == 0)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        this.Stop();
                     }
                     §§goto(addr00f3);
                  }
                  else
                  {
                     this.m_bitmap.alpha = Math.max(1 - this.m_time / _loc3_,0);
                  }
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_bitmap.parent == _loc2_);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           var _temp_8:* = §§pop();
                           §§push(_temp_8);
                           if(!_temp_8)
                           {
                              break loop2;
                           }
                           if(!_loc4_)
                           {
                              break loop2;
                           }
                           §§pop();
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           §§push(_loc2_.getChildIndex(this.m_bitmap) == _loc2_.numChildren - 1);
                           if(!(_loc4_ || Boolean(_loc2_)))
                           {
                              break loop2;
                           }
                        }
                        §§push(!§§pop());
                        break loop2;
                     }
                     _loc2_.removeChild(this.m_bitmap);
                     §§goto(addr0168);
                  }
                  if(§§pop())
                  {
                     break loop3;
                  }
                  addr0168:
                  if(this.m_bitmap.parent == null)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        break;
                     }
                     break loop0;
                  }
                  addr018a:
                  §§push(this);
                  §§push(this.m_time);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().m_time = §§pop();
                  break loop0;
               }
               _loc2_.addChild(this.m_bitmap);
               §§goto(addr018a);
            }
            addr00f3:
            return;
         }
      }
   }
}

