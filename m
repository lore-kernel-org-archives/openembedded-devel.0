Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43050.1796073571390937714
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wSXwcuXA;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8698566b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073571; x=1796678371; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njWhEaVYVqcGPd3MBlqAAyBGSCk6pRCD39XPyP36ooc=;
        b=wSXwcuXAQMUWlKG4vsDiuRs+mzM7xJNx0RnSYJioqBfMNyakRAPFABIhecIiqYoPzK
         nPOQtzTsrHWZ0mxdiTbGHmaPnFbvXW3ta1K5gSxnuhWfSXdz+HR9Z65HKXmDEKJfm91X
         o3Tv7d3x7r2nPLRIcRljXeRQ4m3om4PVk6q3io3w4KO4V4iBX49YNlDanKrZnvPmsa+A
         CJsGJH2O3GBF0qQltXRmQRRUAeyKn+D6ra9pRmmSsonNkB1l4JeA9egYdBqCikPsMxqy
         /lEYAl0SiTce+OeyNUhVqKDgHoXQATnDoNi1ap/mzW1HDycFsy67f7drwCqbShLV3wFb
         IV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073571; x=1796678371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=njWhEaVYVqcGPd3MBlqAAyBGSCk6pRCD39XPyP36ooc=;
        b=QcuLcjY4awtKFevfI3nHSnrHU1QY+T5BtsX6GYtSW5oqnkxVjtixvTbsbNW3dv9kOP
         24AM2f51k5nnU4EGdsfYzBRulkZUEqSSKVu1tbGlZQovW+g+XICz++G4McmSSXVN4q8x
         gCRyYOC73pi4qClxM3vhym5VulaQGebK+1MJ+VVsF0VGLYJX9asholNjf2PY6PnXapZQ
         nsTmQLG3GfNGzMcaL2GOOnAHzMhqvy5YQZySuDaRnYfBYOpZz3vVzJCWXzPfOvek3gGE
         eRcA7iBZo+6J9ZTPI7fjYzzn5E0876hrOvSFtRtbaskN1UF7tDdMryrbBJYKbRK1KMKd
         mjbg==
X-Gm-Message-State: APuU4Z9g5Bq47PRqGd/WjGBLdUwyuL7LGIFwG97k3NNL8xG62ocMa9Ql
	gPqSsBvG08qjy7b0VKXBqi+45S14gRYHjbRRufbKxyPdPyHdJc7klQOac6v3JEnF
X-Gm-Gg: AZFdTZeiepXRvVX01QemkfA3doICMpc6tb7VPn8LJzDGQ1IGFqQ+JT+jAyNFxUwmWXs
	bjdrHirDl51py1ov09Cprem3O3Hl3mlJR9f/pRW+3UIP8KnZ6eFtL7uSElROPqcxQ3oykildfcN
	foEFic0Ij+Ds+n6vacdKPLRO+E0xbrObZ922YaURunupjot52IfDi/A4k//aimfoQJp4tlQ2qPK
	Zv4jG1IY5iPqHQlMVIhkPPIcsA3pO9HLUgUjhjTNkQmYbgyTDhCa3aG9VfxzoYcXM1BL5I0ruzr
	jHJGDCz29SDk0VLeHKUsOf0g/1j+oJj5RwXkN2AKVc7KaRzukxubujmrvTAKmFb/bXLn/E9wReE
	+8Uv8uw+9cOFqhXgV5LpZXaLNrlX75KFC4dWBkCw14CbkpJTjX0nOEJOmMynP3Msvcz8Ai9AWyK
	xtw8jo31wsmCqLM7gS+xkqvL/WbT+JJIYbmRfucEPzkl91dVMjwJR0XcY4P+55paqOMw7Hj5af4
	os2N7Yd9jTQjbt60sBs8ASo0PUANwbFAPj3beW/1bzXCPkJ619VFPokKZBZs4NhS13eyLUsJA7Q
	IEy1krmYwpI27g07CqtvcPTjBGtHskzZyvhEC5jS5mdq6VGWS9gkPW6CW23MRpGd8lJjNuRUjAR
	JuLyrIqy0dkhuifam8F8zsgb4PreVvoLnGHamRWJ4hy/g+qw7dO4divbrGFk3pScKUnfRbeSJUs
	tUN5xn4ogKu6SWTMX1oD8l2zAQ/RJXTsoBaFsTlnwh9VOKsnEyJUCFF0AZfPi/Cn0GmSAWnHITm
	z0tLwei8hYoStoEzzzvFyZ8pzfTUQ/XbTBGJIX6inOSoO0c1DZetK5i2jH+z7eFBFTVxN0zfABj
	Pj4aEQ==
