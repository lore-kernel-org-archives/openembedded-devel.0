Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17146.1797695876333890480
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pM7OuhTt;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5113811eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695876; x=1798300676; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpiHA5oj/tHcAnjgL06FWlut89GdSpAer0WePs5ZbYs=;
        b=pM7OuhTtFZSEBWryR+Y53Zl8nhDcVGqNvu2N5K4tRMssZb5I5sThKPCblaj9CXNQck
         TeDP6bFZmM7hfxgWxIENlW7XaSV141Zg6VlyYhdvYaiZAViylJINgEeVr6m4Q4Bxk6cr
         RJMR3y3lZslz4Is9kW0U9BsLw3RFw5YNBqYBK+L7c+tN4YN3IhIy1+PKCOfzhcckWZmd
         +qb2FoYwS0X/v/fcI4hgb8Sf/NqCtRnJhnKCJrGt7aKJDnVB4VRoBWtbtvpAA08Xn/Wf
         r+TGUIEfj/d3kXTJVOQvtmKjGFZWk6W+nMJ6jBbbhHwKxb+OvFhwT196o52HywNlaHmV
         /HgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695876; x=1798300676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpiHA5oj/tHcAnjgL06FWlut89GdSpAer0WePs5ZbYs=;
        b=sFbaEovL5/amhQYZriUHNq8k3h0EbkUQo9efMjc3wFZeuxab9ldyzTnGC5RMYl49xg
         c2Ho2wwpAxo8KvuEa8cqhbI59hIfpP624Cl3ecb8yWWcuBzo7OEWk/x7CMxXHkJ8Zh/c
         hpxB3aExNc3v2Ppvrs/MDRUlMORw3Q6W1FAxKunIMkFIqs99H78sut1H8/nZ2Iuv1o9s
         sOFbSQAmqMajdaGbjfmD24lfyVVAfYpdRqy/cZjcaO8eNJ+hrNT57zeRCDWntvjwB0ib
         1jxJ/e3wsW79lP9mP6uzV0yojlPyKjcUgUbOeCE9KkKOm9xfCW7UyJFwTf3JtQdFzOAy
         fDuA==
X-Gm-Message-State: AB4q+uEtU4QKWr60CQ+kdVcK5WNE6H143d4xsmijHPCND2GnL3DaxdoP
	ihqWYzCUP1MPaQd0skDVlECHGkYSB5mIJXrqKdIQxDUaLlAtdiFyYoK61Ug1pH7NzcY=
X-Gm-Gg: AZFdTZcLLT3ERL3GoeqpTJMAC5rpf4gQLHfHHXS3EntRCFul7S/Ap60eJON/faChCmn
	iNbzym+x3PXaGZ2P9BAjsKlRIEs8sV7laG9rX8GTE7hCdqk0GZc180zx0ZKZ8t69QpXzx65wczs
	FyTAKIYyuZQI/zv6i+a68v2xCQI0FS1/wYS7maZHF213uHSiWN6gmVSK5t1YtnJAt2GYMi2p2KO
	NDDW/YUZoQAq4GmAI2jP8pYx8e1rrbR0QVcy2KunQPrScQB2zjYvYPpQlOBI266bqlrzP4fyN4v
	4UkX+Ja0Bj+Qhy2izcfiyYNNkSwayVAMma8nvWKs5xgByUQ5eUl/3RnZc/6sYu5ReDK2YxjSrzO
	PzC2CYzJd2tSe8kvOzY6bbnq6eC58h7oy4V3DYAdPjQavfntf67HKj/DAwnEXW8NnUf4KysRqrQ
	XjX5mqMnZ63vo7D68mbovIBPsbbRDcJJK9BvOQcb72nCqgoSRe/yzg8SsjAQDi7yyaRBiAh+iWv
	LSCiOv8IBUEx0dBzh3CvyD7BWHV/6WCmA2rUe/QZJA8wj62UVTZGuyBDDoTH1mqplqwkUiqhkiz
	SYW5Cainc825tNbs3ze6M06A1mvMEo1/9/wiNraEeUQfrmixZOdwEq8qKr2/C+FdBNTf+wGF4Om
	n7SfKqzujzf7FHamlfTfWEhpUp9jkvS8eOAWTHUne1SAbRXfP3/jZ4JWZ+snI/8LgErK77uFSKS
	CpNaTYXrFtkgIo/yKjAUsIX8NBq3JrCazQc9IveAz5lcZKg0oivkSYPkiAJgL0Mu24RI7G7IcVc
	vSg9n7at6WwqKzYbZMjvc04IA8Ekgsd+G8oymntvrHNPtZFk9ACES3MVcB7mSYAP362IK6wmISE
	2dkQsLN/a7sONjVwzvXSru4FWg==
X-Received: by 2002:a05:7300:508:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38a9cfbda0cmr2587986eec.19.1797695875620;
        Sat, 19 Dec 2026 07:57:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 7/7] zsh: Upgrade 5.9.2 -> 5.9.3
Date: Sat, 19 Dec 2026 07:57:46 -0800
Message-ID: <20261219155746.422953-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134711
Content-Type: text/plain; charset="utf-8"

- Security: fix a buffer overflow in history case conversion when the
  result grows in multibyte length, and corrupted output with multibyte
  disabled.
- Work around a name clash between newer PCRE2 headers and an ncurses
  macro; fixes for undefined behaviour in input.c and pattern.c.
- ZLE undo and bracketed-paste-magic fixes, completion updates (git,
  tmux 3.8, ssh, vim).

License-Update: copyright year range in LICENCE extended to 2026 (license unchanged)
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-shells/zsh/{zsh_5.9.2.bb => zsh_5.9.3.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-shells/zsh/{zsh_5.9.2.bb => zsh_5.9.3.bb} (93%)

diff --git a/meta-oe/recipes-shells/zsh/zsh_5.9.2.bb b/meta-oe/recipes-shells/zsh/zsh_5.9.3.bb
similarity index 93%
rename from meta-oe/recipes-shells/zsh/zsh_5.9.2.bb
rename to meta-oe/recipes-shells/zsh/zsh_5.9.3.bb
index 7f6b0e7511..46bbb8a511 100644
--- a/meta-oe/recipes-shells/zsh/zsh_5.9.2.bb
+++ b/meta-oe/recipes-shells/zsh/zsh_5.9.3.bb
@@ -6,14 +6,14 @@ HOMEPAGE = "http://www.zsh.org"
 SECTION = "base/shell"
 
 LICENSE = "LicenseRef-zsh"
-LIC_FILES_CHKSUM = "file://LICENCE;md5=1a4c4cda3e8096d2fd483ff2f4514fec"
+LIC_FILES_CHKSUM = "file://LICENCE;md5=c20903c4e711fa45f15541a525bd275e"
 
 DEPENDS = "ncurses bison-native libcap groff-native"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/project/${BPN}/${BPN}/${PV}/${BP}.tar.xz \
            file://pcre2-config \
 "
-SRC_URI[sha256sum] = "36fa734374b44783582cec09bcd67822e2f992c779ec1624ab5596df078d2f81"
+SRC_URI[sha256sum] = "460a07591097aab196da8befad6941e9495bd8412d1470e2fc3fac6b74d40c26"
 
 # The SourceForge download mirror has no browsable listing; check the per-release
 # directories in the project's file area instead.
