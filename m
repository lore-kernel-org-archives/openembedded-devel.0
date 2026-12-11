Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7030.1796974407466482053
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DYD4Wy5D;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so1150158eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974407; x=1797579207; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANBZMEDMGGxQX5PM6E9UkoBn6JMk+bEK6GY8HDWos1U=;
        b=DYD4Wy5DMj3N6E7ehwJ2xZp2KsA2BmCFpdVtkEZtG+qNbKjWneV/56ytkMhIf/9Os6
         5HJoSuNd/fsUELy0CPQpy7mwJFtVFAf78OK4wPOaIIArwS8CT5dsHf2Q35dxXcatZFlu
         Kgz7w1TBj6OitGZmy+7DPPy0qbXK31U/K1sTEqBMQgzwqJB35FTaFDVZLVh+WeXoAfnc
         yhITB0iReybp1trV5Fet0DwgX0YxHI8p52Ev6Gw9H+TXfXJ3tf0cMNtN6pACOwscie7N
         qALYm3fRznQH9umKonMYWqwcJCRfcg9CEFywUFQGafZRCpzTXQH0uj/x8BO+VXbNkYfn
         QZ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974407; x=1797579207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANBZMEDMGGxQX5PM6E9UkoBn6JMk+bEK6GY8HDWos1U=;
        b=HBXCUSy1Tn1qqU1o4Le8pRj7vDgOQM2hGIWzdlt/PhVaKr5U5b6CHk940Axxo2IuzF
         8yKvmhaKpx1DhI8x0PsYfnt34I9o++mdHPUrsX8ukNLVjnZu3umjkrV4ZxgerATrprF4
         8PoIUuxV7VUb1dJJOHWr0LqyocO+NGwozIKYJtynoBw0etvj6ZWSVEs8MQc9LF9ZKy/n
         4LHUR2jcfdF+wqgmxUm2qoPdp1Joy20BYoZb9tHdCxhA4xCq+9NdE2GwU2l7ystKmot0
         +u/kFLV+Zpidf5zAvTWoUUzotR5eVLqB3LW09k8jjG1TvfiOOJ4JZWCMN6x3e0B1pNsf
         Rq2Q==
X-Gm-Message-State: AB4q+uG5N/nZNealVBztYO8i6MhMscOUkdstY4vMtQTwGgABZv+r4zPu
	6fi/yAEGC9szJmfY2U7CT06gpDU/zQq72vqm5cePVx85vSUYf79wX5F2+xiVvyrBPvX8ww==
X-Gm-Gg: AZFdTZfMQagDFhLRC9D4xBa4H/qP502+VL1IBwmQtetmQTuPto2yv5o7A1F5yyvxi4h
	PGhjTXKe97EJBQnicUoZDH1/tgtXZnlmg0XNNgGuKViQsw8zw+r8kgAmGCWomteqd/pPYNsibw9
	fHx6MuFO8Eu0uCieST6Kmldxq9BsUPQc/8nZtcR6BbDHoxX66x1YC1dgAJyg50/hJd11PSBmrNU
	5S1uPoyCmAP+qKV0iI0pndt2P9H5FE8wQTvZO+XbD84bA0SslmLlqITilO/zrutXklID6HJwZv8
	GSGj0XQPg6ecdfEsxdBWCQMHfz2vY4hPXaJXYn73qlxmkRB36wZILcpJA5NouI6yzzKcF6+LS2n
	vocCmhfInPJiZqqVoiYJCA+eBJ7AeeVpd0DUKkBW+9AviiLqMLOtXtavaiTSmu6yTHEvgz9EEKK
	002a3QbEJlKiTIA7g+bSdpYgeUsOBQi3meJ5VAQR2pxu6YoNzYx6GNHzFrdBcDatHSPa9PJobaf
	C+ruBZI/AKAiuTxXpALd6OarYP+PE5zcLjnKzYIvwMxSTpznB92EhVGBUyITt+msRf1IBA1V4FT
	8H8Arl7KjHltZ1w4jLbixJ75EiadaB39U0zPw198Co6mG3YP9Gc9uLamCXfnwmauy3jn5whsQdU
	rclopuPcadX7ZaCEdy3zy2fPxxHvZwIMvOeaMh2rI8kzOcn5/pvj4hwNtsVomD4wqB8/7kn9kQN
	Up2zyjDIlaLqHETwaffb+VrNgSGh3Dq1FDozzhTBK3e4XpCa/supJy8BFI8FL9VTnYnl2pjwk3t
	pkiwFq7+XBxeMJGxE7km/QHxpcEdrtMfKMtJSTidmzJsGOa0dC3o4YsWpYoZ8v0+zTFva0o6rFM
	KAD1hZM8vPeAHllRYRmsEK6DfA==
X-Received: by 2002:a05:7300:4353:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389e3664375mr2144767eec.38.1796974406720;
        Thu, 10 Dec 2026 23:33:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm2933267eec.27.2026.12.10.23.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 3/3] samba: Upgrade 4.25.2 -> 4.25.3
Date: Thu, 10 Dec 2026 23:33:21 -0800
Message-ID: <20261211073321.2955987-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
References: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134321
Content-Type: text/plain; charset="utf-8"

Security release, fixes:

- CVE-2026-110538: AD DC: low-privilege authenticated LDAP access can modify
  internal LDB special DNs, permitting a domain takeover
- CVE-2026-120972: SMB session reauthentication lets a client switch the
  session user while keeping the original signing and encryption keys
- CVE-2026-126983: AES-128-GMAC signing reuses nonces on SMB3 session binds
  (multichannel) and in signed SESSION_SETUP error responses
- CVE-2026-120378: a domain controller can crash winbindd with an invalid
  domain index in a name lookup
- CVE-2026-125627, CVE-2026-125628, CVE-2026-125635: AD DC LDAP server
  crashes and protected attribute disclosure

AES-128-GMAC SMB3 signing is removed from client and server; the default
"client/server smb3 signing algorithms" is now "AES-128-CMAC, HMAC-SHA256"
and a configured AES-128-GMAC is ignored with a warning.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../samba/{samba_4.25.2.bb => samba_4.25.3.bb}                  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.2.bb => samba_4.25.3.bb} (99%)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.2.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.3.bb
similarity index 99%
rename from meta-networking/recipes-connectivity/samba/samba_4.25.2.bb
rename to meta-networking/recipes-connectivity/samba/samba_4.25.3.bb
index 8a23eacfd5..9047aeaec3 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.2.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.3.bb
@@ -35,7 +35,7 @@ SRC_URI:append:libc-musl = " \
            file://samba-4.3.9-remove-getpwent_r.patch \
            "
 
-SRC_URI[sha256sum] = "d9b01dace5cadbc39f103eec4def471edce9af6c84f5ade95ecf47ddf0509f26"
+SRC_URI[sha256sum] = "c16093f019b82c36b18e261d7719e6ccb3a9cbe4c86da3c94f2474f7629f0f34"
 
 UPSTREAM_CHECK_URI = "https://download.samba.org/pub/samba/stable/"
 UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
