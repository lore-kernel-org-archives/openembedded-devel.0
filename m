Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88555.1797289570146870608
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K6Pp2LWS;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so64944f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289569; x=1797894369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=687mS4FcasQGzMcLoy39cPpUxcRhSA9e8+sB3vbg6bI=;
        b=K6Pp2LWSC9odN7pch+3WiL67wRTVb2hDIRtsPQCTl+cOJhZvD9aIMzRnUKG5Xk60GG
         x3KpxgxdiYiU4xk5edIq/a+0oKDVYOiBz7WPKrsaOLTPAk6ENWJY5E8+IT3XtWQTq8tA
         JmBuwWQn73gXyO0PD05aWlw4tXZnChhqeKPKs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289569; x=1797894369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=687mS4FcasQGzMcLoy39cPpUxcRhSA9e8+sB3vbg6bI=;
        b=FsW2FFkwJMrb5qkBqSXnnX+7Jk9jMmgz3/NOjzha7VvSi4jeKNQZIPhYnNhGjvnG0J
         p8mPVjF67ZVvRvco/u9khI64iMfrR7vPZDdqng6Ersm259042KUPTa3rrpraYanFfADE
         CfkOkmDyiStlfdxwjiVNkoEIxwGrSAZaaiwCjsukSFpw2UwCpVcjR6BdXZwGUIpDqWpT
         sFqEARu4Y6w4GjhSLqLm8NWPTzCjeq894Ed6dUevVhf93/d0oZTak2KB3TsiBhUJk+jt
         nYvePFndppFJxPmvKP3YvmNh4l/tHpcik4UrpehHKuQn6Tt/qkpVDcAqOIAeNGdvlNZr
         SAhg==
X-Gm-Message-State: AB4q+uEPTB72ekNVOMtgdBNuuLlYsIinSH7kMAseVmRIucfGCHx+96Bo
	wVCJbNyKtu1yDTLX66sgaApxZka6YOQP6Qrjo0E0DfMjuSe3msNOlOV/ASp3XZwGsrZpVM/I2x6
	BCSvHJBo=
X-Gm-Gg: AZFdTZf6B24Q8G1VF5OAt1qGpauBMGyXcoWoJ2Jf4Pxr7JMunAIWFZWrk5ailJMQheu
	2tFT0Vip0u2YViSPXy30VaFOpNgNwmnoKGCE2hXnDuSZ3K0QSWlyKF85PklKkNjF8SW3hyb9nGA
	KlA0PklTsU6BK/U4dbcKfSGg7i4VPmD4PQMTk1Y3HmLANJV78O2TWvJN6ZLMk//m9moNP4XFdRA
	QAaN6vXEOL1Q73OVeOwIf5He7iXngV8HsAdC9f0qKkB2oxpxvN6wfbtiohWaCaof9nAbW95jLfh
	rHp2OXG8z/OgKSxVlm58HsR+dqHsa/4rlQIZfvWXiKkNfsdAhTLrELK4TJ/UH5hm6X7NhMtl2Ec
	msc3QjfMRO7zPjXkyQ77S1LKG7Tcs68QTdmk6HgGc20ya6B3IPKWVsiegBjPN+OrkcxTxMSNFcy
	/0Z/1f4S5iDU4uGwAqxDdyr03DOUi1Yx1XaWQrbIWIsymNRKPRQCYJTnIZ14bD3fKyyrOwbqqM/
	naCOsJVJS47pSWr5WfKR70YB6FjEee0Kzzzs+nj+ThnWOG2ol9iNn6WLXb2U+QUTYGFE+Jz2iOx
	NTZWajwqBIaPw79cVG8qgRwRar2LumHOPwlBrcCXTR9/01H3t0OALKWzcA==
X-Received: by 2002:a05:6000:1448:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4e5590ceb61mr14725993f8f.57.1797289568702;
        Mon, 14 Dec 2026 15:06:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:06 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 15/21] meta-perl: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:34 +0000
Message-ID: <20261214230540.44986-15-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134449
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb b/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
index e2cafa98a5..f1798e2e48 100644
--- a/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
+++ b/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-perl.inc
 # Include the full set of ptests
 PTESTS_META_PERL = "${PTESTS_FAST_META_PERL} ${PTESTS_SLOW_META_PERL}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-perl-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_PERL').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-perl-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_PERL').split()])}"
