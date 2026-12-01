Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21190.1796157111973430112
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:31:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NdIN3wax;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11194525f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157110; x=1796761910; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lnW6n9/0k1fFM34yPQx594xACuyktdBR78wRlxXKHs8=;
        b=NdIN3waxeYHDErJSQcIo99lCt1WnIDtZHpLVKEeh9h4OAZuGLvJnIDhckVuG6PBJx1
         zr3VukSsBUJ8sn+cZBwGvaVdtI4bYPozrX6vjt/5zTgSaRwibHAYrGM5cRbYgZv24TBo
         APrhK3KK8QHXlts012dbr3Cs74IOb8gznOhq0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157110; x=1796761910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnW6n9/0k1fFM34yPQx594xACuyktdBR78wRlxXKHs8=;
        b=HU6rieEFRb6fyxzpca3OaftamJV8Pwtzyt059Ap2edXEtnwjDdkNfGsSdklIQti56U
         yBbf40kQJNMdlh3EisI3aFl4gA9w+Qz2V8JVjGPnXDVpfTE4ToSMOJfTw2dmNOKyy1o0
         Vf/dN3FOExEPm7PccwCdKtNxjZiImxaphDN77an8eQFwZlyqMy+H767xLRxUMH+lfPIy
         ckVc0u+jzmgWWGfVINyoEdx8y7oa0UBoLUBwduKG5GA4nt7SQiy8xDMYz4VVb+k1Ihke
         cPPvHIIniOQjL1R5uHPhgdYVDAKteJ++4gnyPt2mnuhUfNyek25enj5iXK9M3iFgplpx
         tn+Q==
X-Gm-Message-State: APuU4Z/xRDhO3xZlYjqIcsWTWXVN9iI9KfrEKQpIwJ2KVVu7Mw3ZEBNt
	wCWh08ZincLr8Ts7YonGabujythRc0OGEGHRDhIJilmZV+Q6gP5ih80Uae5WnuEZYTXX9jVcEVS
	UoJup
X-Gm-Gg: AZFdTZf73xMwyox9Hfj9GZiWQBCBn/l5sitsFQcrdxA+ICD9gbUjs87ETZ5T7j1HCZ4
	16IlHjAKUTnUIx0YbyoTxINnCIoBsxuNHPo0IGaBMCed2GUUgDl+ghWjBgVF2HXmlPLV6+SaHTG
	rNQ9ITqh+HyWbj6ynzHFkSVz3r09cZ8m6EXbHTaE9mANm5stpeYNOyQLJuuyxwJZ1WwJZzmj5yL
	9h67v8uxotYoMpe/7ofVOwWSlnuJ1HxQPTMpcZWItSh//F5U8cFj/V24CV/oyuCiVxW4ekRC69f
	QVqpCabc9lBdVsFtjPfdDAaT6Vb3VOXf0cCrAqVH7E7BcJad0d5KOWIiK4Xgsf7nmTuyGI4mEGr
	KDkQnJKxcN2Oxh4xbAP+GHwYea2zt5CN21elbYWJWfkuGZ1pmFW1Q43LZ/ls2sSmSg2Pp/CKtfR
	cMWExqB/+Co6IW3JbhV4YWw/BxWFzLxgM8pRba9H4AvW5RNRZl4Fs/4GE1ImSGivq4CEyeI5zvG
	V0OUhlEyfjVjSE9CUtFt2SGVrpsoxUyp8raln5yi95yJvMTCvD2fGkubrffm/RqfpjBgIjnvbgV
	FHHsjUOO6AQrPEwDM5NnffYrhLQaLLuGu1PbgF8N9jkT3U46JPjt9elesCc4+o0lxAiupaf51KJ
	Qo1jIy97cEZn7/gHvsztSBzuvV6tkC6pLh4XWMGjl0qrt9mMI53uF+lyVnF0dEKVihkod+7DCXR
	lq
X-Received: by 2002:a05:6000:4541:b0:48c:4658:602b with SMTP id ffacd0b85a97d-4abb400bbf3mr53200040f8f.10.1796157110083;
        Tue, 01 Dec 2026 12:31:50 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:31:48 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 02/18] python3-cantools: Upgrade 45.2.0 -> 45.3.0
Date: Tue,  1 Dec 2026 22:31:29 +0200
Message-ID: <20261201203145.3954930-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133765
Content-Type: text/plain; charset="utf-8"

Upgrade to release 45.3.0:

- Add optional file comments to DBC output
- Implement support for multi-language global comments
- tester: ignore multiplexed frames missing expected signals
- Build the Info manual with the bundled screenshots
- Read PCAN trace records from buses 10 through 16
- Preserve KCD document text as the database comment
- dbc: add the CAN FD choices to a loaded VFrameFormat enum that
  lacks them
- do not raise exceptions other than ParseError in the unit tests
- format loaders: raise ParseError for input that cannot be loaded
- Clarify frame exclusions for explicitly named messages
- dbc: widen an integer VFrameFormat range to the CAN FD indices
- c_source: keep raw range limits ordered for negative factors
- sym: keep each definition of signals that share a name
- Add allow_unknown_mux option to decode() and decode_message()

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-cantools_45.2.0.bb => python3-cantools_45.3.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cantools_45.2.0.bb => python3-cantools_45.3.0.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb b/meta-python/recipes-devtools/python/python3-cantools_45.3.0.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb
rename to meta-python/recipes-devtools/python/python3-cantools_45.3.0.bb
index d649ca74d6..9d4d185baf 100644
--- a/meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-cantools_45.3.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/eerimoq/cantools"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=d9aa4ec07de78abae21c490c9ffe61bd"
 
-SRC_URI[sha256sum] = "55d380f608c4cce0b45522b05ee2a32205ffff6cbc4c4cc9a3de85ac20ed55e9"
+SRC_URI[sha256sum] = "e7cfa39bd0a9c75e3d57c04a9e37bf5b953b792d31f74a52c6ba0e5081f05d88"
 
 
 inherit pypi python_setuptools_build_meta
-- 
2.47.3

