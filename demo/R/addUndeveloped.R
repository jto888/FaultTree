# addUndeveloped.R
# copyright 2015-2017, openreliability.org
#
#    This program is free software: you can redistribute it and/or modify
#    it under the terms of the GNU General Public License as published by
#    the Free Software Foundation, either version 3 of the License, or
#    (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU General Public License for more details.
#
#    You should have received a copy of the GNU General Public License
#    along with this program.  If not, see <http://www.gnu.org/licenses/>.

addUndeveloped<-function(DF, at, prob=0, tag="", label="", name="", name2="", description="")  {

		if(!test.ftree(DF)) stop("first argument must be a fault tree")

	at <- tagconnect(DF, at)

	if(label!="")  {
		if(any(DF$Name!="") || any(DF$Name2!="")) {
			stop("Cannot use label once name convention has been established.")
		}
	}
	if(any(DF$Label!="")) {
		if(name!="" || name2!="") {
			stop("Cannot use name convention once label has been established.")
		}
	}
	
  tp <- 6
  

## This limit is used to supress probability display only for undeveloped events
##  with no or zero probability estimate. var llim=1e-25 has been hard coded in the html code.
 if(.Machine$double.xmin < 1e-26){
	  if(prob==0) prob=1e-26
  }else{
  warning("Undeveloped node with zero probability will be entirely suppressed from graphics")
  }
  
	info<-test_and_set_parent_condition_and_display(DF, at, tp, display_under)
	thisID<-info[1]
    parent<-info[2]
    gp<-info[3]
    condition<-info[4]

  if(prob<0 || prob>1)  {stop("probability entry must be between zero and one")}

	tag <- assure_valid_tag(tag, DF$Tag, prefix = "E_", id = thisID)

  Dfrow<-data.frame(
    ID=	thisID	,
    GParent=	gp	,
    Tag=	tag	,
    Type=	tp	,
    CFR=	-1	,
    PBF=	prob	,
    CRT=	-1	,
    MOE=	0	,
    Condition=	condition,
    Cond_Code=	0,
    EType=	0	,
    P1=	-1	,
    P2=	-1	,
	Collapse=	0	,
	Label=	label	,
    Name=	name	,
    Name2=	name2	,
    CParent=	at	,
    Level=	DF$Level[parent]+1	,
    Description=	description	,
    UType=	0	,
    UP1=	0	,
    UP2=	0
 #   Collapse = FALSE
  )


  DF<-rbind(DF, Dfrow)
  DF
}

