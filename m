Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34433.1798721623072505627
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YM/eF7z8;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso414772eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721622; x=1799326422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iGi4zOQJLN1ysL0ennzvVI7T4eyG/mc5us/cddgz3B0=;
        b=YM/eF7z8Zu9JFR+/DWMALngBHowS8zTxLVi+1TM/kDmLY6JHkKneXdIn1OYLrv/S5j
         KIhEtVnKBWLDFlPp0Je9ZrBYn/CnUGyt+/el4f6GgSTmN2fd+oqtjoZIvIwRSIF+WoWa
         jP09VzcEFkZJVTOuAtEnTbdugc/mJPmv9UYoWfakZBNkgG5e75p1hUVnlNPKTGNH9Ua5
         5NnYKF9jqaQEZE4ivL8WzrtaTAcOOe1jOdLrZfomi+JqPk1+psTvtBg77waAIR9hopMH
         JX8anpLbUcQdLFsOkgGoTTSgKUuR0rs6VIyC8lmPjVMax0MK6i+j1guRVfYIn3JJ/QmK
         jFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721622; x=1799326422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iGi4zOQJLN1ysL0ennzvVI7T4eyG/mc5us/cddgz3B0=;
        b=b9p4TgEwElc9LuxN/Pkiz6C9ox9YqfujF4pEPE3JcwlQLte/qRpFSDPCwGBoqzr1V2
         zIHtgcxFnIE//NMcDgNzIqShbZMhoTSymQ4kMUcxdC/nYhyRbDvd9i+bGSQWo4qSZwaT
         Jwf9oKD37+ESVyzXmyl8IvNgBoLJNYdhMs9YlXCqf9EP61pKVXdH/shlBCD++0AcVZ7L
         NE/LXyQjjTryMGvMpUtoY+p3sj+1Ca8zjTs08CKa2kvWGBWDJtA3FDcIjirfSMf6LfW5
         jqQyB/KfgFalu/JlurW1z0LH2oG+Dt555CKSFyIJtNbZzQ+N1+T4wDkEvxgUYRHJROG9
         h8+Q==
X-Gm-Message-State: AB4q+uHvcugy/mbulPdxJC7oO5trTfRWvldAMORzcaDAyX1d1D9ExJJe
	vte74xMevEkjL/fO/Ji5F5o5q0OhKqaBPV6M0qVmIyyeYZ4ttCqRUCyjidmAxSMZUpc=
X-Gm-Gg: AZFdTZeYi/HxDOiI9e0sY2hljj6rFw6m6bgUcN/VG5yhtky7IcODm6dI9zNRuc4VLQj
	+cJNR+zFNFWtrfTeL2L0uV23DKgBOGyJSq/loAr0JK6bFWH1u8zD3Ju29piOgGq6pCxJnkJbCMF
	Uh/ftA/NWJXImN9CZ3xW7xpcEpwcJZxLOMr5PprdP8LJpmfWG6RuEz3ABWubSL9JGJgjBIFvdL2
	/75ts6JzYFLtfXqjcvVW/EPkh51lH/46kLnokTxWT3LmJ/dAZyFYCzzpCjb28b0JCWdhzVIhH7o
	+H9+Q4kECGAo5Usc+lXA+o0CVwYWmfMq9bsaaDlh3crTFFkJsNyxbrhUB9cREsWHana11mfWqGU
	jVkH4rhyg7T6AyEa6l9osp5xBFuam6uNcfy4kF/HS1x9QEOWHVSt8rurxiLRmwm2sVeyUuZ2Y2q
	JXlhpnTDOdDRdO7EKFloqc0jJr9ig1Mg7lV0zRNQ3S0zZ5Ckvg5jfzh02LQhNKw8EuHxyZOPOcl
	kZbrNiU1Ec945/Ce6GeRtN8ez4tohzBRQFzY2bwc5J9jTluypFtQ7O2zWAZ0n1v8pLYZYozcD2R
	vgpCEIP+5maq1ME/oxjJSbMB2ncanhe4J5zQnywo8GNTLeftJt23d7F0H3dxAkI2Zlx6z2xv6Bn
	9ZdWLjAEGdihIzTxqVizLRkQ69H1Foq14F9JITDegC4J18jQJaIFmMml4uGWd/HGQ0A8i4NmGew
	6eubfT/7fe6Ds1hJexcqKH/2p77wR1IV9id90yd+zTzZH9H8KJR5W9OviJXdjTGWwbMrtLThU5u
	Y9OWJ6GEokm9+H2l0v/cEHXhtGss2gSdUyeG4eFEBPlPwUBG7eCig7zoqFZZjFLb/LXZp5BO5po
	8ISgK8+0e1buBVrtyzfQp3mwhFw=
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id 5a478bee46e88-38d4988e50amr20509826eec.18.1798721622441;
        Thu, 31 Dec 2026 04:53:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.41
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 05/13] python3-jsbeautifier: Upgrade 2.0.3 -> 2.1.0
Date: Thu, 31 Dec 2026 04:53:28 -0800
Message-ID: <20261231125336.167904-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135226
Content-Type: text/plain; charset="utf-8"

Many formatting fixes for JavaScript and TypeScript, such as nested
template strings, HTML comments, characters above U+FFFF and "/" or "<"
after some operators, so the output can differ from 2.0.3. Fixes a crash
with smarty templating, --editorconfig with tabs, and the P.A.C.K.E.R.
unpacker for several packed blocks.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-jsbeautifier_2.0.3.bb => python3-jsbeautifier_2.1.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-jsbeautifier_2.0.3.bb => python3-jsbeautifier_2.1.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-jsbeautifier_2.0.3.bb b/meta-python/recipes-devtools/python/python3-jsbeautifier_2.1.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-jsbeautifier_2.0.3.bb
rename to meta-python/recipes-devtools/python/python3-jsbeautifier_2.1.0.bb
index 05de25c3fc..9e637da826 100644
--- a/meta-python/recipes-devtools/python/python3-jsbeautifier_2.0.3.bb
+++ b/meta-python/recipes-devtools/python/python3-jsbeautifier_2.1.0.bb
@@ -8,7 +8,7 @@ inherit pypi setuptools3 ptest
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "9579d4e9dbaa00383f3efdff4c98c8140bb85ba319398e8b97cdaba27abd6ba3"
+SRC_URI[sha256sum] = "4efabe5c228f4c97f5ee6ca0a9c5699cc8bbf46e0858954621621ac43ac472ff"
 
 RDEPENDS:${PN} += "\
     python3-core \
