Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26904.1796175575228772728
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:39:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C+gJRrte;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so21531404eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175574; x=1796780374; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q2E50C0DXO0E/rfvJsuuyDZ8//O1ggu9UVYR/6JOJk=;
        b=C+gJRrte8GShHy7c919ibuvl5to2KzCuy0n3KMM85iTuCG3QQenWnsXq6cINJv2ShT
         s5Xf8n5JjHPxOqKUY4n8MIqneYE5aPfXfkgixCMI3h2G/k4LrjILQinx2YLDq+6z/+67
         mdWIC6RF0rRQ4/u9DnU9OunERf+U+DaiHpyyWL+D72DdDPsrnyOkk3DNiO9mEs10WDi8
         1scK5DJ9T8nHxpFycWd0UJo0rQF1/vE/dS7eSavKxCRP3HzqyffR/ksC2Znsh1Ojq6ja
         RmB2JE3VDiOGq0w2vvuNxM4VPjy4ofQbDXfulbrLJ36mA9cuN05Dz1e9oA+QczqUaN8u
         9PeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175574; x=1796780374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q2E50C0DXO0E/rfvJsuuyDZ8//O1ggu9UVYR/6JOJk=;
        b=qXzGHAT+ifvXuICztMuCp807RXvUbzuPI5W87VG+2hlk/Lb45RaKOaIgiS+kd+3yph
         B7xoNv864FvNpRb1SDaBYWNoFXfpqyL6cdkEoI0cVNEd4YHjkrD+hCy6YgLA6Tgo5mtx
         upQjRQqDRTWS5+Zbe/tykEUf1Jc5ccJw/timn4HAB1s4GHahDCiZKIM15HZlfrdrWhmD
         woxbRDRJ6ddxeyCMAyRhSbmxZwDNgZW18vfvh6CtnXaH1pdhz2a4JdJdnIza/rWiNpS6
         m2gL4x5ESyFnLjD4jijVNSkOzhBkT6rOSWXOFHB8fJhSDdCKDzZokRMb9ertkdD4cAEL
         t/Uw==
X-Gm-Message-State: APuU4Z+F+caHqsvLhYGy517xbfBpr1vrsTNmFPBoYa577516+1L/O3Qi
	qqYxD2PjTyt5/X5/Ld+y/ilddr473ZPNF3n60M4JLdcIgIewh1++f5K3xViaCPGt
X-Gm-Gg: AZFdTZegat+MYrWvJH63TS4rqBhTEsn2gDIMFWA5dCkTohU1MVUVl9/+1U0RN3XuFDr
	WLt3DtC/5WmRD8VAQiOwV4rsgEKJqyp9FjSUwqH4SuyLi2WJqXGWATSZbP11s26O2gixQbfUEZk
	WoUJqPTrLwzd623g125U3en6E/MuIPvI0PCTouogt0Xcx5vrEta8NBong5Vm+bv9+hnHk36QdPX
	lZUnm6Np8ETEvJkuriz6A3jJfr3+trtx9nP6X8VEFLjWMomc60s8sgUVeCWw6k1se2M4OpJ2pHy
	wmk+/PMhQkv+aGn0GD3hSEfY7SBQHE9D03txHdpYWZFvzG68yw4NVBrnQ+yUAF2bRYHTlpKH4HP
	ABw1qU+vK3B4E1XOJ3nV1mHRnjBzJQBSW557M4RqYSiJIb72WSmZyynnO75v+51ObbW79CFIXOo
	FxDlnvdj0JXX6HaMnVhrIqqlaS4X0LPTWakSR7DSsqYK1jkLJ6d984MMlFCLV2mZOs6GR7JOMXd
	+WiKdUjXag9w/MlL0bPwuuSXKE1E3fDq22Fzphx6ZJUcY0KWqwUj3B2NoE2L7HwxLUlg6sc65Qv
	xYvHG4tvpCebaEx9D10QJYMf5EAKcaZr3p6CfaCYwMT2nmaE7CXMW9vqiHFuUAPTBF5jdaDNnKr
	ZlpcfGNYIznqQ3Db92i6Nu5ZhdHT38EPsXVxZr3Vc/W2r0WgZz+y1lH7gJLqVW3lgj9GrxBknsd
	jzLrg+kkYZ8dN5qJO+q15e90W5QBybVzz/w+RuvlkPXxyMXvKQ160xmET8ChgliQW734d3GKABg
	ZdRn0oI2+gTDZfcPTbhD0wxfXA4pdtM4Bal/0YnKHkKypFmVLeIDkcFxcbPNcgsYKAiCW3HBTtx
	javu
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr28196206eec.4.1796175574349;
        Tue, 01 Dec 2026 17:39:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm102453790eec.20.2026.12.01.17.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:39:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH] python3-constantly: Do not pin versioneer to 0.29
