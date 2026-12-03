Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11891.1796296738109301309
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jpECVA2I;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5931731a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296737; x=1796901537; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbTidTVzfMjJzGcuidsonnOHVIMrpbzUEg31Fra+y8A=;
        b=jpECVA2IkJcH213IVFJggISSZr19W0gNEgviA5nnQ28Wsq/KV/3q5n7SzdKm/VQNam
         Ohp9thIdpLAT8KaEm8xbVr1YzFnSDTl6QS7aAPf/v1zEuoejIeMUnpHnjj9nqQTknI9u
         s/KThAAsBIdL7iISgwA3snZgbfIhdLMk+LB7Iz5smbSmkPYhQmou1ZFe3jFy79M9BVw3
         wQSVH18cOXNZiLIZv5qIMNa+WyGWSYrpEQM2/lQmZE3RbF5miMNxONlwlvVUf7oEmcQN
         T025RsreGAs122kUfgr/4OcQxBSu+zzVIKcr48j27dwpsJP73kQNlZwf08beBDYIuWwN
         rS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296737; x=1796901537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbTidTVzfMjJzGcuidsonnOHVIMrpbzUEg31Fra+y8A=;
        b=rYbfjBcVLTyfRvV1GCBs2ScmH4jH3P4zCxDoe0CHP4ZD3ZpJutPnBTMwPJZ0/jwQQ2
         G53F4GYWPgkV0yxs2wrjPq4EMgGKmtxHPaaQXqq+K/ep4YzHt8BmFFvcYwgFGMlTf8V8
         EuogXS7nXiZJuFo+aMB1/rb1Lfayy/Rp9vtXAhS3302hKLqkEmzGDNXXQZD3XRyDdw0t
         tDhikTi+hwgMFn2ebmZiPRqIgZP1Uzsa5tTSsgMAmvp08o+M7Pcw6u8Cw2wxjuWQBL/f
         cBYk7CEdShDRExJPL5JGJhfDN3R3fMKokVjxYNpRoT83j6BJifw6XqD79q3uqWdPd5Su
         0dCw==
X-Gm-Message-State: APuU4Z8hZHNsFrhZGiltmpjEiL66a6pqklzClcINNWxU5BVQ5LJj4+ra
	5kw2mJKP+YEwlflY+luW+8W0E/EEtdnbBKRqZuNmpV4JPXAvAiEc7U0h1z/bLOIZ
X-Gm-Gg: AZFdTZfDniddKjJVQrVgMrQkF+rbZ2E/DCkqZtTvHl5+dtANHl3M84VabcJUJoJpkYc
	wCYLkv8LgKeVhPEbyX36okDPBuy0h3RxuaqAgGtfD9hVQSUL9Q3iEuULwZqONha69Q/96FueFl0
	vMr/vQvN8oxE5HR0obP3UfFieSyXdjzvbzBjjTcK1ssFQVz7Xafmm0JrglAP13JmxL/lvdzFN8W
	89C58ZvrWxF6kCSstTMKa7N3Be/vowW/y5FHNl7TKyqrmxuumyO6DVmYaZDnpzt1jPi5tGMYhJM
	hJEIyL/CLrugHst0siZY9n3iDA63in6QBtRQtmxKnA6RB6fpX8QoxDPp30ZA4s9AY7k1mfjkkIr
	bHl3Y5FBehMdMbjiYPBNriPTHl6r2P1UQzLNUSKZUanBnGcpUNQw8dem5thCSzwL98omuXNmBLb
	alm693y5CAid/LI8SFic3+N9hMwzrWkirtuwlxbH6JPfFYNZlQ5Q8Dl9IGk2gvX7ys72n2A5PvL
	RCAuY1cGAQqEEijuGMePwnDagm/kyaShlW1b1iK5OiHZxLAHX0axUR5GPpR94DDShU/lvT79r4a
	uxW+VNLCccQyyNFf1F/xROMneWJCPCtF9Au9dNKOFqvdn9iDpEFkS0dvgTDYftk+QKedwQFDLfp
	G44c3oI7rnCdwuQN6csXjzixG
X-Received: by 2002:a17:90b:4a48:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b41c7b5e76mr44549181a91.3.1796296737333;
        Thu, 03 Dec 2026 03:18:57 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:57 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Anuj Mittal <anuj.mittal@oss.qualcomm.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 87/95] php: fix build of the bundled xxHash with -Og
Date: Fri,  4 Dec 2026 00:13:58 +1300
Message-ID: <20261203111406.4182597-87-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133977
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

With DEBUG_BUILD enabled, php and php-native fail to compile
ext/hash/hash_xxhash.c with GCC 14 and newer:

  ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to
  'always_inline' 'XXH3_accumulate_512_sse2': function not considered
  for inlining

The bundled xxHash marks its XXH3 vector paths always_inline but only
reaches them through function pointers. It drops the inline hints when
__NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which
can't be detected at compile time. Upstream xxHash closed this as not
fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to
compile with -Og [2].

Define XXH_NO_INLINE_HINTS when DEBUG_BUILD is selected.

[1] https://github.com/Cyan4973/xxHash/issues/943
[2] https://github.com/Cyan4973/xxHash#binary-size-control

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8214a11d320dff9121ec622b45b2d1fbeeb71473)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-devtools/php/php_8.5.13.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-devtools/php/php_8.5.13.bb b/meta-oe/recipes-devtools/php/php_8.5.13.bb
index 0fbcfd6ea2..55dcc07786 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.13.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.13.bb
@@ -127,6 +127,9 @@ CFLAGS += " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g -DPTYS_ARE_GETPT -DPTYS_ARE_S
 # default when cross compiling
 # See https://bugs.php.net/bug.php?id=60109
 CFLAGS += " -DHAVE_LIBDL "
+
+CFLAGS += "${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=1', '', d)}"
+
 LDFLAGS += " -ldl "
 LDFLAGS:append:libc-musl = " -lucontext "
 LDFLAGS:append:riscv64 = " -latomic"
