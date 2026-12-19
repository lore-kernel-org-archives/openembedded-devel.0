Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17412.1797695885147720465
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cbRd+zpU;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so3727048eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695884; x=1798300684; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HL7iDYaSsEOEPuk8jPuuMan2G345uDwgRg+2zRHWYKw=;
        b=cbRd+zpUHtLGvlD2h4ZngxJItZuSn02MaQfK4jODMGNqICLh/cOQVUtW6QZAtw/DsN
         u2NHSgEjNUw1B84jQxvtL66e9i3LSrtb29aJ+BYZyIZ93Eny3rvBPYTrMebTURwq2Xfr
         KTbcR6LK6cYr5kmxWRDBe9iunZgrfuavAFOlaa/OBs2d2UPBAyz0sNZoEJ2RQe3s67Ny
         QvP/Xv0X5+k2M+wCaRQUE2ZOyiGLYgWKScXRwvWtXG6pDd2nrdn18kAx+a8XlT4eSkZJ
         snFtz6bUC0Cs+WLJnCwwzJIaykaRNXVn6uAXZLJlBM2MDpdouBzkCrDn1neJjOIOz2J8
         xzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695884; x=1798300684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HL7iDYaSsEOEPuk8jPuuMan2G345uDwgRg+2zRHWYKw=;
        b=J66znzku4JOxOKnWsSfOBpr0DeWberuZG626zcb66FYs06sb9MoUSqmiZ3XKu6Hifg
         69Tv1IPp83v2/UluZKWPkrfB5iUKZBjPDt9XGEp/dIDOGTnvY4sfFBW/s8yHmbBiydOV
         qyWj06fPq2z1Hp0uG1x0uxKJngPfXmwbyBhMOM3lfPJ5S7QghWTzFKuu8xwnW9i0MKXa
         9ogsCcwJFF7g088h1Wg+GXObwUeabS3ETR3OkJ0NFeWB+B4cCkNeyH5s0gvVqtbMwr6N
         ypl2k9NRfulaGJIZpCjxHhjGCxXeP7OAq4nuRADJLbfAffC4jWK6gJJvXtNahTNbuoJP
         hYpg==
X-Gm-Message-State: AB4q+uGVHbKKve653KAPGJmKOAJczScqagYPKqQm8EMywHrCxcVgOjwT
	pkyhVJyplVetladBpnTrKNvwMHqjGwWXJ3F2iQIPDgjManG+NnUzvQQk9zqYKYCux/k=
X-Gm-Gg: AZFdTZcBv00udtKK52v02HQDl+VNXC8V4BdxL0Fcz/0TYXlIpuvWy7rGHAW2yK/gmjW
	UjJHggE6Y2mlLFvvSBYJQ+UP+StaD+ezMLYDi7PvNwHc57G8ZZm4AypldDt9JZjhA+DvHR3nx9l
	a9lvMSiYrkKKPlGiAb2lo8Rvy+RASlXN5OT2UWVG824iLQ6C0cVcJKBdHC3T0ZHPFc/aUNzdzkC
	dKcwP6vzYiUOyXIBMwG82yGOlKvpZt4ABB32Rg8j+SMINhlDqr1TbEgez/0y9X08gH9ubPyA5p+
	fqMPjkrO6y0ZrHmIQcl4Lj6MhauMxXZJyfEj7qUkmY/35fFcWOOkARcbbm6nPX7hY6pqRfyAR9Z
	LC5+38Ea+2L/xc9Y9/GSsR07vwQD5iCT1Eq5wWEWCKn0L1p/6C/S7v6Dg7FQYXVgSXxJlkPCM2F
	2sgTbknQGN1fOI0SkRGCTbU9S306FCJl/Mmw1N06WeMMyPFKx2WNeUlXzYVo1IKpP6qBa7YX5l6
	bN5fht/ltVwX22bH+f7+dFovoPrhVCmEH558DRnp7jJczdY+S55GlT1F90IlOXFBe/XD703HCGm
	yfoQsdmPVPfjinfF86DhKZFnmnVQoEKvXfiGyySmlAXbCpXzE+0PpOY9KXiauHid+XE9BQcBhRi
	D3Uj75LeKKng98pve4RCZSoeXkSK4LJnhXEwhbbJoCganpvjeVZHMPY6A+jAhc6pLSVa4/P8tMW
	UGZJdmLpkN2wa5NNgzcRg5WjWfMcE7c1f+wBFAgxSfLTA56ptmXWAfOa3WlTlpLKBb4v61e+mUX
	l2OpESKvwA2hpBVHGM69YlqEYQHVt+LL2USlWHH8kSAXeFcD/ShNVOu2FMVDkijBpsix/NDznbE
	Y5yDjrvxwrdHXzwgRP2j2GgZrA==
X-Received: by 2002:a05:7301:2f86:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a9a36239emr2839120eec.16.1797695884406;
        Sat, 19 Dec 2026 07:58:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/13] python3-pypdf: Upgrade 7.4.1 -> 7.4.2
Date: Sat, 19 Dec 2026 07:57:49 -0800
Message-ID: <20261219155757.423015-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134718
Content-Type: text/plain; charset="utf-8"

- Security: fix the upper limit check in the ASCII85 filter.
- Include the font descent when auto-sizing multi-line form fields; find
  page fonts in layout mode as in plain mode.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pypdf_7.4.1.bb => python3-pypdf_7.4.2.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.4.1.bb => python3-pypdf_7.4.2.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb b/meta-python/recipes-devtools/python/python3-pypdf_7.4.2.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb
rename to meta-python/recipes-devtools/python/python3-pypdf_7.4.2.bb
index 23ed3ccbe1..27bf9e8d23 100644
--- a/meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pypdf_7.4.2.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/py-pdf/pypdf"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=15692a75ec5daafc92ff9e5505a17cc5"
 
-SRC_URI[sha256sum] = "b4bea2fabd23f45eb2857fa96260314b8303e65d9d2e616b73f7ab81147724b8"
+SRC_URI[sha256sum] = "f1051628b0743fbbb547b7d2a2cfac8a66dafd038605502b8a0f5fd815ce9f59"
 
 inherit pypi python_flit_core
 
