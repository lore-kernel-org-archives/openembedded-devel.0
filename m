Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34384.1798721608499694766
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v6GdokC+;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12629196c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721608; x=1799326408; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0vp6mu4mAx3y2cr1IYUkA1fXUlePEqKmPRaDLEcvuJI=;
        b=v6GdokC+cSOgtH8XPBiqd2MsXOa09qve36XynJKvVI85SCyZNvx8mUktvlG3wwGyMQ
         jD1UAumMJj1GE9/1t2v6SHTCpJ3W0iIiN51asSHtl6yum/jbcC6mfxawGwAiQgvIRRyz
         qv8d+v7LGxX/mgYH8tGjBVcPQZxuRNKv5wydnMv5Ec3iKQ5wAicqx5Qlf2r2y7qsAesA
         XT+vy4q3KYX+Sb35E9J0BML45Edi2LYei+lfkchh/57bBMkXRy7exZur213DsIF4cPFD
         SOKbGColWvaVL3vd30nrukBfjUL3z3asqgzUhqIgEZn8bj+6Hip+Ep1/sKRq9DR9H4BJ
         u25A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721608; x=1799326408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0vp6mu4mAx3y2cr1IYUkA1fXUlePEqKmPRaDLEcvuJI=;
        b=kfDo5XX87Rw6BXk35MUMMT56kzjcrbFKSvymJotJMqpFAudXU8CraeczgAJgZMjGEm
         tdHuHcxDWZ6Sh6CVvoyn+mOfA+P+YOjGBvgx0yD/xPeHSACWCCUYCM3mWYzgnHB9DcDP
         DXXKkb+uqRkAGU6CNDv8Ze1QXnH7qB/5sZ0euD7xY3MCjgRV7n0TtN39DxrYS85twpJL
         nlfOUOTPpBGLpVYrhzacjiSKP7m5Zff2+uFYPR20p3845/Jg4P+84pRp8I43NLNWNk6J
         M9sUuQxM4meNP+y+5WWsEWVlHp6pkaIskukGV49jWp4zs7GXocdM9i0AFuZ/4UIW9WUK
         hsDw==
X-Gm-Message-State: AB4q+uHTQFErAJ6xeqLQMZLGAliRdJb+sbKNBNq4Ou64gg/D2dMZEX56
	Gu99iSFxH/bu0W8hHHY/wsQ0XfGjPtXSRoYDnfYbECdg13DOa3L+1b9o79qm6m7rogY=
X-Gm-Gg: AZFdTZfjZ2kIbpWy64YNw5WCbTFAFLsylUHBKTtBxz8U5gE0cJzs1kzYHHQGg0sXUD4
	1NkRALFVqiNj1cz6I1bYUCpa71AURYt9TW8GM15D65YSVSVR46TnlInX1Zi/OwbML24iETmWzpp
	AXcjNwp3x+bTX66DeXRYdImTivl8homcSQXXKJJdTdpfEU+u5OuPk/Qw2Xy+iYk9fdsXfbxI6bl
	qs1qIgvUAKOTYfonGXbq0bnynX6YffYWMqgZ7apIjz2Q6XgYdmEkp6RnGPxYqjAfBt06WEymHrW
	PbLtVRW2q0H4hd/qsi7Yo4jLqvsW3dXxzDSS8ibNlz/Nz7oMd5wkc3Cpe+9yE4Ydco+/NFz7pLj
	a4LsZTq6jD19hpCttuTW91YOrfT8tSfNS4G8qQWFsEVKo4uEQd0Ij5gMbOBEFd/LICQ8PFDtyTR
	8Fk2SuOAPDJowISHnjtue94g+XtBLgYYXt/r0hPWwalWhVjVdhq8A3t2WLo7RA0MYcN1SqnXXaU
	bV/2z4qvN19vv7EbuY3ESj5EvBNeaZNo+3lKagNITt62TWBjmvPqiobfcOImzVDz8VSRP0se5SY
	CrPcxRtae2f1G8y3QMVsgJfGlpkR0atvex7agBsr1kwUAhi/C+VAecBJTiwrjFdCbXLEqBUjVxD
	VR02SOsTx6ovMbFYkbCqtqw1v5X4Fzs6fzxumwiGiw1lOxMOzrP6oDu23SESrBU3lCMDDx2Gn4E
	jb7LJBa0qa04q0ye20A8GH1f2paPRQpg1j+mRGNzCsYrv52XysHEYi574ViXAgnsVv+WdWGIUdC
	gUJiTrBAmG1/dAScFX2s60IbpewOmtWENTMnhwFRkEP8qOu/jZQyt/5VcOEUelNRRh9+h8NotpP
	STNAN+7TjZdJRwWU/FNcUcT3pA==
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id 5a478bee46e88-38b181ea93dmr48166616eec.4.1798721607693;
        Thu, 31 Dec 2026 04:53:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.27
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 02/11] exiftool: Upgrade 13.71 -> 13.72
Date: Thu, 31 Dec 2026 04:53:15 -0800
Message-ID: <20261231125324.167838-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135211
Content-Type: text/plain; charset="utf-8"

exiftool now returns an error status if a file was left unchanged because
one type of metadata could not be written, even if the file itself is
fine. The new StrictWrite API option brings back the behaviour from
before 13.60, which fails on such errors.

Also fixes a potential hang and JXL metadata with old Perl versions, and
decodes more Nikon tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.71.bb => exiftool_13.72.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.71.bb => exiftool_13.72.bb} (95%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.71.bb b/meta-oe/recipes-devtools/perl/exiftool_13.72.bb
similarity index 95%
rename from meta-oe/recipes-devtools/perl/exiftool_13.71.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.72.bb
index 908eb09810..b4608cc169 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.71.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.72.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "e326221318b6a720bc2009e9594a32975968f3da"
+SRCREV = "55518f66959d6331402f8b70cd357eb556872eb0"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
