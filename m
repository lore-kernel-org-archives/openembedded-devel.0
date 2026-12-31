Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34396.1798721629108338080
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OylpSwkt;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so12785223eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721628; x=1799326428; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R0BC07WRbmxR6+EgZp5VaRwO5kn9H7NPSH9ZuVFbK0c=;
        b=OylpSwktASC6RlhGYF7TWF884nzvnLuVkBIuPZBKYzztrqydERlSIePnLNE0RVcXCZ
         zF14YgylsVTQttiQGFgOqxLMn3khYwl8zgsDC8KGfQ297oDTTaQV3O6GUllOSWsva6I6
         /WmFJS11tfOmjIEBzNqpfys563m9+jXWsx8TnSCk0zbKkWKUL8CMyyt5hFruC7406SrS
         EBPtun87tvIudG+6wmkuMcv8ehIIa0SNMYQ2sStqpAwx8Ja34P4mzD5oz9a82462osp3
         ZIWwN88N2RaEUnmljDgt3dw23qTmSotU/LEotLkaXPbsgV7rehGUyId3qYN7x6Y1EXNe
         nWZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721628; x=1799326428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R0BC07WRbmxR6+EgZp5VaRwO5kn9H7NPSH9ZuVFbK0c=;
        b=fDTO0Hgs8SBiw1IweCnWd2o/afIJEhrkLVaEF9gMNhVV/WT4Nn8+yO0XIHFFUOnyqZ
         yYVQ32ra1/Jk+EgHbBSa6wHX4CIbT0bpLanmx1IeTnyzuYiyYraSzoSSUMxEk+XNKnoY
         eGFcOBG6G5tOFr2mN6V6tTvnK475pRucGXZeA1q37o4D3Zed1zcgd7h0J74ikU5kDddg
         lTfyNMzSnuOSwjOTxaiQflBsbIVEg7Ca8+ZRPV3MIHsmdLKHCD4KB2699976cgtb1di1
         gd64VfCmVtJI3CEdgUYf2GV3QmZ5hdodnjsFXdEI6+PMCMMtaGB6GHqkqTtHwzMxt0ub
         a62A==
X-Gm-Message-State: AB4q+uGEZAvMnKOn0BAnP+1OZ5dRFR9NWcwsDmyF63vr4em7GZAKwBr3
	ZFi86X24QvM2dnRWHMsGU1FW4jXwa4Ko8m669CLAVwlPaUIGw6QChtabx3TFDCG+Upw=
X-Gm-Gg: AZFdTZddvwRrkyOgpB6vEtnuJtuxeS/N1tt9lGgbW5wZSSZU++5li0nJHEzSKLBKJjB
	sFCbIpaQ3YSw/qCPMLc/9EwCD9XXgmLxKn7/kytl9yVSLDPAcoYOLQ+w6ALXLgPemQfT3NWvBzZ
	c7rwm+cjJ0WXRMy1KSJCtEqvHs/hG67MBwcTj6AfSgCkyfyldLOLg67i1/CkeOJx6wyHh85QcLO
	FYjIvX0jNbB+jWIpCbYnMDou61dbFTpH/1u9+sur1K/NR7QenNj4kVINvShTinp0Aon2Gj/flfH
	CePT4jRh2KNQe5MtC2SkHPyM6LnSPBVQIV+l+hNZF3C5i8IfLS0ZeoaSEB+ooOptLem9GfmJs5B
	QLrP+fdim2mGomkT6zf8B1pTTjRRTfDMYNLyUywCqJNedy6LWctPixf6D3PhRrS2KQ3es89TZ3N
	uuRqwrGgnHmRddjRgB8QHsJbl0tAZgdT32L/ePqqUn8t9DDe0r0UBMWqY0LVW6c0z2hiKJvJa2w
	JhrvSYfYLXBdFzuguoe8wzdEVQyjh+OChAz5vmKb7wLArSSZZf2unYUzhwMGCsl5sTESqkK6MPw
	fHND7HgJZAFikzZoM5IEOdXfwY2gzqstsC045ENoLgPPJHji7GDLq7Ft7gQotMnZQMbpeQay/dy
	p2CQqtil8dC3BurBU/mHeP4/JxBhPcVchLUQ69kT9XjGzivOO2V9ODK+fBfFhT6pxO+fHSDt4jM
	GbycPSSJx2XU3JqLLY7zl4bkSI2yVQ4Rn4usy2Mou9BP0gW62kFHg3sMBD/Oy9tXgXdbUiDUJLO
	fKndxmjtDjmuHnnsAJ4d3MTE9iCC7JlK1/o6LNHjUKeiizQhZkgHSqxdgF1vCriuzJIn91CFlZ8
	J/cwEjPlB/6Pwxc3HBF7a7RY3A==
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr42444846eec.27.1798721628426;
        Thu, 31 Dec 2026 04:53:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 12/13] python3-typeguard: Upgrade 4.7.0 -> 4.8.0
Date: Thu, 31 Dec 2026 04:53:35 -0800
Message-ID: <20261231125336.167904-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135233
Content-Type: text/plain; charset="utf-8"

Notable changes:

- Checks more by default, so existing code can get new errors: the
  contents of Collection, Reversible, UserDict and MappingProxyType, and
  annotated names bound by "for" and "with".
- New options: TYPEGUARD_DISABLE=1, warn_on_unchecked_types, and the
  argname and return_callback_result parameters of check_type().
- Fixes for forward references, nested classes and module-level
  "if TYPE_CHECKING" blocks.

The tests now need python3-coverage.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-typeguard_4.7.0.bb => python3-typeguard_4.8.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typeguard_4.7.0.bb => python3-typeguard_4.8.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-typeguard_4.7.0.bb b/meta-python/recipes-devtools/python/python3-typeguard_4.8.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-typeguard_4.7.0.bb
rename to meta-python/recipes-devtools/python/python3-typeguard_4.8.0.bb
index 39195766b4..6896b201cb 100644
--- a/meta-python/recipes-devtools/python/python3-typeguard_4.7.0.bb
+++ b/meta-python/recipes-devtools/python/python3-typeguard_4.8.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/typeguard/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f0e423eea5c91e7aa21bdb70184b3e53"
 
-SRC_URI[sha256sum] = "060e0465dd9e0429301f5f9fa6b39d53de271e9415de85461037b4631a7e6f2c"
+SRC_URI[sha256sum] = "fa8db716712f7a3857dc33179ebfe0a596d9791d0d368d90cee896c3dbb22c28"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
@@ -16,6 +16,7 @@ RDEPENDS:${PN} += " \
 "
 
 RDEPENDS:${PN}-ptest += " \
+    python3-coverage \
     python3-typing-extensions \
     python3-unixadmin \
     python3-mypy \
