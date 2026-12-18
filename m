Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1055.1797618288156688180
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 10:24:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=LQ5w+Ujn;
 spf=pass (domain: snapchat.com, ip: 209.85.221.48, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so722496f8f.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797618286; x=1798223086; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fk3O0U15TKJlz+5YOj/jMao7PlEbLVRLBRqQz+iNIgM=;
        b=LQ5w+UjnOyzeCggTjOhhIy0xH1yuBe5ESGVnVw+ha7CV1WXUKHhd/AQhaFBSAcTJ3y
         hGzX4Pzw4PmloVNyHybm0mzMMHV1xRvZS03PVyvlDd2JrlAzZHpZaLUoPRjWasHCN7H7
         fJVJOD7ExwSKUOOEL3r5VjSTgz/6kF6/XKAfU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618286; x=1798223086;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fk3O0U15TKJlz+5YOj/jMao7PlEbLVRLBRqQz+iNIgM=;
        b=L/7yZIQ4yApZeSj67Ob8wbY7FzDdGF8Asq+DNnX/rmd1JemDiMPCOyN7xbwR38Bnzc
         ckfQJnZkKgGC/3aAmlmbmgfM68U+JSM4s9IGLwQjyz2ebr7RLO+Xs2fRZvx8PqS8LD4G
         SkBYQZIArh3e8bNCXkPaE06wMdRyzKkiwWWHeAOo1Ed9163n38dILB8SgPqhKq2BhBLS
         KO4Wctk1QHRvr/v7+IUoKwN1l4qwgZUy2SeYKYLHspUPQJZ6MpoguE8rozNl8ZQkaPCO
         vEn8i4SaqDvUncW2IFgszfc7UrsGrHG0cphA8ZsdGdW7kByMo3y18SAznZQTd3y7KT1j
         g7yQ==
X-Gm-Message-State: AB4q+uGqOsfWxq5++pocFCfKlXB0rD41vr6Xi769eEK3dZAjl5twrEf5
	YezWih/U1zvHs2bq7HXSBVfkRGjoVyCS2T7g47FK3EK1b2B26ORtUiIkb03TIv1qPptrrbwklQy
	NaPMknS0=
X-Gm-Gg: AZFdTZcmnnMB1s5XuxlsPBz65f6GlK2185iX3UwOFp8NlNMdwA4Jg6sy64s+Q60h5yg
	ZI+BP8ew4tiCJkNpc71K9WZQVU3qduXlTYOt9EQGzGJyS3iL1P8DRBiyhP5JuG3QYB+2slwTtB/
	/x/qyUSHWXpleExRGb3TtNAeCz0ldO35kVBOdLEIixfa7uMSHQ/R712/wUmtG/p3fgSLm6lHNBc
	YMV5q1AWUhP03nzlZQlK5HvB2NYHhyfrkRkHuIEgY5uhepIy1oLQZmHiNGfnybDy7fKNcHCMttJ
	hIHn/M9XZ6ZGOoxI2b5zsrPQJCn+ULgHSrpGhQV1dy/WpcXd73+FNQ9hiQwPMvq3sxDwPzoo4ms
	C9wj7Y/zgOZsdepaUbdgTbkYtGrfTKCUC70vkwv5cG5/uvqmLNTgQECKVkG2VdKBpGWO/1+4Emn
	GIWzGIa2zojmi62JHshzwccsdJlMWqSi9mAIvl+Bb+y0cOOjKEoiD5fGXLjq4O5ndkam8OCO2Ug
	PUdXaiaa8EeKAt0zsEZ06ncXbm50tjgrNw/QSw1vVxeSB4GQ16X1YwJ6Ggu3izZJ1+7krZD1Zo3
	Wx25b3zVEimGMQERx9xaguag0E2WXH92xybLB2I28Uo3WpvnvosWAFjSSUNXBilB682fDa0j3Qs
	3ldJD0YvbswfakH9t6E03TCvy57W4X2oh2LdalchxTWLS9o2XU955dRd+PkQwUcLuVthtsoSgbo
	ZIVnM=
X-Received: by 2002:a05:600c:3b97:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bd9df4b3f1mr111650365e9.4.1797618286152;
        Fri, 18 Dec 2026 10:24:46 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm12846096f8f.55.2026.12.18.10.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:45 -0800 (PST)
From: ecordonnier@snap.com
To: openembedded-devel@lists.openembedded.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Subject: [meta-oe][PATCH 2/2] uutils-coreutils: add ptest support
Date: Fri, 18 Dec 2026 19:24:11 +0100
Message-ID: <20261218182420.3465628-2-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218182420.3465628-1-ecordonnier@snap.com>
References: <20261218182420.3465628-1-ecordonnier@snap.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134642
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

Enable ptest with the ptest-cargo class and carry two patches
submitted upstream. run-ptest re-execs as the ptest user via setpriv,
since permission tests expect EACCES/EPERM which root bypasses, and
exports USER/LOGNAME.

Skip via RUST_TEST_ARGS the tests that cannot pass in the ptest
environment: the test_env tests exec sh with a custom argv[0]
(busybox dispatches applets by argv[0]), test_logname (no utmp entry
for the ptest user),
test_dd::test_large_bs_does_not_fault_in_copy_buffer (4 GiB copy
buffer, refused by overcommit in 1 GB) and
test_pid_controls_nonblocking_mode (does not observe the input opened
under qemu). Review the list on every upgrade.

Also add uutils-coreutils to PTESTS_SLOW_META_OE when it is the
selected coreutils provider.

Verified in qemux86-64 via meta-oe-image-ptest-uutils-coreutils -c
testimage at 1 GB: no failing ptests.

AI-Generated: Uses Mistral Vibe (mistral-large-4.0)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |   1 +
 ...-CARGO_TARGET_TMPDIR-at-compile-time.patch | 113 +++++
 ...e-dependent-tests-when-the-locale-is.patch | 400 ++++++++++++++++++
 .../uutils-coreutils/files/run-ptest          |  14 +
 .../uutils-coreutils_0.13.0.bb                |  49 ++-
 5 files changed, 573 insertions(+), 4 deletions(-)
 create mode 100644 meta-oe/recipes-core/uutils-coreutils/files/0001-tests-don-t-embed-CARGO_TARGET_TMPDIR-at-compile-time.patch
 create mode 100644 meta-oe/recipes-core/uutils-coreutils/files/0002-tests-skip-locale-dependent-tests-when-the-locale-is.patch
 create mode 100644 meta-oe/recipes-core/uutils-coreutils/files/run-ptest

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 122e80a5e0..7ba7fe2867 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -94,6 +94,7 @@ PTESTS_SLOW_META_OE = "\
     re2 \
     rocksdb \
     tbb \
+    ${@bb.utils.contains('PREFERRED_PROVIDER_coreutils', 'uutils-coreutils', 'uutils-coreutils', '', d)} \
     whisper-cpp \
 "
 PTESTS_SLOW_META_OE:append:x86 = " kernel-selftest"
diff --git a/meta-oe/recipes-core/uutils-coreutils/files/0001-tests-don-t-embed-CARGO_TARGET_TMPDIR-at-compile-time.patch b/meta-oe/recipes-core/uutils-coreutils/files/0001-tests-don-t-embed-CARGO_TARGET_TMPDIR-at-compile-time.patch
new file mode 100644
index 0000000000..c62900af7b
--- /dev/null
+++ b/meta-oe/recipes-core/uutils-coreutils/files/0001-tests-don-t-embed-CARGO_TARGET_TMPDIR-at-compile-time.patch
@@ -0,0 +1,113 @@
+From be87db44fd40ac8bb2403a0cd6f5ce980f98f536 Mon Sep 17 00:00:00 2001
+From: Etienne Cordonnier <ecordonnier@snap.com>
+Date: Mon, 7 Dec 2026 21:36:49 +0100
+Subject: [PATCH] tests: don't embed CARGO_TARGET_TMPDIR at compile time
+
+
+Four tests (cp, install, mkdir, mkfifo) used env!("CARGO_TARGET_TMPDIR"),
+which bakes the build machine's target/tmp path into the test binaries.
+When the binaries are run standalone instead of via cargo test (e.g.
+under ptest in an embedded image), that path does not exist on the
+target and the tests panic.
+
+Add uutests::util::target_tmpdir() which prefers the runtime
+CARGO_TARGET_TMPDIR environment variable, then the compile-time value
+if it exists, and finally falls back to the system temp dir, and use
+it in the four call sites.
+
+Upstream-Status: Submitted [https://github.com/uutils/coreutils/pull/17285]
+AI-Generated: Uses Mistral Vibe (mistral-large-4-0)
+Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
+---
+ tests/by-util/test_cp.rs      |  2 +-
+ tests/by-util/test_install.rs |  2 +-
+ tests/by-util/test_mkdir.rs   |  2 +-
+ tests/by-util/test_mkfifo.rs  |  2 +-
+ tests/uutests/src/lib/util.rs | 19 +++++++++++++++++++
+ 5 files changed, 23 insertions(+), 4 deletions(-)
+
+diff --git a/tests/by-util/test_cp.rs b/tests/by-util/test_cp.rs
+index 779ade480b..3995204df7 100644
+--- a/tests/by-util/test_cp.rs
++++ b/tests/by-util/test_cp.rs
+@@ -9293,7 +9293,7 @@ fn test_cp_xattr_failure_keeps_dest_contents() {
+     let big_value = "y".repeat(9_100);
+     let pid = std::process::id();
+     let source = format!("/dev/shm/cp_keep_dest_{pid}");
+-    let dest_dir = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(format!("cp_keep_dest_{pid}"));
++    let dest_dir = uutests::util::target_tmpdir().join(format!("cp_keep_dest_{pid}"));
+     if std_fs::write(&source, "kept content").is_err() || std_fs::create_dir(&dest_dir).is_err() {
+         return; // skip: no usable /dev/shm or target/tmp
+     }
+diff --git a/tests/by-util/test_install.rs b/tests/by-util/test_install.rs
+index 00dcea0afb..cbb89ff0b7 100644
+--- a/tests/by-util/test_install.rs
++++ b/tests/by-util/test_install.rs
+@@ -2652,7 +2652,7 @@ fn selinux_scene_in_policy_default_dir() -> Option<(TestScenario, tempfile::Temp
+         println!("Skipping SELinux test: SELinux is not enabled");
+         return None;
+     }
+-    let dir = tempfile::tempdir_in(env!("CARGO_TARGET_TMPDIR")).unwrap();
++    let dir = tempfile::tempdir_in(uutests::util::target_tmpdir()).unwrap();
+     fs::create_dir(dir.path().join("parent")).unwrap();
+     let ctx = String::from("root:object_r:etc_t:s0");
+     if set_selinux_security_context(&dir.path().join("parent"), Some(&ctx)).is_err() {
+diff --git a/tests/by-util/test_mkdir.rs b/tests/by-util/test_mkdir.rs
+index 491b34857c..0af25f4ce2 100644
+--- a/tests/by-util/test_mkdir.rs
++++ b/tests/by-util/test_mkdir.rs
+@@ -612,7 +612,7 @@ fn test_selinux_default_context_relative_name() {
+     }
+     // The policy has no default under /tmp, so both names would inherit there;
+     // target/tmp is usually under $HOME, which has one.
+-    let dir = tempfile::tempdir_in(env!("CARGO_TARGET_TMPDIR")).unwrap();
++    let dir = tempfile::tempdir_in(uutests::util::target_tmpdir()).unwrap();
+     let at = AtPath::new(dir.path());
+     let scene = TestScenario::new(util_name!());
+     // A type the policy won't hand out here, so a missed lookup shows as inheritance.
+diff --git a/tests/by-util/test_mkfifo.rs b/tests/by-util/test_mkfifo.rs
+index 13d4247a98..9bd18ba476 100644
+--- a/tests/by-util/test_mkfifo.rs
++++ b/tests/by-util/test_mkfifo.rs
+@@ -234,7 +234,7 @@ fn test_mkfifo_selinux_default_context_relative_name() {
+     }
+     // The policy has no default under /tmp, so both names would inherit there;
+     // target/tmp is usually under $HOME, which has one.
+-    let dir = tempfile::tempdir_in(env!("CARGO_TARGET_TMPDIR")).unwrap();
++    let dir = tempfile::tempdir_in(uutests::util::target_tmpdir()).unwrap();
+     let at = AtPath::new(dir.path());
+     let scene = TestScenario::new(util_name!());
+     // A type the policy won't hand out here, so a missed lookup shows as inheritance.
+diff --git a/tests/uutests/src/lib/util.rs b/tests/uutests/src/lib/util.rs
+index 25d2f657f8..9f18a884d0 100644
+--- a/tests/uutests/src/lib/util.rs
++++ b/tests/uutests/src/lib/util.rs
+@@ -178,6 +178,25 @@ pub fn path() -> OsString {
+     env::var_os("PATH").unwrap_or_default()
+ }
+ 
++/// The scratch directory for tests that must live on a real filesystem
++///
++/// Like [`path`], the value must not be read at compile time with
++/// `env!("CARGO_TARGET_TMPDIR")`: that would embed the build machine's
++/// `target/tmp` path in the test binaries, which does not exist where the
++/// tests are run when the binaries are executed standalone (e.g. under
++/// ptest in an embedded image). Prefer the runtime environment variable,
++/// then the compile-time value if it happens to exist, and finally fall
++/// back to the system temp dir.
++pub fn target_tmpdir() -> PathBuf {
++    if let Some(dir) = env::var_os("CARGO_TARGET_TMPDIR") {
++        return PathBuf::from(dir);
++    }
++    match option_env!("CARGO_TARGET_TMPDIR") {
++        Some(dir) if Path::new(dir).is_dir() => PathBuf::from(dir),
++        _ => env::temp_dir(),
++    }
++}
++
+ /// Default environment variables to run the commands with
+ const DEFAULT_ENV: [(&str, &str); 2] = [("LC_ALL", "C"), ("TZ", "UTC")];
+ 
+-- 
+2.53.0
+
diff --git a/meta-oe/recipes-core/uutils-coreutils/files/0002-tests-skip-locale-dependent-tests-when-the-locale-is.patch b/meta-oe/recipes-core/uutils-coreutils/files/0002-tests-skip-locale-dependent-tests-when-the-locale-is.patch
new file mode 100644
index 0000000000..109a289491
--- /dev/null
+++ b/meta-oe/recipes-core/uutils-coreutils/files/0002-tests-skip-locale-dependent-tests-when-the-locale-is.patch
@@ -0,0 +1,400 @@
+From 17aa04c7fa1d0ec2b2e8798abe41fcee01d4f7f7 Mon Sep 17 00:00:00 2001
+From: Etienne Cordonnier <ecordonnier@snap.com>
+Date: Mon, 14 Dec 2026 00:11:27 +0100
+Subject: [PATCH] tests: skip locale-dependent tests when the locale is not
+ installed
+
+Backport of the patch submitted upstream as
+https://github.com/uutils/coreutils/pull/17286, adapted to 0.13.0: the two
+collator-tie tests added after 0.13.0 are dropped.
+
+Several tests assert French output under LC_ALL=fr_FR.UTF-8 but fail on
+systems where that locale is not installed (minimal CI containers or
+cross-compiled test images), where release binaries also fall back to
+English-only output when no .ftl files are installed next to the
+executable.
+
+Make uutests::util::is_locale_available() cross-platform and add a
+uutests::skip_if_locale_unavailable!(locale) macro wrapping it with a
+skip message. Use it in the fr_FR/hu_HU/ja_JP dependent tests in
+test_localization_and_colors.rs, test_sort.rs, test_env.rs,
+test_ls.rs, test_df.rs and test_chmod.rs.
+
+Upstream-Status: Submitted [https://github.com/uutils/coreutils/pull/17286]
+AI-Generated: Uses Mistral Vibe (zai-glm-5-3)
+Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
+---
+ tests/by-util/test_chmod.rs           | 23 +++++---
+ tests/by-util/test_df.rs              |  1 +
+ tests/by-util/test_env.rs             |  1 +
+ tests/by-util/test_ls.rs              |  5 ++
+ tests/by-util/test_sort.rs            | 85 +++++++++++++++++++--------
+ tests/test_localization_and_colors.rs |  9 +++
+ tests/uutests/src/lib/macros.rs       | 16 +++++
+ tests/uutests/src/lib/util.rs         |  9 +++
+ 8 files changed, 117 insertions(+), 32 deletions(-)
+
+diff --git a/tests/by-util/test_chmod.rs b/tests/by-util/test_chmod.rs
+index fe1c587358..b1162fa3cb 100644
+--- a/tests/by-util/test_chmod.rs
++++ b/tests/by-util/test_chmod.rs
+@@ -2228,15 +2228,20 @@ fn test_chmod_colored_output() {
+         .stderr_contains("\x1b[31merror\x1b[0m") // Red "error"
+         .stderr_contains("\x1b[33m--invalid-option\x1b[0m"); // Yellow invalid option
+ 
+-    // Test French localized colored error message
+-    new_ucmd!()
+-        .arg("--invalid-option")
+-        .env("CLICOLOR_FORCE", "1")
+-        .env("LANG", "fr_FR.UTF-8")
+-        .fails()
+-        .code_is(1)
+-        .stderr_contains("\x1b[31merreur\x1b[0m") // Red "erreur" in French
+-        .stderr_contains("\x1b[33m--invalid-option\x1b[0m"); // Yellow invalid option
++    // Test French localized colored error message (needs the locale installed
++    // on the system)
++    if uutests::util::is_locale_available("fr_FR.UTF-8") {
++        new_ucmd!()
++            .arg("--invalid-option")
++            .env("CLICOLOR_FORCE", "1")
++            .env("LANG", "fr_FR.UTF-8")
++            .fails()
++            .code_is(1)
++            .stderr_contains("\x1b[31merreur\x1b[0m") // Red "erreur" in French
++            .stderr_contains("\x1b[33m--invalid-option\x1b[0m"); // Yellow invalid option
++    } else {
++        println!("Skipping French case: locale fr_FR.UTF-8 is not available");
++    }
+ }
+ 
+ #[test]
+diff --git a/tests/by-util/test_df.rs b/tests/by-util/test_df.rs
+index 7f4ab55996..47e9e58145 100644
+--- a/tests/by-util/test_df.rs
++++ b/tests/by-util/test_df.rs
+@@ -1054,6 +1054,7 @@ fn test_file_column_width_if_filename_contains_unicode_chars() {
+ #[test]
+ fn test_column_width_if_header_contains_unicode_chars() {
+     // the French "Used" header "Utilisé" is 7 columns wide but 8 bytes long
++    uutests::skip_if_locale_unavailable!("fr_FR.UTF-8");
+     let output = new_ucmd!()
+         .env("LANG", "fr_FR.UTF-8")
+         .args(&["-h", "--output=used,target", "."])
+diff --git a/tests/by-util/test_env.rs b/tests/by-util/test_env.rs
+index b826de8a8a..ade87b90cd 100644
+--- a/tests/by-util/test_env.rs
++++ b/tests/by-util/test_env.rs
+@@ -2259,6 +2259,7 @@ fn test_simulation_of_terminal_pty_write_in_data_and_sends_eot_automatically() {
+ 
+ #[test]
+ fn test_env_french() {
++    uutests::skip_if_locale_unavailable!("fr_FR");
+     new_ucmd!()
+         .arg("--verbo")
+         .env("LANG", "fr_FR")
+diff --git a/tests/by-util/test_ls.rs b/tests/by-util/test_ls.rs
+index a6b80e2aa8..144e194bda 100644
+--- a/tests/by-util/test_ls.rs
++++ b/tests/by-util/test_ls.rs
+@@ -148,6 +148,11 @@ fn test_localized_possible_values() {
+     ];
+ 
+     for (locale, expected_strings) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+diff --git a/tests/by-util/test_sort.rs b/tests/by-util/test_sort.rs
+index 4d91fca0f9..6d3a411fe4 100644
+--- a/tests/by-util/test_sort.rs
++++ b/tests/by-util/test_sort.rs
+@@ -20,8 +20,9 @@ use rlimit::Resource;
+ use uutests::at_and_ucmd;
+ use uutests::new_ucmd;
+ use uutests::util::TestScenario;
+-#[cfg(unix)]
+-use uutests::util::is_locale_available;
++
++// Locale used by the French translation/color tests
++const FR_LOCALE: &str = "fr_FR.UTF-8";
+ 
+ fn test_helper(file_name: &str, possible_args: &[&str]) {
+     for args in possible_args {
+@@ -867,9 +868,7 @@ fn month_sort_input_expected(months: &[String]) -> (String, String) {
+ #[uutests::wasi_ignore(NoLocaleData)]
+ fn test_month_sort_french_locale() {
+     let locale = "fr_FR.UTF-8";
+-    if !is_locale_available(locale) {
+-        return;
+-    }
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
+     // spell-checker:disable
+     // On BSD-like, abbreviated month names vary across OS versions (different CLDR data),
+     // so we query the system dynamically. On other platforms, glibc values are stable.
+@@ -911,9 +910,7 @@ fn test_month_sort_french_locale() {
+ #[uutests::wasi_ignore(NoLocaleData)]
+ fn test_month_sort_hungarian_locale() {
+     let locale = "hu_HU.UTF-8";
+-    if !is_locale_available(locale) {
+-        return;
+-    }
++    uutests::skip_if_locale_unavailable!("hu_HU.UTF-8");
+     // spell-checker:disable
+     #[cfg(any(
+         target_vendor = "apple",
+@@ -955,9 +952,7 @@ fn test_month_sort_hungarian_locale() {
+ #[uutests::wasi_ignore(NoLocaleData)]
+ fn test_month_sort_french_embedded_blanks() {
+     let locale = "fr_FR.UTF-8";
+-    if !is_locale_available(locale) {
+-        return;
+-    }
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
+     // spell-checker:disable
+     // Pick three locale months (indices 2=March, 3=April, 5=June) and verify
+     // that inserting blanks into April's name causes a non-match.
+@@ -1020,9 +1015,7 @@ fn test_month_sort_french_embedded_blanks() {
+ #[uutests::wasi_ignore(NoLocaleData)]
+ fn test_month_sort_japanese_locale() {
+     let locale = "ja_JP.UTF-8";
+-    if !is_locale_available(locale) {
+-        return;
+-    }
++    uutests::skip_if_locale_unavailable!("ja_JP.UTF-8");
+     // On BSD-like, abbreviated month names may differ, so query dynamically.
+     #[cfg(any(
+         target_vendor = "apple",
+@@ -3124,6 +3117,8 @@ fn test_g_float_hex() {
+ // spell-checker:disable
+ #[test]
+ fn test_french_translations() {
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
++
+     // Test that French translations work for clap error messages
+     // Set LANG to French and test with an invalid argument
+     let result = new_ucmd!()
+@@ -3146,6 +3141,11 @@ fn test_argument_suggestion() {
+     ];
+ 
+     for (locale, expected_strings) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3181,6 +3181,11 @@ fn test_clap_localization_unknown_argument() {
+     ];
+ 
+     for (locale, expected_strings) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3208,16 +3213,20 @@ fn test_clap_localization_help_message() {
+     assert!(stdout_en.contains("Usage:"));
+     assert!(stdout_en.contains("Options:"));
+ 
+-    // Test help message in French
+-    let result_fr = new_ucmd!()
+-        .env("LANG", "fr_FR.UTF-8")
+-        .env("LC_ALL", "fr_FR.UTF-8")
+-        .arg("--help")
+-        .succeeds();
++    // Test help message in French (needs the locale installed on the system)
++    if uutests::util::is_locale_available(FR_LOCALE) {
++        let result_fr = new_ucmd!()
++            .env("LANG", "fr_FR.UTF-8")
++            .env("LC_ALL", "fr_FR.UTF-8")
++            .arg("--help")
++            .succeeds();
+ 
+-    let stdout_fr = result_fr.stdout_str();
+-    assert!(stdout_fr.contains("Utilisation:"));
+-    assert!(stdout_fr.contains("Options:"));
++        let stdout_fr = result_fr.stdout_str();
++        assert!(stdout_fr.contains("Utilisation:"));
++        assert!(stdout_fr.contains("Options:"));
++    } else {
++        println!("Skipping French case: locale {FR_LOCALE} is not available");
++    }
+ }
+ 
+ #[test]
+@@ -3244,6 +3253,11 @@ fn test_clap_localization_invalid_value() {
+     ];
+ 
+     for (locale, expected_message) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3262,6 +3276,11 @@ fn test_help_colors_enabled() {
+     let test_cases = vec![("en_US.UTF-8", "Usage"), ("fr_FR.UTF-8", "Utilisation")];
+ 
+     for (locale, usage_word) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3287,6 +3306,11 @@ fn test_help_colors_disabled() {
+     let test_cases = vec![("en_US.UTF-8", "Usage"), ("fr_FR.UTF-8", "Utilisation")];
+ 
+     for (locale, usage_word) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3314,6 +3338,11 @@ fn test_error_colors_enabled() {
+     ];
+ 
+     for (locale, error_word, tip_word) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3350,6 +3379,11 @@ fn test_error_colors_disabled() {
+     ];
+ 
+     for (locale, error_word, tip_word) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+@@ -3378,6 +3412,11 @@ fn test_argument_suggestion_colors_enabled() {
+     ];
+ 
+     for (locale, _tip_word, suggestion) in test_cases {
++        // English strings are embedded; other locales must be installed on the system
++        if locale != "en_US.UTF-8" && !uutests::util::is_locale_available(locale) {
++            println!("Skipping {locale} case: locale not available on this system");
++            continue;
++        }
+         let result = new_ucmd!()
+             .env("LANG", locale)
+             .env("LC_ALL", locale)
+diff --git a/tests/test_localization_and_colors.rs b/tests/test_localization_and_colors.rs
+index 58034835b9..79e84e782a 100644
+--- a/tests/test_localization_and_colors.rs
++++ b/tests/test_localization_and_colors.rs
+@@ -7,6 +7,9 @@ use std::collections::HashSet;
+ use std::process::Command;
+ use std::str;
+ 
++// Locale used by the French translation/color tests
++const FR_LOCALE: &str = "fr_FR.UTF-8";
++
+ // Use the same binary as other tests
+ #[ctor::ctor(unsafe)]
+ fn init() {
+@@ -172,6 +175,8 @@ fn test_error_messages_have_colors() {
+ /// Test that help messages are translated to French
+ #[test]
+ fn test_help_messages_french_translation() {
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
++
+     let utilities = get_all_enabled_utilities();
+     let skip_utilities = get_utilities_to_skip();
+ 
+@@ -214,6 +219,8 @@ fn test_help_messages_french_translation() {
+ /// Test that error messages are translated to French
+ #[test]
+ fn test_error_messages_french_translation() {
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
++
+     let utilities = get_all_enabled_utilities();
+     let skip_utilities = get_utilities_to_skip();
+ 
+@@ -258,6 +265,8 @@ fn test_error_messages_french_translation() {
+ /// Test that colors work with French translations
+ #[test]
+ fn test_french_colored_error_messages() {
++    uutests::skip_if_locale_unavailable!(FR_LOCALE);
++
+     let utilities = get_all_enabled_utilities();
+     let skip_utilities = get_utilities_to_skip();
+ 
+diff --git a/tests/uutests/src/lib/macros.rs b/tests/uutests/src/lib/macros.rs
+index 4446ce7471..5c2102aa48 100644
+--- a/tests/uutests/src/lib/macros.rs
++++ b/tests/uutests/src/lib/macros.rs
+@@ -119,3 +119,19 @@ macro_rules! unwrap_or_return {
+         }
+     };
+ }
++
++/// Skip the current test when the given locale is not available on the
++/// system (e.g. minimal CI containers or cross-compiled test images).
++///
++/// Must be called from inside a `#[test]` function (it `return`s). To skip
++/// only a single case of a bilingual test instead, call
++/// `uutests::util::is_locale_available()` directly and `continue`.
++#[macro_export]
++macro_rules! skip_if_locale_unavailable {
++    ($locale:expr) => {
++        if !$crate::util::is_locale_available($locale) {
++            println!("Skipping test: locale {} is not available", $locale);
++            return;
++        }
++    };
++}
+diff --git a/tests/uutests/src/lib/util.rs b/tests/uutests/src/lib/util.rs
+index 2d196937c1..6d4b9f8c2c 100644
+--- a/tests/uutests/src/lib/util.rs
++++ b/tests/uutests/src/lib/util.rs
+@@ -177,6 +177,9 @@ pub fn is_ci() -> bool {
+ 
+ /// Check if a locale is available on the system by verifying that
+ /// `locale charmap` returns `"UTF-8"` when `LC_ALL` is set to the given locale.
++///
++/// On non-Unix targets there is no `locale` command, so this always returns
++/// `true` (locale-dependent behavior is Unix-specific anyway).
+ #[cfg(unix)]
+ pub fn is_locale_available(locale: &str) -> bool {
+     use std::process::Command;
+@@ -187,6 +190,12 @@ pub fn is_locale_available(locale: &str) -> bool {
+         .is_ok_and(|o| String::from_utf8_lossy(&o.stdout).trim() == "UTF-8")
+ }
+ 
++/// Non-Unix stub: see the Unix version above.
++#[cfg(not(unix))]
++pub fn is_locale_available(_locale: &str) -> bool {
++    true
++}
++
+ /// Read a test scenario fixture, returning its bytes
+ fn read_scenario_fixture<S: AsRef<OsStr>>(tmpd: Option<&Rc<TempDir>>, file_rel_path: S) -> Vec<u8> {
+     let tmpdir_path = tmpd.as_ref().unwrap().as_ref().path();
+-- 
+2.53.0
+
diff --git a/meta-oe/recipes-core/uutils-coreutils/files/run-ptest b/meta-oe/recipes-core/uutils-coreutils/files/run-ptest
new file mode 100644
index 0000000000..df42031bca
--- /dev/null
+++ b/meta-oe/recipes-core/uutils-coreutils/files/run-ptest
@@ -0,0 +1,14 @@
+#!/bin/sh
+# ptest-runner runs as root; permission tests expect EACCES/EPERM which root
+# bypasses, so re-exec as the ptest user created by the ptest-runner recipe.
+# Tests that genuinely need root use sudo via run_ucmd_as_root and skip when
+# it is unavailable.
+if [ "$(id -u)" = "0" ]; then
+    exec setpriv --reuid=ptest --regid=ptest --clear-groups "$0" "$@"
+fi
+
+# setpriv does not update these; the whoami test compares its output
+# against $USER/$LOGNAME
+USER=$(id -un)
+LOGNAME=$(id -un)
+export USER LOGNAME
diff --git a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
index c8b10f9203..84f6688b34 100644
--- a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
+++ b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
@@ -5,10 +5,13 @@ HOMEPAGE = "https://github.com/uutils/coreutils"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=e74349878141b240070458d414ab3b64"
 
-inherit cargo cargo-update-recipe-crates
+inherit ptest-cargo cargo-update-recipe-crates
 
 SRC_URI = " \
     git://github.com/uutils/coreutils.git;protocol=https;branch=main;tag=${PV} \
+    file://0001-tests-don-t-embed-CARGO_TARGET_TMPDIR-at-compile-time.patch \
+    file://0002-tests-skip-locale-dependent-tests-when-the-locale-is.patch \
+    file://run-ptest \
 "
 
 SRCREV = "07b76df463390fd56856725201ae52df5df0a063"
@@ -82,11 +85,49 @@ do_configure:prepend() {
     rm -f ${S}/.cargo/config.toml
 }
 
-do_compile:prepend() {
-    export LIBSTDBUF_DIR="${libdir}/coreutils"
-}
+export LIBSTDBUF_DIR = "${libdir}/coreutils"
 
 do_install:append() {
     mkdir -p ${D}${libdir}/coreutils
     install -m 0755 ${B}/target/${CARGO_TARGET_SUBDIR}/libstdbuf.so ${D}${libdir}/coreutils/libstdbuf.so
 }
+
+# ptest-runner provides the ptest user that run-ptest switches to; util-linux
+# provides setpriv
+RDEPENDS:${PN}-ptest += "e2fsprogs gzip tzdata ptest-runner util-linux"
+RDEPENDS:${PN}-ptest:append:libc-musl = " binutils"
+
+# Tests that cannot pass in the ptest environment. Note that the test
+# harness skips by substring, so a skip also covers longer names starting
+# with it. Review this list on every upgrade:
+# - the test_env tests exec "sh" with a custom argv[0] via --argv0, but
+#   busybox (the sh of the ptest image) dispatches applets by argv[0] and
+#   rejects names that do not match an applet
+# - test_logname expects a utmp entry, which the ptest user does not have
+#   under ptest-runner
+# - test_dd::test_large_bs_does_not_fault_in_copy_buffer allocates a
+#   4 GiB copy buffer without touching its pages, which the kernel's
+#   overcommit heuristic refuses with only 1 GB of guest RAM
+# - test_tail::test_pid_controls_nonblocking_mode observes O_NONBLOCK via
+#   /proc and never sees the input opened under qemu (passes natively)
+RUST_TEST_ARGS = " \
+    --skip test_env::test_debug_always_quotes_executed_command \
+    --skip test_env::test_env_overwrite_arg0 \
+    --skip test_env::test_env_arg_argv0_overwrite \
+    --skip test_env::test_option_value_starting_with_split_string_is_not_split \
+    --skip test_env::test_short_option_attached_value_keeps_leading_equals \
+    --skip test_logname::test_normal \
+    --skip test_logname::test_output_format \
+    --skip test_dd::test_large_bs_does_not_fault_in_copy_buffer \
+    --skip test_tail::test_pid_controls_nonblocking_mode \
+"
+
+do_install_ptest() {
+    install -d ${D}${PTEST_PATH}/tests
+    cp -R --no-preserve=ownership ${S}/tests/fixtures ${D}${PTEST_PATH}/tests/
+
+    # uutests looks beside the test executable for coreutils, and the stdbuf
+    # search-order test looks in its deps subdirectory for libstdbuf.so.
+    ln -s ${bindir}/coreutils ${D}${PTEST_PATH}/coreutils
+    ln -s ${libdir}/coreutils ${D}${PTEST_PATH}/deps
+}
-- 
2.53.0

