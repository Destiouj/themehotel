package FGKit.Graphics
{
   import flash.display.BitmapData;
   import flash.errors.IllegalOperationError;
   import flash.geom.Rectangle;
   
   public class BitmapAtlas
   {
      
      private var m_emptyBitmap:Object;
      
      private var m_curX:int = 0;
      
      private var m_curY:int = 0;
      
      private var m_nextY:int = 0;
      
      private var m_width:int;
      
      private var m_height:int;
      
      private var m_bitmaps:Vector.<BitmapData>;
      
      public function BitmapAtlas(param1:int, param2:int)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.m_bitmaps = new Vector.<BitmapData>();
               if(_loc3_)
               {
                  break;
               }
            }
            super();
            if(!_loc3_)
            {
               this.m_width = param1;
               if(!_loc3_)
               {
                  break;
               }
            }
            §§goto(addr0063);
         }
         this.m_height = param2;
         addr0063:
      }
      
      private function AddAtlas() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            this.m_bitmaps.push(new BitmapData(this.m_width,this.m_height,true,0));
         }
      }
      
      public function AllocateBitmap(param1:int, param2:int) : Object
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(this.m_bitmaps.length == 0)
            {
               this.AddAtlas();
               if(_loc4_)
               {
                  break;
               }
            }
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  §§push(param1);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(this.m_width);
                     if(_loc4_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     while(true)
                     {
                        §§push(§§pop() > §§pop());
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           if(_temp_5)
                           {
                              break;
                           }
                           if(_loc4_)
                           {
                              break;
                           }
                        }
                        §§pop();
                        §§push(param2);
                        if(_loc5_ || Boolean(param2))
                        {
                           §§push(this.m_height);
                           if(!_loc4_)
                           {
                              §§push(§§pop() > §§pop());
                              break;
                           }
                           break loop2;
                        }
                     }
                     if(§§pop())
                     {
                        throw new IllegalOperationError();
                     }
                     §§push(this.m_curX);
                     if(!(_loc5_ || Boolean(param1)))
                     {
                        break loop1;
                     }
                  }
                  §§push(param1);
                  if(_loc4_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc4_ && Boolean(param2)))
                  {
                     §§push(this.m_width);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        while(true)
                        {
                           if(§§pop() > §§pop())
                           {
                              this.m_curX = 0;
                              this.m_curY = this.m_nextY;
                              if(_loc4_)
                              {
                                 break;
                              }
                           }
                           §§push(this.m_curY);
                           break loop1;
                        }
                        addr0118:
                        this.m_nextY = 0;
                        §§goto(addr011e);
                     }
                     §§goto(addr0103);
                  }
                  addr0103:
                  if(§§pop() > §§pop())
                  {
                     this.AddAtlas();
                     this.m_curX = 0;
                     break loop0;
                  }
                  addr011e:
                  var _loc3_:Rectangle = new Rectangle(this.m_curX,this.m_curY,param1,param2);
                  while(true)
                  {
                     if(_loc5_)
                     {
                        this.m_curX += param1;
                        if(!_loc5_)
                        {
                           break;
                        }
                     }
                     this.m_nextY = Math.max(this.m_nextY,this.m_curY + param2);
                     break;
                  }
                  return {
                     "bitmap":this.m_bitmaps[this.m_bitmaps.length - 1],
                     "rect":_loc3_
                  };
                  §§push(this.m_height);
               }
               §§goto(addr00ff);
            }
            §§push(param2);
            break loop2;
         }
         this.m_curY = 0;
         §§goto(addr0118);
      }
      
      public function GetEmptyBitmap() : Object
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || Boolean(_loc2_))
            {
               if(this.m_emptyBitmap != null)
               {
                  break;
               }
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_emptyBitmap = this.AllocateBitmap(1,1);
            break;
         }
         return this.m_emptyBitmap;
      }
      
      public function GetAtlasBitmaps() : Vector.<BitmapData>
      {
         return this.m_bitmaps;
      }
   }
}

