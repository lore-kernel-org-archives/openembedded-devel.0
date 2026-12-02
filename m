Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30230.1796191569820285204
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iNh79nfy;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso4073820c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191569; x=1796796369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c5KAxK32v+DDuc9HFIfHGNS0WIB407jRUJI+QtKcYV0=;
        b=iNh79nfyfRidPv/MAFewkBzsDCHnOhNnYJPXeIGIEcU3ESZxUjlykTAEJVxBpZfAv7
         20yPWWe5r5vDRu9yXT+zccIVa1E9/J2ps6Hf5+ktpaCDTHSLtKhpciO2FU7mvcy94BT2
         NFmq9zgYe3MCS/fjyRd0wjzZjOiLWQqIbUsn5MtrFrb+N2ssS410jbCcMZ4KshCWXwNG
         ZkQsZP+xUBCw1xmrDpyentMv52Lv/6zL/8I4fr0+XFgqAQuhORBk3Wzka7upG5Ah97ro
         GfH+P0d0HB72pU1bsN3BAdMRbG1Ro2A58mJig8BEdUbnZgHiQx8ersN80bSKYKFXLXTY
         2BPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191569; x=1796796369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=c5KAxK32v+DDuc9HFIfHGNS0WIB407jRUJI+QtKcYV0=;
        b=ut1+PzasECbNybgtJ1S7sQkPGYP/nQHxG/1QAPEAyPB53Mtc4Pa2Agv/+n4fBRtRiT
         kNkb5GG2EsUe+5tuhpoyzqQv/l0AwMGs3hdVEflMxxEjbIz47d7n87JzbKgpZutLzi3l
         t60G0hvh2WlxtC7KxqPcwEXmMHsmQsnF4Pjteiq/DHGuyZvKl/a5wFmBzp+Po92Zp7m0
         aFIw1p9nLhJL5ravn4vbIccploYj5OAcMHxt16EeUv2oxh907Jwswey3OdCykcoexXWX
         ZFWz8KXUErq+XMT1aAeAV1Xf2RYFpHA1toSDVEONUbdPqwXs/FekyKYpmRSdWez0CqUN
         ivHQ==
X-Gm-Message-State: APuU4Z+3p5v6/J2/9X7XR1OpjGTPwrTUJpd9WVNGBwimCHEZdBlzL77f
	2q8JDY+Iv7mijnDP5LYsHQwgx8yyJ9etYiBLNpeY2HbXnysAni03xkdOcnq7WuAL
X-Gm-Gg: AZFdTZcaRTQFzLbc1X2HJvQhN6CWPHnIuuuqZBT98362R89HkOgXTn1UaaySUUOMqRg
	CHp1zfBV4CJxXeyd9db6Lbzm48n/nqHH2YTgvobXtB/EQgnyVzu6dKBV65uq2Etv3YITT2dIkMM
	9YxDxWBalU7xNSFKU1ydPwOyQ2mU+UOELzcAkJj40n6jlkxWJ4+w5yMDBK1dp4Jx7Gl71V8Dks4
	FyDc+QyqHv9MKKxkE1QHJ6LDKAMFLn4YZdlTqRLRK0CM3IaQCvvTJzYp65njuzZQXRCoq3KaWZZ
	Bo3TZrMwriFMgAvE6GPlnhlmcigMkG8IFW6G6aNAwJcn9hQ2tc81EP0EqmFxBJh6vaOKk0iraB8
	9S0xPNGK6OyfeaENkoUC1q6Yh1zLFbHVZyqq9QxQ69TfiCRx7usuExdlGTSTvilWwkCcEpBgi/N
	15XNAvmoVTN2PorRR7pIA8Sf8a2UU1qcEq8T/SDqMUVxF9Jp7wKQO6V+82thkneYok5Yh0sD5Qc
	z9QEPpSPLZGUV0HyJ1v9k+EUgL2gIjsOGtegERM8Y8CdKV4rwBdixmE2kKlYX4dBs/ufgXg8Nsy
	adfr+p/l1mI9tliWoe8zO0KtDfM2iUYm1tBR0m4j2smo56gldlpeDcwLjUa0LVdxIfIvJU3A3TI
	QWed9TGUX76IqVaxYbIU/IshkGnkGdhuhAjUD+0uVCYYV0ujxrYqe/brb//hDav3Gxdd/blv2f+
	K7kWC4FjOqplxlT/hY50dLdl/8xtOMEWo7mqpSCkjgADpdWsLQ9gQx4dmf69Z77aiup1Cs40zbs
	1TyQNL13JKXpAml/I6HO7L/ZT+cUyySx04xE5EEYSWjn0GaSjrw82MtRiYfsMWA3tnbgNps2sAl
	tNE5
X-Received: by 2002:a05:701b:4648:b0:1b5:43af:1bde with SMTP id a92af1059eb24-1b5568bebeemr33341319c88.25.1796191569050;
        Tue, 01 Dec 2026 22:06:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 2/5] ulogd2: Match only release tags in the upstream check
Date: Tue,  1 Dec 2026 22:06:02 -0800
Message-ID: <20261202060605.3378483-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
References: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133806
Content-Type: text/plain; charset="utf-8"

Match the ulogd-<version> release tags only; latest is 2.0.9.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb b/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
index 15814676d2..93b35f3238 100644
--- a/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
+++ b/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
@@ -18,6 +18,8 @@ SRC_URI = "git://git.netfilter.org/ulogd2;protocol=https;branch=master \
 PREMIRRORS:append = " git://git.netfilter.org/ulogd2 git://repo.or.cz/ulogd2.git"
 SRCREV = "1fe54ec39a071ea3b06e6883e542dfdcf40d2840"
 
+UPSTREAM_CHECK_GITTAGREGEX = "ulogd-(?P<pver>\d+(\.\d+)+)"
+
 
 inherit autotools manpages pkgconfig systemd update-rc.d
 
