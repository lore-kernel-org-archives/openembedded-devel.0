Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7028.1796974405749410136
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ml4hM05k;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so518975c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974405; x=1797579205; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBjEcZiLpmNcfkI3dEoF5kF9tuN26UU+7ySgEHLtjM0=;
        b=ml4hM05kjGhBc2m4ZiuOeq9U+GJUmxwIWzfNRZZf0ZS0B1+fmug26yRormOtcK3frP
         ks05WkHPkWFDaj1m5xq8Znc7R0+NPUo0vVY5B5Scp6ewy+IBipKpvxq4CS0lJThZYg5m
         pqejTfZcxekaY5QMBxtRi2KifXrauj/tgwz/ejEOSVNKSEq5t4xHWtbOT9TpkfibifuC
         Q/3pUzoE4a8VAh+J3WqtXwMHD2cDxEZoywwOBatnpiLWFQpCEPOOwxwHmyIaspYSrlf5
         254pxx+bHGBjngQksdeqNNDwS0FTyCj+lw/USieHt8SqAujo+3TnY7H6EVm0eJvltFuB
         W5cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974405; x=1797579205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBjEcZiLpmNcfkI3dEoF5kF9tuN26UU+7ySgEHLtjM0=;
        b=FqJMSLdvsFErk0fenRSWFa2OBvqEZnaWlGNJxqhiV+LswhG0jN9EPf3eeZas0DXFyh
         ZFHvIPZOYapk2BLlGKR9oTsoc3CLyvC0JZ9jUIhO4eN82edfylVBl/1+9FC91Uk40gnf
         /Y3KZ37VaWGkleNuD0J9R1mSKSjBdgWrbhJlunbjj2g/zkdK+aIZpubuzvVqkuZvf6J2
         6a8AtiQ2Df3aUlQLNA9nShDA3OFlLRYrFojy7X3JXhztgRLJRAS+ZOemX1El+bjti/kX
         eynAivXJgecogHiaUi1UNdLWiNm6/0ZGSJdyZRsLCvfVTNPEXNPsa1L0ZeD/2c2pYQqs
         PMDg==
X-Gm-Message-State: AB4q+uEYGaTLmsNyyrxmaRtUM5ig3JmZFCIY2C2wp0LkpYYEa2SiOJJU
	6uwr2Bi6NOOY0xMAjI7mQm2gANfH9YQ7a4xKeS72yXSL5XqvoKK9RNJYOvUohdsaX+wyag==
X-Gm-Gg: AZFdTZcCe2/OhFyG8SlluxWuJOjprGeiEZPjXQpQdpIawjXQVY89rh3E/LDBWOAhact
	SwgCLhgrbSCtHQ1HeJXqIBZ+INd51b6W1XaaPkUivtsl/qM4bPiwgkvYVinmlXmgux8KkUqLvll
	Ut/gCwtT2b5FxOk/PB2rB+gfW9o6YnpazXDMYU+f28rCpsAXd7ZUYHrlQ/5Rv9SVglmk9IdudIs
	cMqO4NSjpbAOLmVskIEyOowlJN+oNR6Ol7m+NG7pvF/QiFS8C+RldS90eM3v292Ud5T5HSfHzSX
	XfHhfUd3c9gBxPJexxwp2Pd8rNhLRRPoWMwe8N3GDYersHUYPoPaMTBDVy0fC9FoPKYIHOP04CQ
	US8l+NJ0TkxulM5pnKPOiNkQ/CGZHJ+kiAUa9S0V1gXnbVlWvSFoff6W0ZQ7wiPrBxg2/VdcD6s
	euGdbit24m5Ur3OzafGeAxt6a1BfhQbifMSgUX1eSNO9SP2Z67cU2acybJPljUyQH9RTt1GuabY
	3GNCZcyPxsqbET5DEJg/byK2gyn+D6i0Y02gMa93engXwYeHCIpfXHZwo49LG+4ECoDi3BamNld
	Yy/5vDcfxMq3uZeOaD0h2mkgarzfYrCoTBp9NRwSfvP/3Ic+HyY88QZ+uSZ5/vgvjnxi1LO8emx
	zthkbRFrj1sUHqObEeZvlRCynq5n8ZhBfVf/aJ1/3pkdBWu6yY9Ab2Bl006+l5HWsMcibG2kEkh
	7SEIR2GLgOJ4hlUX05R6qyh8K0wTuZisXVqcVfm7zhgLot/Xbl4ryp5BwClll9UfLyJsos8CU1W
	+rP5ovNwfSi8xr+gVL8hj6xDjPG7IDAoNXWMbY3BZq5lYMuiznWHy8m3h3lCKggNdq2N7BXlIFA
	hAhOvfTeh3nI7sGnvW+85+ERHA==
