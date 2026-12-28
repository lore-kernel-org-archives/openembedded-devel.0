Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25727.1798440314507759563
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TwHmO+mY;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9497993eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440314; x=1799045114; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9VH4WQ6LuyuO8JhjBPkAzzwQ7g99sSI0PCrrdJKPeOA=;
        b=TwHmO+mY2a0xAkY27iV0BAs5gig7j+Q+saGD4diYHo55PLDXY9o229bIS1f2qmArj5
         AzQKrJyhQSQHor31XOKLgh8C7ttLLY+XhcnGfsCoaIeCakj/lVLt3w45MOVjFccwhpbw
         HymWeefe1Emr5GNgPVdJBSEK6LKucah+q77B6XncnBlxLVKoruOjH+gSielg/UKdtRpx
         G34mipTR4HaiS7goOPC93axIj0zDmsbBlwgM3mVFlppAWN0Muxlqb6YzlKSphDQY/pXe
         uMSCJzrmxli/ZSu7sCmdgyuevsxCLEcvW5uoLRY+YzylTnTLrrXtA+d88XDMkA//upop
         2buQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440314; x=1799045114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9VH4WQ6LuyuO8JhjBPkAzzwQ7g99sSI0PCrrdJKPeOA=;
        b=JY6bgo+XU1Uo8I9Zs/6pi8fBBoVGa3HLyNAE/cV95Sf+LFspPTPab8+3QEgG0FPako
         +GWw6kPeiUZEQH9KlJYiZP9RujWne/TUI++E3wzi27xpQd/0UFn1uEyM5YeN3104Iht5
         kH2/Wt/lq7qPPvAENfLrJfjGaK9EaqPvmSEYjqiyAjjEtlWlE4IXqOp/xQbRUb4ccI5N
         N81jNGZVXKQ1cQuAG5mVFc5dz0DTU5cWkyFp+yJax3o14IKR1P63w3MO8rAhiKaskdUS
         IxKU7sMqOZB9yVf8VGaf+WzN8c/XaxASxPgd9xa/LV72RuaYcB20pi9ln1Kgg5puZP9U
         3xLQ==
X-Gm-Message-State: AB4q+uFOuaHoIPOiyL7CxpN+vvHYJmW+owyKCbDyuUxZJkLXMoly0/f2
	vMXDkXDahKYUdaANI0LZJ92HEuiOM7XhvXlLOm7i7Di9W8BvOugcAmR2vEaAIysUlF8=
X-Gm-Gg: AZFdTZcfp8i4lSYHf24IL4TeJizMFhpjm5SSzepiDQDuNwTY4QKkR9IjIjAgtDQaDkt
	ZrV8hjcNChtM4z++DyItqbhm02clMty8G+BTWZlXGZZXQIpBM06MahoQsrF9nMHxnRsUmlyxBrJ
	yPxTHregYN7aPZwcsp2sh58Nct24o/yFW60ivsQ6MOwmUOnxwqI6rTM2Jso1fAwHxgW7lV8fUG3
	6MNKT6Q4Gn4MOkp0E8g/wueAP6gafHFOBLIUC1LTUgUvUAlSPrXkQ5MmG7swtIJNQdW3fLfNeCo
	5/bHLkplta+sw7RjUW93HixSJUU/9j0WaRtbnf9egAiqEhgIbFsVQUOElD8Hf5qYY5BIftaBVKD
	At8o4JWf+Wu2eGvv1Be4NP/d5yg/xLIwtPfRuZSIoM6iOvNozcV8mm/gAqMuvi8SPCxXn54Pc0D
	v7jSC+5juBgU9ajRdyiRG3Mbxt7C/Dm1Nn6esZzAl8eJOTEz78l29uDVxKweR/MnmAEy9H4PyTx
	jMavUrxOE/E07ONUBjVRzz6fHJYevaLHgbBcDcGVPC3P52g2RbGvOteCBEWdGt6kp0zCqX+mT1a
	dtd+BuUvznpHnYOX3VWvUNKkq5Xz1+MUN2nVNrVYu7bLzT+qxAcQnqPPgsIj4Zio4eUdqtlFcOm
	bgEqelb2j2cJquaMPAEdNG+jNGNSn7BDghLnYvEaBMzQ71SQFsSxxEDeaV1YunEl7YG6OpE592c
	QZaaD+/Aahdo23DmOZHs6o3VzXduB1om9lYSiIB5DewprmN4YrWxoTfH03fNEGGexogCkmZI24Z
	yJOwGcf+bK5EtlEnn6o1LsC+VCf9Ys68FitFT19b/snWuGB7E9hP8uOHP49E5V8Bb/GvAmhHGNo
	apAVDx7FaONVDY0tNKT9oXSzgPoMb379dcvISXXg+lTPGsQ=
X-Received: by 2002:a05:7300:2149:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38b278e4026mr31142264eec.21.1798440313790;
        Sun, 27 Dec 2026 22:45:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/6] python3-matplotlib: disable the pybind11 debug checks
Date: Sun, 27 Dec 2026 22:45:06 -0800
Message-ID: <20261228064511.1121146-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135113
Content-Type: text/plain; charset="utf-8"

The meson buildtype is plain, so NDEBUG is not set and pybind11 enables
its GIL checks. The extension modules hold static python objects which
are released after the interpreter is gone, and the check then aborts:

  pybind11::handle::dec_ref() PyGILState_Check() failure.
  Aborted (core dumped)

Set b_ndebug, the upstream release wheels are built without these checks
too.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-matplotlib_3.11.2.bb       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
index d6f92ddf08..b3159a00e6 100644
--- a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
+++ b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
@@ -28,6 +28,9 @@ inherit pypi pkgconfig python3targetconfig meson ptest-python-pytest
 
 EXTRA_OEMESON += "-Dsystem-freetype=true -Dsystem-libraqm=true -Dsystem-qhull=true"
 
+# As in the release wheels: the pybind11 debug checks abort python at exit
+EXTRA_OEMESON += "-Db_ndebug=true"
+
 # LTO with clang needs lld
 LDFLAGS:append:toolchain-clang = " -fuse-ld=lld"
 
