Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3836.1796794230248025316
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TKAKLGA3;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so247535a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794230; x=1797399030; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4haXBIo79apRasFAmQz1BqLeZIo81Hnm7kMFccyJoiE=;
        b=TKAKLGA3Tym8xPTUyDP0R+0855KOhHvH6p5oBE6/JLH7c5O83A+YfDJ/u1luheT8Fg
         tDZ6gdMsis3ewdi9e7lv0SJ4jefRAl3yLMW9bNGyEIR+CMmbXhWjqqj8QiOEAsBnHNc9
         1k4PeSsjwwN845G5K2drmtNqVCVPNrhlwWCGzL7zzk2jMgUC6LpX0XNMGlS4iZ3SuAHr
         /e4EY9yQRNJ6q8o7CGm6esds7PmyC6cYNLbsXdctSsbfNo1CDk1FtRpysWuTvy7I8jeH
         sW4u461PxnyrcvwXMkwMbJc68QM5jTaVz4K75Z8xfPXiSLJXhFNi6hh1TjArMG4cVCFo
         VAZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794230; x=1797399030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4haXBIo79apRasFAmQz1BqLeZIo81Hnm7kMFccyJoiE=;
        b=aegD5GeiOxvNMTpXW3kL0tNCWNRz/gM6WuhxTd4bSIlI+gjWGUChd3Wg5QvnrjCf7M
         jrVAB+1i+L2OrZgO7QBkZYzL8cuk9uSpCuzlD3pmH4NYbnC2Dki/LxLAsHjus7NT/7YV
         gg1M6JcIJcFMDCRph0Y2uEmXVw0dPlpMr9geE6ipzGRqETVkiZ+6HOYeeON6mymN3suX
         TlZwRc6lqI0r/Ln+qTbNRvQha1DzgVAy5H2o7a/eq2G9Wbq6MXMsLl6a141TLnWVRaup
         0o3K5vu9BKdbt1xaZ2Zc4Y8AP1TecYG9Q9gilVahxWwKoVUQDgo4QdDcaDP/DIFL1+U3
         54rA==
X-Gm-Message-State: APuU4Z8Mz3osPBzoA1RDR8R5juPw+wkWV9btxXG+VeUWrKek5brSPgOc
	ugqpYbFpu5UaxE/D/rXPgKopHanJjD8zKeQycxGMyK3HjVBXadPeTSKvWe5S4YSC
X-Gm-Gg: AZFdTZfYRK/AX2lzI7AhvZgy1VXVY5/XXWoetIJ6JikcSmrB6IgIXKWM30MntNVXJzj
	ZLTas+gDMppAL0VcGTQq20n2sT9//+jKmPeQobR3EjPG1ucczc8On5a6aesovKE/GIbXgfpbM/K
	/l6U90uiQKdZNycCuwjwhRMcB/ZgsVhIziE/davU9deoVq5sDlFOzcUGkIXbPWBcai1DZ0Oxft4
	BfLn/+9EJeVBXuouBl6dpxlxJCdZ41FY1EvoH3sThjABkL5GliO/NypXarp3figQ4gNzhyo2rdc
	A3ziV4DzL/B1WQPxJ4WhtYBGB+Myrc/Uff0SdhEQgxuYPWNIlU0SJOHPjzUoZL8B+KHpjZacYA7
	lBwSBqlBZ10OijTaDjh77XhpaweuGSQL4gDUGcoDSRPP6ffBCdCsXEWZERhIqverS0Fu2G63uKT
	wmbyVFRGt6pHjRJmsWjiBkbmdROjOyqRRYVkmrfiIkDJfT0SW2blcPvxhiCwkqFfFD6wwsXpolX
	Agagx4FDMxNC9hZy4rxnmlpWHav7tcXsdJz8uQ7s3tK7KwHb+XttxX1fff98EumBA3eeNPLr6Lj
	AvIoSMDQkL+MwYwD/EnRwD3kgaAhaef7hzOXvhVdq/Vey9aboh5B3A7WzWUmFV+s7XJRcOv7x+j
	FhQycUXyQ
X-Received: by 2002:a05:6a20:6a05:b0:3e2:3d8a:760d with SMTP id adf61e73a8af0-41c5c1c9fecmr1912412637.56.1796794229306;
        Tue, 08 Dec 2026 21:30:29 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:28 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 7/8] plpgsql-check: add recipe
Date: Wed,  9 Dec 2026 05:30:20 +0000
Message-ID: <20261209053022.7-8-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134243
Content-Type: text/plain; charset="utf-8"