X-Received: by 2002:a05:7300:7fa3:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-389e36b27afmr1920736eec.41.1796974404878;
        Thu, 10 Dec 2026 23:33:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm2933267eec.27.2026.12.10.23.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/3] miniupnpd: Upgrade 2.3.11 -> 2.3.12
Date: Thu, 10 Dec 2026 23:33:19 -0800
Message-ID: <20261211073321.2955987-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
References: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134319
Content-Type: text/plain; charset="utf-8"

- NAT-PMP: use a high-numbered external port if the suggested one is zero,
  improve RFC compliance when responding to unsupported opcodes
- support UDPLITE only if explicitly enabled with --enable-udplite
- add internal address filtering to upnp_get_portmappings_in_range() and fix
  DeletePortMappingRange in secure mode
- check that socket file descriptors are < FD_SETSIZE
- open the IPv6 PCP socket only when NAT-PMP/PCP is enabled

Fetch over https.

Drop CVE-2026-107159.patch, the fix is part of this release.

Add a patch to fall back to random() on non-glibc Linux: the new NAT-PMP
port allocation calls arc4random_uniform(), which musl lacks.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-to-random-where-arc4random_uniform-.patch | 40 ++++++++++
 .../miniupnpd/files/CVE-2026-107159.patch     | 78 -------------------
 ...iniupnpd_2.3.11.bb => miniupnpd_2.3.12.bb} |  6 +-
 3 files changed, 43 insertions(+), 81 deletions(-)
 create mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
 delete mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/CVE-2026-107159.patch
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.11.bb => miniupnpd_2.3.12.bb} (86%)

