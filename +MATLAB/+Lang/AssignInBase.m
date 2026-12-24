%[text] 将当前工作区变量批量迁移到基础工作区
%[text] ## 语法
%[text] ```matlabCodeExample
%[text] MATLAB.Lang.AssignInBase;
%[text] %将当前工作区变量全部迁移到基础工作区
%[text] 
%[text] MATLAB.Lang.AssignInBase(Var1,Var2,…);
%[text] %将指定的变量迁移到基础工作区
%[text] ```
%[text] ## 输入参数
%[text] Var1,Var2,…，要迁移的变量。必须是直接指定当前工作区中的已有变量本身，不是变量名字符串，也不能是任何经过运算的表达式。
%[text] **See also** [assignin](<matlab:doc assignin>)
function AssignInBase(varargin)
for V=1:nargin
	assignin('base',inputname(V),varargin{V});
end
end

%[appendix]{"version":"1.0"}
%---
