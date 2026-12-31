Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34424.1798721611930042383
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JaQJpI/w;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so14123197eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721611; x=1799326411; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ksq4ibPPIV6XYFSOd/pkICpX5+K/R436jAyVX62X7Rw=;
        b=JaQJpI/w+SLT2Qj5YXi14S5GaULWxJNMzPqJ8aOhZUpz0kcTvO5onQy4WYCzLsIkSB
         aepkiux3Hz5alRwXSqMiL+B3a5JfzHvW1LGIRZBfu9gLbaRWo1dOhFtp6PNV3XUZ6ojq
         JN5bC+DZU+sUpLxFl2Tkb5XHVZNQfwVhWAzxYSjX8dUnPvfhAnzMjhmqjfYMWlVQexPf
         nNormdNu7np7oScy1kqpkh5UaDbL+7nXZQGyHV1pEiNm0q1YHbUfhDeVdBqQ0v6phjLP
         VsPyvrhCajcPMufoZ3axMc0fZFsr6sFlFbi+U7gcy5wtNblCMQiTHNm+iit16PPwhIfc
         TaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721611; x=1799326411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ksq4ibPPIV6XYFSOd/pkICpX5+K/R436jAyVX62X7Rw=;
        b=HPf8df9eMRnGwduV22TMWzH3whwMN3iaC4MxILpFhCiJL7BWTH86RBq2wnGf+1Cz/b
         GxkUkYlqEznD4IdmdUHxE7cnwEK15gkB4Kos5CYTtURV5DSERgrFxB0if+iQdb7p+lC3
         JiPoGT8I2BLx0KthVYWL3BeCHJ0KfK8lUZNAuE3GqzlrekCdqOslTyKWBw7jXD5tYamD
         /c5mTaXuysGksHDwDmZ6czLZ8oBYNX7841R4CCRrf7cBpVOmbk47BWw/wy/7ky0cxBFQ
         gg8/bHY/y775OF0skf7yeSF6dfbDcbfMp1VEC4np3vaQrGpKPdg+vbCdseosdvNaCOy6
         C7hg==
X-Gm-Message-State: AB4q+uFRtfaJDj1jlBMqwJQT5hud3K3foeVAiM8q2+ZDdrbLlajSUV2l
	tcRfs18DA6cUildQSvq7bHaHKb5nVa8QPtOuD1Obk+fLJRuHs2mLMK6qP+YKf+qizCs=
X-Gm-Gg: AZFdTZfz7jnnUbSRtCZzs0Zuvq4y7sbPB7Pa+F9VWAyGrK/pK+N47ztqqp3P/cYCgrz
	FQuLto2KCDEVIRAiUN671fWT/PFEyp3jq4ydxhiy6iAgwtbXJ2JI/TyLPHqndMgarzJduwDH95y
	S0bqRKNrp9aC/h61UgbUFM4I17ugHFUjAG0A+Sd2SCpO3oz5Cld22FzBE8mRuGsEfGt7NcS+8bg
	4ysbUXB1nwkxjlQOT+M/SkqAYociAUS+QWFdRVdeWskr9tjKSeGuyRL0OLjS4GLHJA0K/3BkwiW
	TKlb2jaVZfFMY419Sxdf8AbNtcuQ3mjpAXqU11kQu4snW2axqUDZl5hNuGHHxhSIOjfgjRia+9B
	giitopkDw1rJ0C8RJ/4TOljmH0VBgy0c6QHdCYmziI6roCnDyYFdbQdyzXHj0UAaJ2MihpQOyRd
	wQgDGO4u8US7hkTj9pZkrEF9dEAvGAn5Dtgr6JkZUzv7ERbxV3EkoAaCdvRjt3CBcnU51+rLdrX
	QDM3YhUZiFoKCRq0rNh16xPug8YHkUHVlfoNG8EdAg4bjUm8TNGwyOq6BRQ/5wwJ/6WLDH8jvxX
	KuDWuhDOj9+Uw93XQta9JiKOFR5e/IMWgU7+Q8jqHD0Q9FDRXzG6NKm/hsQrPDUH6rfiVUoQ19o
	8dWoMR7jNeL1VYW6yx5BEoaPLd9hdJQCfeW7/yhpP4mDt3XDRTQk2iIXDaEGCZB4YENsizWLEJd
	qodYNNqF3CYeVO74IvO2qqsoikjXVhyVYCUUY9YdXoCnwOSiEatnHGFWtcqDVAq9PFS171ypqCG
	uNEX9PEj+yUe63pgEFcTDcHD7iBApAwEN2uHBfy+CzkX2md3zZRa66zqbVKK2erl/PSp76cZcYD
	lgzLzZdSCcqz+6jEETWY1ckZEg==
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr42795467eec.10.1798721611279;
        Thu, 31 Dec 2026 04:53:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 06/11] parallel: Upgrade 20261122 -> 20261222
Date: Thu, 31 Dec 2026 04:53:19 -0800
Message-ID: <20261231125324.167838-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135215
Content-Type: text/plain; charset="utf-8"

Bug fixes and man page updates only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../parallel/{parallel_20261122.bb => parallel_20261222.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/parallel/{parallel_20261122.bb => parallel_20261222.bb} (94%)

diff --git a/meta-oe/recipes-extended/parallel/parallel_20261122.bb b/meta-oe/recipes-extended/parallel/parallel_20261222.bb
similarity index 94%
rename from meta-oe/recipes-extended/parallel/parallel_20261122.bb
rename to meta-oe/recipes-extended/parallel/parallel_20261222.bb
index 13e7da485a..cc10d45144 100644
--- a/meta-oe/recipes-extended/parallel/parallel_20261122.bb
+++ b/meta-oe/recipes-extended/parallel/parallel_20261222.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = " \
 "
 
 SRC_URI = "${GNU_MIRROR}/${BPN}/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "95d3f68a482561c68fbc1a136b7e10098b7068493451b53380b322388403aa6f"
+SRC_URI[sha256sum] = "12fff24f1e78d0d7c8ae68897905162226098723c0e5e58faacbec060ea84d7f"
 
 UPSTREAM_CHECK_URI = "https://ftp.gnu.org/gnu/parallel/"
 UPSTREAM_CHECK_REGEX = "parallel-(?P<pver>\d{8})\.tar\.bz2"
