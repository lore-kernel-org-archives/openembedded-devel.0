Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28771.1796028521098564813
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sMLAML9G;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so15059895eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028520; x=1796633320; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHbYBXq+uYkOJL9Qz87OJcN7DkMsVGdrqcvX18jwYi0=;
        b=sMLAML9Gmr4HJLojTRUJ5TOlSFshbDA7l7ohviJOzybhcg4pDSrQKMA6T7o7oENeAx
         KFZOXJ8+GPLqSI5fqImYhln0P7Dbc2VVBZwD9KMwieM6AEigmVXJ/ZDFWUGnN8HUVInT
         kcDP/3wtUrEzo8vwoaO96+sonwwsJACuWyDhSx71MiTUM6yDt3nZOygVPBF2e6zaEDrd
         dVFgNVQ2aSoUmcz9YWRPUDDyLi/2c3o4CX6A0P/+uBoIr2wrF+8hxFvR3GxZccWbQX9K
         jUdayPegZQu6sb2ut7zmQgFiDOoQG5Ovzn3S+hNbKNYpnV9cEMu/DBJ2vMDddHH3ASLU
         jQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028520; x=1796633320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GHbYBXq+uYkOJL9Qz87OJcN7DkMsVGdrqcvX18jwYi0=;
        b=2JsxREnsaw8QlwdQ4sp0x3Y6NaWkFOof25PLVFm2qakSJ5+ZR9y3uU/mhWXiUD7/6z
         QuXiw9DBhPc30h8Zi9GYMVSfRawxg+pKZd1ZNdFpXOnY5pZp/mGroJoEIFEMNsi0taRk
         efju8ynst9j/2TCmAEVKaoYtAHjcsmWzUBkQtfPyrAPoLmhtuQ1xtuw0BFyuS5TKCmQL
         IPYRyfrVG8M8fZB5dYNzfNjXNfQLGHUPi/n4bM0QafA6nOyoPQ0V4c8l5N9TudExddvf
         /2sysdNaFysXSI3PIoYgTAJg4hxcahkGe+tWeOQlvcD58AKA/1kptbWogd0lA4AKorpU
         OVKw==
X-Gm-Message-State: APuU4Z8GJ9W0+9oiuTQ8E0fqrIsO9MjsRLp2BD8TS/Xcvu5HmkRHeHvo
	TzEnepZr4NgapDa8BHFdhlULwJJH1rawPdTfc1vOcD6n/YcAH0DsxdZa+BZeBHKB
X-Gm-Gg: AZFdTZfwM0ZpPj4/fkwBO7QZKbDxzziY2eT3wavcz3qb1suB6kFJQB2nCcJpUQdykub
	kKmrjc2xiKWk15vBIkjEGlXRg+EJNfAEmigKt9Fcg1GacY+ZFmgO+EkUDvvC6WEFnjj0uNsLj0x
	KMvpUc/HW5QlGXKyG1VUeZRC8ayq6fOmUbahESxcAFMlDOp2kq9hLkUhUzR+xvrwopZ086Puv3W
	kzCjFgtL9+9a/hkEkfraWGUl0PSRET+Aytvqm3HWn6HHST8TzMFUmPlGA/yFNLRsRFf7xRr16uh
	sh/KxIsozmDay8ziHzOGTEKPcQrPF+rn8atAFKNYmZdd2mf2AbYouBWQdi4n8QJ9/9FFy9cTsIN
	E76eELmkRcyjS+RgXfcesKgiFgBkmAXO1zoqZPsIOZWknMSsviHiyymRwfQ+jxhZ8cR5hQZ+RQ8
	6CRHlypgZfufIJm6Vhad9afpGQKoyISc8D1v0j+sZAEnKJ5Z3KLYAZZs9UZrLIqAuVdooZ77jbb
	6SgGSlq4sk3J9jwHL3BSuUf4lloXG/5Pr482ReEzRx11a7u14ImIsCIERX3aoPUVzleBEO6YF2s
	xoPxQwHcvYjozcUhMX4FdCIHFvfK0uQPbXn01+uVQXv8ao0F6dHEC2/gJNolUhBcGy/bpKHA8eB
	Zo/iLEdKjw+27S3gEweReh3Q8+qTX1TNmP62jp4HkF4G4UZgE6Lwu1rkFwT6RTYOt4DkB5sIyLh
	KTNE2bArPNykh2zbo7TmrK/iM8wu0wvgVLHgBFpvjbnxSdWcnHNJ4LtQp08bk1bOvWa9FZGkXkW
	otrnGk3lF+Hsio9JAcuCgS6hJG3XwAAhGtPMTJsQGZjjfjk9SAuSBY05rExDsAI3Uq2me7O9WDm
	O4Rr
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr30138913eec.37.1796028520403;
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 14/22] python3-behave: Update to latest tip on main
Date: Mon, 30 Nov 2026 00:48:13 -0800
Message-ID: <20261130084821.1501209-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133524
Content-Type: text/plain; charset="utf-8"

Move SRCREV from aca602b44101 (2026-09-21) to b566aca44e77 (2026-11-21), 14=
 commits.

Fixes the summary duration, scenario_autoretry not resetting
hook_failures, race-free JUnit report directory creation and
sphinx_steps relative paths, and auto-promotes raw bool values in
ActiveTagMatcher; tests Python 3.15.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-behave_1.4.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb b/=
meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
index 3128a62cf2..c2d746bf2d 100644
--- a/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
@@ -4,7 +4,7 @@ LICENSE =3D "BSD-2-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D1fca0a9c7e4e4148d675b4dafd5c1e8=
0"
=20
 PV .=3D "+git${SRCREV}"
-SRCREV =3D "aca602b4410163fe4be045ce86c9d76ec34a717a"
+SRCREV =3D "b566aca44e77dfa54f16ba97d1973de30042d0e0"
 SRC_URI +=3D "git://github.com/behave/behave;branch=3Dmain;protocol=3Dhttp=
s"
=20
 UPSTREAM_CHECK_COMMITS =3D "1"
