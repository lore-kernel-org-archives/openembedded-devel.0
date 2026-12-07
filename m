Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12577.1796634891513083899
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mhR2S9GE;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so3992902eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634891; x=1797239691; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NtioxY2N8h6+Pp46WQfhSWMpO5bbudzq4aVVeDb26+g=;
        b=mhR2S9GEZUMcjWkjLqF7YIL8MOXU95klDscscQXvBlHZmoO8tI1NFpv5ICxPsIDTIR
         uxAfX4LlaxNrTZ+vsK8cplcloGMjf6oNcU3FLFA1iD03hQVzbJDjqtjTivaOcAhnjibn
         4VH7FdRrFQkKgDFAOpIJpTk80VbfGCA7MDbwYs3kQ/Y59VOFOFfCyy72flA8jp+QwJdz
         6SnQtZbeQCzEtSaor1BJGvCUdKglAYs1gweAwcdoFIqV/UUjPJW0Qn50XFEIlOSxvtQc
         dUf9qIj4t4S7D/nAVV426g7a1Sv2XOCD73bts4xZklqSGbTMp9+UxJ2SnM0Yeg2Z69it
         bUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634891; x=1797239691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NtioxY2N8h6+Pp46WQfhSWMpO5bbudzq4aVVeDb26+g=;
        b=ZJR+SQy8L1bLrxhkBWPn22zR9XZBt934yMImSPS5CHGd/QVgokt8TuCD7ot8eAk/Q7
         1Pn/LS9En5cwNauRrZw/EMPpR+0mHOjf2Y0jnwOmHpJMA3VZZzjEbrrEg36WtIf9iu17
         9PxfiLVkNKY16TCJi3aP3JPFK3E7jerRP8G+eM0cIhmwtsUPArIBKYaKVSsu4mT1Spai
         PSorJuwxmugQdBc0ZP3Eprz+6pHzw+hOWMlkfXw5sERWEZvlz9EGG/hF1i1caB/X3fy9
         B/Kj6jz0+/AR/tA/x001VhwCb87h/5hZOpNQfpKWu/U90NIrHweBfRGW2wKYMAwwqqFv
         LNRg==
X-Gm-Message-State: AB4q+uFzYsoCK3WE619bTctPOtLzoEZ1qJVTf9j3nszMk3Gqap0+msua
	2IWLUFFMKgBUR379uWbssiOgK2EPWQkvHcm+PDyj8GkzNjTMYgKlH6FOQVPDndqogRk=
X-Gm-Gg: AZFdTZdEyVRixLDrGkZ/Zb31irrkmYI+W1f4VvnjK1+zq3m7CfkoS/Vm/K0LU9kKGMh
	IoiBltI0xVYwWhLKiH0YQxnnF/KfSpIT6mEpkgzPxyDT/0bMDQwyI4Po/QCy8Ju9Ddlz/UEav6G
	VCbATEjRD73aDWKQEQpKyqweqkR+Y2kP81K91vTlAMtcJ+42Joi70x8FMAKWkZLrGfU2YYNWH4F
	KkPmZwoLn649gACMch4yuG3MxEz5qlanQk2Azu4J3DjQD9HHtk9KSAuGAAVUgAmMxmPP7uq+l/s
	3frMHjqcuFO/CvtK8tHH6CnSVq4RRhjLunmWVw0kX31LUFpyzX+5o40zm6wGLdnqUShwVzBHYZi
	bgR+R1Q5MbTcuZud8E4QS0lX85ntKI/5qZ+RwvYm2dJMMRJBPo3KsCWpLwMYFyZDANzVVZZaQRA
	M07o/NEZ+VP54xUdzHx23VAhg60cyuI7IzIWST9oli1DbkwGCpkUpjgEI5tusugObgzmpoC6w5O
	HWH7FvsR50q5RW9x7t43Pk1sw+uhvY2Q5v1YtT7g/aite1H4Ztm10OZsTLICpozumo9dr9lFM2T
	Xo7nP+W06lzP6VdzC9GsrabIBdctamC2dVdIY4FR/PFKXvxV3TXNzdA9q4EIanJ2wp9f0t7tKek
	G+PBt9s+EIuk6LirXE0cOOvBjmnEquaCBXA1atPRG2fPYC8e1LJ604BnKwxOVL0mFlEjuTSO1e7
	ZTGPTRS/ljslbDCX5bn7uIgOHZVR+YXzR8F/dkIsSZ6F575neRoe/Yjru56WtMx4ZYSn20cXNzC
	r2NuU7VY5acnB7rATCvHe1AE7W2j0NHBTXu7L2OWoA6DDXIOLoM+ObO3afgHNCr5pdS39X33LFS
	rQLq4w==
X-Received: by 2002:a05:7301:1827:b0:387:235e:da0a with SMTP id 5a478bee46e88-387521b827amr9672870eec.22.1796634890755;
        Mon, 07 Dec 2026 01:14:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/5] pcsc-lite: Upgrade 2.5.4 -> 2.5.5
Date: Mon,  7 Dec 2026 01:14:43 -0800
Message-ID: <20261207091444.3768187-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
References: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134181
Content-Type: text/plain; charset="utf-8"

Fixes a use-after-free when an SCard call races the library destructor.

Add UPSTREAM_CHECK_URI/UPSTREAM_CHECK_REGEX for the release tarballs.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb}     | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb} (93%)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
similarity index 93%
rename from meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
rename to meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
index c9f41b5e21..39fb307585 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
@@ -12,7 +12,10 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=9637dc508442c2f458df6444fca97e09"
 DEPENDS = "autoconf-archive-native flex-native"
 
 SRC_URI = "https://pcsclite.apdu.fr/files/${BP}.tar.xz"
-SRC_URI[sha256sum] = "23b1c644ab4f13269d3a9ff26734f473f622deff6ed60492171a9a25f603f078"
+SRC_URI[sha256sum] = "388142b5908763afacbe8fff25f50f025c30a45697e1314e0a113f2e7e6eee4d"
+
+UPSTREAM_CHECK_URI = "https://pcsclite.apdu.fr/files/"
+UPSTREAM_CHECK_REGEX = "pcsc-lite-(?P<pver>\d+(\.\d+)+)\.tar\.xz"
 
 inherit meson systemd pkgconfig perlnative useradd
 