plpgsql_check checks PL/pgSQL functions for errors the PL/pgSQL compiler
does not report.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |    1 +
 ...alternative-expected-output-for-musl.patch | 1071 +++++++++++++++++
 .../plpgsql-check/plpgsql-check_2.11.3.bb     |   16 +
 3 files changed, 1088 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check/0001-add-alternative-expected-output-for-musl.patch
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a0c5babd76..2d6deffefb 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -61,6 +61,7 @@ PTESTS_FAST_META_OE = "\
     pg-cron \
     pg-ivm \
     pg-wait-sampling \
+    plpgsql-check \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check/0001-add-alternative-expected-output-for-musl.patch b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check/0001-add-alternative-expected-output-for-musl.patch
new file mode 100644
index 0000000000..6b37751463
--- /dev/null
+++ b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check/0001-add-alternative-expected-output-for-musl.patch
@@ -0,0 +1,1071 @@
+From 95b8fe60f686b79fae7fc8bb0fae0631a5064c00 Mon Sep 17 00:00:00 2001
+From: Babanpreet Singh <bbnpreetsingh@gmail.com>
+Date: Mon, 7 Dec 2026 17:42:31 -0700
+Subject: [PATCH] add alternative expected output for musl
+
+Upstream-Status: Backport [https://github.com/okbob/plpgsql_check/commit/95b8fe60f686b79fae7fc8bb0fae0631a5064c00]
+Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
+---
+ expected/README                              |    2 +
+ expected/plpgsql_check_comment_options_1.out | 1042 ++++++++++++++++++
+ 2 files changed, 1044 insertions(+)
+ create mode 100644 expected/plpgsql_check_comment_options_1.out
+
+diff --git a/expected/README b/expected/README
+index eeee00c..b82074d 100644
+--- a/expected/README
++++ b/expected/README
+@@ -10,3 +10,5 @@ plpgsql_check_assign_1.out			PostgreSQL 14
+ plpgsql_check_parser_1.out			PostgreSQL 14
+ plpgsql_check_stmtwalk_1.out		PostgreSQL 14
+ plpgsql_check_nocrash_1.out			PostgreSQL 14
++
++plpgsql_check_comment_options_1.out	musl libc
+diff --git a/expected/plpgsql_check_comment_options_1.out b/expected/plpgsql_check_comment_options_1.out
+new file mode 100644
+index 0000000..3bd38ca
+--- /dev/null
++++ b/expected/plpgsql_check_comment_options_1.out
+@@ -0,0 +1,1042 @@
++--
++-- regress tests of the in-comment options parser (src/parser.c)
++--
++-- plpgsql_check reads options from the source code of the checked
++-- function, from lines tagged by "@plpgsql_check_options:" inside line
++-- comments or block comments. Nothing of that parser was covered by the
++-- regress tests.
++--
++load 'plpgsql_check';
++set client_min_messages to warning;
++create extension if not exists plpgsql_check;
++set client_min_messages to notice;
++-- Some errors reported by the options parser contain the oid of the
++-- checked function. This wrapper replaces the oid, so the output is
++-- stable.
++create function co_check(fnname text, rel regclass default 0)
++returns setof text as $$
++begin
++  return query select * from plpgsql_check_function(fnname, rel);
++exception when others then
++  return next 'ERROR: ' || regexp_replace(sqlerrm, 'fnoid: [0-9]+', 'fnoid: NNN');
++end;
++$$ language plpgsql;
++--
++-- boolean options
++--
++-- an option with no value is true
++create function co_bool1()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_bool1');
++                       co_check                        
++-------------------------------------------------------
++ warning extra:00000:3:DECLARE:never read variable "x"
++(1 row)
++
++-- the value can be written with or without the equal sign, and all the
++-- accepted spellings of true and false are used here
++create function co_bool2()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings = true, other_warnings = yes
++-- @plpgsql_check_options: performance_warnings t, security_warnings on
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_bool2');
++                                        co_check                                         
++-----------------------------------------------------------------------------------------
++ warning extra:00000:4:DECLARE:never read variable "x"
++ performance:00000:routine is marked as VOLATILE, should be IMMUTABLE
++ Hint: When you fix this issue, please, recheck other functions that uses this function.
++(3 rows)
++
++create function co_bool3()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings = false, other_warnings = no
++-- @plpgsql_check_options: performance_warnings f, security_warnings off
++-- @plpgsql_check_options: compatibility_warnings = off, fatal_errors = off
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_bool3');
++ co_check 
++----------
++(0 rows)
++
++-- an option which is directly followed by a comma keeps its true value
++create function co_bool4()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings, other_warnings
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_bool4');
++                       co_check                        
++-------------------------------------------------------
++ warning extra:00000:3:DECLARE:never read variable "x"
++(1 row)
++
++-- all_warnings and without_warnings are handled at the very end of the
++-- parsing, and they cannot be used together
++create function co_all_warnings()
++returns void as $$
++-- @plpgsql_check_options: all_warnings
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_all_warnings');
++                                        co_check                                         
++-----------------------------------------------------------------------------------------
++ security extra:00000:The function has not assigned SEARCH_PATH configuration variable
++ warning extra:00000:3:DECLARE:never read variable "x"
++ performance:00000:routine is marked as VOLATILE, should be IMMUTABLE
++ Hint: When you fix this issue, please, recheck other functions that uses this function.
++(4 rows)
++
++create function co_without_warnings()
++returns void as $$
++-- @plpgsql_check_options: without_warnings
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_without_warnings');
++ co_check 
++----------
++(0 rows)
++
++create function co_warnings_conflict()
++returns void as $$
++-- @plpgsql_check_options: all_warnings = on, without_warnings = on
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_warnings_conflict');
++                                   co_check                                    
++-------------------------------------------------------------------------------
++ ERROR: all_warnings and without_warnings cannot be used together (fnoid: NNN)
++(1 row)
++
++-- the options can be disabled by the use_incomment_options argument
++select * from plpgsql_check_function('co_warnings_conflict',
++                                     use_incomment_options := false);
++ plpgsql_check_function 
++------------------------
++(0 rows)
++
++--
++-- comment forms
++--
++-- a block comment, and more than one tagged line in a single block
++-- comment
++create function co_blockcomment()
++returns void as $$
++/*
++ * some description of the function
++ * @plpgsql_check_options: extra_warnings = off
++ * @plpgsql_check_options: other_warnings = off
++ */
++declare x int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_blockcomment');
++ co_check 
++----------
++(0 rows)
++
++-- tags before and after nested comments belong to the same outer comment
++create function co_nested_comment()
++returns void as $$
++/*
++ * @plpgsql_check_options: extra_warnings = off
++ /* inner description
++    /* deeper description */
++ */
++ * @plpgsql_check_options: other_warnings = off
++ */
++declare x int; y int;
++begin
++  x := 1;
++end;
++$$ language plpgsql;
++select * from co_check('co_nested_comment');
++ co_check 
++----------
++(0 rows)
++
++select count(*) = 2 as warnings_without_options
++  from plpgsql_check_function_tb('co_nested_comment', use_incomment_options => false);
++ warnings_without_options 
++--------------------------
++ t
++(1 row)
++
++drop function co_nested_comment();
++-- an inner terminator is not part of the tagged option on its line
++create function co_nested_inline_option()
++returns void as $$
++/*
++  /* @plpgsql_check_options: without_warnings */
++*/
++declare x int;
++begin
++  null;
++end;
++$$ language plpgsql;
++select * from co_check('co_nested_inline_option');
++ co_check 
++----------
++(0 rows)
++
++select count(*) = 1 as warning_without_options
++  from plpgsql_check_function_tb('co_nested_inline_option', use_incomment_options => false);
++ warning_without_options 
++-------------------------
++ t
++(1 row)
++
++drop function co_nested_inline_option();
++-- The source code is scanned for the tag outside of the string
++-- literals, the quoted identifiers and the dollar quoted strings, so the
++-- tags written there are not options - if they were parsed, the check
++-- would fail on an unsupported option. The only real tag is the one on
++-- the last line, and it turns the extra warnings off; the same function
++-- checked with use_incomment_options = false reports them.
++create function co_skipping()
++returns void as $func$
++declare
++  s1 text = 'a string with -- @plpgsql_check_options: nonsense and '' inside';
++  s2 text = $tag$dollar quoted -- @plpgsql_check_options: nonsense$tag$;
++  s3 text = $$another dollar quoted -- @plpgsql_check_options: nonsense$$;
++  "quoted ""x"" -- @plpgsql_check_options: nonsense" int = 1;
++  x int;
++begin
++  x := 1; -- some note @plpgsql_check_options: extra_warnings = off
++  raise notice '%', coalesce(s1, s2, s3);
++end;
++$func$ language plpgsql;
++select * from co_check('co_skipping');
++ co_check 
++----------
++(0 rows)
++
++select * from plpgsql_check_function('co_skipping',
++                                     use_incomment_options := false);
++                                       plpgsql_check_function                                       
++----------------------------------------------------------------------------------------------------
++ warning extra:00000:6:DECLARE:never read variable "quoted "x" -- @plpgsql_check_options: nonsense"
++ warning extra:00000:7:DECLARE:never read variable "x"
++(2 rows)
++
++-- escape strings honor backslashes, but literal contents are never options
++set standard_conforming_strings = on;
++create function co_escape_string()
++returns text as $func$
++declare
++  s1 text := E'can\'t
++-- @plpgsql_check_options: nonsense
++';
++  s2 text := e'won\'t';
++  x int;
++begin
++  -- @plpgsql_check_options: without_warnings
++  return s1 || s2;
++end;
++$func$ language plpgsql;
++select * from co_check('co_escape_string');
++ co_check 
++----------
++(0 rows)
++
++select count(*) = 1 as unused_without_options
++  from plpgsql_check_function_tb('co_escape_string', use_incomment_options => false)
++  where message = 'unused variable "x"';
++ unused_without_options 
++------------------------
++ t
++(1 row)
++
++-- the last letter of a type name is not an escape-string prefix
++create function co_standard_string()
++returns text as $func$
++declare
++  s name := name'backslash\'; --'
++  x int;
++begin
++  -- @plpgsql_check_options: without_warnings
++  return s::text;
++end;
++$func$ language plpgsql;
++select * from co_check('co_standard_string');
++ co_check 
++----------
++(0 rows)
++
++drop function co_escape_string();
++drop function co_standard_string();
++drop function co_legacy_string();
++ERROR:  function co_legacy_string() does not exist
++-- positional parameters and identifiers do not open dollar-quoted strings
++create function co_dollar_parameters(int, int)
++returns int as $func$
++declare x int;
++begin
++  return $1+$2;
++  -- @plpgsql_check_options: without_warnings
++end;
++$func$ language plpgsql;
++select * from co_check('co_dollar_parameters');
++ co_check 
++----------
++(0 rows)
++
++create function co_dollar_identifier()
++returns int as $func$
++declare
++  v$x$part int := 1;
++  x int;
++begin
++  -- @plpgsql_check_options: without_warnings
++  return v$x$part;
++end;
++$func$ language plpgsql;
++select * from co_check('co_dollar_identifier');
++ co_check 
++----------
++(0 rows)
++
++-- genuine tags can contain digits, are case sensitive, and hide literal options
++create function co_dollar_literal()
++returns text as $func$
++declare
++  s text := $Tag_1$other delimiters $$ and $tag_1$
++-- @plpgsql_check_options: nonsense
++$Tag_1$;
++  x int;
++begin
++  -- @plpgsql_check_options: without_warnings
++  return s;
++end;
++$func$ language plpgsql;
++select * from co_check('co_dollar_literal');
++ co_check 
++----------
++(0 rows)
++
++-- the closing delimiter is searched only after the opening delimiter
++create function co_dollar_overlap()
++returns text as $func$
++declare
++  x int;
++begin
++  -- @plpgsql_check_options: without_warnings
++  return $$$5 -- @plpgsql_check_options: nonsense$$ ||
++         $t$t$ -- @plpgsql_check_options: nonsense$t$;
++end;
++$func$ language plpgsql;
++select * from co_check('co_dollar_overlap');
++ co_check 
++----------
++(0 rows)
++
++drop function co_dollar_parameters(int, int);
++drop function co_dollar_identifier();
++drop function co_dollar_literal();
++drop function co_dollar_overlap();
++-- end of source terminates a line comment just like a newline
++create function co_final_comment()
++returns void as $func$declare x int; begin null; end; -- @plpgsql_check_options: without_warnings$func$ language plpgsql;
++select * from co_check('co_final_comment');
++ co_check 
++----------
++(0 rows)
++
++select count(*) = 1 as unused_without_options
++  from plpgsql_check_function_tb('co_final_comment', use_incomment_options => false)
++  where message = 'unused variable "x"';
++ unused_without_options 
++------------------------
++ t
++(1 row)
++
++create function co_final_newline()
++returns void as $func$declare x int; begin null; end; -- @plpgsql_check_options: without_warnings
++$func$ language plpgsql;
++select * from co_check('co_final_newline');
++ co_check 
++----------
++(0 rows)
++
++create function co_final_empty()
++returns void as $func$begin null; end; --$func$ language plpgsql;
++select * from co_check('co_final_empty');
++ co_check 
++----------
++(0 rows)
++
++drop function co_final_comment();
++drop function co_final_newline();
++drop function co_final_empty();
++--
++-- name options
++--
++-- the argument of a name option can be an identifier, a quoted
++-- identifier or a string. The names of the transition tables of a
++-- trigger function are usually passed as arguments of
++-- plpgsql_check_function(), the options replace them.
++create table co_trig_tab(a int, b int);
++create table co_trig_tab2(c int, d int);
++create function co_newtable()
++returns trigger as $$
++-- @plpgsql_check_options: newtable = co_new
++begin
++  perform count(*) from co_new;
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_newtable', 'co_trig_tab');
++ co_check 
++----------
++(0 rows)
++
++create function co_oldtable()
++returns trigger as $$
++-- @plpgsql_check_options: oldtable "co_old", newtable = 'co_new'
++begin
++  perform count(*) from co_old;
++  perform count(*) from co_new;
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_oldtable', 'co_trig_tab');
++ co_check 
++----------
++(0 rows)
++
++--
++-- table option
++--
++-- relid is used for the resolution of the NEW and OLD records of a
++-- trigger function. The relation given by the option replaces the
++-- relation passed as an argument, so the check passes although the
++-- fields used by the function do not exist in co_trig_tab.
++create function co_relid()
++returns trigger as $$
++-- @plpgsql_check_options: relid = co_trig_tab2
++begin
++  if new.c > 10 then
++    new.d := new.c;
++  end if;
++  return new;
++end;
++$$ language plpgsql;
++select * from co_check('co_relid', 'co_trig_tab');
++ co_check 
++----------
++(0 rows)
++
++-- Validate the final options, so a comment can supply a required relid.
++select * from co_check('co_relid');
++ co_check 
++----------
++(0 rows)
++
++select * from plpgsql_check_function_tb('co_relid()'::regprocedure);
++ functionid | lineno | statement | sqlstate | message | detail | hint | level | position | query | context 
++------------+--------+-----------+----------+---------+--------+------+-------+----------+-------+---------
++(0 rows)
++
++select * from plpgsql_check_function('co_relid', newtable => 'co_transition');
++ plpgsql_check_function 
++------------------------
++(0 rows)
++
++select * from plpgsql_make_pragma('co_relid()');
++ plpgsql_make_pragma 
++---------------------
++(0 rows)
++
++-- Conversely, a comment cannot attach trigger metadata to a nontrigger.
++create function co_relid_invalid() returns int as $$
++-- @plpgsql_check_options: relid = co_trig_tab
++begin
++  return 1;
++end;
++$$ language plpgsql;
++select * from plpgsql_check_function('co_relid_invalid');
++ERROR:  function is not trigger
++HINT:  Trigger relation oid must not be valid for non dml trigger function.
++select * from plpgsql_check_function('co_relid_invalid()'::regprocedure);
++ERROR:  function is not trigger
++HINT:  Trigger relation oid must not be valid for non dml trigger function.
++select * from plpgsql_check_function_tb('co_relid_invalid');
++ERROR:  function is not trigger
++HINT:  Trigger relation oid must not be valid for non dml trigger function.
++select * from plpgsql_check_function_tb('co_relid_invalid()'::regprocedure);
++ERROR:  function is not trigger
++HINT:  Trigger relation oid must not be valid for non dml trigger function.
++select * from plpgsql_make_pragma('co_relid_invalid()');
++ERROR:  function is not trigger
++HINT:  Trigger relation oid must not be valid for non dml trigger function.
++select * from plpgsql_check_function('co_relid_invalid',
++                                    use_incomment_options => false);
++ plpgsql_check_function 
++------------------------
++(0 rows)
++
++select * from plpgsql_check_function_tb('co_relid_invalid',
++                                       use_incomment_options => false);
++ functionid | lineno | statement | sqlstate | message | detail | hint | level | position | query | context 
++------------+--------+-----------+----------+---------+--------+------+-------+----------+-------+---------
++(0 rows)
++
++drop function co_relid_invalid();
++create function co_transition_invalid() returns int as $$
++-- @plpgsql_check_options: newtable = co_transition
++begin
++  return 1;
++end;
++$$ language plpgsql;
++select * from plpgsql_check_function('co_transition_invalid');
++ERROR:  missing description of oldtable or newtable
++HINT:  Parameter relid is a empty.
++select * from plpgsql_check_function_tb('co_transition_invalid');
++ERROR:  missing description of oldtable or newtable
++HINT:  Parameter relid is a empty.
++select * from plpgsql_make_pragma('co_transition_invalid()');
++ERROR:  missing description of oldtable or newtable
++HINT:  Parameter relid is a empty.
++drop function co_transition_invalid();
++-- the value can be a qualified name, with quoted parts
++create function co_relid_qualified()
++returns trigger as $$
++-- @plpgsql_check_options: relid = public."co_trig_tab2"
++begin
++  new.d := new.c;
++  return new;
++end;
++$$ language plpgsql;
++select * from co_check('co_relid_qualified', 'co_trig_tab');
++ co_check 
++----------
++(0 rows)
++
++--
++-- type options
++--
++-- the polymorphic types are substituted by the types given by the
++-- options, and a qualified type name is used too
++create function co_anyelement(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype = text
++begin
++  return $1;
++end;
++$$ language plpgsql;
++select * from co_check('co_anyelement');
++ co_check 
++----------
++(0 rows)
++
++create function co_anyelement2(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype pg_catalog.text
++begin
++  return $1;
++end;
++$$ language plpgsql;
++select * from co_check('co_anyelement2');
++ co_check 
++----------
++(0 rows)
++
++create type co_enum as enum ('a', 'b');
++create function co_anyenum(anyenum)
++returns text as $$
++-- @plpgsql_check_options: anyenumtype = co_enum
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_anyenum');
++ co_check 
++----------
++(0 rows)
++
++create function co_anyrange(anyrange)
++returns text as $$
++-- @plpgsql_check_options: anyrangetype = numrange
++begin
++  return lower($1)::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_anyrange');
++ co_check 
++----------
++(0 rows)
++
++create function co_anycompatible(anycompatible)
++returns text as $$
++-- @plpgsql_check_options: anycompatibletype = text
++begin
++  return $1;
++end;
++$$ language plpgsql;
++select * from co_check('co_anycompatible');
++ co_check 
++----------
++(0 rows)
++
++create function co_anycompatiblerange(anycompatiblerange)
++returns text as $$
++-- @plpgsql_check_options: anycompatiblerangetype = numrange
++begin
++  return lower($1)::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_anycompatiblerange');
++ co_check 
++----------
++(0 rows)
++
++-- complete type syntax, including separators inside modifiers and between options
++create function co_type_array(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype = "pg_catalog"."int4"[][], extra_warnings = off
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_type_array');
++ co_check 
++----------
++(0 rows)
++
++create function co_type_datetime(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype = timestamp(3) without time zone
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_type_datetime');
++ co_check 
++----------
++(0 rows)
++
++create function co_type_multiword(anycompatible)
++returns text as $$
++-- @plpgsql_check_options: anycompatibletype = double precision, extra_warnings = off
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_type_multiword');
++ co_check 
++----------
++(0 rows)
++
++create function co_type_numeric(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype = numeric(8,2), extra_warnings = off
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_type_numeric');
++ co_check 
++----------
++(0 rows)
++
++--
++-- echo option
++--
++-- the argument of echo can be of any token type, and the @@name and
++-- @@signature placeholders are substituted
++create function co_echo(a int)
++returns void as $$
++-- @plpgsql_check_options: echo = 'a string with @@name'
++-- @plpgsql_check_options: echo = 'a signature @@signature'
++-- @plpgsql_check_options: echo = '@@unknown is not a placeholder'
++-- @plpgsql_check_options: echo an_identifier
++-- @plpgsql_check_options: echo = "a quoted identifier"
++-- @plpgsql_check_options: echo = 10.1
++-- @plpgsql_check_options: echo = *
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_echo');
++NOTICE:  comment option "echo" is 'a string with co_echo'
++NOTICE:  comment option "echo" is 'a signature co_echo(integer)'
++NOTICE:  comment option "echo" is '@@unknown is not a placeholder'
++NOTICE:  comment option "echo" is an_identifier
++NOTICE:  comment option "echo" is "a quoted identifier"
++NOTICE:  comment option "echo" is 10.1
++NOTICE:  comment option "echo" is '*'
++                 co_check                 
++------------------------------------------
++ warning extra:00000:unused parameter "a"
++(1 row)
++
++--
++-- syntax errors
++--
++create function co_err_unknown()
++returns void as $$
++-- @plpgsql_check_options: unknown_option = 1
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_unknown');
++                                           co_check                                            
++-----------------------------------------------------------------------------------------------
++ ERROR: unsupported option "unknown_option" specified by "@plpgsql_check_options" (fnoid: NNN)
++(1 row)
++
++create function co_err_nooption()
++returns void as $$
++-- @plpgsql_check_options: = 1
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_nooption');
++                        co_check                         
++---------------------------------------------------------
++ ERROR: Syntax error (fnoid: NNN) (expected option name)
++(1 row)
++
++create function co_err_nocomma()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings = on other_warnings = on
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_nocomma');
++                                           co_check                                            
++-----------------------------------------------------------------------------------------------
++ ERROR: expected "," or end of line on line with "@plpgsql_check_options" options (fnoid: NNN)
++(1 row)
++
++create function co_err_badbool()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings = maybe
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_badbool');
++                                           co_check                                           
++----------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "extra_warnings" (fnoid: NNN) (expected boolean value)
++(1 row)
++
++create function co_err_nobool()
++returns void as $$
++-- @plpgsql_check_options: extra_warnings =
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_nobool');
++                                                co_check                                                
++--------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "extra_warnings" (fnoid: NNN) (expected boolean value after "=")
++(1 row)
++
++create function co_err_notrange(anyrange)
++returns void as $$
++-- @plpgsql_check_options: anyrangetype = int
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_notrange');
++                                       co_check                                       
++--------------------------------------------------------------------------------------
++ ERROR: the type specified by "anyrangetype" comment option is not range (fnoid: NNN)
++(1 row)
++
++create function co_err_notrange2(anycompatiblerange)
++returns void as $$
++-- @plpgsql_check_options: anycompatiblerangetype = int
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_notrange2');
++                                            co_check                                            
++------------------------------------------------------------------------------------------------
++ ERROR: the type specified by "anycompatiblerangetype" comment option is not range (fnoid: NNN)
++(1 row)
++
++create function co_err_badtype(anyelement)
++returns void as $$
++-- @plpgsql_check_options: anyelementtype = 'text'
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_badtype');
++                                            co_check                                            
++------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "anyelementtype" (fnoid: NNN) (expected type identifier)
++(1 row)
++
++create function co_err_type_suffix(anyelement)
++returns text as $$
++-- @plpgsql_check_options: anyelementtype = integer[] trailing
++begin
++  return $1::text;
++end;
++$$ language plpgsql;
++select * from co_check('co_err_type_suffix');
++                 co_check                  
++-------------------------------------------
++ ERROR: syntax error at or near "trailing"
++(1 row)
++
++create function co_err_notype(anyelement)
++returns void as $$
++-- @plpgsql_check_options: anyelementtype
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_notype');
++                                                   co_check                                                    
++---------------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "anyelementtype" (fnoid: NNN) (expected option's argument of type name)
++(1 row)
++
++create function co_err_badname()
++returns trigger as $$
++-- @plpgsql_check_options: newtable = 10
++begin
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_err_badname', 'co_trig_tab');
++                                              co_check                                               
++-----------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "newtable" (fnoid: NNN) (expected SQL identifier as argument)
++(1 row)
++
++create function co_err_noname()
++returns trigger as $$
++-- @plpgsql_check_options: newtable
++begin
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_err_noname', 'co_trig_tab');
++                                                co_check                                                 
++---------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "newtable" (fnoid: NNN) (expected option's argument of name type)
++(1 row)
++
++create function co_err_badtable()
++returns trigger as $$
++-- @plpgsql_check_options: relid = 10
++begin
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_err_badtable', 'co_trig_tab');
++                                        co_check                                        
++----------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "relid" (fnoid: NNN) (expected table identifier)
++(1 row)
++
++create function co_err_notable()
++returns trigger as $$
++-- @plpgsql_check_options: relid
++begin
++  return null;
++end;
++$$ language plpgsql;
++select * from co_check('co_err_notable', 'co_trig_tab');
++                                               co_check                                                
++-------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "relid" (fnoid: NNN) (expected option's argument of table name)
++(1 row)
++
++create function co_err_noecho()
++returns void as $$
++-- @plpgsql_check_options: echo
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_noecho');
++                 co_check                 
++------------------------------------------
++ ERROR: missing argument of option "echo"
++(1 row)
++
++create function co_err_noechovalue()
++returns void as $$
++-- @plpgsql_check_options: echo =
++begin
++end;
++$$ language plpgsql;
++select * from co_check('co_err_noechovalue');
++            co_check             
++---------------------------------
++ ERROR: expected value after "="
++(1 row)
++
++drop function co_err_noechovalue();
++drop function co_err_noecho();
++drop function co_err_notable();
++drop function co_err_badtable();
++drop function co_err_noname();
++drop function co_err_badname();
++drop function co_err_notype(anyelement);
++drop function co_err_badtype(anyelement);
++drop function co_err_type_suffix(anyelement);
++drop function co_err_notrange2(anycompatiblerange);
++drop function co_err_notrange(anyrange);
++drop function co_err_nobool();
++drop function co_err_badbool();
++drop function co_err_nocomma();
++drop function co_err_nooption();
++drop function co_err_unknown();
++drop function co_echo(int);
++drop function co_anycompatiblerange(anycompatiblerange);
++drop function co_type_array(anyelement);
++drop function co_type_datetime(anyelement);
++drop function co_type_multiword(anycompatible);
++drop function co_type_numeric(anyelement);
++drop function co_anycompatible(anycompatible);
++drop function co_anyrange(anyrange);
++drop function co_anyenum(anyenum);
++drop type co_enum;
++drop function co_anyelement2(anyelement);
++drop function co_anyelement(anyelement);
++drop function co_relid_qualified();
++drop function co_relid();
++drop function co_oldtable();
++drop function co_newtable();
++drop table co_trig_tab2;
++drop table co_trig_tab;
++drop function co_skipping();
++drop function co_blockcomment();
++drop function co_warnings_conflict();
++drop function co_without_warnings();
++drop function co_all_warnings();
++drop function co_bool4();
++drop function co_bool3();
++drop function co_bool2();
++drop function co_bool1();
++-- disable body check so postgresql allows storing function with unclosed dollar tag
++set check_function_bodies = off;
++create or replace function unpriv_issue1_dollar_overread() returns void as $body$
++$test_custom_tag_1234567890$
++abc
++$test_custom_tag_123456789$body$ language plpgsql;
++-- trigger plpgsql_check_search_comment_options on the function's prosrc
++select * from plpgsql_check_function('unpriv_issue1_dollar_overread()');
++                                 plpgsql_check_function                                 
++----------------------------------------------------------------------------------------
++ error:42601:unterminated dollar-quoted string at or near "$test_custom_tag_1234567890$+
++ abc                                                                                   +
++ $test_custom_tag_123456789"
++ Context: compilation of PL/pgSQL function "unpriv_issue1_dollar_overread" near line 1
++(2 rows)
++
++drop function unpriv_issue1_dollar_overread();
++set check_function_bodies = on;
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level = 0, other_warnings = yes
++begin
++  return (select count(relname) from pg_class);
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++ co_check 
++----------
++(0 rows)
++
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level = xxx
++begin
++  return (select count(relname) from pg_class);
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++                                                     co_check                                                      
++-------------------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "extra_security_warnings_level" (fnoid: NNN) (expected int value after "=")
++(1 row)
++
++drop function fx();
++-- the value of an int option is required, "=" is optional
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level
++begin
++  return length('x');
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++                                                co_check                                                
++--------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "extra_security_warnings_level" (fnoid: NNN) (missing int value)
++(1 row)
++
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level, other_warnings
++begin
++  return length('x');
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++                                                co_check                                                 
++---------------------------------------------------------------------------------------------------------
++ ERROR: syntax error in comment option "extra_security_warnings_level" (fnoid: NNN) (expected int value)
++(1 row)
++
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level 2
++begin
++  return length('x');
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++                                       co_check                                        
++---------------------------------------------------------------------------------------
++ security extra:00000:The function has not assigned SEARCH_PATH configuration variable
++ security extra:00000:4:RETURN:function identifier is not qualified
++ Query: length('x')
++ --     ^
++(4 rows)
++
++create or replace function fx()
++returns int as $$
++-- @plpgsql_check_options: extra_security_warnings_level = 100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
++begin
++  return length('x');
++end;
++$$ language plpgsql;
++select * from co_check('fx()');
++                     co_check                     
++--------------------------------------------------
++ ERROR: internal error (Result not representable)
++(1 row)
++
++drop function fx();
++drop function co_check(text, regclass);
diff --git a/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
new file mode 100644
index 0000000000..d046eab1f6
--- /dev/null
+++ b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
@@ -0,0 +1,16 @@
+SUMMARY = "Extended checks for PL/pgSQL functions in PostgreSQL"
+DESCRIPTION = "plpgsql_check is a PostgreSQL extension that checks PL/pgSQL \
+functions for errors the PL/pgSQL compiler does not report, such as \
+references to missing tables or columns and type mismatches in embedded \
+SQL. It also provides a profiler and a tracer for PL/pgSQL code."
+HOMEPAGE = "https://github.com/okbob/plpgsql_check"
+BUGTRACKER = "https://github.com/okbob/plpgsql_check/issues"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=ea648cd65ba33a15b34c3b1ca0007916"
+
+SRC_URI = "git://github.com/okbob/plpgsql_check.git;protocol=https;branch=master;tag=v${PV} \
+           file://0001-add-alternative-expected-output-for-musl.patch \
+           "
+SRCREV = "e4ac8784f36d9a5730dc014d75e222130c3e2441"
+
+inherit ptest-pgxs
-- 
2.43.0

