Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.629.1798569899510196674
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:44:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pwNY0Rvf;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9657255c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569899; x=1799174699; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBml0w4gAFpVAzNQjUL3qUhsVZ9ILNMg+JJ9fySyzBU=;
        b=pwNY0Rvf1nOscY25nmLTXFTPbHZGhxcpAEnUgzojJTXEE1+Hjwx8JMZCjMT1GDOEyo
         dj0R75pBadLONcBLJskrasvd+doDE9hoAQKNvspf8tg+mN+DRpXNfonOwAfIGAFPsC0K
         WPlUiufMqMNbI40n1+CSpC3gnFiFk1587nNMaNzoOt03w38EDyLCEXr/eFHhv3K85FSm
         KF5ZqYWc44k/kSXwroOw0QK0ou5C6G/z3vvQgDxpuo0sS2wN7unJfiiaLNIy5zQo/2K5
         HGCa5nPCQPOx8Fbt3aC02Ra4o+9jqoV7LfFp51nJR1HokYwdHfE4phLX/wypl3XLThVb
         jOnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569899; x=1799174699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eBml0w4gAFpVAzNQjUL3qUhsVZ9ILNMg+JJ9fySyzBU=;
        b=ZPKe5qXa745sa3pUpKaory4Ng+Tyt7f/GP1eTCWUd7QZIknk1ZGMH2KtGFyhbBsD8o
         AQHWOVtoq66yjyThsvS9di+puQdVJCxWATAd33Nw9xamY2sbh0eSUU8R2G7N2jnaYT1t
         7Nr/9Cy7PAGMckkyLqRjIgbBJR7BKduC3sc2/RExl6qAgLIpmurLsmiwePVwAb7Dc/hp
         zyyFcoOrF9WLy65mc9uRw2uIRJ8Rkz0OK5P0NFJG3A4tkuxbjEKMM2Fm/v8XAQUt52tM
         bfcKYTzmMyDupIQToU6mn3n2x7SqGV9h9rluKJtISU0nKfqvewl/GFeNSKaMBVB2c4Gl
         YCBg==
X-Gm-Message-State: AB4q+uHSe3p85Ga7YtkX1GWpMa5tOnb2lTFa/RzExmBF3G6XKnBQlYDk
	xUkqgyKw32xWta6g3ir1+xBGDGbCvWt/xIqiHKtrZRwaQDu9r5QG/Gvf6D1oUFkOsrc=
X-Gm-Gg: AZFdTZdBOJnB8W+pZ1IsQmn+7t7ttQFP2uw4v3U5E2k3LtYWUt4nvsbhUY4JxG/H0lW
	SoHmq3OF5S+phCMX0bv9iZu5z2E8PYB4ggIFP3EMqgpUciMqEhj5PZdQk2kV2/i7M/5Ty9YhGWA
	Rz0pBlnR/0aS/vSnHOSlrmTj+8p2I5FzeR0XJ5Du4mobm0aFK+eCxXkaY8xsheY6N9LaZoW4FuR
	erjn2LEekH+UeoAFEZvVPLCY2VldKfBrkWGo0WlJlu9g9uqpruaTbwhiNzQIcHg7dn0X+/ZAUxE
	Uz4kb13cHVYKdaIuwnKHIRcrYAZEdKoddANu5zNxlIkcjABZKfH32P6BbA3Wv6vbYtfckCxYjbC
	NkrMBDIqZGY7+ib/mqUP9SU3ooHG43vhQWKUxGgLTA34tozEv1Vb7/kr2sd1xjq/S4mp/N8z0qb
	ksUzomZ7iLPM0no8SFzNVIb0yEXTWJymPsYT1OUqScBw33QCpLb2/qqYlpl0Wjr/9APfHCNsu4Q
	UjO3zwgrKTca+o1GsbnRe0WDCREDC/eW4044s1nZfMRE6z+p1eTnZwS+4liHr7bXLLJXf26Ml/Q
	pDqH92778UxcGuHzYo5YIRuHOnZdMwPAGU1c4ErckLmQhXw8y7sQmaNR/sAItWjW7EoexhQQaR2
	5xoO864O1HPLsEtP/bg/P/Pc/4W9X1KDthPfQ3axMtUwXihZUInIjVn7GjEJ1ACaISgef5fImHr
	5Le77wFG/lPWvplAYSNwxOCFQpvpIuYd2a1e3cE2uQ+Ekk+Y/YmoSad/GBVFeYFHpWbXiKlnglf
	lnBCaZQoeX869LnktuFRab3yPKd8V6QKeU73Ei+Zlcfc+cz0lKk1ut6iYY9JYWK3i4y5g5qDEyQ
	NEK18speNEYp3yvsPg==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr36719039eec.15.1798569898480;
        Tue, 29 Dec 2026 10:44:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.44.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:44:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 00/11] meta-oe: libgpiod ptest fix and recipe upgrades
