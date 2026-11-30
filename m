Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28576.1796028481207248850
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J2yx7I5C;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1386308b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028480; x=1796633280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kwf0LV/72EfAJKgymM3NngfPxb36xKzGNHdK5Hpo1yI=;
        b=J2yx7I5CdFORPW6HWT7RuPLhBtHvoJOB4IZBFq4JZsvyo6rZa//WAib4ed+2LggtBC
         MgomutskBsoN6lIQL3fKya58RMQBteR8gmDjXp+NtHuxe7ttYGPyTNKukYhWCkV+iW6n
         W182PwGB4/gSIp5dM5zx6j04aCXuGAL2bkCPADkcRsDm22Knsvz05pS4ytfO3aOpEeQm
         dwdtCq/f0dfQjzLTn76IgoQWamNx9WYnBmcC2B0uRepeU2pBLKppLcESy7L1vdV/XRzV
         e+odP7fJ9K9yv+MMtXql/TOnNifi/wLo2oZ+y/GlwjyfKFulF3R4qC8sB289wSVOKS0A
         lKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028480; x=1796633280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kwf0LV/72EfAJKgymM3NngfPxb36xKzGNHdK5Hpo1yI=;
        b=cwK+39VBtkDIThq9i74eVWE6lZATFY2GMBusW1jmT+wuie8VwGzjDE+NwKxfzgJChD
         LKWILbh9s0WKfNRLBmR4ynawCAb5Q4YzRxQUnHoBSurQ1HgmvhRnGJt7yvyPCBDnQouS
         aI8/DayoQZIw8kUW8dppDND4VUcfjcmbHvxwHon+klvzbbrDqpOHZTPNBdRSYFrUpKBb
         ayDRUb+P9Jx93WxUrc8Xz1IyINZWOo/R+W7XVzzpBREzrhuDUJ+K9HzdmNulogYpmJ6J
         lymR/PSpXB7bfLzg3dYoodBNv41ScKG6UQ4C33TNexe/iv8Vwye9Rpca8Rawb3WbPJ+5
         srRw==
X-Gm-Message-State: APuU4Z9zmoo/wlrwZu8rTj8RIxI0hY96VLV3bpeCQTzsomJXpdbmpUwL
	5Et3EvKGukcZcZ8ErvQIcyOIX6oFt2cQm9vgpvW11MQ0cB4hkYi51J3TQz4VsDgb
X-Gm-Gg: AZFdTZe6gacoW36orY87jlhF/+5iPog4Hg8TwZIFsxjW9sVyye+yZnWQ06W2oxIr7JJ
	o+ZF5vYVriZ9zWhdLuZhL4bSzl5nnr0+Ah8/Yxsilr/pb/mIEHzLdLL51pvfBZbv8CWa9RGFXxD
	PSWENiclSefLnKSEPFJFhM5sGrEYOOZJ+EIB9aHqy00LG1dQ/xFM7nryyoAIGCNCGIs4Zq0P0Lu
	RekQFKz447qeTEYcESvUJ08AlyjSjPKly7M+2gw8/81uQFdTSH6oeaStCGJ5ct7wL6CcQqDCmcX
	J0fTpI20dRIdabSaN84Un+Uc4Uv8ViUVhmMYzvK0ZeGIgBgHt8PknCDQyIAlt2ytzPactThhde5
	6BqzKpWCf7IronGEGhGfZv3PZBfi/gBxJIavh55jFeBu3fOlx6TRfFhOiPyaxgqvFMr+CNp1Bfy
	PryuY5eVfvxoh1v9hOCVkqa6/gk2pdaQusJ7VhT0v9V/WcAp8xvzAdMSLaRTcDGH7CEXIDdUlMn
	HxWMfUx4Ed/s+aoon+K13KY9miUFuWXoBGWMdd7k8xzw9EDfxpPOO3zTQoashCZ+lhjSsM+N+Kn
	UhEx+es5/SKp+cybyvBPdahwyo6zoXNl9vOOtkCKhXFz6m8MMGSjC8ny/JBB0LARJfWp9FhrMny
	LI2MQ5m+HCtguRqaMWWRziZGTk6w3syYvm6pXzEgEpv6RTJ0ukc5C/Kd1b6IkSX161cpmfAvxlz
	+HgxtD7sNuwBCyeDp6oRMPcD/gAzwBgYo55QSy7RrIgra/klglxiaZL6W/Fmy8bACSli0/H9Ssn
	q18QJDXq8+BUfYQoaQEl2/a9f3b1t6gDQAEiUBWOPJ1CQ3IXIq9vSj5kxe9n+tUy2ONNXlqPIkL
	2wi7
