Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3863.1796409136747033416
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FRQxErHE;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so2053399eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409136; x=1797013936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tq0Q72m3Cp4zYf4CCRPMKGNa448tuseXSJouKWUlVQ=;
        b=FRQxErHE+RYCJIwInTONvEsEzpL1vO3J8BtyQh8ckwTmtZHIfR4C0zzENZ66mCZgY/
         AXnhC3gAWpAfTCXzuAAN2p+Z9fR3FuwHi+ZFhmPUSZ1st/IoXfSz+sruLVADQ+kg92wi
         HEf4SdUR9mx4n+wgJmnVeG8F5UDTB4hi+pXE9wDK5QEjgTekNR/thDN8OE3UAhz4FaTc
         LHH833J/dQOHJlKX+7xyjJVfiKnCsyp3HIpRxeFhyFVVezKJlH6iUEb4fRNXA8EmvWYp
         rzIMQRD/JAL16NgTEJ2SQTC4RlXU/9Jblwl6aPnB74wE+haH7HTIV7WN+G2WuXLu6Yok
         M/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409136; x=1797013936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tq0Q72m3Cp4zYf4CCRPMKGNa448tuseXSJouKWUlVQ=;
        b=SkVcBhywKDV4AK/rWBTa4YZMlqeoZSzDAQYcQYUsRBcNEKZgaaFK1jSNEwQHWQ4RSh
         qmA//aQ8mzecTVXect+YwE2vBEcjJWtCliBOKalOO21gNa4kY48x6QBC4jLGJJvFdkun
         Oxy0RcWHfNHmvwRKvyBCdCZlKa89LJgGV3tyUSXyGu+OgEXbi/F8s8jjEbVx41SQMx9H
         R0uRJCJmni4U7Oe5FdnO/oC+TNbrBXbtmbatJN3bTSXlUQUjp1akPYhsqM1JPEEcO2Tn
         GK2l3UY6godHoSxfoGHnonBVMCWnjLEEMmawFlT1PBfpPT6/hn4hgANMAIqHkw23VBIu
         xX3A==
X-Gm-Message-State: AB4q+uE1CNRZrifmrm5Sx2t/qvgU0rnprpylDinVhoQBr8QLLPZSG9xy
	F+FAWJe5fNO2X5w+LBD/1dsj1NtWohp1Cvzbknl+EJFzm3tqy6lmH8N16jJhar1h
X-Gm-Gg: AZFdTZf2gj4kBQkjRHh23OOhXN0Bo3zPhx53wiHd4dqFYQguxQC9Nhp5DMOgjnK81Op
	7ETBs3qy8C2VqTdViZN+Ie46LEwFe/vHcqhTzCqZiA185BvflxU+eY/eyqGQTdwH/jFFAEDTydM
	HUv7tozyDdRM7bEMg2J8vYmhuQ6d4QoKZF825XmOhoWXund97lswUROx9z0FgXKD5fG+yx/6/Lt
	CiJpN8MLhqoSu5OEOBEX/Ieag8y4Ah2EqRQXpQah12ukU2H8O0qlQqFX/41jIh7dsBuRRZuwqPa
	hBhguSs9I3QZhIH+Sr9Sn5WVB5jZO9U8SGiJLeObzWd1Ko2HStGiAtrT7I5gkL77yl0jUMA+WDo
	sYmTTshzwd4Pn6sTQirEDWhbSi+ZCTkfSSCM4uFDStt944FDYHMvOU8G1bZZKifmzKsAGakUA0p
	lZXQWqaLCzZKiWUh3OOzpiHMiofzEyZbHX55ir5eHgamQe/y3hbgiF1TKSWax/T5cs/G8loTd67
	TGRsoa2cuwoCOTFhEp1Ij85Xb4Rp7JSPVzRqqEJ9Aez7LG+dWuwoEcXfWZ9grMmlu8vI7c3cHQl
	Sxf0vNViG9Ol4JCd9RBYef/dwWyUvN2oHgc4X3abNVzZl6ENgQnETE8HSks7hir+fAdQJ/j18fA
	9GGLqXeKnKVjorogls/MeCQv/S272FBODxI+CWpiRWpLecgvhKIIUxyjcOpWZ5Fk6Kl+7nECA5y
	4g2GtRn6Fub/TCjcn8eowma2MrzX9UkC85NJVe3dpbGFqu/ITWoHlFFcjV5DY2/I29KNM8aQTZh
	u++t3mKPyBm7AhEcYFTIzuVgWDbbK2Ik/7g2RUKekK4gODz27EBubmV+HzhuBmQfTlwwIEhlwsG
	Oif7kPJXuCSVQiIwnFxAL3knr/s=
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr2778271eec.4.1796409136085;
        Fri, 04 Dec 2026 10:32:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 02/13] mercurial: Upgrade 7.2.5 -> 7.2.6
Date: Fri,  4 Dec 2026 10:32:00 -0800
Message-ID: <20261204183211.546018-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134040
Content-Type: text/plain; charset="utf-8"

Critical security release fixing HG-SA-2026-001 (code execution via
archive/cat writing .hg/hgrc or through symlinks), HG-SA-2026-002
(integrity check bypass through cache poisoning), HG-SA-2026-003
(symlink write during parallel update) and HG-SA-2026-004 (config
injection through malformed .hgsub, clone and share paths). Commands
may now abort with "path contains illegal component".

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../mercurial/{mercurial_7.2.5.bb => mercurial_7.2.6.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mercurial/{mercurial_7.2.5.bb => mercurial_7.2.6.bb} (96%)

diff --git a/meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb b/meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
similarity index 96%
rename from meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb
rename to meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
index b707c3ae74..6f81ebca36 100644
--- a/meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb
+++ b/meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
@@ -12,7 +12,7 @@ inherit python3native python3targetconfig
 SRC_URI = "https://www.mercurial-scm.org/release/${BP}.tar.gz \
            file://0001-ssl-do-not-treat-ssl.HAS_TLSv1_2-as-authoritative-wi.patch \
            "
-SRC_URI[sha256sum] = "717da551ddd9feb301454cd9a24623122c15d5d1929a55b71afd8ae0c0b9e239"
+SRC_URI[sha256sum] = "925cae0dda1a97406ef999e53c92a1d18ef375add42e2d35415bf48115a31799"
 
 # Constrain the version to digits-and-dots, otherwise the auto-derived regex
 # also matches the X.Yrc0 pre-releases in the same directory and picks those.
