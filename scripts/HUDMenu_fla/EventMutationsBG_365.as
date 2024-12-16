package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.EventMutationsBG_365")]
   public dynamic class EventMutationsBG_365 extends MovieClip
   {
       
      
      public var MutationType_mc:MovieClip;
      
      public function EventMutationsBG_365()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}
