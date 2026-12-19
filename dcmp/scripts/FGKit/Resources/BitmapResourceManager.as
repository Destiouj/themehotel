package FGKit.Resources
{
   import FGKit.Graphics.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BitmapResourceManager
   {
      
      private static const ResourceNotFound_png:Class;
      
      private static var m_instance:BitmapResourceManager;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         ResourceNotFound_png = BitmapResourceManager_ResourceNotFound_png;
      }
      
      private var m_resources:Dictionary;
      
      private var m_resourceNotFound:Bitmap;
      
      public function BitmapResourceManager()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && _loc1_))
            {
               super();
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
               this.m_resources = new Dictionary();
               if(!_loc1_)
               {
                  break;
               }
            }
            this.m_resourceNotFound = new Bitmap(new ResourceNotFound_png().bitmapData);
            break;
         }
      }
      
      public static function Instance() : BitmapResourceManager
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  §§push(m_instance);
                  if(!(_loc2_ || _loc1_))
                  {
                     break;
                  }
                  if(§§pop() != null)
                  {
                     break loop0;
                  }
                  if(_loc1_)
                  {
                     break loop0;
                  }
               }
               m_instance = new BitmapResourceManager();
               break loop0;
            }
            return §§pop();
         }
         §§push(m_instance);
         break loop1;
      }
      
      public function RegisterResource(param1:String, param2:BitmapData, param3:Rectangle = null, param4:int = 0) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(_loc5_)
         {
            this.RegisterResourceArray(param1,param2,param3,1);
         }
      }
      
      public function RegisterResourceArray(param1:String, param2:BitmapData, param3:Rectangle, param4:int, param5:int = 0, param6:int = 0) : void
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc8_:Bitmap = null;
         var _loc9_:* = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         for(; _loc7_ < param4; _loc7_++)
         {
            _loc8_ = new Bitmap(param2,param3,param5);
            if(_loc12_ || Boolean(param3))
            {
               §§push(param1);
               if(_loc12_ || Boolean(param3))
               {
                  §§push(§§pop().toLowerCase() + "#");
                  if(!_loc11_)
                  {
                     while(true)
                     {
                        §§push(_loc7_);
                        if(_loc12_)
                        {
                           §§push(§§pop() + (§§pop() + param6));
                           if(!(_loc11_ && Boolean(param2)))
                           {
                              §§push(§§pop() + "#");
                              if(!_loc12_)
                              {
                                 break;
                              }
                           }
                           §§push(param5);
                        }
                        §§push(§§pop() + §§pop());
                        break;
                     }
                  }
                  §§push(§§pop());
               }
               _loc9_ = §§pop();
               this.m_resources[_loc9_] = _loc8_;
               if(!(_loc11_ && Boolean(param1)))
               {
                  if(param3 == null)
                  {
                     continue;
                  }
                  _loc10_ = param3.width;
                  if(!_loc11_)
                  {
                     param3.left += _loc10_;
                  }
               }
            }
            param3.right += _loc10_;
         }
      }
      
      public function GetResource(param1:String, param2:int = 0, param3:int = 0) : Bitmap
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc6_:* = null;
         var _loc7_:Bitmap = null;
         var _loc8_:Bitmap = null;
         §§push(param1);
         if(!(_loc10_ && Boolean(param3)))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(§§pop().toLowerCase() + "#");
                  if(_loc9_)
                  {
                     §§push(param2);
                     if(!(_loc9_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     if(!_loc9_)
                     {
                        break loop0;
                     }
                     §§push(§§pop() + "#");
                     if(!(_loc9_ || Boolean(this)))
                     {
                        break loop0;
                     }
                  }
                  §§push(param3);
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
         }
         var _loc4_:* = §§pop();
         while(true)
         {
            var _loc5_:Bitmap = this.m_resources[_loc4_];
            if(_loc5_ == null)
            {
               if(!(_loc9_ || Boolean(param3)))
               {
                  break;
               }
               §§push(param1.toLowerCase() + "#");
               if(_loc9_ || Boolean(this))
               {
                  §§push(§§pop() + param2);
                  if(_loc9_)
                  {
                     §§push(§§pop() + "#0");
                  }
               }
               _loc6_ = §§pop();
               if(_loc10_)
               {
                  break;
               }
               _loc7_ = this.m_resources[_loc6_];
               if(_loc7_ != null)
               {
                  _loc8_ = new Bitmap(_loc7_.GetBitmapData(),null,param3);
                  if(!_loc10_)
                  {
                     this.m_resources[_loc4_] = _loc8_;
                     if(_loc9_ || Boolean(this))
                     {
                        return _loc8_;
                     }
                  }
               }
            }
            var _temp_9:* = _loc5_;
            §§push(_temp_9);
            if(!_temp_9)
            {
               §§pop();
               break;
            }
            §§goto(addr0136);
         }
         addr0136:
         return §§pop();
      }
   }
}

