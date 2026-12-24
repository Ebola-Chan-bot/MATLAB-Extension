%[text] 为图形对象及其所有子对象应用可缩放的样式表
%[text] ## 语法
%[text] ```matlabCodeExample
%[text] MATLAB.Graphics.ApplyStyles(StyleSheet);
%[text] %为所有图形对象应用样式表
%[text] 
%[text] MATLAB.Graphics.ApplyStyles(StyleSheet,Graphics);
%[text] %为指定的图形对象及其子对象应用样式表
%[text] 
%[text] MATLAB.Graphics.ApplyStyles(___,Scale);
%[text] %与上述任意语法组合使用，应用缩放的样式表
%[text] ```
%[text] ## 输入参数
%[text] #### StyleSheet table，样式表，一行一个样式
%[text] 必须包含以下列：
%[text] - PropertyName(:,1)string，属性名称
%[text] - PropertyValue(:,1)cell，属性值 \
%[text] 以下两列至少包含其一：
%[text] - Class(:,1)string，图形对象的类型，使用missing表示不限定类型
%[text] - Tag(:,1)string，图形对象的标签，使用missing表示不限定标签 \
%[text] 以下列可选包含
%[text] - ScalePower(:,1)，指示缩放时应采用的乘幂，默认missing，表示该样式不接受缩放 \
%[text] #### Graphics matlab.graphics.Graphics，要应用样式的图形对象
%[text] #### Scale(1,1)=1，缩放倍率
function ApplyStyles(StyleSheet,varargin)
Graphics={};
Scale=1;
for V=1:numel(varargin)
	Arg=varargin{V};
	if isreal(Arg)
		Scale=Arg;
	else
		Graphics={Arg};
	end
end
StyleSheet{:,setdiff(StyleSheet.Properties.VariableNames,["Class","Tag","ScalePower"])}=missing;
LogicalMatrix=ismissing(StyleSheet{:,["Class","Tag","ScalePower"]});
LogicalMatrix(:,3)=~LogicalMatrix(:,3);
NumStyles=height(StyleSheet);
for G=reshpae(findobj(Graphics{:}),1,[])
	for S=1:NumStyles
		if (LogicalMatrix(S,1)||isa(G,StyleSheet.Class(S)))&&(LogicalMatrix(S,2)||any(G.UserData==StyleSheet.Tag(S)))
			PropertyValue=StyleSheet.PropertyValue{S};
			if LogicalMatrix(S,3)
			end
		end
	end
end
end

%[appendix]{"version":"1.0"}
%---
