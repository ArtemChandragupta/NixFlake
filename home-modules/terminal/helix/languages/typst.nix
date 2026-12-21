{

programs.helix.languages = {
  language = [
    {
      name = "typst";
      roots = [ "main.typ" ];
    }
  ];

  language-server.tinymist.config = {
    typstExtraArgs = [ "main.typ" ]; # maybe set this in projects
    exportPdf = "onType";
  };
};

}
