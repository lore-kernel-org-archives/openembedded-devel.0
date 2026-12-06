Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9254.1796571780869453986
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 07:43:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zR9EwEhp;
 spf=pass (domain: gmail.com, ip: 209.85.221.53, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2063312f8f.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 07:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571779; x=1797176579; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQLL6luXB5O8rlRltoCVxI8QNtmbZFqj9ZdhGPiHYHQ=;
        b=zR9EwEhpYk5EC/qWqhCxV25LonQYjdZvahE4Sy3aWjlLyW8kXgKYJTfo1U+EK+IZZX
         b07fNX0vrqwrg3aifJH+Ak/U2r0bn4jGAkyAl5M4Gj7nLy3FErOPkmFXB85RgF30wIum
         BkOZmeUNOSPq7CU8SSezKdmwTzleLcvN0B15QhnPpcfviiqNzT8NaG0rYZFApLqLZ/Sk
         mjND5OY2w6/MWiix8gQx2rWqYz00KVQtWdi/ouFJ4K0LONByfAdKj6Qxh0WfAEi8ch8U
         n9jtxDfyGSpCtL0lJSSgvMc1bblWEtWntC2AOb25Rf1A96pGu1VA81QnY3qHZelbUMJD
         jIhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571779; x=1797176579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQLL6luXB5O8rlRltoCVxI8QNtmbZFqj9ZdhGPiHYHQ=;
        b=e2AvqzC8CLd6y3Ah+dvG9za48wEnYB4eEJYUPTZDPXXUoRVbkN6DXiZD9Vz4tFOIqn
         uq2BEhMXd0EvooLPixaG5J+5PJBFlLgB4pRTMoEyARWLX/EMf6+IcnI7ISBH4Fd4dPVq
         K+mKD1aP7i2NifaEXW5nUtTw4FztdAy+KVsIbqOt4wFSdNm3bvQgrB64T+6CRXLPBkEY
         axt42+WgYe944E1ZCJRFJ0fdHqckFE4sPs1C95cOBhaGW7kM64s+OCaqcCgbMHCA+cyz
         mGsdV8v7OHIoxmCWhp3VimHvoO2u5I8f62M/sSdsIga629S4uALoRWdyLLz3If5dKOnk
         CSWg==
X-Gm-Message-State: AB4q+uGVLgtKYaYk+vNeo1ey4QFzf8G/PmDSufcKuadRg+CTlKS2b8pq
	yFs3aLOcfvZBuM2is8K0m+rMavD4DMioUsxh9kKGE58q4NI2suw/WESg/k8h2Q==
X-Gm-Gg: AZFdTZetq0bAS4vc2YNrIYNacNXQ5Fo3yc5Qv/GX4+SzNOZ9WeaXgcfLmpVsqEGlK4D
	5aqdjdQ9U2c91fuJ8QDqC9a/bAhyOb6I83Bm28pUTKrv1bwwBL+qmmihcXLzvAHB2H1j4T9A5z7
	xrSxEdm6awzC9Zwd2CkmRdsaE/V2NP5FnueOd+Y0gBaZfaVxIfYPxdq5eLfr7M3i2mQL+9apGc+
	hEtpbsYGKy7WvEBkfm/kndRDlY0SeNoBsp8RF/VAqr+zMuzUOBZMyyOUFvvrWJLbG/YGU9c5DeF
	SjwajSdfe+pvT6KxIR6q9pvqSqXncAvbCZ6FXA2snxMcRbDhEBRGXYdd1X89u8NRbsPeQIY5ObS
	lTujHme6MgUqvlDCIXPe/wtxx5ewApfzIKjS8guQ0d6JBkzOhAUczijFXZeO5xvoG34sw7cRzFh
	UxTS1jDBF+5+bfyRZ7+8MdKudqEuKMAyX8wu3aYH7kwGKmk0AL1qOO/Fnn/s6y/SZYCBAd35JBk
	WvsGKfsOibFcASF2pLLu9w/7TJlNSs9fBBXlKadsNJvBXctScjZguO5njcwNAt2vJNLwTjITsxK
	LNchjkMSl6OXCVWe097Z7VNIsU30fcW/VHOovYcBz+yPtI0C1Q==
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr16738426f8f.19.1796571779231;
        Sun, 06 Dec 2026 07:42:59 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from alexk.lan ([2a02:390:9c57:0:a025:4545:9506:e12d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c00sm14202582f8f.5.2026.12.06.07.42.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 07:42:58 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-multimedia][PATCH 2/3] libre: add recipe
Date: Sun,  6 Dec 2026 15:42:48 +0000
Message-ID: <20261206154249.65083-2-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206154249.65083-1-alex.kiernan@gmail.com>
References: <20261206154249.65083-1-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 15:43:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134149
Content-Type: text/plain; charset="utf-8"

libre is the real-time communications library baresip is built on: SIP,
SDP, RTP/RTCP, STUN/TURN/ICE and TLS with async I/O.

zlib and OpenSSL are found automatically upstream, so their options
disable the lookup when off rather than leaving it to the sysroot. The
mbedtls option needs meta-networking.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../recipes-support/libre/libre_4.13.0.bb     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 meta-multimedia/recipes-support/libre/libre_4.13.0.bb

diff --git a/meta-multimedia/recipes-support/libre/libre_4.13.0.bb b/meta-multimedia/recipes-support/libre/libre_4.13.0.bb
new file mode 100644
index 000000000000..45d234126395
--- /dev/null
+++ b/meta-multimedia/recipes-support/libre/libre_4.13.0.bb
@@ -0,0 +1,31 @@
+SUMMARY = "Generic library for real-time communications with async I/O"
+DESCRIPTION = "libre is a portable, generic library for real-time \
+communications with async I/O support: SIP, SDP, RTP/RTCP, STUN/TURN/ICE, \
+BFCP, HTTP and websockets, DNS and TLS. It is the base of baresip."
+HOMEPAGE = "https://github.com/baresip/re"
+BUGTRACKER = "https://github.com/baresip/re/issues"
+SECTION = "libs/network"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=577f3759f01bb22ff222a93e90a20c6d"
+
+SRC_URI = "git://github.com/baresip/re.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "b827bcaf55a18be141ca7bcee1e22872a3a29656"
+
+inherit cmake pkgconfig
+
+EXTRA_OECMAKE = "-DLIBRE_BUILD_STATIC=${@ 'ON' if d.getVar('DISABLE_STATIC') == '' else 'OFF' }"
+
+PACKAGECONFIG ??= "openssl zlib bfcp pcp rem rtmp sip unixsock"
+PACKAGECONFIG[bfcp] = "-DUSE_BFCP=ON,-DUSE_BFCP=OFF"
+# mbedtls is in meta-networking.
+PACKAGECONFIG[mbedtls] = "-DUSE_MBEDTLS=ON,-DUSE_MBEDTLS=OFF,mbedtls"
+PACKAGECONFIG[openssl] = "-DUSE_OPENSSL=ON,-DUSE_OPENSSL=OFF -DCMAKE_DISABLE_FIND_PACKAGE_OpenSSL=ON,openssl"
+PACKAGECONFIG[pcp] = "-DUSE_PCP=ON,-DUSE_PCP=OFF"
+PACKAGECONFIG[rem] = "-DUSE_REM=ON,-DUSE_REM=OFF"
+PACKAGECONFIG[rtmp] = "-DUSE_RTMP=ON,-DUSE_RTMP=OFF"
+PACKAGECONFIG[sip] = "-DUSE_SIP=ON,-DUSE_SIP=OFF"
+PACKAGECONFIG[trace] = "-DUSE_TRACE=ON,-DUSE_TRACE=OFF"
+PACKAGECONFIG[unixsock] = "-DUSE_UNIXSOCK=ON,-DUSE_UNIXSOCK=OFF"
+PACKAGECONFIG[zlib] = ",-DCMAKE_DISABLE_FIND_PACKAGE_ZLIB=ON,zlib"
+
+PACKAGECONFIG_CONFLICTS[mbedtls] = "openssl"
