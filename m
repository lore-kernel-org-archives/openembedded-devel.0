Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28743.1796028463312142136
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=z+t0FTTV;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5979767b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028463; x=1796633263; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVhEu2Q7Z2YAjiMB92wx6HJ1uAHUjycQAm/6ndDlsMk=;
        b=z+t0FTTVPyMRJTYi9TPvC/NZvusP+Azritl6rNMmVzxWdBdnZOOe4pBqsheNmnQGgK
         FxMmU9g90+jGyS/c3Lb73fcZyzLYukKsXSOrMJnqCbWLhkwiE6hIXtEJpG7uzXcbwkDM
         72RH7im06/suyF1WoZBl4LCERcG4RoVsg5z242IAjINfUOGce0TzgZvoVzy8/0jfQ5gS
         tfYtiktjU4Cu56g0DtjCYPS/9UwhWkCyYgfh1gnAwxNIXVzbL8cNt6JDL2T+eGD3LfvY
         wHFd3yNBYQu0tyCSvb2moaN3/Px7RMmtTHEkyjj9jjb2yTbcgu2gcsFPYZ36nlaYp7WY
         kUew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028463; x=1796633263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVhEu2Q7Z2YAjiMB92wx6HJ1uAHUjycQAm/6ndDlsMk=;
        b=M6iuyhKB4CCR+6mpLyjVyeKOgd6mf3/592FTGJJGcXTBrPIDN64GImVyZCORfRTzcv
         GkqyD2nUMqTwJXx9czC0jKoYk3nM1ArGDEdm+7KcBZrya+zEW4Ye3Vz3XeO3Kpg353AZ
         9ElAeKWCX2JDdY3f7a/cphSCVJszTHoKf87GRii3nk2kpplmFR4dLrBrW6jSwUsgIiSF
         8UKcsTCErPC5A668lRUoAiDvO8IUmgyZJcPbbrcUkhjZIkg1tNMNr18mHurSEamiJpbd
         W6Wg9eu8p1apntOa+5BqcP0TbmTN+fmDqpvLzq3tzkbsoF03l9tOl7QJBcOQb+yDWZtS
         1cmA==
X-Gm-Message-State: APuU4Z9QEOjueGw7MJfSdOamH/itCqVTF4tF5uNY31ogYvfFc5kDDqkn
	bFhs3h99CUQBTkmjKdnARjQJztkiBrxTpNBKHe5sI8V2JBtzF0vRSXWbxe0AjdCQ
X-Gm-Gg: AZFdTZdCXEWWSmP7k6rkbDDRu7PJwinGGnJqn7xvzzoeWZ0gPvTbLS8wwrqnlrmQ8+7
	sPZna93G1xAGTG3NO7bVbfQUbKHJGHiKoDsYZ/huBsAQKS4SqAVKZBnkWRoV22+V8tLC87Oo6Ek
	vmFgljFxUDAoLAEkNapF5lU9zM+3KdQMXmDFfZdVMnoys5fvREkrQHwQSauLLmQr19YmrlR7CSy
	nH+6JSoARxN6/bugS2YmFslp79ujsOEdfNaj1Q0CXhsMXjJlZ5bHHjyqhVxbEgG6ErjGgEw/Q8c
	VUP8iy0vyaYQ4jlID6HCzioB+W7XcF0USNUjYLt50fvmRNMGjIX4ihAtCn1dAdaYEoDjIVcXwT2
	SqOt23CSN5aCRA10I+c1mOlAf+CPC4kPOzRf3/9RPzHDUKO2iX3GfjPJWzWvIukRhU+ALWvQEy+
	ZK7QlSuRFllTvdCLxiLDyh4fZRGMkpqnqb4eHfT37LedsSp1wVF9GvJWI9wqhYBvvAk+1sxpm1p
	c9B9ISxeeKOI3D95i7ME9YLKe3If5aPaDGu3+15Zqdnav2r1vted+WsQ5COkpadIGHvl/1tWKk+
	37SXsIHMrw1Aw76I7vNO5CrebxDcIpay0mHstfFo8zL5zjtR4m9V5gde9v0JdKZ1R12tyt2YX4G
	TktiS8Qz6jO8POzegKkSkurNagkJ/FYoLYRWxRbnAMFntoQ6GtMLP/fWAPExSe6NBjcAOx+pmQ/
	pPCIMrI5JMsUjrKBbI7Rwbj5jwmQ+/Mcg1X4Yi2kHxBs8Z7tdMG8vWDDj3C4EHd3LwwnFl+N95e
	UQ8soxFAhMz1QEHYT0CYJHbn8nUaaFcFiaAN2+66xoOfigDFXCqq9pdXOv4UpkwU4YuozYnjKU6
	mfrq
X-Received: by 2002:a05:6a00:ab87:b0:8b9:227b:bfc with SMTP id d2e1a72fcca58-8c7db1eec91mr24638823b3a.1.1796028462657;
        Mon, 30 Nov 2026 00:47:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 56/72] spdm-emu: Update to latest tip on main
Date: Mon, 30 Nov 2026 00:46:27 -0800
Message-ID: <20261130084643.1500716-57-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133493
Content-Type: text/plain; charset="utf-8"

Move SRCREV from ea77f25410cc (2026-09-08) to 0ffa9e0d6b9c (2026-11-26), 40=
 commits.

Updates libspdm and SPDM-Responder-Validator to 4.0.0-rc3 and later,
adds multiple requester keys and per-slot provisioning, the
--data_transfer_size, --max_spdm_msg_size, --cert_buf, --cert_block_len,
--ct_exponent and --rtt options, and rejects requester chains that no
root anchors.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb b/meta-oe/re=
cipes-security/spdm-emu/spdm-emu_git.bb
index ecb834a1cf..dfa1b95d45 100644
--- a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
+++ b/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
@@ -10,7 +10,7 @@ SRC_URI =3D "gitsm://github.com/DMTF/spdm-emu;protocol=3D=
https;branch=3Dmain \
            file://0001-spdm_emu_mctp_kernel-provide-AF_MCTP-fallback-for-m=
u.patch \
            "
=20
-SRCREV =3D "ea77f25410cc01098320c0b44b3e150192ec4d5e"
+SRCREV =3D "0ffa9e0d6b9c2104a865542c9b5054f966253fd9"
 UPSTREAM_CHECK_COMMITS =3D "1"
 inherit cmake pkgconfig systemd
=20