X-Received: by 2002:a05:6a20:a89c:b0:400:476a:77f5 with SMTP id adf61e73a8af0-4026773b0b3mr26242461637.7.1796028480388;
        Mon, 30 Nov 2026 00:48:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 72/72] hunspell-dictionaries: Update to latest tip on main
Date: Mon, 30 Nov 2026 00:46:43 -0800
Message-ID: <20261130084643.1500716-73-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133508
Content-Type: text/plain; charset="utf-8"

Move from 820a65e539e3 (2019) to 8cfea406b505 (2024-09).

Upstream renamed en-US to en, pt-BR to pt, hy-arevela to hy and
hy-arevmda to hyw, and added 30 dictionaries: cy, es-AR, es-BO, es-CL,
es-CO, es-CR, es-CU, es-DO, es-EC, es-GT, es-HN, es-MX, es-NI, es-PA,
es-PE, es-PH, es-PR, es-PY, es-SV, es-US, es-UY, es-VE, fa, ka, oc,
pt-PT, sv-FI, tk, tlh and tlh-Latn. Install the old names as symlinks
so existing users keep finding them.

Review every new and changed license file and set the per-dictionary
licenses from the text, not from the looser package.json fields:
- ca, ca-valencia, es, ga, hu, lv, ro: "or later" variants
- ko: GPL-3.0-or-later (was a GPL/LGPL/MPL tri-license)
- mn: LPPL-1.3c (was GPL-2.0-only)
- pt (Brazilian): LGPL-3.0-only OR MPL-2.0
- sk: GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1 (was GPL-2.0-only)
- sr, sr-Latn: LGPL-2.1-or-later OR MPL-1.1 OR GPL-2.0-or-later OR
  CC-BY-SA-3.0 (was LGPL-3.0-only)
- en, en-AU, en-CA, en-GB: LicenseRef-SCOWL only; the MIT part covers the
  npm packaging, which is not installed

Install each dictionary's license file; the old LICENSE name never
matched upstream's lowercase "license", so none were installed.

License-Update: Upstream license changes listed above; checksums for all
dictionaries refreshed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../hunspell/hunspell-dictionaries.bb         | 183 ++++++++++++------
 1 file changed, 125 insertions(+), 58 deletions(-)

diff --git a/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb b/me=
ta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
index 0a055c4027..6c3bd7766b 100644
--- a/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
+++ b/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
@@ -6,131 +6,190 @@ SUMMARY =3D "Hunspell dictionaries used by Maliit"
 LICENSE =3D "${@' AND '.join(sorted(set(['(%s)' % l if ' ' in l else l for=
 l in (d.getVarFlags('HUNSPELL_DICT_LICENSE') or dict()).values()])))}"
 HUNSPELL_DICT_LICENSE[bg] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
 HUNSPELL_DICT_LICENSE[br] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
-HUNSPELL_DICT_LICENSE[ca] =3D "GPL-2.0-only OR LGPL-2.1-only"
-HUNSPELL_DICT_LICENSE[ca-valencia] =3D "GPL-2.0-only OR LGPL-2.1-only"
+HUNSPELL_DICT_LICENSE[ca] =3D "GPL-2.0-or-later OR LGPL-2.1-or-later"
+HUNSPELL_DICT_LICENSE[ca-valencia] =3D "GPL-2.0-or-later OR LGPL-2.1-or-la=
ter"
 HUNSPELL_DICT_LICENSE[cs] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[cy] =3D "LGPL-3.0-or-later"
 HUNSPELL_DICT_LICENSE[da] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
 HUNSPELL_DICT_LICENSE[de] =3D "GPL-2.0-only OR GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[de-AT] =3D "GPL-2.0-only OR GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[de-CH] =3D "GPL-2.0-only OR GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[el] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
 HUNSPELL_DICT_LICENSE[el-polyton] =3D "GPL-3.0-only"
