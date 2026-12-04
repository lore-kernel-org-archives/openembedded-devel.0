Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3888.1796409166728365524
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oaTtE1zk;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f12565so1081355c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409166; x=1797013966; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOI5kLp/IE8q/9Ng6caj+CGVF2WqrpnpnuT5KPBnELY=;
        b=oaTtE1zkNoJh/PQivuFNuRVSZTZcL1fkybNJQvo7QI0QwcDf2UCEHGTjhcLmdr+Kdh
         X7x8sdNKVGMk5yclkNPs2ohPyqwYdYTlKNoXsj5RP28GKZmYJ0lttYqTbJ0l4i/AePq6
         9vIKTbC1/0cEer+PBUcF0wEi2ml4JrXps1e7ctfLo+yA2pLTLWhkgrdJhdtrfaKG/cNR
         Lw92TJ8pDhmqTFJfSlu5zcEVWc+8crAv9l/A1X9wTnow4Fa66xyoJ04W2QyCwdUaq8YP
         Vj4CTPegIfndmBA/+CXaHOWAm0IY/aODqXQ9fTHPkbQ74JqmrjRTf19JaJI3a/FiaSqf
         ouQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409166; x=1797013966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOI5kLp/IE8q/9Ng6caj+CGVF2WqrpnpnuT5KPBnELY=;
        b=Fv06UPV6Eyufrqw2/eNhwxpquIXEViHgjd4+oVsamxu86J4PX8uC0zO+XS/NaM1S3X
         aDy99YtRS1YgXufH621rTUWZU/+ck1aBkQc4Et5DEX3E05J6uhj1kcvVbnoMQIvNESk1
         vKqocQDs3SFJ3pFgRu/kZBoQpd46hqWRPotT0XlCeae77LZ0SZsyO2eas2r2kxLU3nqN
         SwrZPd8OU5mAh9FUic/M+ob+m9k18mGVaVHFQU2KjGtA9W8nK20JpehE4fdJalEbDktF
         N9mRfpi10NwCEROCet15At1TeRopNHC7zoEhqt2dnZ3PzrtkQWp71rDfrCJI+PJb7PHK
         qtxQ==
X-Gm-Message-State: AB4q+uGRg+R8QSp15x3pRoQMdPisCIaxhjGrjM2ID5pQBJTjy/7q76kQ
	DZh/ltt1sxXy3I1NnTNgFKfjFEFaY8Un9mrh7K0XBF1F3HGYpASIt4xvYiYmAN9f
X-Gm-Gg: AZFdTZfL7Sfz8SkEcIFxptAUS6UGTRk2P4TCt/xUlPIsXueo/b5ES36RF+Lyuqw6gS0
	QMdCNfztJwSiZ7DUpd5SgJBzMg+cDX9WTzTmHNI0VLmx94XXH9Av0/sIZcv0zQlTLrfTtEapDlr
	niyl5h4g7FvrK7aQ0Fc4ioqpRiKXYYsUcsXMVjUPUqiqYgeXFBk2NLlcPTEtN/nCAtIb5jJ2NRG
	PcJssU9u4M0ljyPs+M67mfx+g1975bm1wzdWr8V1GWex3VR/L4pLZW+h+RYfYdWh3/Xs+h04jep
	hffHKMk/SfAa64iOfBU5jqEY1BlzUv4u423WMoCoOkBDIGm+VhbxLYEoqcbxTirXnR5qjiJgqOT
	WriEjyyH/8T7vmVJUIOUmDvGVy5XZLzc3l6ywFzjnaNGKulU0ADuoHU7JHdJbClJ07dbhVWxB3G
	XDLQBQlwBnu+j0+lkLOh7H7D1/Nw9JghmFmIsa5gBwXY0AFrYOM39QylljT3BJjp+b3FtUGaHe9
	ahPXrTMedGQeXy0Po42OjCJGEm31HiAN1KyF/MeD5HMlljknk+hH3RtbgAVbeEuzMXnNx4wG3/9
	X76zgYcC7wFCRT5FLOvMI51IXM2FLsSRrM2V/pvCe2yUf+QZmAsr5uVpHvXBiXgu5evDF2W0BhB
	PqMnwUxL2LJfcKn6hLt3JznrsIEa9vdrpInJZkjh9lgR/KGJLIFf4eP1he91BJYQBS9gHs6IwkJ
	DeA48EUH+NLG02nD8RVslvhYVnVB4MUo/PqyKsUYohev46vt3kNzjkeOeNBYN+KA5xozcJvKX33
	qwXMnBoK4HSTDKTr+bh5qYBw70w4euzlFducfuN/XlGErottXHog24zXO06muiQLyWaPqNU3qNn
	fpw7
X-Received: by 2002:a05:693c:60c6:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-387521e2745mr2762602eec.31.1796409165787;
        Fri, 04 Dec 2026 10:32:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 5/5] openvpn: Upgrade 2.7.9 -> 2.7.10
Date: Fri,  4 Dec 2026 10:32:37 -0800
Message-ID: <20261204183238.546150-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
References: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134065
Content-Type: text/plain; charset="utf-8"

Security release:
- CVE-2026-142094: crash on malformed UDP packets
- CVE-2026-135412: CPU starvation in the mbedTLS handshake with
  oversized certificates; certificate serials over 40 bytes are now
  always rejected
- CVE-2026-142125: --dns-updown hardening on non-Windows platforms

Also fixes compression corrupting queued broadcast packets, DCO status
crashes and client-nat with IP options; --max-clients now raises the
open files limit.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../openvpn/{openvpn_2.7.9.bb => openvpn_2.7.10.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/openvpn/{openvpn_2.7.9.bb => openvpn_2.7.10.bb} (98%)

diff --git a/meta-networking/recipes-support/openvpn/openvpn_2.7.9.bb b/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
similarity index 98%
rename from meta-networking/recipes-support/openvpn/openvpn_2.7.9.bb
rename to meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
index 8b262f9acd..1045efce07 100644
--- a/meta-networking/recipes-support/openvpn/openvpn_2.7.9.bb
+++ b/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
@@ -15,7 +15,7 @@ SRC_URI = "https://github.com/OpenVPN/openvpn/releases/download/v${PV}/${BP}.tar
 
 UPSTREAM_CHECK_URI = "https://openvpn.net/community-downloads"
 
-SRC_URI[sha256sum] = "c42a6ed892ddfe2d6e3317a5040f19bec5827564affb2fe3f2b3904a94daacb1"
+SRC_URI[sha256sum] = "0584613ade97a5ab67bf3e7b99feaaf6a70d50f8a2600a66cc32ed2458d64d63"
 
 CVE_STATUS[CVE-2020-27569] = "not-applicable-config: Applies only Aviatrix OpenVPN client, not openvpn"
 