diff --git a/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch b/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
new file mode 100644
index 0000000000..d2407743d7
--- /dev/null
+++ b/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
@@ -0,0 +1,40 @@
+From d1686fcd3c5181ecfe38290311075ad719d3b5fa Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Thu, 10 Dec 2026 12:18:13 -0800
+Subject: [PATCH] natpmp: Fall back to random() where arc4random_uniform() is
+ missing
+
+Commit 349e0953 ("natpmp: use a high-numbered external port if the
+suggested one is zero") calls arc4random_uniform(), which musl does
+not provide, so miniupnpd 2.3.12 fails to build there:
+
+  natpmp.c:358:22: error: call to undeclared function 'arc4random_uniform'
+
+Use random(), which miniupnpd already seeds with srandom() at startup,
+on Linux C libraries other than glibc.
+
+Fixes #999
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ natpmp.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/natpmp.c b/natpmp.c
+index 358296b..1cc2ab6 100644
+--- a/natpmp.c
++++ b/natpmp.c
+@@ -355,7 +355,12 @@ void ProcessIncomingNATPMPPacket(int s, unsigned char *msg_buff, int len,
+ 					 * then it should set the Suggested External Port to zero,
+ 					 * which indicates to the gateway that it should allocate
+ 					 * a high-numbered port of its choosing. */
++#if defined(__linux__) && !defined(__GLIBC__)
++					/* musl and other non-glibc Linux libcs lack arc4random_uniform() */
++					eport = 49152 + (unsigned short)(random() % 16384);
++#else
+ 					eport = 49152 + arc4random_uniform(16384);
++#endif
+ 				}
+ 				while(resp[3] == 0) {
+ 					if(eport_first == 0) { /* first time in loop */
diff --git a/meta-networking/recipes-connectivity/miniupnpd/files/CVE-2026-107159.patch b/meta-networking/recipes-connectivity/miniupnpd/files/CVE-2026-107159.patch
deleted file mode 100644
index fa2401e039..0000000000
--- a/meta-networking/recipes-connectivity/miniupnpd/files/CVE-2026-107159.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-From 8a3e282b22b16fc90740d62fe213c51696e8dc01 Mon Sep 17 00:00:00 2001
-From: Thomas Bernard <miniupnp@free.fr>
-Date: Sat, 3 Oct 2026 23:42:55 +0200
-Subject: [PATCH] minissdp.c: MX: 0 is invalid as well. 1 is the minimum
- accepted
-
-(cherry picked from commit 8f13b7a5843f5270db684099c0a083f98869636a)
-
-CVE: CVE-2026-107159
-Upstream-Status: Backport [https://github.com/miniupnp/miniupnp/commit/8f13b7a5843f5270db684099c0a083f98869636a]
-Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
----
- minissdp.c | 22 +++++++++++++++++-----
- 1 file changed, 17 insertions(+), 5 deletions(-)
-
-diff --git a/minissdp.c b/minissdp.c
-index afb11ec..d825bf6 100644
---- a/minissdp.c
-+++ b/minissdp.c
-@@ -2,7 +2,7 @@
- /* vim: tabstop=4 shiftwidth=4 noexpandtab
-  * MiniUPnP project
-  * http://miniupnp.free.fr/ or https://miniupnp.tuxfamily.org/
-- * (c) 2006-2025 Thomas Bernard
-+ * (c) 2006-2026 Thomas Bernard
-  * This software is subject to the conditions detailed
-  * in the LICENCE file provided within the distribution */
- 
-@@ -1015,7 +1015,7 @@ ProcessSSDPData(int s, const char *bufr, int n,
- #endif
- #endif
- #if defined(UPNP_STRICT) || defined(DELAY_MSEARCH_RESPONSE)
--	int mx_value = -1;
-+	int mx_value = -1;	/* -1 => not set, -2 => invalid value (0 or negative) */
- #endif
- 	unsigned int delay = 50; /* Non-zero default delay to prevent flooding */
- 	/* UPnP Device Architecture v1.1.  1.3.3 Search response :
-@@ -1113,7 +1113,16 @@ ProcessSSDPData(int s, const char *bufr, int n,
- 				memset(atoi_buffer, 0, sizeof(atoi_buffer));
- 				memcpy(atoi_buffer, mx, MIN((int)(sizeof(atoi_buffer) - 1), mx_len));
- 				mx_value = atoi(atoi_buffer);
--				syslog(LOG_DEBUG, "MX: %.*s (value=%d)", mx_len, mx, mx_value);
-+				/* UPnP Device Architechture v2.0 :
-+				 * MX
-+				 * Required. Field value contains maximum wait time in seconds.
-+				 * shall be greater than or equal to 1 and should be less than
-+				 * 5 inclusive. */
-+				if (mx_value <= 0) {
-+					syslog(LOG_WARNING, "MX: %.*s (value=%d) INVALID (must be between 1 and 5 incl.)", mx_len, mx, mx_value);
-+				} else {
-+					syslog(LOG_DEBUG, "MX: %.*s (value=%d)", mx_len, mx, mx_value);
-+				}
- 			}
- #endif /* defined(UPNP_STRICT) || defined(DELAY_MSEARCH_RESPONSE) */
- #if defined(UPNP_STRICT)
-@@ -1140,9 +1149,12 @@ ProcessSSDPData(int s, const char *bufr, int n,
- 		/* For multicast M-SEARCH requests, if the search request does
- 		 * not contain an MX header field, the device MUST silently
- 		 * discard and ignore the search request. */
--		if(mx_value < 0) {
-+		if(mx_value == -1) {
- 			syslog(LOG_INFO, "ignoring SSDP packet missing MX: header");
- 			return;
-+		} else if(mx_value <= 0) {
-+			syslog(LOG_WARNING, "ignoring SSDP packet with invalid value for MX: header");
-+			return;
- 		} else if(mx_value > 5) {
- 			/* If the MX header field specifies a field value greater
- 			 * than 5, the device SHOULD assume that it contained the
-@@ -1150,7 +1162,7 @@ ProcessSSDPData(int s, const char *bufr, int n,
- 			mx_value = 5;
- 		}
- #elif defined(DELAY_MSEARCH_RESPONSE)
--		if(mx_value < 0) {
-+		if(mx_value <= 0) {
- 			mx_value = 1;
- 		} else if(mx_value > 5) {
- 			/* If the MX header field specifies a field value greater
diff --git a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.11.bb b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb
similarity index 86%
rename from meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.11.bb
rename to meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb
index 920d33da94..e923942b42 100644
--- a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.11.bb
+++ b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb
@@ -11,11 +11,11 @@ inherit gettext pkgconfig systemd
 
 DEPENDS += "iptables net-tools util-linux libmnl libnetfilter-conntrack openssl"
 
-SRC_URI = "http://miniupnp.tuxfamily.org/files/download.php?file=${BP}.tar.gz;downloadfilename=${BP}.tar.gz \
+SRC_URI = "https://miniupnp.tuxfamily.org/files/download.php?file=${BP}.tar.gz;downloadfilename=${BP}.tar.gz \
            file://miniupnpd.service \
-           file://CVE-2026-107159.patch \
+           file://0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch \
            "
-SRC_URI[sha256sum] = "91994b127da735b2c97f19992e34420648c0e8c4ace8a4bcb0596e7685c48678"
+SRC_URI[sha256sum] = "7fefe64e8a2135230b8ec85a6dae89852de9f97265014c284bb41edadab4d895"
 
 UPSTREAM_CHECK_URI = "https://miniupnp.tuxfamily.org/files/"
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