Date: Tue, 29 Dec 2026 10:44:45 -0800
Message-ID: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135129
Content-Type: text/plain; charset="utf-8"

Patch 1 fixes an intermittent libgpiod ptest failure, the others are
upgrades. Changes that can affect users:
- xmlsec1 1.3.14 has stricter defaults. Empty input to digest and
  signature transforms is rejected. It is an error to have more than 10
  references in a signature, more than 10 transforms or X509Data children
  in one element, or no usable key in the first 10 KeyInfo children.
  XPath operations are limited, too. Applications can change the limits.
- jasper 4.3.0 changes the soname from libjasper.so.7 to libjasper.so.8.
- can-utils 2026.12 gives libisobusfs a soname, its .so symlink is in the
  -dev package now.

freerdp3 (GHSA-j42h-58pj-5pfj) and jasper (GHSA-8r8j-p3f8-hq88) have
security fixes, can-utils fixes several buffer overflows.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master d6c2ba0173.

Khem Raj (11):
  libgpiod: fix another edge-event race in the C++ ptest
  can-utils: Upgrade 2025.01 -> 2026.12
  castxml: Upgrade 0.9.0 -> 0.9.1
  freerdp3: Upgrade 3.35.0 -> 3.35.1
  inotify-tools: Upgrade 4.26.318 -> 4.26.330
  jasper: Upgrade 4.2.9 -> 4.3.0
  libimobiledevice-glue: Upgrade 1.3.3 -> 1.4.0
  mbpoll: Upgrade 1.5.4 -> 1.5.6
  psqlodbc: Upgrade 18.00.0010 -> 18.00.0011
  simpleiot: Upgrade 0.38.0 -> 0.38.2
  xmlsec1: Upgrade 1.3.13 -> 1.3.14

 ....3.3.bb => libimobiledevice-glue_1.4.0.bb} |   6 +-
 ...c_18.00.0010.bb => psqlodbc_18.00.0011.bb} |   2 +-
 .../{castxml_0.9.0.bb => castxml_0.9.1.bb}    |   2 +-
 .../{mbpoll_1.5.4.bb => mbpoll_1.5.6.bb}      |   4 +-
 .../simpleiot/simpleiot-go-mods.inc           |   4 +-
 .../simpleiot/simpleiot-licenses.inc          |   4 +-
 ...impleiot_0.38.0.bb => simpleiot_0.38.2.bb} |   4 +-
 ...ime.h-for-timespec-struct-definition.patch |  28 ----
 ...-utils_2025.01.bb => can-utils_2026.12.bb} |   9 +-
 .../{jasper_4.2.9.bb => jasper_4.3.0.bb}      |   2 +-
 ...{freerdp3_3.35.0.bb => freerdp3_3.35.1.bb} |   2 +-
 ..._4.26.318.bb => inotify-tools_4.26.330.bb} |   2 +-
 ...ts-don-t-expect-all-edge-events-in-o.patch | 154 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 ...kip-the-DES-key-when-DES-is-disabled.patch |  40 -----
 ...ass-crypto-cflags-to-fuzzer-programs.patch |  64 --------
 .../recipes-support/xmlsec1/xmlsec1/run-ptest |  30 +---
 .../{xmlsec1_1.3.13.bb => xmlsec1_1.3.14.bb}  |   6 +-
 18 files changed, 189 insertions(+), 175 deletions(-)
 rename meta-oe/recipes-connectivity/libimobiledevice-glue/{libimobiledevice-glue_1.3.3.bb => libimobiledevice-glue_1.4.0.bb} (71%)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0010.bb => psqlodbc_18.00.0011.bb} (97%)
 rename meta-oe/recipes-devtools/castxml/{castxml_0.9.0.bb => castxml_0.9.1.bb} (88%)
 rename meta-oe/recipes-devtools/mbpoll/{mbpoll_1.5.4.bb => mbpoll_1.5.6.bb} (85%)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.38.0.bb => simpleiot_0.38.2.bb} (95%)
 delete mode 100644 meta-oe/recipes-extended/socketcan/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
 rename meta-oe/recipes-extended/socketcan/{can-utils_2025.01.bb => can-utils_2026.12.bb} (90%)
 rename meta-oe/recipes-graphics/jasper/{jasper_4.2.9.bb => jasper_4.3.0.bb} (92%)
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.35.0.bb => freerdp3_3.35.1.bb} (99%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.318.bb => inotify-tools_4.26.330.bb} (94%)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
 delete mode 100644 meta-oe/recipes-support/xmlsec1/xmlsec1/0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch
 delete mode 100644 meta-oe/recipes-support/xmlsec1/xmlsec1/0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch
 rename meta-oe/recipes-support/xmlsec1/{xmlsec1_1.3.13.bb => xmlsec1_1.3.14.bb} (89%)

