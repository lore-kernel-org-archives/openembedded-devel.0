Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12278.1798908054432805065
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pGWr2rPk;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so22164357eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908054; x=1799512854; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wtxa4ntMoZ/Q1Jls7/VYdyPQftqpY2LyZqCqxqaYm6g=;
        b=pGWr2rPk13r8h34e5RxN/i48unw6zbtp/SzsYOJlHAwGfU05UmgAh9VuN2TfWEX1Ef
         EJFPtjo45aaCagcWUVTcAUNctkEYtr9aBCIP+EwV6uKA+jkP5kPotQbCb0HgxvUokTKT
         Euuytd/UAHVsx0Eaxl7Y83Z3qZj0AX1NGLgEDAUce2bIFzL0KFCQdpPuyPOdK9Y7KKdo
         kp50XQ/TWAHqZuQPtGhBgQ6baSGqt9Kp1XNlxUlJvxBCRCeockuCE8dWZoSI9mtpyLkb
         OMayn5Z69H5K1fM4+wiGamxjCwvDCY5Z/ZTeP/O30BsomZyATcIG2FZ0CdI4ikz8FFru
         UgNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908054; x=1799512854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wtxa4ntMoZ/Q1Jls7/VYdyPQftqpY2LyZqCqxqaYm6g=;
        b=CCREtdkj3tXNHgCDZTSaMmTJKeB9b5qbrhXEaU71NpanWbTYhlgkKpwwni8qq803F8
         H5ztn1C4FUKN+4p2qLj7Xy3P2DfJZu+b6D8c9mVkEpvsF6fIV9tWtsfN88vtyx00PtRx
         brfMvwUCI2L41WFiwG7O1Sd/Uo1UU438vN3eswWl8Ts7vnlhWF6em+qzD8DW2vzZKRqQ
         sVno6pHsnutZ3NpQYNvcA/sWr9troE8svRv7bk0/i0hJEfTLQyar/UFaqypGkjcdGD3X
         081tMNQAM9CpYk8CNbqNkkg9IDjcIxryN1GibZeDBkHFrZrqz+E+DU49C5MYn8eIkRVW
         /88Q==
X-Gm-Message-State: AB4q+uE/KHqLGGZ+QTJKpTddNbhWqC64NcZEvw+IrPaKxtt3cWYnLr4v
	KPJ7DpWqgpgs3oj7u95hvow4cnS+sei46zgRaNNBPBP4VsYGsmU1EjIT6k3EX2ZQ9C8=
X-Gm-Gg: AZFdTZdQi3ITQcianDURm7gIe2Vn11yBq4Bo/ktAGgyktsFTGHpznQzVYInJUJ0kVOz
	i0j48wOzKqfd7kOnKB80db9Fn3bKkAV/q2rEQD3gHNZktzSNje+fEVCERvo1iNZ8tH9/JUsVvaN
	k3GSlOLPDSiMUfTFU9u5kYWKZ+ctIrusM4ZLX5DfHAuLt88k08m6PkSfkTpxxzmW4Yf7NFBsqh1
	QEwXmoyp9tDLca4wBCbDWF+L7LGyjEjZdhNakKlLU+wgJq6qWG/CGQoJUNYk+gWxNSkr3M+r/CZ
	vRWG+atpLlSTFMLU2fJMPZc/UNvNnHApUz2BqBPQR3igl0uIVj8KQtwLhrVUGdOvWRVnZj8U8t/
	/hme5e7v+WwfcciRvLllw3c4fP/aH1D36a/pPFDh9GZjirxma6sUruOv3w9xwJM5n8T3qkfQSqe
	IFSKB+b+yjygsJOdxbalxAfPHZW/hahUDELQjutwm8QP3GTfdvMtnojaefzRtjZhBLTQIfLsoWt
	TV+bKE0jXpYMo7W766naRNzfhd6ngrzC986tr+45I3tZmLRWywKEb2MmJ8j42OwZgNvK0STzjZa
	KV/H7VUEbnYj/XX+o63LUbOfIg1Bd4vHnhaQj8LsHNoJs0PCW0o0V6Fx9dWpFxPAhgn8x7EOBZx
	xliM1jBjHfiNSQKYlmsl6H34UsqRxCLz5Zbt+AbeOmbkbcU5EIRu8DeW31Wi5IaBVTs1r21KVni
	t0QwVvQTp4JrGelAoSgnlFEgVlVIYZNjvRepuRltN0K5kgzNOIepGwJQJmRlD6geMA/Oq/oSIUO
	jpIgLZfVtXmzx0ruZCBlY48t85zxLffCTMfqt+vAsz5x4MkzhbTu/2axcGhO5jqr9Guda34rAI3
	P3YmGvoSCOi8P4EZNoCXSZrhvQ==
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr49424287c88.30.1798908053672;
        Sat, 02 Jan 2027 08:40:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/6] fluentbit: Upgrade 5.2.2 -> 5.2.3
Date: Sat,  2 Jan 2027 08:40:46 -0800
Message-ID: <20270102164051.3684371-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135264
Content-Type: text/plain; charset="utf-8"

Bug fixes only:
- in_tail: size the buffer of a tag composed with tag_regex from its
  content, it could be too small.
- HTTP/2: check the read offset of request and response bodies.
- UTF-8: reject overlong sequences and recover after invalid input.
- out_es, out_opensearch: fix the role session name with STS.
- out_loki: don't retry after an oversized HTTP 400 response.
- Fix memory leaks on error paths in several plugins.
- cmetrics is updated to 2.4.1.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fluentbit/{fluentbit_5.2.2.bb => fluentbit_5.2.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/fluentbit/{fluentbit_5.2.2.bb => fluentbit_5.2.3.bb} (99%)

diff --git a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.3.bb
similarity index 99%
rename from meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
rename to meta-oe/recipes-extended/fluentbit/fluentbit_5.2.3.bb
index d277944154..19d2edeef1 100644
--- a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
+++ b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.3.bb
@@ -17,7 +17,7 @@ DEPENDS = "\
 "
 DEPENDS:append:libc-musl = " fts"
 
-SRCREV = "959d430e1bf106ce359efd04da1feb0a394e138c"
+SRCREV = "1a94cb0704f2694389c660e9f7d7add793d6abe1"
 SRC_URI = "\
     git://github.com/fluent/fluent-bit.git;branch=5.2;protocol=https;tag=v${PV} \
     file://0001-lib-Do-not-use-private-makefile-targets-in-CMakelist.patch \