-HUNSPELL_DICT_LICENSE[en-AU] =3D "MIT AND LicenseRef-SCOWL"
-HUNSPELL_DICT_LICENSE[en-CA] =3D "MIT AND LicenseRef-SCOWL"
-HUNSPELL_DICT_LICENSE[en-GB] =3D "MIT AND LicenseRef-SCOWL"
-HUNSPELL_DICT_LICENSE[en-US] =3D "MIT AND LicenseRef-SCOWL"
+HUNSPELL_DICT_LICENSE[en] =3D "LicenseRef-SCOWL"
+HUNSPELL_DICT_LICENSE[en-AU] =3D "LicenseRef-SCOWL"
+HUNSPELL_DICT_LICENSE[en-CA] =3D "LicenseRef-SCOWL"
+HUNSPELL_DICT_LICENSE[en-GB] =3D "LicenseRef-SCOWL"
 HUNSPELL_DICT_LICENSE[en-ZA] =3D "LGPL-2.1-only"
 HUNSPELL_DICT_LICENSE[eo] =3D "GPL-2.0-only"
-HUNSPELL_DICT_LICENSE[es] =3D "GPL-3.0-only OR LGPL-3.0-only OR MPL-1.1"
+HUNSPELL_DICT_LICENSE[es] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR MP=
L-1.1"
+HUNSPELL_DICT_LICENSE[es-AR] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-BO] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-CL] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-CO] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-CR] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-CU] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-DO] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-EC] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-GT] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-HN] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-MX] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-NI] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-PA] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-PE] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-PH] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-PR] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-PY] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-SV] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-US] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-UY] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
+HUNSPELL_DICT_LICENSE[es-VE] =3D "GPL-3.0-or-later OR LGPL-3.0-or-later OR=
 MPL-1.1"
 HUNSPELL_DICT_LICENSE[et] =3D "LGPL-2.1-only"
 HUNSPELL_DICT_LICENSE[eu] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[fa] =3D "Apache-2.0"
 HUNSPELL_DICT_LICENSE[fo] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
 HUNSPELL_DICT_LICENSE[fr] =3D "MPL-2.0"
 HUNSPELL_DICT_LICENSE[fur] =3D "GPL-2.0-only"
 HUNSPELL_DICT_LICENSE[fy] =3D "GPL-3.0-only"
-HUNSPELL_DICT_LICENSE[ga] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[ga] =3D "GPL-2.0-or-later"
 HUNSPELL_DICT_LICENSE[gd] =3D "GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[gl] =3D "GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[he] =3D "AGPL-3.0-only"
 HUNSPELL_DICT_LICENSE[hr] =3D "LGPL-2.1-only OR SISSL"
-HUNSPELL_DICT_LICENSE[hu] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
-HUNSPELL_DICT_LICENSE[hy-arevela] =3D "GPL-2.0-only OR LGPL-2.1-only OR MP=
L-1.1"
-HUNSPELL_DICT_LICENSE[hy-arevmda] =3D "GPL-2.0-only OR LGPL-2.1-only OR MP=
L-1.1"
+HUNSPELL_DICT_LICENSE[hu] =3D "GPL-2.0-or-later OR LGPL-2.1-or-later OR MP=
L-1.1"
+HUNSPELL_DICT_LICENSE[hy] =3D "GPL-2.0-or-later OR LGPL-2.1-or-later OR MP=
L-1.1"
+HUNSPELL_DICT_LICENSE[hyw] =3D "GPL-2.0-or-later OR LGPL-2.1-or-later OR M=
PL-1.1"
 HUNSPELL_DICT_LICENSE[ia] =3D "GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[ie] =3D "Apache-2.0"
 HUNSPELL_DICT_LICENSE[is] =3D "CC-BY-SA-3.0 AND CC-BY-4.0"
 HUNSPELL_DICT_LICENSE[it] =3D "GPL-3.0-only"
