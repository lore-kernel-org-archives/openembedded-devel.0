Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.674.1796582664995927432
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Rqqa9UcN;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04e3bf46dso23793935ad.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582664; x=1797187464; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NabIh59bZhQ3KbTQG8CtM6QmhfYbobQSjBSw6pP+v88=;
        b=Rqqa9UcNQJn4y/QOH0j7gTTn5R9U9mJFUDI58m+K+uc3NyjUptNYDxO5Z27SjHEwdq
         Jn0dbGNfz8cNrbEoZe09qntSgYHLneUyO1qac3nQktXvHpP0wC35mxjd1RANOHLVvRo6
         cVD8BQ3JIdoDAt1NfDFelAZgrdyrs8NCrkELLQARXcDtrYzM1rjpCpovjDOScFlswabj
         vwRv7KWGX2PBrWg41YQK1Ca1tmXHmSyQZf0dKurZFB1JCaBZc+qEFbZux3gJchZrqcfF
         Rib8zlvhUTkt13fsmUuJaqHtFzzsCJTgpmBkbPUwuEUwxwYhA224Rv4RgUrbC2PM3xGj
         /E/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582664; x=1797187464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NabIh59bZhQ3KbTQG8CtM6QmhfYbobQSjBSw6pP+v88=;
        b=u+6J6bnltkK/tjH1xfyPasq5vmgTColyk+hd8cs2fg6fXL25mwzBq3WvMOCzxlv01v
         SQpkHZDq1hVxOPu4AeblTVsfbU4hjCa6CWN3pnhFmNXZKHCHjL13Q+YR3HrOVdVoVo2Q
         LmQv4RxUFNhsR7sy4g82Cvx9YQx9GZWqF7b1Eyd9ghCTP+U4y4WHOJuBKjQxIdOV1l/S
         U84Xcsa9s/LV75ui7a3guY8Y6ZN1A4O5CceNtRblZVBtVy7CKorX8FD729T410Wdoti9
         XaSHBKZQWAzz0Ci6vzcKmiSTS1MHtjJQsgPPZPs+WgMK/kSp/qPVtzAN6vgiY7VGL4+7
         7+dg==
X-Gm-Message-State: AB4q+uE5cpB31i3unv2Tep12YNxKcRMDcv0AkvYBSPNfElqdpEtDrlO0
	mSS5FvPmAOzfs6zZUzjlwZqxIhPsO4m+0RJtsI5V9RpVD02iJ7hPRVoxbYIUaw7U
X-Gm-Gg: AZFdTZeN48kXidgmbk7wWjfHn2fzadai/c/MCsSD5M6leP8Y95uf7hlmEMESe4+YFW5
	GrtzD93gmi/hA3VHj0HD/7JjACNuGNPR6zG65skqLE9cxjm+y19pCwO6cYEbLriwPrFEFZiPhz0
	hgxLb5YydXiuNb/LHD95u0hRHWC2+KPWLCMtHRhBAfwPc4meRClkhBndT+J5toFjqzLUpscPYea
	NGKovZsx+ECn2w+43wAIlHLM8QJhKh5yj5XJUu2pUSHw9Bll273F71wOoozTGdsrb01Ww1qaoLW
	2oGQ+4wBXx2P82KoE+GjOF6sX95seJFjP5TEaZO4sjJ255wwIoTBUKfPcD21jxBEowH93KT/gXi
	GmY3TzVRLTfjGnmTBxH1OQXIScAgqaVuS+utFieKNHj/OYBRuvSgC4hzgmSHeU5gImXraUXG4fw
	zDxnj1eUST7EjaGF7wclrximpJPMd6YpFG1D2yyTHz1e9T8MNoVzCdrzpQWZw531oTBjD3UrzuP
	zDY6kTCGpD18YzNGdCOW6jvev076LsTj+x/Phuvdp9LP2TXPgy+5PlPtPvDZMHedN4JpSabUOkg
	3KcUawKlHSRgKKrQ5jwytXUgig6K1eNJR3c2vyq2CcRmOTatieJ0GqS+TnRQHOM=
X-Received: by 2002:a17:903:b0d:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f1ba13235emr83590185ad.10.1796582664299;
        Sun, 06 Dec 2026 10:44:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:23 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 3/8] ip4r: add recipe
Date: Sun,  6 Dec 2026 18:44:13 +0000
Message-ID: <20261206184418.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134155
Content-Type: text/plain; charset="utf-8"

ip4r adds IPv4 and IPv6 address and range types to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc |  1 +
 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb              | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a52334e6e7..a8a66eb92b 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -27,6 +27,7 @@ PTESTS_FAST_META_OE = "\
     hunspell \
     hypopg \
     imagemagick \
+    ip4r \
     jemalloc \
     jq \
     lcms \
diff --git a/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb b/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
new file mode 100644
index 0000000000..363324e90e
--- /dev/null
+++ b/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
@@ -0,0 +1,13 @@
+SUMMARY = "IPv4 and IPv6 address and range types for PostgreSQL"
+DESCRIPTION = "ip4r adds the data types ip4, ip4r, ip6, ip6r, ipaddress \
+and iprange to PostgreSQL for single addresses and address ranges, with \
+GiST index support for containment and overlap searches."
+HOMEPAGE = "https://github.com/RhodiumToad/ip4r"
+BUGTRACKER = "https://github.com/RhodiumToad/ip4r/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=8ddb8314ff6553bc394f4a394c3bb935"
+
+SRC_URI = "git://github.com/RhodiumToad/ip4r.git;protocol=https;branch=master;tag=${PV}"
+SRCREV = "261341b1a4119226d22c2758f38bf63ac9e3a446"
+
+inherit ptest-pgxs
-- 
2.43.0

