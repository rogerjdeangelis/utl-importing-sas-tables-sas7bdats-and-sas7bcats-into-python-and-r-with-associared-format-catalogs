/* Adapted from utl-importing-sas-tables-sas7bdats-and-sas7bcats-into-python-and-r-with-associared-format-catalogs.sas
   Original hardcoded libname tmp "c:/temp"; -> redirected to ./work (relative, bundle-local).
   Core logic (proc format value $sex, and the tmp.have data step off sashelp.class with
   labels + format assignment) is unchanged from the author's script. */

libname tmp "./work";

options fmtsearch=(tmp.formats);

proc format lib=tmp.formats;
  value $sex
    "M" = "Male"
    "F" = "Female"
;quit;

proc format lib=tmp.formats fmtlib;
 select $sex;
run;quit;

options validvarname=upcase;
data tmp.have(label="Math Class Students");
  label
      name    ="Student Name  "
      age     ="Student Age   "
      sex     ="Student Gender   "
      height  ="Student Height in"
      weight  ="Student Weight lbs"
;
  set sashelp.class(obs=4);
  format sex $sex.;
run;quit;

proc print data=tmp.have label;
run;

proc contents data=tmp.have varnum;
run;
