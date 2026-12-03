Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11643.1796296620240575984
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fdnxFQI9;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso6978968a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296619; x=1796901419; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzjUt27RZdU4OhmHhLpbVv9MPBMoRvHCewlVNUvmq40=;
        b=fdnxFQI9/DZPoNviAPskIUmcynozUQ6kGnT7PK76ZIb2ywUhGHVMD5y8m0MuGD9NyG
         zU7CHUAqUchN6NImz+hR6du4p8K5GZkWVQCQEVYH9P0uYSX2/ocrkIOaqZlj75K68jU7
         WlKW9HFsyAMvtjkMjoezR0eGUbJtZCCicyU5dvN322Hu1UQR0/KudEN7Z9+ZQz5LsFZe
         QHe/XyKh1I07Y9sMTTMLq2J/EqQmSRGBIXF9zE9j0Mpjn+CkpJ2cjStShImlpkAoAGct
         VhhlEV+gJQeRxWrWnxBh6xm3/GSMUuHfCeYBt1gTbfBwyGE8qQP9T9nSEVV/XHMyR8zf
         Dnwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296619; x=1796901419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzjUt27RZdU4OhmHhLpbVv9MPBMoRvHCewlVNUvmq40=;
        b=nyU9G/UBOqPuaL0Zk3bQUMIFuCNnA6yxIZG2kt64OjnyMGXfT9ktHtPfKL28oDw/db
         SB+sMvPp2rjCtJynqrx2H+tynn5JUIHLKFno38yytyYn2ttArGlmMOKye8bqJfv95BlP
         4oZBNV/U1GGoDbwyJMDhT1xoy9eBBs7nZwCqrdQhi7Ld7VFthwpgcD/q2aJZ8vSE91G1
         PbcHB7PjmgQCLqu+ntR+G/i6LVduQ05coXUcnB0wJ8p2zJM7iwcR25Z7OTM1XGu0zeBb
         stW1T4w76r0F8lnMg7oMZyfb0trEXjjmYrwzYBFPPqBxjQHXLcxM5wOyx+TRYSdNBN69
         aQ9A==
X-Gm-Message-State: APuU4Z8d+TiZ/R8WywalTBrfuE6Z0+839v9pkvSjvqLVtvYfI97KbqKY
	2nP34sRiS/AmGhNWcMkuZOvqHWOjBDuxwakghO+JEKeDQa15LiRR2SeieUwimSoO
X-Gm-Gg: AZFdTZcs4vn8jtSGLiSC1MKKZNHZYL2eelsFVlSYF/ycXwW/x5laLt92hNQQ3ZPoYQH
	uvzbfv1cbMc9qlXkKbEw1DmnPhbJsKm8cSLym4H48PWRaGQNpxqNAEU2elpmnb5jcdlmQXYiGHz
	+ptZdJ0EENskQdUCMqL26GRmdTokj2jc3IKayaz0+vxYmrfWBbWEp1xnBmuek4GtvLyohTVxQZc
	jgH5LsXz416ubJz8JGksjwrYhF4Zrk/MuavzvaCthnIOl1NWAo8XNm2b53UEZP72Nc7YQH+6Fe9
	9+7xqctuyb0kI41Yf9LeIB/asyRCZOWuZczrg7MHnpuHd78eg9CSYY0fGBLJTS7sidBfkz9rlCM
	6YUzNA2KO6jJizmacOa87RQMCcz9QBJCsdaiPBQtCYKY9UGKXXDJlLb9PQz2oibkVh0DOe/BHOj
	9Xfh7YimM215xe+MdJXh3ms9fPoJqCUZCUteSkpsWq8fbDXnAEmoU9EzoCRd4GQD3yHlRsNSvb8
	YuyKB2p5A6u+Wh/XrQDttRVudPhtN0IT2i95kkvUgnKI5clcQfr0IPgRmwj/mKO58DmCybW18xp
	+Dwlsqrq+3tOQQa5ZUogQxjWDWmpPN5TfvT1EX3V3F7xza17eqkmL/uy6zodS/4vrTqAyDxqYwR
	CysA1k+kmLIEl2Fp8QqwQpg==
X-Received: by 2002:a17:90b:390b:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b41c7c27e9mr44987873a91.5.1796296619542;
        Thu, 03 Dec 2026 03:16:59 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:59 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 51/95] python3-parse: Upgrade 1.22.3 -> 1.22.4
Date: Fri,  4 Dec 2026 00:13:22 +1300
Message-ID: <20261203111406.4182597-51-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133941
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.22.4:

- Account for the capture groups %z adds to the generated pattern
- Reject out-of-range timezone minutes
- Document the extra_types conversion mapping
- Fix case-sensitive am/pm and Zulu conversion under
  case-insensitive matching
- Resolve year-less strftime formats against the current year

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0c3a05ea798281c6c7742734ee68139c35c2f5d4)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-parse_1.22.3.bb => python3-parse_1.22.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-parse_1.22.3.bb => python3-parse_1.22.4.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-parse_1.22.3.bb b/meta-python/recipes-devtools/python/python3-parse_1.22.4.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-parse_1.22.3.bb
rename to meta-python/recipes-devtools/python/python3-parse_1.22.4.bb
index 430a4538a9..0f65b09678 100644
--- a/meta-python/recipes-devtools/python/python3-parse_1.22.3.bb
+++ b/meta-python/recipes-devtools/python/python3-parse_1.22.4.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/r1chardj0n3s/parse"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=8ab458ad281b60e6f1b39b3feafbfc05"
 
-SRC_URI[sha256sum] = "7e79bb39c72c3bf1613510fd5cdffe5baa9a7873892bef1d4566f1672c8a42f4"
+SRC_URI[sha256sum] = "706d458feed5a81b02768d3156e8070baf6cee7d150a3a3c0cd43101a875c3b5"
 
 SRC_URI += " \
     file://run-ptest \
