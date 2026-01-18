grammar FA;

options {
    language = Python3;
}

//=
// FA Lexering
//=

// base fragment
fragment DIGIT: [0-9];
fragment BIN_DIGIT: [0-1];
fragment HEX_DIGIT: [0-9a-fA-F];
fragment LETTER: LOWER | UPPER;
fragment LOWER: [a-z];
fragment UPPER: [A-Z];
fragment UNICODE_ESC: '\\u' HEX_DIGIT HEX_DIGIT HEX_DIGIT HEX_DIGIT;
fragment UNICODE_EXTENDED_ESC: '\\u{' HEX_DIGIT+ '}';
fragment ESC_SEQ
  : '\\'
    (
      'b'|'t'|'n'|'f'|'r'|'\''|'\\' // 标准转义字符
      | UNICODE_ESC                 // Unicode 转义
      | UNICODE_EXTENDED_ESC        // 扩展 Unicode 转义
    )
  ;

// whitespace and comments
WHITESPACE
  : [ \t\r\n]+ -> skip
  ;
LINE_COMMENT
  : '#' ~[\r\n]* -> skip
  ;

// identifier
IDENTIFIER: LETTER (LETTER | DIGIT | '_')*;

// literal
TRUE: 'true';
FALSE: 'false';
STRING: '"' (ESC_SEQ | ~["\\\r\n])* '"';
NUMBER: DIGIT+ ('.' DIGIT+)?;

// declaration keywords
CONST: 'const';     // 声明结构 / 理解为蓝图/接口/类
FUNC: 'func';       // 声明函数
LET: 'let';         // 声明数据 / 理解为绑定变量
IMPORT: 'import';   // 声明导入模块
EXPORT: 'export';   // 声明导出模块

// control flow keywords - 条件必须使用布尔表达式 - ( NUMBER / STRING ) 恒定为 true 包括零和空字符串
IF: 'if';             // 分支控制
ELSE: 'else';         // 分支控制
FOR: 'for';           // 循环控制
WHILE: 'while';       // 循环控制
BREAK: 'break';       // 跳出循环
CONTINUE: 'continue'; // 跳出本次循环
FAIL: 'fail';         // 函数结束控制 - 抛出错误
RETURN: 'return';     // 函数结束控制 - 正常返回

// arithmetic operators
ADD: '+';
SUB: '-';
MUL: '*';
DIV: '/';
MOD: '%';

// bitwise operators
BITAND: '&';
BITOR: '|';
BITXOR: '^';
BITNOT: '~';
SHL: '<<';
SHR: '>>';

// logical operators - 能够进行布尔逻辑的与或非运算 - 能够作用于结构进行集合运算（结构属性不会进行递归处理仅处理表层）
AND: 'and'; // 布尔 与运算 / 交集 = 结构 A and 结构 B
OR: 'or';   // 布尔 或运算 / 并集 = 结构 A or 结构 B
NOT: 'not'; // 布尔 非运算 / 差集 = 结构 A not 结构 B

// comparison operators
EQ: '==';
NEQ: '!=';
LT: '<';
GT: '>';
LTE: '<=';
GTE: '>=';
IN: 'in'; // 用于判断数据或者结构的子集关系
IS: 'is'; // 用于判断数据的结构 / 判断数据和数据是否完全相同 - 兼具 `===` 作用

// assignment operators - 没有 += -= *= /= %= 等组合赋值 - 出于可读性考虑
ASSIGN: '=';

// other operators
AS: 'as'; // 用于结构别名避免命名空间冲突
DOT: '.'; // 用于访问结构属性
ELLIPSIS: '...'; // 用于数据或者结构的解析展开 - 仅展开表层
ARROW: '->'; // 用于定义函数或者表述函数的结构
AT: '@';

// delimiters
COMMA: ',';
SEMI: ';';
LPAREN: '(';
RPAREN: ')';
LBRACE: '{';
RBRACE: '}';
LBRACK: '[';
RBRACK: ']';

// FA Lexering END
ERRCHAR: . {
  skip();
};

// ... TODO

//=
// FA Parsering
//=

// ... TODO