-HUNSPELL_DICT_LICENSE[ko] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
+HUNSPELL_DICT_LICENSE[ka] =3D "MIT"
+HUNSPELL_DICT_LICENSE[ko] =3D "GPL-3.0-or-later"
 HUNSPELL_DICT_LICENSE[la] =3D "GPL-2.0-only"
 HUNSPELL_DICT_LICENSE[lb] =3D "EUPL-1.1"
 HUNSPELL_DICT_LICENSE[lt] =3D "BSD-3-Clause"
 HUNSPELL_DICT_LICENSE[ltg] =3D "LGPL-2.1-only"
-HUNSPELL_DICT_LICENSE[lv] =3D "LGPL-2.1-only"
+HUNSPELL_DICT_LICENSE[lv] =3D "LGPL-2.1-or-later"
 HUNSPELL_DICT_LICENSE[mk] =3D "GPL-3.0-only"
-HUNSPELL_DICT_LICENSE[mn] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[mn] =3D "LPPL-1.3c"
 HUNSPELL_DICT_LICENSE[nb] =3D "GPL-2.0-only"
 HUNSPELL_DICT_LICENSE[nds] =3D "GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[ne] =3D "LGPL-2.1-only"
 HUNSPELL_DICT_LICENSE[nl] =3D "BSD-3-Clause OR CC-BY-3.0"
 HUNSPELL_DICT_LICENSE[nn] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[oc] =3D "GPL-2.0-or-later"
 HUNSPELL_DICT_LICENSE[pl] =3D "GPL-3.0-only OR LGPL-3.0-only OR MPL-2.0"
-HUNSPELL_DICT_LICENSE[pt] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
-HUNSPELL_DICT_LICENSE[pt-BR] =3D "LGPL-2.1-only"
-HUNSPELL_DICT_LICENSE[ro] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
+HUNSPELL_DICT_LICENSE[pt] =3D "LGPL-3.0-only OR MPL-2.0"
+HUNSPELL_DICT_LICENSE[pt-PT] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
+HUNSPELL_DICT_LICENSE[ro] =3D "GPL-2.0-or-later OR LGPL-2.1-or-later OR MP=
L-1.1"
 HUNSPELL_DICT_LICENSE[ru] =3D "LicenseRef-hunspell-ru"
 HUNSPELL_DICT_LICENSE[rw] =3D "GPL-3.0-only"
-HUNSPELL_DICT_LICENSE[sk] =3D "GPL-2.0-only"
+HUNSPELL_DICT_LICENSE[sk] =3D "GPL-2.0-only OR LGPL-2.1-only OR MPL-1.1"
 HUNSPELL_DICT_LICENSE[sl] =3D "GPL-3.0-only OR LGPL-2.1-only"
-HUNSPELL_DICT_LICENSE[sr] =3D "LGPL-3.0-only"
-HUNSPELL_DICT_LICENSE[sr-Latn] =3D "LGPL-3.0-only"
+HUNSPELL_DICT_LICENSE[sr] =3D "LGPL-2.1-or-later OR MPL-1.1 OR GPL-2.0-or-=
later OR CC-BY-SA-3.0"
+HUNSPELL_DICT_LICENSE[sr-Latn] =3D "LGPL-2.1-or-later OR MPL-1.1 OR GPL-2.=
0-or-later OR CC-BY-SA-3.0"
 HUNSPELL_DICT_LICENSE[sv] =3D "LGPL-3.0-only"
+HUNSPELL_DICT_LICENSE[sv-FI] =3D "LGPL-3.0-only"
+HUNSPELL_DICT_LICENSE[tk] =3D "Apache-2.0"
+HUNSPELL_DICT_LICENSE[tlh] =3D "Apache-2.0"
+HUNSPELL_DICT_LICENSE[tlh-Latn] =3D "Apache-2.0"
 HUNSPELL_DICT_LICENSE[tr] =3D "MIT"
 HUNSPELL_DICT_LICENSE[uk] =3D "GPL-3.0-only"
 HUNSPELL_DICT_LICENSE[vi] =3D "GPL-3.0-only"
