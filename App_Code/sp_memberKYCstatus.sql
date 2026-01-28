--created By: Gaurav Tripathi                
--Created On: 4-Mar-2015                
--Purpose For: Approve & Veryfy Document          
Alter Procedure [dbo].[sp_memberKYCstatus]
@kycType as int=0,                
@status as int=0,                
@loginID as varchar(50)='',            
@fromDate as varchar(50)='',            
@toDate as varchar(50)='',  
@confirmMember as int=0,  
@incentiveReleased as int=0            
as                
begin             --and vm.status=''YES'''  
	Declare @strQuery as nvarchar(max)            
	Declare @sqloutput as NVarchar(max)        
	if(@kycType=0 and @status=1)        
	 begin        
		set @strQuery='select vm.*,statusid=(-1) from vwKYCcomplete vm,member_master mm where vm.regno=mm.regno and vm.regno>2 '        
		if(@todate<> '' And @fromdate <> '')              
			set @strQuery=@strQuery+ ' and Convert(Date,mm.regdate,103)>='''+@fromdate+''' and Convert(Date,mm.regdate,103)<='''+@todate+''''        
		if(@loginID<>'')        
			set @strQuery=@strQuery+' and (mm.loginid='''+@loginID+''' or mm.randomid='''+@loginID+''' )'  
    
		if(@confirmMember=1)  
			set @strQuery=@strQuery+' and mm.confpayno>0'  
		
	 end        
	else if(@kycType=0 and @status=2)        
     begin        
		set @strQuery='select vm.*,statusid=(-1) from vwKYCcomplete vm,member_master mm where vm.regno=mm.regno and vm.regno>2 and vm.status=''NO'''        
		if(@todate<> '' And @fromdate <> '')              
			set @strQuery=@strQuery+ ' and Convert(Date,mm.regdate,103)>='''+@fromdate+''' and Convert(Date,mm.regdate,103)<='''+@todate+''''        
        if(@loginID<>'')        
			set @strQuery=@strQuery+' and (mm.loginid='''+@loginID+'''   or mm.randomid='''+@loginID+''' )'  
    
		if(@confirmMember=1)  
			set @strQuery=@strQuery+' and mm.confpayno>0'    
    end  
	else if(@loginID<>'' and @status=0 and @kycType=0)  
	 begin  
		set @strQuery='select vm.* from vwMemberKycStatus vm where  vm.regno>2 and (vm.loginid='''+@loginID+''' or vm.randomid='''+@loginID+''' )'  
    
	end    
	else        
	begin        
		if(@kycType<>0 and @status<>0)        
		 begin        
			if(@kyctype=6 and @status=1)        
			 begin        
				set @strQuery='select vm.*,statusid=(-1),kycpartid=(1),kycpart=''Payout Release'',cstatus=''YES'', mm.loginid,name=(mm.fname+'' ''+isnull(mm.lname,'''')) from vwpayoutrelease vm,member_master mm where vm.regno=mm.regno and vm.regno>2 and vm.status=''YES'''        
				if(@todate<> '' And @fromdate <> '')              
					set @strQuery=@strQuery+ ' and Convert(Date,mm.regdate,103)>='''+@fromdate+''' and Convert(Date,mm.regdate,103)<='''+@todate+''''        
				if(@loginID<>'')        
					set @strQuery=@strQuery+' and ( mm.loginid='''+@loginID+'''   or mm.randomid='''+@loginID+''' )'  
				if(@confirmMember=1)  
					set @strQuery=@strQuery+' and mm.confpayno>0'    
			 end        
			ELSE IF(@kyctype=6 and @status=2)        
			 BEGIN        
				set @strQuery='select vm.*,statusid=(-1),kycpartid=(1),kycpart=''Payout Release'',cstatus=''NO'',mm.loginid,name=(mm.fname+'' ''+isnull(mm.lname,'''')) from vwpayoutrelease vm,member_master mm where vm.regno=mm.regno and vm.regno>2 and vm.status=''NO'''        
				if(@todate<> '' And @fromdate <> '')              
					set @strQuery=@strQuery+ ' and Convert(Date,mm.regdate,103)>='''+@fromdate+''' and Convert(Date,mm.regdate,103)<='''+@todate+''''        
				if(@loginID<>'')        
					set @strQuery=@strQuery+'  and ( mm.loginid='''+@loginID+'''   or mm.randomid='''+@loginID+''' )'   
      
				if(@confirmMember=1)  
					set @strQuery=@strQuery+' and mm.confpayno>0'    
			 END        
			else        
             begin           
				set @strQuery='select vm.* from vwMemberKycStatus vm,member_master mm where  vm.regno=mm.regno and vm.regno>2'        
				if(@todate<> '' And @fromdate <> '')        
					set @strQuery=@strQuery+ ' and Convert(Date, vm.regdate,103)>='''+@fromdate+''' and Convert(Date, vm.regdate,103)<='''+@todate+''''        
				if(@loginID<>'')        
					set @strQuery=@strQuery+' and  ( vm.loginid='''+@loginID+''' or vm.randomid='''+@loginID+''' )'        
				if(@status>=2)          
				 begin          
					if(@kyctype<>0)             
					set @strQuery=@strQuery+ ' and kycpartid in(0,'''+cast(@kyctype as varchar(50))+''' )'         
				 end          
				else          
				 begin          
					if(@kyctype<>0)             
						set @strQuery=@strQuery+ ' and kycpartid='''+cast(@kyctype as varchar(50))+''''          
				 end  
				if(@confirmMember=1)  
					set @strQuery=@strQuery+' and mm.confpayno>0'  
				if(@status=1)             
					set @strQuery=@strQuery+ ' and statusid>=6 and statusid<>7'            
				if(@status=2)             
					set @strQuery=@strQuery+ ' and statusid in (2,1)'            
				if(@status=3)             
					set @strQuery=@strQuery+ ' and statusid=3'            
				if(@status=4)             
					set @strQuery=@strQuery+ ' and statusid=4 and statusid<>7'             
				if(@status=6)       
					set @strQuery=@strQuery+ ' and statusid=6 and statusid<>7'   
				if(@incentiveReleased=1)  
					set @strQuery=@strQuery+' and vm.regno in (select distinct regno from member_payout where payabletotal>0)'  
			 end          
         end        
		else
		 Begin	
			set @strQuery='select vm.*,statusid=(-1) from vwKYCcomplete vm,member_master mm where vm.regno=mm.regno and vm.regno>2 '        
			if(@todate<> '' And @fromdate <> '')              
				set @strQuery=@strQuery+ ' and Convert(Date,mm.regdate,103)>='''+@fromdate+''' and Convert(Date,mm.regdate,103)<='''+@todate+''''        		
		 End			
	 end  
	EXECUTE sp_executesql @strQuery,@sqloutput out                
	end   
--exec sp_memberKYCstatus