Date: Tue,  1 Dec 2026 17:39:32 -0800
Message-ID: <20261202013932.1713749-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201203145.3954930-18-leon.anavi@konsulko.com>
References: <20261201203145.3954930-18-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:39:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133798
Content-Type: text/plain; charset="utf-8"

constantly's pyproject.toml requires versioneer[toml]==0.29, so with
versioneer 0.30 do_compile fails:

  ERROR Unmet dependencies ...: versioneer[toml]==0.29 wanted: ==0.29 found: 0.30

Drop the exact pin; any recent versioneer generates the same
_version.py.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
Needed together with "python3-versioneer: Upgrade 0.29 -> 0.30"; harmless
without it.

 ...t.toml-Do-not-pin-versioneer-to-0.29.patch | 28 +++++++++++++++++++
 .../python/python3-constantly_23.10.4.bb      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-constantly/0001-pyproject.toml-Do-not-pin-versioneer-to-0.29.patch

diff --git a/meta-python/recipes-devtools/python/python3-constantly/0001-pyproject.toml-Do-not-pin-versioneer-to-0.29.patch b/meta-python/recipes-devtools/python/python3-constantly/0001-pyproject.toml-Do-not-pin-versioneer-to-0.29.patch
new file mode 100644
index 0000000000..2b88da8f7b
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-constantly/0001-pyproject.toml-Do-not-pin-versioneer-to-0.29.patch
@@ -0,0 +1,28 @@
+From 15b565112554c5ac2ab25a12c260f7f4821a255c Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 1 Dec 2026 16:54:47 -0800
+Subject: [PATCH] pyproject.toml: Do not pin versioneer to 0.29
+
+The build only needs versioneer to generate _version.py; any recent
+release works. The exact pin makes the build fail as soon as a newer
+versioneer is installed:
+
+  ERROR Unmet dependencies: versioneer[toml]==0.29 wanted, found: 0.30
+
+Upstream-Status: Inappropriate [oe-specific, newer versioneer in the build environment]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 1f9877b..76d1948 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=68.2", "versioneer[toml]==0.29"]
++requires = ["setuptools>=68.2", "versioneer[toml]"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-constantly_23.10.4.bb b/meta-python/recipes-devtools/python/python3-constantly_23.10.4.bb
index 7ea0a8616b..78bc72e74a 100644
--- a/meta-python/recipes-devtools/python/python3-constantly_23.10.4.bb
+++ b/meta-python/recipes-devtools/python/python3-constantly_23.10.4.bb
@@ -3,6 +3,8 @@ HOMEPAGE = "https://github.com/twisted/constantly"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=e393e4ddd223e3a74982efa784f89fd7"
 
+SRC_URI += "file://0001-pyproject.toml-Do-not-pin-versioneer-to-0.29.patch"
+
 SRC_URI[sha256sum] = "aa92b70a33e2ac0bb33cd745eb61776594dc48764b06c35e0efd050b7f1c7cbd"
 
 inherit pypi python_setuptools_build_meta
