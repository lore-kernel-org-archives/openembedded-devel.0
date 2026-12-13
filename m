Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49600.1797142131473074013
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T1Op+Pig;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso2928089eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142131; x=1797746931; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2eFhSuknaPz4rarnoesfq76LeElIIlAM4iYaPq4CQQ=;
        b=T1Op+Pig94zLL3SZ0NFLrhZYw0IageA/rqEE4gJpjJ4jO9S4MK+qYVoT9j8WxBECZz
         aOR2kljZY5WDXZetQfqQjJ4eh4/iODLh0nayixNb+g0bhbkPZOsj/uC6EIby49nyBu8e
         pjkZu2BS03kw7O6IXmQOzH6ZgvpL5ewt2DAQ/f17IDt4EneFxA08yykRPCxewl7siBBQ
         /ZPuJs2llnwDc2aKmbSHVaqZKtCGsBRa/Y5UPVDRM+QB29XKkBXPl/WG+2rKcSVPLmm8
         K1Thu5F2nn8JL3jopDLpy6hN5C4Zw+xzLl4Q5ks5gj3feUKEKWHkaLaB2MXhNx/joAmL
         +Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142131; x=1797746931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2eFhSuknaPz4rarnoesfq76LeElIIlAM4iYaPq4CQQ=;
        b=AnFIQGGNIsyqVB4qUHJhpH/abkvcYRlP8zkrFGjs/gBGGpe+vkMWYsauRq7cwDkpTy
         AY/AFWJn/GXSZ9Ktw+C+J/gybHxSAWdRrfxCoS22OH6v07hEogSsYd+q4u5NbKxQ48by
         BQhWVeXFpm2u1zdAYuRR2H+cKkyTUFNZd7ijJ8n/aub1nMTMSJdTc/pcRANQXcYJfk6F
         6H6/vI6+0ag6F1cQFt0zc0DbHhLPi+sax/dXwXYZ/W0z++dXe92bht0XGO6SSMGDq6Kz
         qOtDqpfTMHBICl0XQR0NO3fT5GUGNHGEDnYwJIyQlfEtPwtuUynu9opkXkND1eRejO/A
         4mFQ==
X-Gm-Message-State: AB4q+uFFlCDahzhcKd4GNLR0dkR6Cr4cqurpNNuXWw4TAPD57tLDtByo
	Y0q0Yl0DxMCP4C6dxfnIgK2PG6cSiMYtsoXmi1rERE5d9nWBi3pWzRikzA1oenk2vmw=
X-Gm-Gg: AZFdTZcog46tuXIYKeU4s9JY5cUKR+IRtXMgXkc8VH+whqtFNRTsaoYTBz65WFMt2+D
	zRIPez4/GbD9e4MVMOzwyUBTJceT+8qIcq/AMF3rVFGYfdcaOAq42Cf/LCsk1mKhd/JuYQ9fHPX
	3qIg+HBiEyF12GiQLyOzF6ud0HXc/o1X391+bnbqCNBsEBf+uf6hGpZpEfq6d2Vxksv3sgJQ+Z1
	cyykxdBrRd47++weWs0Br+hJ8Qn+s6/MzUWUd7pR1+DbxvX2C427Sz46jDtfSjfYe6A+Df4ZB9W
	B72smrmGmxyIPrEXth+2cJTRIo90CDhftAl29sONuOS/wiRjs/C0E3dYJ/AfnriNGWW6BqcK1j+
	ZOtYXU6qR0kyj9/RKkFQHbT0Vs8DPkML4Buwu3Jy0Ux09Ph4o/hzOcI0ACxTKDnkZvboItOYZnk
	m7jmlrojdtufMf5NhV+47ADLnyi9WkL8kZKx3MIdXREuYkCE8av8fHKGQyuXIFzXfN684oyvVjr
	qNYMBjSHhrxsRRZaemX59Mo8Kym5if4UVqdi9bL2VrVYuGXdjHrAxi4uPgloYnIn8kNIBtAGU5X
	z2ugR8j0hchg/S/Uk+rXlhaXnKOWTo2g+eA2l14f+7z5J7R3DURrQ4MqIvvRXyN1yU2lUc4wY3Z
	CMW/+oOfzdOrYDgqPhi0P25azPekyjfCZ8AOwqPb7BRGKwRBFB3oTcqbSbMmkrDCqpcls7LwAQw
	Q1+wpel9yrvDDJBmLEg8nhXmKInpP4KeXF2NfFOCcryUbIw/yWj9PEYCJ6dOy/wcReVTH8OHhbJ
	LrrwPGB/7ve8/S4cwmdNRKIZNIH6tEc0ftlL8nRWnarDnmMXWCooLkU4a7zh+YC41LC8g+dQcLg
	LKdqOgl4jofutgH1ELxjn60YIA==
X-Received: by 2002:a05:7301:9c95:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389f63d0b0dmr4460376eec.20.1797142130685;
        Sat, 12 Dec 2026 22:08:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm15510674eec.1.2026.12.12.22.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 1/3] libupnp: Upgrade 22.4.0 -> 22.4.1
Date: Sat, 12 Dec 2026 22:08:45 -0800
Message-ID: <20261213060847.1402888-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
References: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134392
Content-Type: text/plain; charset="utf-8"

SSDP fixes: keep the socket open on EAGAIN/EINTR, compare the whole type
name and version in search replies, check allocations and expiry of
searches, give every device the same reply window and send nothing to
IPv4 without an IPv4 address; zero peer addresses before accept() and
recvfrom(), keep socket timeouts in range across EINTR, require an
available socket before starting HTTP listeners, report the payload size
of chunked HTTP writes, and carry the client generation through the GENA
client paths.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libupnp/{libupnp_22.4.0.bb => libupnp_22.4.1.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.4.0.bb => libupnp_22.4.1.bb} (98%)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
similarity index 98%
rename from meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb
rename to meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
index c8fbae1a82..f8f3d4b3bf 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "http://pupnp.sourceforge.net/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=394a0f17b97f33426275571e15920434"
 
-SRCREV = "732b1b9a6887313ab9d0971fb28312e2ab9ac4c1"
+SRCREV = "31e62dc880c77ee0aa481e124d436a28419d9ba7"
 SRC_URI = "git://github.com/pupnp/pupnp.git;protocol=https;branch=main;tag=release-${PV} \
            file://run-ptest \
           "