-NO_GENERIC_LICENSE[SCOWL] =3D "dictionaries/en-US/license"
+NO_GENERIC_LICENSE[SCOWL] =3D "dictionaries/en/license"
 NO_GENERIC_LICENSE[hunspell-ru] =3D "dictionaries/ru/license"
=20
 LIC_FILES_CHKSUM =3D " \
     file://dictionaries/bg/license;md5=3Dab14e2ded1a43b84be9aba2be64b9814 \
-    file://dictionaries/br/license;md5=3D2e046c64edc0a4e47fb3ea614e6c82c4 \
-    file://dictionaries/ca-valencia/license;md5=3Dda087cefab7bc3b768720319=
8a0042ec \
-    file://dictionaries/ca/license;md5=3Dda087cefab7bc3b7687203198a0042ec \
-    file://dictionaries/cs/license;md5=3De0496d626a53ad31addea1869c1bed53 \
-    file://dictionaries/da/license;md5=3Db7678b3e997999043be3503dc717d96d \
+    file://dictionaries/br/license;md5=3D3b195b46e913cce9e7a066ae4693bf1a \
+    file://dictionaries/ca/license;md5=3D258889e1f6f372da894d62097c6ad2f0 \
+    file://dictionaries/ca-valencia/license;md5=3D258889e1f6f372da894d6209=
7c6ad2f0 \
+    file://dictionaries/cs/license;md5=3Dbda710bcb16c0070c7657ac654eb47ee \
+    file://dictionaries/cy/license;md5=3D55c0c862cf5b51b63c379c57c9ac009f \
+    file://dictionaries/da/license;md5=3D6e887c523b93db7dac9d61324fdf1895 \
+    file://dictionaries/de/license;md5=3Da03d823e8cd00fd71c9ba18b8ec4ccf1 \
     file://dictionaries/de-AT/license;md5=3Da03d823e8cd00fd71c9ba18b8ec4cc=
f1 \
     file://dictionaries/de-CH/license;md5=3Da03d823e8cd00fd71c9ba18b8ec4cc=
f1 \
-    file://dictionaries/de/license;md5=3Da03d823e8cd00fd71c9ba18b8ec4ccf1 \
-    file://dictionaries/el-polyton/license;md5=3Dd952bcbf1c67129920f035361=
97c7281 \
     file://dictionaries/el/license;md5=3D90b757dd77b1ebbf473eef31037a59e8 \
-    file://dictionaries/en-AU/license;md5=3Ddae002c846eab5e1132ba2e00692dc=
68 \
-    file://dictionaries/en-CA/license;md5=3D6c205de0cbcae4b42cf992bb355a53=
46 \
-    file://dictionaries/en-GB/license;md5=3Ddd6d2bbd7b7f4519448f2b995fd99c=
d4 \
-    file://dictionaries/en-US/license;md5=3D244a909f295640bfafeb8d9e522d45=
4b \
+    file://dictionaries/el-polyton/license;md5=3Dd952bcbf1c67129920f035361=
97c7281 \
+    file://dictionaries/en/license;md5=3Df3de6f072027e4e3870905701be6a60d \
+    file://dictionaries/en-AU/license;md5=3D7fbb9000b35faf4db645e8cc464a50=
0a \
+    file://dictionaries/en-CA/license;md5=3D13d98a906748adef6223bf1216a4a2=
a0 \
+    file://dictionaries/en-GB/license;md5=3D1e0c1a20abcd42e782544b312cb998=
22 \
     file://dictionaries/en-ZA/license;md5=3D56e4b4ca965de3bba6db42494cc345=
76 \
     file://dictionaries/eo/license;md5=3Deb723b61539feef013de476e68b5c50a \
