Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30590.1796191568888470452
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wh1dkR//;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2066836c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191568; x=1796796368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fmyh7V6CJ+6p4kvyP8E9l7Zmj9HFjdEDuUfvjmCP1QU=;
        b=wh1dkR//Vw19V/QtsX/MiMjo5Qpv+gYGQMPih8ia8e/zd5somldh/5jXQGOs+1j0/P
         odEI7K+6R9awon7E4ZBjH8iqPzBDLcCYekRhAcq34WHi1n/AvE4DNp+elaJ4KBwiiSlZ
         qAzqKoam6w8v/uJAEURicvAHNAeC43r/zTBUrgj39Dfrtj2kSy++XSYyfjtBsklc/nzw
         61m/Q/Qt0CcBLd06Uqnz8mk+qP+FSo009w/n/QE0WJWlJyed8Op8zB7wv0hypyADrCVL
         ZpcLxx9BrlGbw7A9txR3D7ZV+Ke0skXYGGFY+q0JT7JI+x4lDO5ZcarGghGxkoo/aMxn
         bj1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191568; x=1796796368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fmyh7V6CJ+6p4kvyP8E9l7Zmj9HFjdEDuUfvjmCP1QU=;
        b=S1Z98p4qLekdDHscQPUS5iK08n8BYknddm4H7FHVSBZp/5aBd6XhqC3OUDw/EJOAeq
         gIQUFHgKfKlC3y1YFgKuP6ocrOIQuPvZp+aA2QRLxgKsvUw0xaVB5nZbzudqaMAIkHty
         9nqhIhHOnNyn9qhLdwnfQU38yCPZ1xa0cpiht26Kuxz4/ieDnPCToPGVGyuCauZqTcHx
         k3aCrPMPTRhhjJ8KngZRuH5B5FL1UQ8hdH1QSfL5vJ/cNjYxNsYw3sGYrE0BE4uGnWww
         BxR5sD1qpT9InB5Z+0J1q5Wxr2WnAUeC6eZYX5LkYxQXKaMWIp50CI7IySfntCSAroeb
         4prw==
X-Gm-Message-State: APuU4Z8Jclxkys1YpIrpkFtRP2smiSvB0RjWjl+uqYm5GKKzerD5g7pv
	MVwEpK8cgbpo+gVAscOeI+Rju8yjzS/a+98ao+pJ3LNbrXrko2CnGKijqIuUOJO6
X-Gm-Gg: AZFdTZeLiMiCcKL8+fa8Mrs2f7qjLuW3IasNRObt2IWyGRBRaULzakkvgBlMY//fwwO
	InGyLKG5xJcoCkW56KkpTBP7DgUhUi93F39ezO20TKSk9Fam7wfc8gABHulaZQJueKQGtLXofkm
	A8MLlxpHbnpxiPSmZ9duWQ6optNbBAtrzWhhuIL+Qo6t+Fyk4QS9G8DzysUCctfg5Y5xBbxIKX+
	KdbO6g/0ufoGeuMYzByspNtsPmsinUNJ9Q04cl1+vKYhaVugF3N2v91KNIeG/thbJbAgzmc2gjH
	5fNRhhHIjtT9VnR03oTKZqqNr4dM494N41t38efIx20rxjE+DMWKur1bWpGl7mnj5CINCUgqIqv
	q6TnHy51DNglLyI2lrHENrAuwIywcmAtXsrOQSx68Q/cQxlwKYzd1ThmqOHt4WE25Kgx/8oQd9/
	5l0Oh9vrF/4Y/0essHsPHbp03wkFIDp9AxVlJvCJX7LlmrT1jIDK5gv7K6J1qCu1iZLxaF+kM4P
	dDq5WIe7FgJrD+CKuFFRjj9K2Wwqa51QJ9GbZJaOG7+3EIzi0ITl3RwqZdfL52PkhE2B0A/64/i
	o8/OoiINoGwNQ4ExRjjFb1IVuIFi2aZu3xngXI5gAXTXfslGb5Wa4Mx5+6Kle/dKvPkz31sskPi
	5Mm7+jWm3w6C0DTsGlX+ypKq1KKl++7riMakfVNndVH/4oa83gBVvQUz77+AnXHwY5NrhP5fCEb
	OISQHUq/C79e0Z99y2SmoEXZh02gocRfB3enGpECNYV9GbsAwtzsQKt/yFexQuEf3Y/FpKhlGuC
	3zx5QSn9xiT5JgkexwcxusB6gMbLd4s2b/bgoSePpmSw2lj8YJBMxNLZcSjMNTOUcacgrwg5AMs
	pd24
X-Received: by 2002:a05:701b:4512:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b558384c4fmr38105941c88.13.1796191568156;
        Tue, 01 Dec 2026 22:06:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 1/5] libnetfilter-log: Match only release tags in the upstream check
Date: Tue,  1 Dec 2026 22:06:01 -0800
Message-ID: <20261202060605.3378483-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
References: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133805
Content-Type: text/plain; charset="utf-8"

The default tag regex also picks up the old svn_t_* tags. Match the
libnetfilter_log-<version> release tags only; latest is 1.0.2.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-networking/recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb b/meta-networking/recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb
index 3ed8fc8f6a..38fa2f6252 100644
--- a/meta-networking/recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb
+++ b/meta-networking/recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb
@@ -9,6 +9,8 @@ SRCREV = "b0e4be94c0b8f68d4e912402b93a130063c34e17"
 
 SRC_URI = "git://git.netfilter.org/libnetfilter_log;protocol=https;branch=master"
 
+UPSTREAM_CHECK_GITTAGREGEX = "libnetfilter_log-(?P<pver>\d+(\.\d+)+)"
+
 # See https://www.netfilter.org/mirrors.html#git
 PREMIRRORS:append = " git://git.netfilter.org/libnetfilter_log git://repo.or.cz/libnetfilter_log.git"
 
