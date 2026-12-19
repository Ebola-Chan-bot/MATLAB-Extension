埃博拉酱的MATLAB扩展工具箱，提供一系列MATLAB内置函数所欠缺，但却常用的增强功能。还替官方修复了许多内置函数的bug。

个别功能最高要求 MATLAB R2025a 版本才能正常工作，但低版本一般可以运行大部分功能。

[![View 埃博拉酱的 MATLAB 扩展 Extension on File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://ww2.mathworks.cn/matlabcentral/fileexchange/96344-matlab-extension)
# 目录
本工具箱中所有函数均在`MATLAB`命名空间下，使用前需`import`。
- [+MATLAB](#matlab)
	- [+Containers](#containers) 实现多种STL容器
	- [+Database](#database) MariaDB JDBC 数据库相关操作
	- [+DataFun](#datafun) 数值统计操作
	- [+DataTypes](#datatypes) 元胞、表格、结构等特殊容器类型的复杂操作
	- [+ElFun](#elfun) 数值变换
	- [+ElMat](#elmat) 数组形状变换
	- [+General](#general) 变量、路径、工作区操作
	- [+Graphics](#graphics) 图窗和绘图操作
	- [+Images](#images) 图像颜色和矩阵变换
	- [+IO](#io) 文件和ZIP档案操作
	- [+IOFun](#iofun) 文件、网络、内存读写相关
	- [+Lang](#lang) 函数使用、定义、异常工具、语言功能
	- [+MixIn](#mixin) 索引相关功能
	- [+Ops](#ops) 逻辑和集合操作
	- [+PolyFun](#polyFun) 插值与拟合
	- [+Project](#project) 工程相关
	- [+RandFun](#randfun) 随机概率分布洗牌
	- [+SpecFun](#specfun) 穷举、椭圆周长
	- [+SupportPkg](#supportpkg) 一键获取MATLAB硬件支持包
	- [+UITools](#uitools) 文件打开和保存对话框
	- 还有一些尚未归类的工具函数直接放在MATLAB命名空间下

每个代码文件内部都有详细文档，可以用doc命令查看，此处仅列出函数签名和类功能简介。
# +MATLAB
函数
```MATLAB
%在系统浏览器中打开附加功能资源管理器
function BrowseAddonsExplorer

%猜密码游戏
function Guesses = GuessPassword(Conditions)

%内置imread的升级版，额外支持WebP格式图像
function varargout = ImRead(varargin)

%返回当前MATLAB在Windows注册表中显示的版本。例如，R2026b返回26.2。
function V = MatlabRegistryVersion

%暂停执行MATLAB，不可中止
function Pause(varargin)

%将数值转换为具有指定有效位数的定点计数法字符串
function Fixedpoints = SignificantFixedpoint(Numbers,Significance)

%求解最优单隐层
function [HiddenInput,HiddenOutput] = SingleHiddenLayer(Input,Output,HiddenSize)

%抢夺被占用的串口
function [SP,PID] = SnatchSerialport(Port,Baudrate,NameValues)

%在不破坏图连通性的前提下尝试移除节点（Try to remove the node without breaking graph connectivity）
function Graph = TtrtnWbgc(Graph,ToRemove)
```
## +Containers
```MATLAB
classdef IndexMap
	% IndexMap是一种自动分配键的映射
end
classdef(Abstract)IQueue
	% 表示对象的先进先出集合。
end
classdef Queue
	%MALTAB.Containers.IQueue的简单基本实现
end
classdef Set
	%STL风格的集合实现
end
classdef Stack
	%STL风格的先进后出栈实现，但不要求栈中对象具有相同的数据类型
end
classdef StlQueue
	%STL风格的先进先出队列实现，但不要求队列中对象具有相同的数据类型
end
classdef Vector
	%STL风格的向量实现
end
```
## +Database
```MATLAB
%修改表列排序规则
function AlterCollate(Connection,Collate,TableName,ColumnName)

%将 MATLAB datetime 转换为java.sql.Timestamp
function Timestamp = DatetimeToTimestamp(Datetime)

%将指定数据库整个下载导出到.mat文件
function Dump(Connection,FilePath)

%建立一个MariaDB数据库的连接
function Connection=MariaDB(varargin)

%数据库的关系图
function RG = RelationGraph(Connection,options)

%将java.sql.ResultSet转换为 MATLAB table
function Table = ResultSetToTable(ResultSet,ColumnsOfInterest)

%构造 SQL SELECT 语句并查询
function Result = Select(Connection,Columns,From,options)

%为指定数据库安装MATLAB扩展
function SetupMatlab(Connection,Operation)

%根据主键更新或插入数据
function UpdateByPrimary(Connection,TableName,UpdateTable)

%将数据库表某一VARCHAR列转换为ENUM类型
function VarcharToEnum(Connection,TableName,ColumnName)
```
## +DataFun
```MATLAB
%张量协方差
function Covariance=Cov(Tensor,SampleDimension,FeatureDimension)

%根据多元高斯分布的协方差计算联合和分摊信息熵（比特）
function [JointEntropy,FeatureEntropy]=CovarianceToEntropy(Covariance,FeatureA,FeatureB)

%内置findgroups的升级版，支持任意数组类型，并可以指定拆分维度，missing类值视为相等的有效数据
function [G,ID] = FindGroupsN(Collection,Dimension)

%估计高斯采样张量的联合信息熵
function Entropy = JointEntropyGaussian(Tensor,FeatureDimensions,SampleDimensions)

%返回数组的最大值以及所在的坐标。
function [Value,varargout] = MaxSubs(Data,Dimensions,K)

%一次性高效算出数据沿维度的平均值和标准误
function [Mean,SEM]=MeanSem(Data,Dimensions)

%合并表中具有重复键值的列
function Table = MergeDuplicateKeys(Table,KeyColumns,MergeMethod)

%返回数组的最小值以及所在的坐标。
function [Value,varargout] = MinSubs(Data,Dimensions,K)

%多元正态分布信息量
function Information=MultivariateNormalInformation(Information)

%数组元素沿指定维度的缩放范围
function Array = Rescale(Array,LowerBound,UpperBound,Dimensions)

%Ledoit–Wolf shrinkage 协方差估计函数
function Covariance=ShrinkageCov(Tensor,SampleDimension,FeatureDimension)

%搜索数值序列的拐点
function [TurningPoints,DifferentiatedRank,SmoothLevel] = TurningPoint(Data,NumPoints)

%在任意维度上计算互相关
function [C,Lag] = XCorr(X,Y,Dimensions)
```
## +DataTypes
类
```MATLAB
classdef ArrayBuilder
	%数组累加器
end
classdef ArrayType
	%枚举MATLAB所有基本数据类型
end
classdef EventLogger
	%事件记录器，类似于秒表
end
classdef InsertiveTable
	%支持高效插入的表
end
classdef NDTable
	%N维表格，相当于支持字符串索引的N维数组
end
```
函数
```MATLAB
%内置arrayfun的升级版，支持指定维度、单一维度隐式扩展和返回数组自动拼接
function varargout=ArrayFun(Function,Arguments,options)

%cell2mat的升级版，强力拼接任意数据类型
function Cells = Cell2Mat(Cells)

%将MATLAB.DataTypes.Serialize序列化的字节反序列化回MATLAB数据类型
function Data = Deserialize(Bytes)

%取对一个文件夹下所有满足给定文件名模式的文件的绝对路径，对它们执行函数
function varargout = FolderFun(Function,Directory,options)

%检查表中所有全等的列，将它们合并成一列
function Table = MergeCongruentColumns(Table)

%将多个结构体标量按字段合并，重复的字段将取第一个值
function Merged = MergeStructs(varargin)

%按照键列合并表
function Merged = MergeTables(KeyColumns,varargin)

%重复多次调用函数，为每个重复参数生成一个返回值
function varargout = RepeatingFun(Function,Arguments)

%将对象数组转换为表，一个属性一列
function Table = Object2Table(Objects,varargin)

%对内联表查询进行图论优化
function [OptimizedTables,TableGraph] = OptimizeQueryGraph(Tables,ColumnsOfInterest,Flags)

%对多张表格实施类似于 SQL SELECT 的查询操作
function ResultTable = Select(varargin)

%将任意MATLAB类型数据序列化为int8列向量
function Bytes = Serialize(Data,Dimensions)

%内置typecast的升级版，支持多维数组，需指定转换维度
function Y = TypeCast(X,Type,Dimension)

%内置varfun的魔改版，支持多个输入输出
function varargout = VarFun(Function,varargin)
```
## +ElFun
```MATLAB
%计算两个N维空间向量的夹角弧度
function A=AngleND(varargin)

%将有限的整数资源按照权重尽可能公平分配
function Allocation = IntegerAllocate(Resources,Weights)
```
## +ElMat
```MATLAB
%内置cat函数的魔改版，可以给不兼容数组自动剪除尾数
function Array = CutCat(Dimension,varargin)

%内置find的魔改版，支持在多维数组上的任意维度查找非零值所在的位置，在其它维度上独立执行。
function [Index,NonZeros] = Find(Array,NumToFind,Dimensions,Last)

%内置flip函数的升级版，支持同时翻转多个维度
function A = Flip(A,Dimensions)

%内置isequaln的升级版，支持任意数组类型，并可以指定比较维度，返回逻辑数组
function Equal = IsEqualN(A,B,Dimensions)

%支持任意维度数组的linspace
function Sequence = LinSpace(Start,End,Number,Dimension)

%根据维度顺序和尺寸，生成自定义的下标转线性索引数组
function ActualIndexArrayByArbitrarySubs = OrderedDimensionSize2IndexArray(DimensionSize,DSOrderArbitrary,options)

%根据维度顺序和尺寸，生成自定义的线性索引转下标向量
function varargout = OrderedDimensionSize2SubsVectors(DimensionSize,DSOrderArbitrary,options)

%内置cat函数的魔改版，可以给不兼容数组自动补全空值
function Array = PadCat(Dimension,Arrays,options)

%内置rot90函数的升级版，支持指定任意两个维度组成的旋转平面
function A = Rot90(A,varargin)

%内置transpose函数的升级版，支持转置任意两个维度
function A = Transpose(A,DimPair)

%通过重复维度来统一数组的尺寸
function varargout = UniformSize(varargin)
```
## +General
函数
```MATLAB
%列出所有MATLAB官方API的搜索路径
function Paths = BuiltinPaths

%内置cd函数的升级版，支持打开目录选择对话框要求用户手动选择当前目录
function OldDirectory = CD(NewDirectory)

%内置javaaddpath的升级版，自动添加目录下的所有jar
function JavaAddPath(Paths)

%内置load函数的魔改版，取消适用场合限制，支持直接输出变量
function varargout = Load(Path,VariableName)

%重启MATLAB
function Restart

%内置save函数的魔改版，采用名称值参数保存变量，可以在parfor循环中使用。
function Save(MatPath,Variable)

%在工作区或复合变量中搜索变量名、结构体字段、表格列或对象属性
function Paths = SearchNames(Names,Parent)

%确认Java路径已添加到静态路径列表
function Exist=StaticJavaPath(Path,Reset)

%解决内置which找不到包内类下成员方法的问题
function Path = Which(varargin)
```
类
```MATLAB
classdef PathManager<handle
	%搜索路径管理系统
end
classdef Pointer<uint64
	%分配和读写C++内存指针
end
classdef SharedPtr<handle
	%将引用计数智能指针回绕在动态分配的对象周围。
end
```
## +Graphics
函数
```MATLAB
%设置当前图窗的纵横比
function Fig=FigureAspectRatio(HorizontalProportion,VerticalProportion,varargin)

%获取图形对象隶属的Y轴
function YAxis=GetYAxis(GObjects)

%绘制跟随曲线方向的箭头
function Arrows = LineFollowingArrow(XYCoordinates,options)

%绘制多条误差阴影线图
function Patches=MultiShadowedLines(Y,ShadowHeights,FaceAlpha,options)

%创建带有可自定义文本的嵌套饼状图
function fig = NestedPie(C, options)

%根据输入的图形对象，返回一个尽可能不遮挡图形的图例位置
function Location=OptimizedLegendLocation(GObjects)

%为条形图、误差条或线图之间添加统计显著性标识
function [Lines,Texts]=PLine(Descriptors)

%对PLine进行重新微调
function PLineRetune(Lines,Texts)

%在指定位置为坐标区绘制比例尺
function Ax=ScaleBar(Position,Ax,options)

%统一各坐标区的XYZC轴范围
function varargout=UnifyAxesLims(Axes,varargin)

%列出内置作图函数允许使用的Marker字符
function VMC = ValidMarkerChars(Index)

%Venn图，支持双圈或三圈
function [Circles,Texts]=Venn(Tensor,varargin)
```
类
```MATLAB
classdef Window<handle
	%创建一个全透明Windows窗口，可以在其上显示图像
end
```
## +Images
```MATLAB
%由点集Input到点集Output的N维齐次射影（透视）映射矩阵
function Projection = ProjectiveMap(Input,Output)

%将任意维度的RGB图像转换为灰度图
function Image = Rgb2Gray(Image,Dimension)
```
## +IO
函数
```MATLAB
%关闭指定进程ID的指定句柄
function CloseHandle(Handle,ProcessId)

%调用 Win32 ShellAPI 执行可撤销的批量文件复制
function AnyOperationCanceled = CopyFile(Source,Destination)

%调用 Win32 ShellAPI 执行可撤销的批量文件、目录删除
function AnyOperationCanceled=Delete(Paths,Flags)

%查找占用指定文件、目录或串口的进程和句柄。
function [Handle,ProcessId]=FindLocking(FilePath)

%创建 Windows lnk 快捷方式
function LnkShortcut(varargin)

%向文件ID输出一行日志。
function LogF(FileID,Format,varargin)

%调用 Win32 ShellAPI 执行可撤销的批量文件移动
function AnyOperationCanceled = MoveFile(Source,Destination)
```
类
```MATLAB
classdef ZipFileReader
	%ZIP文件批量读入器，直接从ZIP档案中读入，不会向磁盘写出解压文件
end
classdef ZipReader
	%ZIP档案读入器。不同于内置unzip，本类支持直接读入ZIP档案中的文件字节（解压后的），而不需要将其解压到文件。
end
```
## +IOFun
函数
```MATLAB
%将一列分隔符字符串的前几个字段读出为表格或时间表
function Table = DelimitedStringsToTable(Strings,FieldNames,Delimiter,options)

%批量重命名.mat文件中的变量
function MatVariableRename(OldNames,NewNames,MatPaths)

%发送喵提醒
function SendMeowAlert(MeowCode)
```
类
```MATLAB
classdef File<handle
	%使用 Win32 API 的文件读写操作，比MATLAB内置文件操作更灵活丰富
end
classdef MemoryMapping<handle
	%使用 Win32 API 操作内存映射文件
end
```
## +Lang
函数
```MATLAB
%为MATLAB安装补丁，修复已知bug
function BugList = BuiltinBugFix(Command,RestartDisposition)

%收集无法返回的过程值
function Value = Capture(Value,Receiver,Property)

%使得当前MATLAB进程崩溃
function Crash

%根据验证函数将输入的Varargin分发到输出变量
function varargout = DistributeVararginByValidation(Varargin,ValidationFun,DefaultFun)

%获取函数的第N个输出
function varargout = GetNthOutputs(Function,OutputIndices)

%设置或查询全局缓存键值对
function Value = GlobalCache(Key,Value)

%内置input函数的增强版，取消适用场合限制
function X = Input(varargin)
```
类
```MATLAB
classdef IEnumerableException
	%可枚举异常，提供一种方便的异常接口类
end
classdef MException
	%内置MException的扩展，支持更灵活的构造和额外的Detail属性
end
classdef Mutex
	%互斥锁，防止资源被重复访问
end
classdef Optional
	%一个值的句柄容器，可选为空。
end
classdef Owner
	%为句柄对象指定一个所有者，托管其生命周期
end
classdef Referable
	%为值创建引用源，然后可以创建同步更改的引用
end
```
## +MixIn
```MATLAB
%在不方便使用花括号索引的语境下通过函数调用实现花括号索引
function varargout = BraceReference(Object,varargin)

%在不方便使用点索引赋值的语境下通过函数调用实现点索引赋值
function Object = DotAssign(Object,Index,Value)

%在不方便使用点索引的语境下通过函数调用实现点索引
function Value = DotReference(Object,Index)
```
## +Ops
函数
```MATLAB
%内置ismember的升级版，支持任意数组类型，并可以指定拆分维度，missing类值视为相等的有效数据
function [IsIn,Location] = IsMemberN(Target,Source,Dimension)

%维度化的逻辑赋值
function Array = LogicalAssign(Array,Logical,Value)

%内置setdiff的升级版，支持任意数组类型，并可以指定拆分维度，missing类值视为相等的有效数据
function [Diff,IA] = SetDiffN(SetA,SetB,Dimension)

%内置union的升级版，支持任意数组类型，并可以指定拆分维度，missing类值视为相等的有效数据，还能同时合并多个集合
function USet = UnionN(Dimension,varargin)

%内置unique的升级版，支持任意数组和表格类型，并可以指定拆分维度，missing类值视为相等的有效数据
function [Set,InputIndex,UniqueIndex] = UniqueN(Set,varargin)
```
类
```MATLAB
classdef Pipeline
	%实现管线|运算符
end
```
## +PolyFun
```MATLAB
%斐波那契插值
function QueryValues = FibonacciInterp(QueryIndices,ReferenceValues,ReferenceIndices)

%内置polyfit的魔改版，支持任意维度张量
function Coefficients = PolyFit(X,Y,Dimension,NumTimes)
```
## +Project
```MATLAB
%为Windows添加.prj文件扩展名关联
function AssociatePrjExtension

%列出指定工程所添加的搜索路径
function ProjectPaths = ListAllProjectPaths(Project)
```
## +RandFun
```MATLAB
%生成任意概率分布密度的随机数
function varargout = RandAnyDist(PDF,Size,Range)

%生成单位球面上均匀分布的随机点
function [X,Y,Z] = RandOnSphere(varargin)

%洗牌算法，支持设定最大连续重复数
function [Array,CountCache] = Shuffle(Array,options)
```
## +SpecFun
```MATLAB
%计算椭圆周长
function P = EllipticPerimeter(a,b)

%穷举一定长度的所有可能的逻辑向量
function Exhaustion = LogicalExhaustion(Length)

%列出集合的所有子集
function SS = Subsets(Set)
```
## +SupportPkg
```MATLAB
%示例脚本
Demo

%安装下载好的支持包
function InstallSupportPackages(ArchivesDirectory,options)

%下载支持包下载器。
function SupportPackageDownloader(CacheDirectory,options)
```
## +UITools
```MATLAB
%可以设置初始目录，以及保存上次所在目录的文件打开对话框
function FilePaths = OpenFileDialog(options)

%可以设置初始目录，以及保存上次所在目录的文件保存对话框
function FilePath = SaveFileDialog(options)
```
# 贡献
欢迎PR。打包工具箱可用命令：
```MATLAB
matlab.addons.toolbox.packageToolbox(matlab.addons.toolbox.ToolboxOptions("工程.prj"));
```