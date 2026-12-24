Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4817.1798097508295704630
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CPf8w4bi;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso26891eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097508; x=1798702308; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1M5kcnadbSkDXGK5kkkMxe1F4OGHnGQ/8+TugLaarW4=;
        b=CPf8w4bis6x1AnMVg/zDgSRIN1QhqaY0M4+yoe4Lb4FJauUQNGbS9KCd875XAMrkTc
         aUnhHo5C0sT31FOuW+AV5+O9SLmzilwz1Kgh2DEVhqMxHB0gvnTbwYk229Vz7mvo3kq6
         RS9enQTqQbFA4LNfFQ4B8t1x4X7xeft5Q2cr5Tu5Ms2tKiPi0JqOqYjbXCJRZNG80EBY
         IN8Pop9Vomgh966yXibS58zXrnAkvnW9Z1T8iRVK++zLbht35fenkJp+PZht2oLYr2+K
         XDCCIITAjiV2069RTtOqoDEprot3PLWl6f77GxHd41x5FAW8NmbJZ3wE74lu7sVfbEZO
         z5FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097508; x=1798702308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1M5kcnadbSkDXGK5kkkMxe1F4OGHnGQ/8+TugLaarW4=;
        b=Q0utjoarpBLyqooCu//ESSFUA+w/UF+KdOpQLCjMHDwGnDUDAdJTOt7hiqmtLxnBFb
         mkp9NFtQlvaCH/i8CXs/I/sH/hv5Vc95WhQ3npKsKuanMyeUlnVsnF7UVMUt0/szRlVz
         Evkmt6vrlG55dw+bxjglNbX0jTnORdsVshkiqqXfoJgALaH4nylu0YYjTNi6UN6pLxmZ
         95D2zc2JhtWxdrT5cNhbEjdH8p3BOdTxFumxciLqVIeWUEHZSMGKrM63rrlH9i8tizxm
         s6zMKXzVPT/YezHJTzCskuMLcax2qqD2QmQzjw5SfSqz+9alX5BTgBNe1iwGFc0NCGhk
         6JDw==
X-Gm-Message-State: AB4q+uE6/teSrYrC+bH0AWJZ6rV08jIun4X2UZ5UCgu7zv7a52c7CfDA
	4IkV65fWmCgFovi0NEItsah6LKk2rgSxtM4P5sOG2hK855ZGxSHf9JDf8nulYd+fN9WSpCUi
X-Gm-Gg: AZFdTZfGjaeDeIrQu/i9ygCHofBsuJfWGh3/xOXhS/Facji1rFEqlSi/6Xrlxy7Z9wt
	Hs5l9LIS1PiCreRIsNhGWI34jJVTSQMTuPYCroaF2yzosc73yv9Hl2czGx0bNXtcf59NdesDO1I
	wMZ1Xu2camOfNTGI/xywPV5kbzQeUnaD+WYWo3ro7N30ijjythRxrYSZMa+9COFj0LoRUt4el2r
	BcqsnFNBF3JuMJQGPJgxiPUBWlkKV10dFXeVX+MXuxzdH7ZKN9h9a+g7ILszy/TeR6cILG1iA1I
	onpz/AIdB+2SMG9DuRpUU9vXGZBzyFJME/xNl3NZ/1SOQTMw+onVYdT4tUPHSABNVgoxP063c/n
	PYPvZsFlb3pEzIkoCsUWV3RS3cAsabs5WKzXqHCSpNDHAsnlKPDr+iEwv0rfaaFyTtiWWCUJ0Ah
	ZLwhPizNYc0u7YFZ4lMYbs1+c6xZxhGjDValybrThsp2FfUu9N+lAzd7vQbCddpRg32vEcxVPae
	DQF5GF5mFbWOu/fSQORMDq6moJPCnVeXWv6RpklPperfzbBh9xIL2QY2QK7GGLNfSPTSpLB/ESw
	0NQXDjYgNVRN5Z6ac0CJ/XjbM282NT0vudQK4JP5HLB998nOae8riUWxzT8SqV72JSAUxL1FeeO
	dqwIwKEDgu3NWlajs76PVJV9FWAeAiX8AsPDzNJqFJQzYILS2cSORmMtRiC85+Rt7pqPMQZJjR/
	d9dX+dPTQ4W5xvgq2c3wA1AL8GZsyZST37DQsxTr7YJZqy/quXroUftCtKu0fJGOZmDOkD8KgDK
	TLB8r2XBosTcGrI3BH5Ag5+MmGDmKDroucBFORKJvbdJYWEgf5BEMvbH0AzfO5j7eml8NZ11CRH
	g4bzUn4KxwqEE1Q9SxgDUsq6pA==
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr7744785c88.12.1798097507627;
        Wed, 23 Dec 2026 23:31:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 16/17] tbb: Upgrade 2023.2.0 -> 2023.3.0
Date: Wed, 23 Dec 2026 23:31:21 -0800
Message-ID: <20261224073122.706848-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135017
Content-Type: text/plain; charset="utf-8"

- fix a deadlock in the synchronization primitives on AArch64
- fix crashes in the memory allocator and at process shutdown
- fix a race in concurrent_vector::at() and an overflow in
  grow_to_at_least()
- task bypass in task_group is now fully supported