-    file://dictionaries/es/license;md5=3Db41cabf4e6f2a7d951684246518bea4f \
-    file://dictionaries/et/readme.md;md5=3D59d851f12cc280f893b245938abc190=
5 \
+    file://dictionaries/es/license;md5=3D780c0398f572e1665f335599c36531fe \
+    file://dictionaries/es-AR/license;md5=3Dbcfbe6c6e7804da76d593ad56da744=
a7 \
+    file://dictionaries/es-BO/license;md5=3D9dcf25f69de1568c602edb4e4a1a8e=
1f \
+    file://dictionaries/es-CL/license;md5=3Dadedae1fc264750c7236f906a10627=
d0 \
+    file://dictionaries/es-CO/license;md5=3D0a4370cf4dd6135351cf1fa6b141b3=
dc \
+    file://dictionaries/es-CR/license;md5=3D33f4178a7dd73d8b979f27cfb81e3b=
23 \
+    file://dictionaries/es-CU/license;md5=3D472fb0cef1ca9f16b2a662929071f1=
2d \
+    file://dictionaries/es-DO/license;md5=3Ddcb9ed3c9ef369bad7c89b6a103ad9=
9b \
+    file://dictionaries/es-EC/license;md5=3D53ae19e78675193436cc403ad8a937=
6e \
+    file://dictionaries/es-GT/license;md5=3Db698dc644c63cf6813382d51de28d0=
de \
+    file://dictionaries/es-HN/license;md5=3Daa26008887d6d0cf251b65a242450c=
d2 \
+    file://dictionaries/es-MX/license;md5=3D97e5bfc55fd41c37ad134d3244c0c8=
b6 \
+    file://dictionaries/es-NI/license;md5=3D6ab676dcf646695e9900dbf4267e03=
ab \
+    file://dictionaries/es-PA/license;md5=3D7b3b8d8336b9501260b73c4b7738b3=
93 \
+    file://dictionaries/es-PE/license;md5=3D715309e3f4f857dc820d7a63502d9c=
04 \
+    file://dictionaries/es-PH/license;md5=3D775a03d9651a0a1d518b46f02dc8a4=
ae \
+    file://dictionaries/es-PR/license;md5=3D58fa2cf1bf0661807c9929b990ee22=
c3 \
+    file://dictionaries/es-PY/license;md5=3Dff0c9b21bd4179fbd1d664a0b9fbdb=
f1 \
+    file://dictionaries/es-SV/license;md5=3D4fd7413a3fd91e825019f3a4295231=
a8 \
+    file://dictionaries/es-US/license;md5=3D59daddb916001feb166b6e05f7206b=
1f \
+    file://dictionaries/es-UY/license;md5=3Dfc3b972799d6400f0aecc807f357df=
4f \
+    file://dictionaries/es-VE/license;md5=3Dda4751ac4b5adbf8438419be9900bf=
26 \
+    file://dictionaries/et/readme.md;md5=3D884313b410e0007ca6ff0ea53332de1=
9 \
+    file://dictionaries/eu/readme.md;md5=3D40c69f941e7e2bde82ec157693494e4=
a \
+    file://dictionaries/fa/license;md5=3D6e4136e27a82f58691a0f48ec8900299 \
     file://dictionaries/fo/license;md5=3Dfa9ce505d07423c9f8e6c1073f4806c2 \
-    file://dictionaries/fr/license;md5=3D2346c7bffe6ab4d51730ab3116817c72 \
+    file://dictionaries/fr/license;md5=3Dc273d1ddf4e7cf1655a187630ce2da70 \
     file://dictionaries/fur/license;md5=3D28ac8c6e75d6c44b60016a8c850036e3=
 \
-    file://dictionaries/fy/license;md5=3Dc05115c38ca2a4aa95cb9c9b00ed78df \
-    file://dictionaries/ga/license;md5=3Dee7d601b5d3be3856a169afa71eb3376 \
+    file://dictionaries/fy/license;md5=3D1ebbd3e34237af26da5dc08a4e440464 \
+    file://dictionaries/ga/license;md5=3D78117b0afa2aba1dbce3409193025268 \
     file://dictionaries/gd/license;md5=3Db5f39c26d691733095323a59d0f02216 \
     file://dictionaries/gl/license;md5=3Dd32239bcb673463ab874e80d47fae504 \
     file://dictionaries/he/license;md5=3De627dcdf6878e7eca4454e39d1489271 \
