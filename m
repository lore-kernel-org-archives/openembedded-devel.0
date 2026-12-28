Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25732.1798440327119845219
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QQmfte/M;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3290812eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440326; x=1799045126; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DdonegWNUelPOZwrHZo2xE0C4UV2eUDK3/x+3xDrQsA=;
        b=QQmfte/MGcyprMB0a/PsTSL5kduAQglUzBZvs07Xkbm/3Vy96jZyfFRc/g5jPfI/Tn
         nSxpMH4qIQNIvIxUevCFfyyBp6AcNQTXbSoSle2Mzl7cJqKYfRRpiMSsu8YwkD+oCnzi
         pOEXqtbKdu2Ej9vdvCJmHvZ88eRWZ3El7vT9jInKMoTS34OCOsJ1y/KeERPNR61WtDL9
         SVE/bGU49DbmUYeIgAYwRPA+LHKvziqxY0QkSfuFQmF0xLkXbU8bGnyZLeWkZ1QGYebd
         RT88AusrVljSIisG0BNHo8BKHCUQLNQyz5sEGOIZCWh+QoSUOPoBFaPfIBlB2c1t9VqP
         baiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440326; x=1799045126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DdonegWNUelPOZwrHZo2xE0C4UV2eUDK3/x+3xDrQsA=;
        b=v2LjZh0A/kJqnuCsGZ/qPAFYePD5JAzlyaP3iBhDhZkdE9OueF3VLCr6MPeb5Qh2tR
         e6JekaXqNbfjocejvRZLYa23zVIzxbWbg27tXvZbE/iouFbmowCDW+7XZaMeI+au7r9N
         eg5S+S2JSFgAs4SFs7/v2Bj3haM6CJe+7SkftdSf9NuNiTK7cLQWLG/Qziu5t1V/CKag
         6G2s8irH1FPx7aB/TJsK7Ghle3OlB4SylzCKlTe9wF14faR9hDcRzb7DSmvva45cNQ4/
         08rihhoB/wyFuL27aNdBQBOki+pMFYT+fTXyGzIyb0wWGG+1OaH8jYjTXw9lFNVIIITT
         CI+w==
X-Gm-Message-State: AB4q+uGEZ0R8OZiDn3upGgmSDykYnsXptUZhGk63Env+S18gkl/hH5X0
	NsFwSlvoGNgXef/nP4OX/sFokdP+iI1M40MGcPX0UXLXPZVf10euloXMzo/LkMzIhbE=
X-Gm-Gg: AZFdTZeN64NMsJmkkBo+3PYJOlddw6Z6biWBtuUB5vh5TkelqAdCCkZ+TjEhF7JCJA5
	1co2mo4ihcRFI5WhcLnH4yrUDITKb7cVnkZAh2KJc6fd2LiKe/8vWq/DsTPVe/oq7HHCKo6ctIK
	y1wkWYonq3KqSGlN3bqgNCBl6JnqEpt65C9BcvKIOv6e3gaEQ3Zp8JilAB7wlgHeuf8aYWc5Fks
	rj/mtGiVWKZBVn1ulinq/Se+NgoSupir6IzP7JF/y8p7Hckm4uYBuwiTieRMrh4KaQfOqsGLS2x
	IlpHbZFEnLOTuec84PzSf8n5J2cBvgS9ndVFmudJsujj/vDb+gXMeUNqsUJMxJ50gZ9Z5b8JPTZ
	rmxWz1zYCRbQ+ej7n24tPQ4nPxPvS9l0ZQf3YMZ9iy46FiGLLilzqp/NM+Mac8ybdJWFu8PwntO
	aVOTx0fac9OftO79DQcudQ0HssYCYXbRuHgEVy0yiMaUv3hHixbaLMpa1VUraVg7LFM3y22YB8q
	amc0WWn9MgEJYXko4VrhCSWhUAAph0F+wuAoQH+WddvUO1RPCJQVbDycw1gGCLIA6L+Njn+Qzmm
	UyK6NLykPQvpSS598Z49Q9O+ku51zfebnIXTUytjsBP6wlCH3h05gkKR+hhdJrJq/aU1h1IgAdk
	iID0RXEbx1vqoyQ0eOF9ppUXcdLZzdlebb1VwO0oLXorLje+0O9JIdo0oM19RIepzuFD9zk24QQ
	Z6LjVh3tEq5+kFfgzvQzQQMSyxxUbWa1Vzh/04f/dr4RYLCBt/A1npdWWavU72DtIa5bHtHmkBj
	vodWyh1MLY93w8Zo/4nlbtrnkMJDu7AxiyJyC2DbKahnf4hWv63YnFwVRWJrATqZt9Wn4Vp6BmZ
	qKjHxiTRf3FiAHSe7k2XshqM6Q==
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr11307860eec.9.1798440326478;
        Sun, 27 Dec 2026 22:45:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/5] python3-striprtf: Add python3-codecs to RDEPENDS
Date: Sun, 27 Dec 2026 22:45:19 -0800
Message-ID: <20261228064522.1121585-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
References: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135124
Content-Type: text/plain; charset="utf-8"

striprtf decodes text with the East Asian codecs (cp932, cp936, cp949, cp950),
which are packaged in python3-codecs. Without it, 3 of the 39 ptests fail with
"unknown encoding: cp936".

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
index 04c6158443..b0529b3a1d 100644
--- a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
+++ b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
@@ -11,3 +11,5 @@ SRCREV = "6365066867a5d94dff6d2d534e01138d34550d45"
 inherit python_hatchling ptest-python-pytest
 
 DEPENDS += "python3-hatch-vcs-native"
+
+RDEPENDS:${PN} += "python3-codecs"