The release is on the new onetbb_2023.3 branch. Add
UPSTREAM_CHECK_GITTAGREGEX to skip release candidate and tcm tags.
Refresh the musl test patch, upstream now guards mallopt() for old
Android versions.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...load-Only-use-glibc-malloc-extension.patch | 31 +++++++++----------
 .../tbb/{tbb_2023.2.0.bb => tbb_2023.3.0.bb}  |  5 +--
 2 files changed, 17 insertions(+), 19 deletions(-)
 rename meta-oe/recipes-support/tbb/{tbb_2023.2.0.bb => tbb_2023.3.0.bb} (96%)

diff --git a/meta-oe/recipes-support/tbb/files/0002-test-malloc_overload-Only-use-glibc-malloc-extension.patch b/meta-oe/recipes-support/tbb/files/0002-test-malloc_overload-Only-use-glibc-malloc-extension.patch
index 3675a68f2b..f4c817a351 100644
--- a/meta-oe/recipes-support/tbb/files/0002-test-malloc_overload-Only-use-glibc-malloc-extension.patch
+++ b/meta-oe/recipes-support/tbb/files/0002-test-malloc_overload-Only-use-glibc-malloc-extension.patch
@@ -22,36 +22,33 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  #define __TBB_POSIX_MEMALIGN_PRESENT (__unix__ && !__ANDROID__) || __APPLE__
 -#define __TBB_PVALLOC_PRESENT __unix__ && !__ANDROID__
 +#define __TBB_PVALLOC_PRESENT __unix__ && !__ANDROID__ && __GLIBC__
-+// mallopt() and mallinfo() are not provided by every C library, e.g. musl
-+#define __TBB_MALLOPT_MALLINFO_PRESENT __unix__ && (__GLIBC__ || __ANDROID__)
++// mallinfo() is not provided by every C library, e.g. musl
++#define __TBB_MALLINFO_PRESENT __unix__ && (__GLIBC__ || __ANDROID__)
  #if __GLIBC__
    // aligned_alloc available since GLIBC 2.16
    #define __TBB_ALIGNED_ALLOC_PRESENT __GLIBC_PREREQ(2, 16)
-@@ -397,9 +399,9 @@
- //! Testing tbbmalloc_proxy overload capabilities
- //! \brief \ref error_guessing
- TEST_CASE("Main set of tests") {
--#if __unix__
-+#if __TBB_MALLOPT_MALLINFO_PRESENT
-     REQUIRE(mallopt(0, 0)); // add dummy mallopt call for coverage
--#endif // __unix__
-+#endif // __TBB_MALLOPT_MALLINFO_PRESENT
+@@ -61,7 +63,7 @@
+  // later Android doesn't have valloc or dlmalloc_usable_size
+ #define __TBB_VALLOC_PRESENT (__unix__ && __ANDROID_API__<21) || __APPLE__
+ #define __TBB_DLMALLOC_USABLE_SIZE_PRESENT  __ANDROID__ && __ANDROID_API__<21
+-#if __unix__ && (!defined(__ANDROID_API__) || __ANDROID_API__ >= 26)
++#if __GLIBC__ || (__unix__ && __ANDROID_API__ >= 26)
+ #define __TBB_MALLOPT_PRESENT 1
+ #endif
  
-     void *ptr = nullptr;
-     utils::suppress_unused_warning(ptr); // for android
-@@ -456,6 +458,7 @@
+@@ -459,6 +461,7 @@
      CheckMemalignFuncOverload(aligned_alloc, free);
  #endif
  
-+#if __TBB_MALLOPT_MALLINFO_PRESENT
++#if __TBB_MALLINFO_PRESENT
  #if __INTEL_COMPILER
     #pragma warning(push)
     #pragma warning(disable: 1478)
-@@ -473,6 +476,7 @@
+@@ -476,6 +479,7 @@
      REQUIRE((!info.arena && !info.ordblks && !info.smblks && !info.hblks
             && !info.hblkhd && !info.usmblks && !info.fsmblks
             && !info.uordblks && !info.fordblks && !info.keepcost));
-+#endif // __TBB_MALLOPT_MALLINFO_PRESENT
++#endif // __TBB_MALLINFO_PRESENT
  
   #if !__ANDROID__
      // These non-standard functions are exported by GLIBC, and might be used
diff --git a/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb b/meta-oe/recipes-support/tbb/tbb_2023.3.0.bb
similarity index 96%
rename from meta-oe/recipes-support/tbb/tbb_2023.2.0.bb
rename to meta-oe/recipes-support/tbb/tbb_2023.3.0.bb
index d35d22e59d..c684196dad 100644
--- a/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb
+++ b/meta-oe/recipes-support/tbb/tbb_2023.3.0.bb
@@ -12,14 +12,15 @@ DEPENDS:append:class-target = " hwloc"
 
 PE = "1"
 
-BRANCH = "onetbb_2023"
-SRCREV = "41158a44ab3fb7ac5df7f99ef82626c87607447f"
+BRANCH = "onetbb_2023.3"
+SRCREV = "ffcea93a2c43897055bc98b8df296ced0a5faa45"
 SRC_URI = "git://github.com/oneapi-src/oneTBB.git;protocol=https;branch=${BRANCH} \
            file://run-ptest \
            file://0001-test-Skip-conformance_resumable_tasks-when-resumable.patch \
            file://0002-test-malloc_overload-Only-use-glibc-malloc-extension.patch \
            file://0001-tcm-test-Do-not-hardcode-the-build-directory-as-RPATH.patch \
           "
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' -Wl,--undefined-version', '', d)}"
 
