Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20837.1796157129614579421
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ewK4fSbf;
 spf=pass (domain: konsulko.com, ip: 209.85.128.47, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so114330785e9.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157128; x=1796761928; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ik4lP6ArVOMSl1jNkHp7qRddqKrgeknX08ctp4Oa7jM=;
        b=ewK4fSbfgZ7BV9uDqpgHhiVuCgvGyYtZWycy7f5F/pgzBaScqZ9BQrKfNETA5DoNpg
         TsWXoMEbWGI2yfwHto8igHzOFRDKZegjxZi7y8JvD9mUYekrMSWOeHVA+g679I5d3/VL
         k9/URXLGrdG8bhiMVVL5iQVIjdNAvGuM3HBY8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157128; x=1796761928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ik4lP6ArVOMSl1jNkHp7qRddqKrgeknX08ctp4Oa7jM=;
        b=kebSwak2FCuMZX3aYNsUE2r8LYrVCynnkFyphI1vSHCXVel240pfw0LAGMeuTaITqU
         aNVcfSKaUUNv4fWaI9r2p5Nmgj2U9kXnsH6m198icshgYagSP7XvOEqwIJQJ5RHFELO5
         w5GupHOMKXeUqp0mMpg+QKT38DY5/otFYsCtXBcJfcbiZVfmMULEiP1iRG/mmmZ3Fa+W
         ixDlEwR7wJjGWIgeTvlNvJRyU4hp1TRRJ3hoNObOfb7lkGOKHDx0gWUpoPjriuZ0Dan1
         G4DUhQiQpi1xXqbt0lwmj+x1CSCCHxi8MmzsRnjA6SgD17DiivjwJ8oY1hMOUxk5jU9/
         so7g==
X-Gm-Message-State: APuU4Z+PguuXBn66vTfcebg7XU/PB2c0hbV3Mh4z8ivmOX26spZC1ysn
	2fg6Ps+Vxs8CQCu4erw05RaCuyn1QLL60e8idpB9Du+kWZbpEFwZ9gPs2TbgDrYbeAKHqcMPJX9
	ou734
X-Gm-Gg: AZFdTZfGVoqF2NgmnaWof+J4MKcuT5RaMXbeZD607/7EQRveiS2S3Do4bUaqWM16vju
	FXa9gp4PItmmQbK+dG7TBP37FIxfiJRIpH9rFCkgrWk8y6Br6RQWQRfTHQJbJdm8AHND7Zuuy39
	QbyzE09jfxUMkEKLVrZ1a1vdnE0c+ist1RzBtq8JXaxNKyk36wPAXXYr9gvS1taOqZJDqHNCYky
	2Ts9ibbj53vFeIoyk1nHXxzTPcNkdls79csxyA3sqx9KB122OfkJRz2EmrITGZLHPOdyKeY9Nia
	e+PjInEuqK54PrAZWA+4YsN/8XV8OY7oPUd5YjkgF1nF4Un9zsXmW38fFtGFpQDfd0vF/9/j2pR
	w0KpCqQgR8300X/p4eCwjqXxPdTPqYYEtKCdRVwDsChtD2PdXhtiPJcZqVgJZFEyPNG2UYfItc/
	Ix/0jmvy2hPN51ADfPNpzbaJsFkzCH75oAo0RfGhe7M+aKQ8PIYcITUb4I1TaF6em0gdphGEiWD
	zBzPzCVMcb8w9Cp5GoJbn3gtbDXZyBisgspgylEabUafemiAhSGj9BthARnSHDXfZw7OPOKjJ/m
	IRldMFWqGC6j3gE1CdML/tkztNEXZUAdNXkvhaTx6AdB5hYEOseznsX5XigpMaZaNg1Ekm9+2zm
	tjpnikGSxLmByqXxRsJ1yS7SWBG3/zWhisXfBjQxkAVn/M2BwDT4oxw==
X-Received: by 2002:a05:600c:8b11:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bb88826835mr764614895e9.8.1796157127954;
        Tue, 01 Dec 2026 12:32:07 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:07 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 13/18] python3-pandas: Upgrade 3.1.1 -> 3.1.2
Date: Tue,  1 Dec 2026 22:31:40 +0200
Message-ID: <20261201203145.3954930-13-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133776
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.1.2:

Fixed regressions:

- Fixed a regression in arrays.SparseArray arithmetic with a
  timedelta64 scalar in a unit pandas does not support, such as
  np.timedelta64(1, "D"), raising TypeError (GH 71872)
- Fixed a regression in read_csv() returning flat columns instead
  of a MultiIndex for tuple names on files of 5 MB or more (GH
  71882)
- Fixed a regression in read_csv() with engine="pyarrow" and
  parse_dates converting a non-date index_col (e.g. integers) to
  strings (GH 71873)
- Fixed a regression in read_csv(), read_json() and read_xml()
  raising "ValueError: I/O operation on closed file" when reading
  from a stream that closes itself once exhausted, such as a
  requests Response.raw object (GH 71983)
