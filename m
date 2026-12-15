Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6883.1797372287276536058
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=k64GmskG;
 spf=pass (domain: konsulko.com, ip: 209.85.221.49, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so952917f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372286; x=1797977086; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BciEweK5bzdTqy4yTxSdzPxkT/jqNprUedM4l3tEMHM=;
        b=k64GmskGrWO7lR+dx4PLUx59mhZ8a6GaCC69CTi9fsBIUBdieUMiqIM0TUUYhPSKd9
         FMiyd+wRIL6GPp2puQ2jvyPga8lTWSqQRjjIou5USpM3u+oVEd4JMMbvxcEud4Ni74rl
         jFamOeBSMWrhF87Bf6pryPMqdDeDz29VWTAWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372286; x=1797977086;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BciEweK5bzdTqy4yTxSdzPxkT/jqNprUedM4l3tEMHM=;
        b=mcqeiLFcbr2xURJZ0JjwytOIFrYiaJ9+jlauuH6PwxL6Jq3TODyFxRmQoJIiuSMAoL
         A/lcHiA9it930K2me0Fak8ZXIGCQAVx401sMCJgGhgffON9LsuS0T4L1efbLHbtZyPQ8
         mTIfwOXeQ37X8DmxbxROT07BRp313iJwNOsUtNXBhKh1ngqPDZAoy/UFwUDkJHIO0JOL
         p7qKlq44NClIwC8iUGCQbG8VlMqJZNOgvohF1182iLG1Nkga8PkkL1FXN7665kqtMna3
         /duXFlmQ8b6QGBoQJGlUzQbToE69XLipHR7oDmiw8MmYJviP2TMlRBW4jmxYv2e3V0lk
         GPBg==
X-Gm-Message-State: AB4q+uFrIjHKozYOURfH/9Z2hMK2vCIYcEgheTnhc/8JG0J0EnKHN+Gy
	WUyddXP7AEYf8F2tQwDVWJn5a7XsCk0Icphe6B14Y6RXlG2m0DcJbyjZWFoLD1I1Fm/zMPbgsGy
	brfy9
X-Gm-Gg: AZFdTZcxmoNhTlgjnDlCOITK8UbDxF7wPXIyJerDuy+X5ovsvKr0OZnW1Rtzucf9Z6T
	5y2VkuqR/mEjpPI2mn2F2rODWqsfPLUNuZz5SORfyjwQXdMzkCzqVCcmVEw4PtxqHVMGRmkZqmi
	fDKxmNOXJbBgeCRyFJjXqLQtg4adzLNoxeR6M4j/zuqXDVZXXqvy7OBenZr/i0go7zxkEXgwIB3
	kDagNBh9H9ospkGol4+ONVCzypQbOhhAGUK4m0yT/YZyFg8Iuys2L/q0+b6+DI8fHd2h1dVEoQj
	BfI0/ooXnDvp0QdZdFxs8lmf85cItvLq+3k3yxIFhc+d5YcTOA+z0vQqLpRAdQcbmrKYQuf2IRK
	5MvXthYvrH4RFqh+9yEjMIuvqAj1yI8ck2Iy42iOLu1tIoZjcvApGz/RcM7gosU2toXPzdQPJZP
	/t2sGF4PtaAyEURKSIrxMlyUjLzwtOFrlKwZkX78wHjpVWc+whwYJMqoJnOtJ23KDzwgu+yTl+q
	7LZZbbswK2ywrdmL8xOvSwfqoYNumx9Vh7mR4Gyw1+ZJzSlREkpVf0ihspes+VDPrdiSmpDLuX2
	pQSjvSGpPhCQ9aQu3kBkzw+u2MWJTU0BlhngAhyfYRmVDNuoI3Jl4mPwZtXgLTQzOJ1ZewNPYpT
	BcQRnlFg0CTsw0b/oL0bXxODSBb11ilYP1Guck7hcACz1dUqDWkC20R68ueLDn36KePpF01HpFn
	U=
X-Received: by 2002:a05:6000:2b84:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4ea59f8966emr844883f8f.7.1797372285868;
        Tue, 15 Dec 2026 14:04:45 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:45 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 05/21] python3-httpcore2: Upgrade 2.16.2 -> 2.18.1
Date: Wed, 16 Dec 2026 00:04:21 +0200
Message-ID: <20261215220437.827542-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134491
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.18.1:

🔒 TLS fixes for Python < 3.13 and AnyIO streams:

httpx2 and httpcore2 2.18.1 are a patch release with two TLS fixes in
httpcore2. You will notice it if you run on Linux with Python 3.11 or
3.12 against non-compliant internal CAs, or if a mid-stream TLS error
occurs on an AnyIO stream.

- Default Linux SSL contexts match stdlib verify_flags on Python
  3.11 and 3.12. httpcore2.default_ssl_context() now sets
  ssl.VERIFY_X509_PARTIAL_CHAIN and ssl.VERIFY_X509_STRICT only on
  Python 3.13+, matching ssl.create_default_context() on every
  supported Python version instead of rejecting legacy/internal CAs
  on Python 3.11 and 3.12.
- Mid-stream ssl.SSLError maps to ReadError and WriteError on
  AnyIO. AnyIOStream.read() and AnyIOStream.write() now translate
  raw ssl.SSLError exceptions (such as corrupted record or bad MAC
  alerts) into ReadError and WriteError, matching SyncStream and
  TrioStream.

httpx2 has no changes. It is bumped to stay in lockstep with
httpcore2.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...{python3-httpcore2_2.16.2.bb => python3-httpcore2_2.18.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-httpcore2_2.16.2.bb => python3-httpcore2_2.18.1.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-httpcore2_2.16.2.bb b/meta-python/recipes-devtools/python/python3-httpcore2_2.18.1.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-httpcore2_2.16.2.bb
rename to meta-python/recipes-devtools/python/python3-httpcore2_2.18.1.bb
index b2a72c3949..dfaf6f1058 100644
--- a/meta-python/recipes-devtools/python/python3-httpcore2_2.16.2.bb
+++ b/meta-python/recipes-devtools/python/python3-httpcore2_2.18.1.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "https://github.com/pydantic/httpx2"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=77c5a523c15d4a5887b081bba41ca110"
 
-SRC_URI[sha256sum] = "6c519d0f7b44f7269fa9bbb4d2763db395a4a2370f046d8e8e0a4b38227815d2"
+SRC_URI[sha256sum] = "102fedc5041ea203b7776445c5a3a41566d8225b030a4bb33cd9c7486645cd5e"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

