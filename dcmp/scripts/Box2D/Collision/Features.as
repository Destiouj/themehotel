package Box2D.Collision
{
   public class Features
   {
      
      public var _referenceEdge:int;
      
      public var _incidentEdge:int;
      
      public var _incidentVertex:int;
      
      public var _flip:int;
      
      public var _m_id:b2ContactID;
      
      public function Features()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function set referenceEdge(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            this._referenceEdge = param1;
            if(!_loc3_)
            {
               §§push(this._m_id);
               §§push(this._m_id._key & 0xFFFFFF00);
               if(!_loc3_)
               {
                  §§push(this._referenceEdge);
                  if(!_loc3_)
                  {
                     §§push(§§pop() & 0xFF);
                  }
                  §§push(§§pop() | §§pop());
               }
               §§pop()._key = §§pop();
            }
         }
      }
      
      public function get referenceEdge() : int
      {
         return this._referenceEdge;
      }
      
      public function set incidentEdge(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this._incidentEdge = param1;
            if(_loc2_)
            {
               §§push(this._m_id);
               §§push(this._m_id._key & 0xFFFF00FF);
               if(!(_loc3_ && Boolean(this)))
               {
                  loop0:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this._incidentEdge);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(8);
                           if(_loc3_)
                           {
                              break;
                           }
                           §§push(§§pop() << §§pop());
                           if(_loc3_ && Boolean(param1))
                           {
                              break loop0;
                           }
                        }
                        §§push(65280);
                        break;
                     }
                     §§push(§§pop() & §§pop());
                     break;
                  }
               }
               §§pop()._key = §§pop();
            }
         }
      }
      
      public function get incidentEdge() : int
      {
         return this._incidentEdge;
      }
      
      public function set incidentVertex(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._incidentVertex = param1;
            if(_loc3_)
            {
               §§push(this._m_id);
               §§push(this._m_id._key & 0xFF00FFFF);
               if(!_loc2_)
               {
                  §§push(this._incidentVertex);
                  if(_loc3_ || Boolean(this))
                  {
                     while(true)
                     {
                        §§push(16);
                        if(!_loc2_)
                        {
                           §§push(§§pop() << §§pop());
                           if(!_loc3_)
                           {
                              break;
                           }
                           §§push(16711680);
                        }
                        §§push(§§pop() & §§pop());
                        break;
                     }
                  }
                  §§push(§§pop() | §§pop());
               }
               §§pop()._key = §§pop();
            }
         }
      }
      
      public function get incidentVertex() : int
      {
         return this._incidentVertex;
      }
      
      public function set flip(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this._flip = param1;
               if(_loc3_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            §§push(this._m_id);
            §§push(this._m_id._key & 0xFFFFFF);
            if(!_loc3_)
            {
               §§push(this._flip);
               if(!_loc3_)
               {
                  §§push(§§pop() << 24);
                  if(_loc2_)
                  {
                     §§push(§§pop() & 0xFF000000);
                  }
               }
               §§push(§§pop() | §§pop());
            }
            §§pop()._key = §§pop();
            break;
         }
      }
      
      public function get flip() : int
      {
         return this._flip;
      }
   }
}

