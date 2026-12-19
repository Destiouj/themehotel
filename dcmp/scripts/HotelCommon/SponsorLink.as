package HotelCommon
{
   import Hotel.Objects.Link_Window;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.System;
   
   public class SponsorLink
   {
      
      private static var href:String = "http://gamesfree.com";
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_)
      {
         href = "http://gamesfree.com";
      }
      
      public function SponsorLink()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function Attach(param1:DisplayObject) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            param1.addEventListener(MouseEvent.CLICK,Navigate,false,0,true);
         }
      }
      
      private static function Navigate(param1:Event) : void
      {
         var e:Event;
         var dialog:Link_Window;
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[2] = null;
               if(_loc5_)
               {
                  break;
               }
               §§push(§§newactivation());
            }
            §§pop().§§slot[1] = param1;
            break;
         }
         try
         {
            navigateToURL(new URLRequest(href),"_blank");
         }
         catch(err:SecurityError)
         {
            var _loc3_:* = §§dup(err);
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           §§push(_loc2_);
                           if(!(_loc4_ || Boolean(param1)))
                           {
                              break;
                           }
                           §§pop().§§slot[2] = new Link_Window();
                           if(_loc5_ && Boolean(_loc3_))
                           {
                              break loop3;
                           }
                           while(true)
                           {
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                                 §§push(§§pop().§§slot[2]);
                                 if(_loc5_ && Boolean(SponsorLink))
                                 {
                                    break loop2;
                                 }
                                 §§pop().text_name.text = href;
                                 if(_loc5_)
                                 {
                                    break;
                                 }
                                 §§push(_loc2_);
                                 if(!(_loc4_ || Boolean(SponsorLink)))
                                 {
                                    break loop4;
                                 }
                              }
                              §§push(§§pop().§§slot[2]);
                              if(_loc4_ || Boolean(_loc3_))
                              {
                                 §§pop().copy.addEventListener(MouseEvent.CLICK,function(param1:Event):void
                                 {
                                    System.setClipboard(href);
                                 },false,0,false);
                                 if(_loc4_)
                                 {
                                    break;
                                 }
                                 break loop1;
                              }
                              break loop2;
                           }
                        }
                        §§push(_loc2_);
                        if(_loc4_)
                        {
                           §§push(§§pop().§§slot[2]);
                           break loop2;
                        }
                        break;
                     }
                     §§goto(addr0123);
                  }
                  §§goto(addr0133);
               }
               §§pop().exit.addEventListener(MouseEvent.CLICK,function(param1:Event):void
               {
                  dialog.parent.removeChild(dialog);
               },false,0,false);
               if(_loc4_ || Boolean(_loc3_))
               {
                  break;
               }
               break loop3;
            }
            addr0123:
            e.target.stage.addChild(dialog);
            addr0133:
         }
      }
   }
}