-    file://dictionaries/hr/license;md5=3D4b03c9b6e41a6ef12b4e31d2fb224d46 \
-    file://dictionaries/hu/license;md5=3Dc9755266de74fdbe69636bdb3076b603 \
-    file://dictionaries/hy-arevela/license;md5=3Dc690b6bc807de0a6dcd62db03=
0843ee4 \
-    file://dictionaries/hy-arevmda/license;md5=3Dc690b6bc807de0a6dcd62db03=
0843ee4 \
+    file://dictionaries/hr/license;md5=3Dd19ed8f1a3905000008434c99afca234 \
+    file://dictionaries/hu/license;md5=3D237af7f7333c9c8c84e6ccf78453e092 \
+    file://dictionaries/hy/license;md5=3Dc690b6bc807de0a6dcd62db030843ee4 \
+    file://dictionaries/hyw/license;md5=3Dc690b6bc807de0a6dcd62db030843ee4=
 \
     file://dictionaries/ia/license;md5=3D25c37bbb54f9ab5da9b4bcdda2e2f68e \
     file://dictionaries/ie/license;md5=3Dfa818a259cbed7ce8bc2a22d35a464fc \
     file://dictionaries/is/license;md5=3Ddb5e38a312b91d717561514767c95999 \
     file://dictionaries/it/license;md5=3D31d06285633a89f4d0267895ef8b7107 \
-    file://dictionaries/ko/license;md5=3D5ff35d5b0523cccb3049edff77c73a10 \
+    file://dictionaries/ka/license;md5=3D7c788afe12f982ec65d9224c90230d13 \
+    file://dictionaries/ko/license;md5=3D83ecdf4b362467e1cbcd88e4176ba555 \
     file://dictionaries/la/license;md5=3D9bc08ae2930eb806cee44bbae905b7ba \
-    file://dictionaries/lb/license;md5=3D5d6417331778645577c40c3329a3d559 \
-    file://dictionaries/lt/license;md5=3D3d1264d7017271c6731fefaba912a15f \
+    file://dictionaries/lb/license;md5=3Dbe38dce002ece72c8c70afc07e167f30 \
+    file://dictionaries/lt/license;md5=3Db11f6bb75ec65cc6ec09893163f0166c \
     file://dictionaries/ltg/license;md5=3D72c786f9d43bb07c101766457fcf6435=
 \
-    file://dictionaries/lv/license;md5=3D957d42bd58feff079daa6ede1d215585 \
+    file://dictionaries/lv/license;md5=3D2c5a571f78681be7aa1e4c3cbf1d36f2 \
     file://dictionaries/mk/license;md5=3Dc05a3747d4c871f3c6378909668ec72d \
-    file://dictionaries/mn/license;md5=3D93a1be573a1bd039cb4e17c21ed800a7 \
+    file://dictionaries/mn/license;md5=3D4312a210e904ac1fd8366fe1457ae51c \
     file://dictionaries/nb/license;md5=3D6b50c67a5ee9ba5af1b4ab6c009b66f2 \
     file://dictionaries/nds/license;md5=3D08c69ee106e67a1085d45dc723ae5396=
 \
     file://dictionaries/ne/license;md5=3D620e39f1aec72b0bdbc922128dd08267 \
-    file://dictionaries/nl/license;md5=3Df9181fe437dd701ce6ae690f6e09b119 \
+    file://dictionaries/nl/license;md5=3Df900d4cb6939c39abba8552672f21af2 \
     file://dictionaries/nn/license;md5=3D9d372c99817cb42bdd1f6c0acb7f4d11 \
+    file://dictionaries/oc/license;md5=3Df3577d23b0ab0f625e6d45538ebc979c \
     file://dictionaries/pl/license;md5=3D5d0961c4eee8448d5f3738b1ff04ebe8 \
-    file://dictionaries/pt-BR/license;md5=3D08a7e74543d3e612e7613f2959beda=
b0 \
-    file://dictionaries/pt/license;md5=3D53d8ed71b4053ef0ccfcf6b3f89880a8 \
-    file://dictionaries/ro/license;md5=3Ddb18b1d6cfc0d4ca32371cb76900de2c \
-    file://dictionaries/ru/license;md5=3Da3d4108679bd3b76ec1a86520b5362cf \
+    file://dictionaries/pt/license;md5=3D939ff1fc1cd2149b777a2b26649631f5 \
+    file://dictionaries/pt-PT/license;md5=3D53d8ed71b4053ef0ccfcf6b3f89880=
a8 \
+    file://dictionaries/ro/license;md5=3Dd96afbb32900266a60e9222084fc1510 \
+    file://dictionaries/ru/license;md5=3D1c536d7928e3d2df4a3c45baa0b5b9e0 \
     file://dictionaries/rw/license;md5=3D784d7dc7357bd924e8d5642892bf1b6b \
