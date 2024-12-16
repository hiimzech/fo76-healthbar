package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.healthBarFriendly_130")]
   public dynamic class healthBarFriendly_130 extends MovieClip
   {
       
      
      public function healthBarFriendly_130()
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
