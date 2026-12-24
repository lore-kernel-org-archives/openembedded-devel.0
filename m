Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4837.1798097502673410744
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AkbtWHGb;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso26712eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097502; x=1798702302; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K4KS4Lo+oDpwSEKrKTq6oiuSOfI8MJbIe2fGnMBy3YY=;
        b=AkbtWHGb1AC3xgIeB5YVP8nQXUq65p2f9j5PXlRF8SyNIijprkDWC9m7XKgfNTN8Ut
         bOpyU77T5xeYuB1D2shSviIa2RrQBLh29cyx6S15sD7THQV/N5q9S1tSAoB6pOjMRVBc
         wwOxqIITd1S3BLbc13CMSdYsMnjxR+PIrlALlu6/l0+EkUzLbxr/soQUZFLxlDd3tEA9
         ajKYyntxfR1Xb1P0jWYAw1jPcMTkszSe7JdH+yFiuv4ObvwevSQibD4e7RVhDMcIaDnb
         HizMrNSsoERn7KbxWQ0lqiLZsEsCN3reYY5SEmBfr5HW0M4ZhyZkp+k65TZ9SDwAEjG+
         H3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097502; x=1798702302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K4KS4Lo+oDpwSEKrKTq6oiuSOfI8MJbIe2fGnMBy3YY=;
        b=yzs8c/1tu5y/oUpqqil7+Rknc0BOaXwAPEiouNS9H/ozNeCYbKJWa/CHUNBRWSJIfy
         xj39nD3A/6LuBC3rhX0QB0Rgn5YHNZp2VWcLOFBSekHAiQ7YGGhUKBhv3FJvXP8HeDGW
         0ICVeACh/8+QPa8OcYJI0UIwVYRrcRNSQ0Lq591MfQordN4Mgko9DzQmN6VROWdXadC7
         Av/3hjzKC3EPz8xvMBJdacjKAR7oqrtRKRkY3WQmeX93l9+l97ukvKvqdNdVW6QXBbQB
         MMw3eInEtPFGlz9HiMtI41LqCofqjcmgok8iwvX4puNGqPqj+I1SxqwzywmfUWhVpzL/
         93kA==
X-Gm-Message-State: AB4q+uHARbXQbc1cahVQRQ5fXcMTn9EWqcw5I+0eeUafix63LN70fYS8
	Dab2/7+E4+cHjwN1tk+oVwf7oGBGmiE2xtZuzFvA4EeQ/5sTXsQ2JJxkFRmufcSZFmLlDZnh
X-Gm-Gg: AZFdTZdsV8jA4WTB+QN1Kq38zb1KyfbJ1IXeW2BeB+9elvItJNY/L683+V24HcSzfpO
	papD4vwioj8Ak2VqyX1Yzx2ccSIuMZz5KD7+fqOl1hhLuwzCNCcraElmUc+85RylYg97687r9K6
	kfJJK717eKBZVDqfdzhmZjIDBRHJotq2Br4xbnAbAtXoZSzqacBvFfHP93/yzjmjlt6vK+cZzOf
	dlZqBsVeBI4OMTo3vF2/gGtrV5utnCmlhowRFA563MmaDs6cVthi0sMcOZJrctRgcETJUZm3H7S
	AyA5VJPbernSV5ZmBQ6fVHCl1WOq2UqSX/3dVxElziI3Z2d1Xgp/IGEETLrwPpuqrdC9m+vzcJS
	C9GEq9+F23vdMHjfgOxbmV7uxm5wU+BUNBLt26jKfT7IVpYOvuSaIc4x0TrpIfhfcH0rhLjsXCO
	KHTFD1h0pV2oB3RhNmUhSBOA3OKiPKqDqqUxyLHBGv1ChmKmGg+z8xU94+8ClINK9DIkGA6HrDT
	IRL9Q1CxtIa7qD2jBVn6Wah98ZWOaHFALpomWdEKyO6UElOEMJAxjcdzU8lxNXIR7l6+Zic01QZ
	DTlMSNTf+M5A3vpjtDD+k6YtR97CkVVq9Kb7OfUZT6eLOKMEXyxWc8oIoW25TTrBpndrjPKXeks
	9mM8jF9xIc28FRUyE61FudbJWKonz+/H+q/uFLu+v9RHnO+YqrdWMNeasZmDur4OjrlUYrMh/Qi
	JgJmb0X139wD0NP1X2ZUC5ypz0lXnHTGR/4TR5586FTwfmaVHaPPMg/FX21vVTp2gNEV2TsmE75
	FJpeSvsGbSpexUxHcpnSUaV/MD2LO0Y/dP3yBMBAFqlsjqAp+Jt9FOyzfib6ArmY9f6HPF2C0lE
	e9abFe6KCbzNLbWC0LkgM3s7lkYQSdZpTJF5jxHRcFKv7wqI
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr11349532eec.20.1798097502053;
        Wed, 23 Dec 2026 23:31:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 10/10] python3-types-python-dateutil: Upgrade 2.9.0.20261218 -> 2.9.0.20261223
Date: Wed, 23 Dec 2026 23:31:22 -0800
Message-ID: <20261224073122.706846-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135011
Content-Type: text/plain; charset="utf-8"

Recurrence rules accept relativedelta weekdays.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...61218.bb => python3-types-python-dateutil_2.9.0.20261223.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261218.bb => python3-types-python-dateutil_2.9.0.20261223.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261223.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb
rename to meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261223.bb
index f1701a8e61..3d306d72c5 100644
--- a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261218.bb
+++ b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261223.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/python/typeshed"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b6800000ce9352c"
 
-SRC_URI[sha256sum] = "3fb5733ef1a632cbd01c478d7e73c545acc5e4734a877525c7c7f6178e28c6e9"
+SRC_URI[sha256sum] = "3342316c003a8380f8eef165ac0b73433b527e25d75ff4762e56d1f31c33accf"
 
 inherit pypi python_setuptools_build_meta
 