-    file://dictionaries/sk/license;md5=3D7fb3956bf960db433deedec7746d33c5 \
+    file://dictionaries/sk/license;md5=3D3382b8a599edd47284e8e0e35030996a \
     file://dictionaries/sl/license;md5=3D4965d53062ea2045837facf483475ac7 \
-    file://dictionaries/sr-Latn/license;md5=3D0139a4b8ce316882cceae8924030=
950d \
-    file://dictionaries/sr/license;md5=3D0139a4b8ce316882cceae8924030950d \
-    file://dictionaries/sv/license;md5=3Dfe5c586fe56d04fbdc44df187129ac29 \
-    file://dictionaries/tr/readme.md;md5=3D27c07bbfa543cfdd163f2dad491703b=
d \
+    file://dictionaries/sr/license;md5=3D9fe166a0d10e0f01627d2bb3375fa3ea \
+    file://dictionaries/sr-Latn/license;md5=3D714d2fd0151abe45fa33c4f49237=
30be \
+    file://dictionaries/sv/license;md5=3Db590c2164d47f5f8327ca57a41819889 \
+    file://dictionaries/sv-FI/license;md5=3Db590c2164d47f5f8327ca57a418198=
89 \
+    file://dictionaries/tk/license;md5=3D86d3f3a95c324c9479bd8986968f4327 \
+    file://dictionaries/tlh/license;md5=3D2a944942e1496af1886903d274dedb13=
 \
+    file://dictionaries/tlh-Latn/license;md5=3D2a944942e1496af1886903d274d=
edb13 \
+    file://dictionaries/tr/license;md5=3D0b66518ffaec3fce63376c2079173554 \
     file://dictionaries/uk/license;md5=3D7702f203b58979ebbc31bfaeb44f219c \
     file://dictionaries/vi/license;md5=3D8d9ecb4e7577ce760029786aba7ecec5 \
 "
@@ -138,7 +197,7 @@ LIC_FILES_CHKSUM =3D " \
 RDEPENDS:${PN} =3D "hunspell"
=20
 PV =3D "0.0.0+git"
-SRCREV =3D "820a65e539e34a3a8c2a855d2450b84745c624ee"
+SRCREV =3D "8cfea406b505e4d7df52d5a19bce525df98c54ab"
 SRC_URI =3D "git://github.com/wooorm/dictionaries.git;branch=3Dmain;protoc=
ol=3Dhttps"
=20
 # Upstream repo does not tag
@@ -150,7 +209,15 @@ do_install() {
         LANGUAGE_DIR=3D`basename $LANGUAGE | sed 's:-:_:'`
         install -D -m0644 $LANGUAGE/index.dic ${D}${datadir}/hunspell/$LAN=
GUAGE_DIR.dic
         install -D -m0644 $LANGUAGE/index.aff ${D}${datadir}/hunspell/$LAN=
GUAGE_DIR.aff
-        install -D -m0644 $LANGUAGE/LICENSE   ${D}${datadir}/hunspell/LICE=
NSE-$LANGUAGE_DIR 2>/dev/null || echo "No LICENSE for language $LANGUAGE"
+        if [ -e $LANGUAGE/license ]; then
+            install -D -m0644 $LANGUAGE/license ${D}${datadir}/hunspell/LI=
CENSE-$LANGUAGE_DIR
+        fi
+    done
+    # Upstream renamed these dictionaries; keep the old names working
+    for compat in en_US:en pt_BR:pt hy_arevela:hy hy_arevmda:hyw; do
+        for ext in dic aff; do
+            ln -sf ${compat#*:}.$ext ${D}${datadir}/hunspell/${compat%:*}.=
$ext
+        done
     done
 }
=20
