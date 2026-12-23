Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3863.1797998886305553527
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JJU6K+Ie;
 spf=pass (domain: gmail.com, ip: 209.85.214.177, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7726a6457so7277095ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998886; x=1798603686; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Am23oz/ftjfy+kOhM98prfcihpTsWlSGhMIDJuq9J2I=;
        b=JJU6K+IeyD5e1Dv+87Ea2O3PFAjx+eM15cYA4MwwYyPHOYxk7X4W0o4VEjHEbsy/yE
         IJhhJPQxtOBmShDRF0jNZUXFHzLZgzpWE/uvtziK1ckCcxBwzf43BSfq/PyDsy96s6EN
         8gHwAC81OuQmwmU/HQ2qEtBo6/3JygyyB67N+4zuV45eqK9xfz3YgGvhNi9dz4kS1dWb
         Ft5gob2ZNqSDL8MKFNYiSLFb/V/Dbz98YS3zHU7MjXp8+NcwJTE9uiwj2fZ6w1HT60J0
         jCu5gzByj7eq6848zml4UHRSK/1T1hKgtOuUI2qApks4sGR1jSqef52wBQiC2Gp1DeOp
         DZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998886; x=1798603686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am23oz/ftjfy+kOhM98prfcihpTsWlSGhMIDJuq9J2I=;
        b=vQFmwQo+WlSWPF9RO4bggs8DuNmdgEFc8rHRZscoA9ukpoksoTOEontad44Jplc2cN
         +NW+XCMlJ1dprpfPbqX37Heqx7coVBUKBy19blhruCtXxu0jDUqE6Xj6DTMN4SZmJS4I
         RqdnPCWY1sRxu7TUh6dzcFweXzYoAq5sgKkRXQl0SqRHT24PduNTNqixMLyq7fcUGrZv
         IJIkOG0++dmWMzqWxkryU/YoSrhZC/uwStC92dRS9FdfYH067umWbCgm7H2chWqA0YRO
         9ch0Hic/XJJIt6L5DKlTK7b2AQPTZ8km2PfVqUHTI63ag+inbf18+0uzn1Nxk969ulz5
         TUTw==
X-Gm-Message-State: AB4q+uHPjHfHfjl2eh+/eO9Br38nrkT4KnpbZGF0YRLBnMqtaJuHkN3i
	txCe5WuuQPleRflKa32FgeLpYYuotMUfSNAvz3+IvJw50MPR9ilft5nDwol7rQ==
X-Gm-Gg: AZFdTZeMof05Vm4SGU0bN/QUTt99kKr6XMAC5x+4/nmqeBT0lU9+6Wb2aY3vcrcar8c
	0FVNpx8sfUn5a6XjLxhxb78aJXRHPOqhvicELTk5469Vb80LO86W5z4WZvk4TX1qjPenfd0Z2dQ
	qWk457n8MH8HGf5n0O7hF2MOfClIyg2kyZHp4kW1pAowqwqgtlZJcr35MfSwuPnR/Fgf7Kl8kDs
	2gi1J/CIi/CLyHiu0/ltmFaqFm1peH0U81UzXGd5oWUKCH/ZTVHdIBbliJHCN8DqPUUhStPqW0h
	QTlVNkDx82azximHc0FpuugvPIGeRyb8kfW4KAWMbwT3fP0hbMUNBhAuOqk6mpwM4f154k0I4gX
	zkz0ka3/uMDfYwdFagQD+hOLsM//g6HXMmvob+78uu47MKUD2QD8LrI7rUPps539bNQU0p8q8nU
	GD9Ycv+8SHiWYPj7q0VoXon5C8kBz2bjUEFo+hD2NC0Cs3UyOim4xxcwjVFtcdPJppShOghgX1E
	rYTZZXfkhDIxCcTEnKIOymVV4ROWjZfhZVbaps/W5EMPWeBbetO825jBgftwA1apK2bdOM1ZWzs
	rMGdtML9LD3nW82noQWRe+Iowbrl5wek0IXK6/uBnFrn2Vj6maDQVWyIRzpY1Pj3Yg+8RLadtFt
	LX0TByy/9BzOejHF11gjc5PcoYpUOR1BaT0SUuGOTg7EAEw==
X-Received: by 2002:a17:902:cf09:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f77228e31dmr37055565ad.19.1797998885642;
        Tue, 22 Dec 2026 20:08:05 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:04 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 9/39] krb5: Upgrade 1.22.4 -> 1.22.5
Date: Wed, 23 Dec 2026 17:07:03 +1300
Message-ID: <20261223040733.814184-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134902
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release following 1.22.4 because of a kadmind regression:
- Fix an invalid free in the kpasswd server triggered by a password
  change request (CVE-2026-155441).
- ksu follows the normal principal-to-account authorization rules
  (krb5_kuserok()) when there is no .k5login or .k5users file.
- Build fix for OpenSSL without MD4, keytab short-read detection, KDC
  and n_key_data cleanup fixes.

Add UPSTREAM_CHECK_URI/REGEX pointing at the MIT dist page.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit dbd178324442e40017baccf392f9338d969f800e)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb}                   | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb} (97%)

diff --git a/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb b/meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
similarity index 97%
rename from meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
rename to meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
index f23a7a1194..8840b6b113 100644
--- a/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
+++ b/meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
@@ -31,7 +31,9 @@ SRC_URI = "https://web.mit.edu/kerberos/dist/${BPN}/${SHRT_VER}/${BP}.tar.gz \
            file://krb5-admin-server.service \
 "
 
-SRC_URI[sha256sum] = "f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d"
+SRC_URI[sha256sum] = "b46a99a5e56ea8f027e9315dd0a149f37b72257d56c61d415d6293d43674f43d"
+UPSTREAM_CHECK_URI = "https://web.mit.edu/kerberos/dist/"
+UPSTREAM_CHECK_REGEX = "krb5-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 CVE_PRODUCT = "kerberos"
 CVE_VERSION = "5-${PV}"