X-Received: by 2002:a05:6a00:4149:b0:886:9187:1a00 with SMTP id d2e1a72fcca58-8c87dce221bmr33380328b3a.59.1796073570730;
        Mon, 30 Nov 2026 13:19:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 9/9] pcp: upgrade 7.2.2 -> 7.2.3
Date: Mon, 30 Nov 2026 13:19:16 -0800
Message-ID: <20261130211916.1887290-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133606
Content-Type: text/plain; charset="utf-8"

- new pmdadb2local PMDA for IBM Db2 state from the command-line tools
- pmdalinux: new MPTcpExt network metrics, hardened /proc/cpuinfo
  parsing, better hinv.cpu metrics on arm64, nfsd client state parsing
  and a crash with newer kernels fixed
- pmproxy: request URLs split across TCP reads are reassembled; fixes
  for truncated chunked responses, premature closes, TLS output drain
  and duplicate replies
- pmcd: fixes for stale DSO agent profile references and a stale
  pmda.auto.update lock
- libpcp: fixes for gethostname() handling, derived metric parser leaks
  and an archive label set double free; new PCP_LOGS_APPEND_PID
- build: bison 2.4 or later is required; vendored libbpf and lscpu
  sources are updated, with a __u128 workaround for the vendored
  bpftool headers on arm64

Build without the BPF PMDA (--with-pmdabpf=no). configure enables it
whenever it finds clang and the vendored libbpf, so with the clang
toolchain pcp built the vendored bpftool, which fails because
pass-options-to-AR.patch makes the exported AR "<ar> cqs":

  x86_64-yoe-linux-llvm-ar cqs rcs .../libbpf/libbpf.a ...
  x86_64-yoe-linux-llvm-ar: error: .../libbpf/libbpf.a: No such file or directory

With that worked around, the PMDA modules fail packaging QA (dev-so
symlinks in pcp and TMPDIR references in the modules). The detection
is the same in 7.2.2; pcp needs the x11 DISTRO_FEATURE, so builds
without it did not hit this.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pcp/{pcp-native_7.2.2.bb => pcp-native_7.2.3.bb}           | 0
 meta-oe/recipes-support/pcp/pcp.inc                            | 3 ++-
 meta-oe/recipes-support/pcp/{pcp_7.2.2.bb => pcp_7.2.3.bb}     | 0
 3 files changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/pcp/{pcp-native_7.2.2.bb => pcp-native_7.2.3.bb} (100%)
 rename meta-oe/recipes-support/pcp/{pcp_7.2.2.bb => pcp_7.2.3.bb} (100%)

diff --git a/meta-oe/recipes-support/pcp/pcp-native_7.2.2.bb b/meta-oe/recipes-support/pcp/pcp-native_7.2.3.bb
similarity index 100%
rename from meta-oe/recipes-support/pcp/pcp-native_7.2.2.bb
rename to meta-oe/recipes-support/pcp/pcp-native_7.2.3.bb
diff --git a/meta-oe/recipes-support/pcp/pcp.inc b/meta-oe/recipes-support/pcp/pcp.inc
index bbeaf7b4f0..d25f717148 100644
--- a/meta-oe/recipes-support/pcp/pcp.inc
+++ b/meta-oe/recipes-support/pcp/pcp.inc
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/performancecopilot/pcp;branch=main;protocol=https;ta
            file://config.linux \
 	   "
 
-SRCREV = "87fc51f5ea667b1b532a03752b1a9091b5d6b3de"
+SRCREV = "0b812a88d6236f3b29c0e9b0bfedfae8eed7bfae"
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 
@@ -27,6 +27,7 @@ EXTRA_OECONF:append = "\
                     --with-perl=no \
                     --with-python3=yes \
                     --with-perfevent=no \
+                    --with-pmdabpf=no \
                     --with-rundir=${localstatedir}/run \
                     --with-sysconfigdir=${sysconfdir} \
                     --with-logdir=${localstatedir}/log \
diff --git a/meta-oe/recipes-support/pcp/pcp_7.2.2.bb b/meta-oe/recipes-support/pcp/pcp_7.2.3.bb
similarity index 100%
rename from meta-oe/recipes-support/pcp/pcp_7.2.2.bb
rename to meta-oe/recipes-support/pcp/pcp_7.2.3.bb
