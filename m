Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7031.1796974409346239766
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=byN2ssdn;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so880985eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974409; x=1797579209; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+7l+6A+2FEmeTlbscH6KHJ67NGVRFjTd4O88OthC8c=;
        b=byN2ssdn1JNfMLtFVhuzwQ/5rMwSepuK8ADT9w0BmxkxrkgWADLzUUZ2gLnqTudQN1
         hf4dgBvZx9rH5SLeiuNr03dtqu+eSr09wZnEowWgRnuARc0ve2Gxn03l8RkzQiS/SecR
         0tMDnIIzhOyI0EvM7TMfByhh75hnRSIrfT56Cp+XQ1FWl6O8AR7kARI63tnQaaDQxK9u
         BTL8rXdvfbV2SINtqjW/vyl9K9VmAHX1N7/sCcETQmmwzboYbKLkTOVGTj+2b4lfRezR
         fda+qSbJ1LmxedTXggiZLFbJ9mY6358aH4xuImPu7SgEWRUrD0OFRqHdcVkN4jw5M2YI
         r44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974409; x=1797579209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+7l+6A+2FEmeTlbscH6KHJ67NGVRFjTd4O88OthC8c=;
        b=JFALlA0gpthDDfYpWLYbN/siVh97vVJ0u4Wl98hdfz2xYwctZF+Ha/PQuPPerJBNQT
         ylnh0cXRWU8zQuRdnpip4g9/m6bVAgYvey868XWzgWovlSB9T+2CRkLrObbhi5iyxH/m
         9S/8zOlFA9jQPCV/tv+dm7xds7H0OCzTzINjnQOen6B5JVY9AQm0KDE3Wc9LT6NHuTog
         2womR+Zke1FriDFMq/aA48whpq/FgBs2cQ6VO85t6m3YnVbXloSWo4VZbhKxdDMRASoI
         FrzTaEDXMlBSuWxImdpqwnDXT5IfIwHq4PpWKh2iKpWgf/uUM45IUfM8S/oAoUd8Ll/K
         S+9w==
X-Gm-Message-State: AB4q+uGUZfHL7vUtj9uMnHaap7PPmZW6d1ExrdbBAe/2mIAaQ7DjO9j+
	wrNmU9pCt3ut1qIP/mHg0oumYVjxhnyY16Sc1jLXz6PwU9tkl6juvSvduSujExK8FYNpWg==
X-Gm-Gg: AZFdTZd3+DAtgCHb8W4V6Fy2TxZ05zh2TzUHF90Hz4j6QrUfQNiKE/YUQ06jJ71pw8z
	UcFyfOIEr/u1qzgAi1sz8veLzUDGXOqWCEGaZ25DfqAdZBkPYEj0UemsErOilu1j8h/kcL1j4c6
	OZJTsJQZoqaBfLbWEjIVx0iYDlB3GweulsfZs5gW9tyZPn+rbg1W/fQjAGrSbb0MhvRb+tykFYB
	3KPgzas5OPdNEMDs1Ax+iXyqr4oDwcTXTp48oWpWWqMfee7xaNbBykkCx/dmCRdJbuQ6oRyQtUh
	anq2k4s07uZU7CGLrcEzfqmEbG9l7qWEYqbuydKIHLo3Nw/7eCbwLH9AuQFXI6hEGD4hkRd0Zrn
	F5KRjOWUg4DHsIGB73lm/UcEB8KchF+AzmNPEi9FMv8QPnE+AB/kRruSXDqktiMyyPM9ZdAchiZ
	CQMmUIP2vNrS70SHg5x9CN8mvzz134nvQJo3MPcrVnmktSM+fqjRQKPXNDZ0z6IiAkLZi13B0bn
	BIW8ztxR6sNCHSS8bS57dn6x2sgDTMV65YStjmvmh1zP8yBtzFpCJLGBHc7bbxKqpPXMYtI+X/P
	WX8QWHyETDJPVzEowlUn/KmH4hEAJhFsgwABf1xvuZfk0nWNI8/JjTb63bLboB5cL/nFnSCesBf
	cg29AU6BZnFWs4wJ+Atv0YX3XZuD35Uhff77Wd6sbP0llnZZB/PLbCNUrQ6Nj3FHRrKF04fJGrq
	5IUAPT2qsLvd/dnKRJqU+DcBiSFTBQo45SIL0jEwLSBW0aD44BaBEJesd5SJ82oF1St9IJgvD3O
	2KG780r5fZmLkobdXKZWoXYiu8CH5EGmVeJFRp+P2IsBCsHSyHTKnXXF9f3trhZrIovMKxyi4Ps
	boTFldOp7Cis1d++1xN8DJBklw==
X-Received: by 2002:a05:7300:72d1:b0:386:c666:ec45 with SMTP id 5a478bee46e88-389e35ab218mr1682625eec.12.1796974408656;
        Thu, 10 Dec 2026 23:33:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/5] meta-oe: Recipe upgrades
Date: Thu, 10 Dec 2026 23:33:21 -0800
Message-ID: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134322
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- psqlodbc 18.00.0009 is a security release (CVE-2026-149018,
  CVE-2026-149019, CVE-2026-149020).
- capnproto 1.6.1 and rclone 1.76.1 carry security fixes. rclone
  tightens rc Host/Origin checks; the go modules and licenses are
  regenerated.
- librust-cxx crates are regenerated for 1.0.206.

Khem Raj (5):
  psqlodbc: Upgrade 18.00.0008 -> 18.00.0009
  capnproto: Upgrade 1.6.0 -> 1.6.1
  wtmpdb: Upgrade 0.80.0 -> 0.81.0
  librust-cxx: Upgrade 1.0.205 -> 1.0.206
  rclone: Upgrade 1.76.0 -> 1.76.1

 ...c_18.00.0008.bb => psqlodbc_18.00.0009.bb} |   2 +-
 ...{capnproto_1.6.0.bb => capnproto_1.6.1.bb} |   2 +-
 .../librust-cxx/librust-cxx-crates.inc        | 136 +++++++++---------
 ...-cxx_1.0.205.bb => librust-cxx_1.0.206.bb} |   2 +-
 .../{wtmpdb_0.80.0.bb => wtmpdb_0.81.0.bb}    |   2 +-
 .../recipes-support/rclone/rclone-go-mods.inc |  19 +--
 .../rclone/rclone-licenses.inc                |  21 +--
 .../{rclone_1.76.0.bb => rclone_1.76.1.bb}    |   2 +-
 8 files changed, 94 insertions(+), 92 deletions(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0008.bb => psqlodbc_18.00.0009.bb} (97%)
 rename meta-oe/recipes-devtools/capnproto/{capnproto_1.6.0.bb => capnproto_1.6.1.bb} (96%)
 rename meta-oe/recipes-devtools/librust-cxx/{librust-cxx_1.0.205.bb => librust-cxx_1.0.206.bb} (93%)
 rename meta-oe/recipes-extended/wtmpdb/{wtmpdb_0.80.0.bb => wtmpdb_0.81.0.bb} (97%)
 rename meta-oe/recipes-support/rclone/{rclone_1.76.0.bb => rclone_1.76.1.bb} (92%)