- Fixed a regression in testing.assert_frame_equal(),
  testing.assert_series_equal() and the other assertion functions,
  where the failure message rounded float values to
  display.precision, so differing values could look identical (GH
  71509)
- Fixed a regression in CategoricalIndex.__contains__() returning
  wrong results when the categories are constructed from a range;
  values present in the index could be reported missing and unused
  categories reported as present (GH 72247)
- Fixed a regression in DataFrame.ewm() and Series.ewm() with
  adjust=False and ignore_na=False returning incorrect results for
  data containing NaN when com=1 (equivalently span=3, alpha=0.5, or
  halflife=1) (GH 31178)
- Fixed a regression in DataFrame.plot() and Series.plot() raising
  ConversionError when plotting timezone-aware datetime data
  containing missing values (GH 71879)
- Fixed a regression in Series.sort_values() converting object
  dtype holding strings to str dtype when the values were not
  already sorted, and raising UnicodeEncodeError for strings
  containing lone surrogates; sorting now preserves object dtype as
  in pandas 2.x (GH 71978)
- Fixed a regression in Timestamp.strftime() raising AttributeError
  instead of TypeError when format is not a string (GH 71914)
- Fixed a regression in fillna() on arrays.DatetimeArray,
  arrays.TimedeltaArray and arrays.PeriodArray not raising on an
  invalid fill value when the array has no missing values (GH 36466)

Bug fixes:

- Fixed SparseArray.from_indices() raising on datetime64 or
  timedelta64 data in a unit pandas does not support, and silently
  accepting unsorted, duplicate or negative indices with kind="block"
  (GH 71872)

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...add-option-to-specify-numpy-header-location.patch | 12 +++++++-----
 ...thon3-pandas_3.1.1.bb => python3-pandas_3.1.2.bb} |  2 +-
 2 files changed, 8 insertions(+), 6 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pandas_3.1.1.bb => python3-pandas_3.1.2.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-pandas/0001-BLD-add-option-to-specify-numpy-header-location.patch b/meta-python/recipes-devtools/python/python3-pandas/0001-BLD-add-option-to-specify-numpy-header-location.patch
index 37f6881a15..a88a6a83b7 100644
--- a/meta-python/recipes-devtools/python/python3-pandas/0001-BLD-add-option-to-specify-numpy-header-location.patch
+++ b/meta-python/recipes-devtools/python/python3-pandas/0001-BLD-add-option-to-specify-numpy-header-location.patch
@@ -1,4 +1,4 @@
-From 65db03f03dbb61172c6eea8b34d11ea9eb0c6d77 Mon Sep 17 00:00:00 2001
+From 9e7271e0e26ab3c2d2ac500b8d7f8fbad7fa7ea3 Mon Sep 17 00:00:00 2001
 From: Gyorgy Sarvari <skandigraun@gmail.com>
 Date: Mon, 10 Mar 2025 13:52:11 +0100
 Subject: [PATCH] BLD: add option to specify numpy header location
@@ -21,22 +21,24 @@ Upstream-Status: Submitted [https://github.com/pandas-dev/pandas/pull/61095]
 Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
 Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
 ---
- meson.options      |    1 +
- pandas/meson.build |   12 +++++++++---
+ meson.options      |  1 +
+ pandas/meson.build | 12 +++++++++---
  2 files changed, 10 insertions(+), 3 deletions(-)
 
 diff --git a/meson.options b/meson.options
+index 90fec2b..ecb5456 100644
 --- a/meson.options
 +++ b/meson.options
-@@ -4,3 +4,4 @@
+@@ -4,3 +4,4 @@ option(
      value: false,
      description: 'Enable UBSan checks beyond the default `undefined` set on the hand-written C/C++ sources. Cython-generated code is excluded because its codegen would drown the results in noise. Only meaningful together with -Db_sanitize=undefined.',
  )
 +option('numpy_inc_dir', type : 'string', description : 'The absolute path to the numpy headers')
 diff --git a/pandas/meson.build b/pandas/meson.build
+index eb23344..d81c9e0 100644
 --- a/pandas/meson.build
 +++ b/pandas/meson.build
-@@ -4,17 +4,23 @@
+@@ -4,17 +4,23 @@ incdir_numpy = run_command(
          '-c',
          '''
  import os
diff --git a/meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb b/meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb
rename to meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
index b4d1b2e8d2..b4f3a2e289 100644
--- a/meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e98642e1210ade884e5254ab18d55b7d"
 
 SRC_URI:append:class-target = " file://0001-BLD-add-option-to-specify-numpy-header-location.patch "
 
-SRC_URI[sha256sum] = "05fed3e3b7c99b226f160e29d7d6cb7ef39638c758cbfe42b3f24ba34f04b859"
+SRC_URI[sha256sum] = "66c6613dbc2b5e47c1e716d8b74e78849e19ec8ef61b60d4752e725bf61e758b"
 
 CVE_PRODUCT = "pandas"
 
-- 
2.47.3

