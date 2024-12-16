package HUDMenu_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.dotLoop_175")]
   public dynamic class dotLoop_175 extends MovieClip
   {
       
      
      public function dotLoop_175()
      {
         super();
         addFrameScript(0,this.frame1,3,this.frame4);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame4() : *
      {
         dispatchEvent(new Event("animationComplete"));
      }
   }
}
