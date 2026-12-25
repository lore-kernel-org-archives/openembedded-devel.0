Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33084.1798233558559487416
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UtQs/Ndk;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8563001eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233558; x=1798838358; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1CABBuL+8mrWsbKeFzp45AP+AA7Z/0G9sNJikFDsRuM=;
        b=UtQs/NdkoNxgRoBTDULeqtbgp7Jbj8Os5lE3XUyh9qJJahNtnCRmDLTAEshGq7+xA0
         lY2GIAWtLgyiAjEDr/+n222hcMD0E3hGwD8k7Ue7DEDOKwHwvUokxG4mTEt2wfwQYLYh
         JE9262orW71+bWmMpSX2gAckJ7KXvbQlu0BGO7ckzXniCGD2/UFWWOD+DnNMoR996aBS
         lVAft+ORsdzYTp3jtH6U6VNxFuJRv0JXZ7Uthbvqbld1fEGD42Np9X0ETzw84K7zq9g4
         P1FcttEa8o3nQJv+QaCW/+JnWy6niaZqjAuUgdyGJR+b25GpUBFA1x6RVk9oIthfj6X5
         k/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233558; x=1798838358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1CABBuL+8mrWsbKeFzp45AP+AA7Z/0G9sNJikFDsRuM=;
        b=VgO8Kx73NcGFUyKgAowlGAMn7chfDcsnRtBHLuxbbehL23i6cncA1JMOeWbAN4WtRa
         ygkMrtB4Tr6rz+fBxVq0WL5Qv9ff5yBPpPW//XDIjQJ4MtMgFT16tPuHYX8TmOLwwv3H
         IHLVB4jkOuTsS/o2ekwtwv7F6hIKSD6y7HpX1IZko6/drPB4b5u7bTf7tCMz1WJU93um
         XrCAdoDcVehGGr2Er1swk2YPHJ89dawEu/ICiMzhaYz0ubD5ari3RmkYncBMayzvfkdf
         ZYdiDi3OONNQxju8Rl9JXZwUtN0zedl65hm2yXTvl2Wcxt/i+ZqGRzanniCeELzS1IFw
         C74w==
X-Gm-Message-State: AB4q+uFMPNvwYe/7MisqnNlw1eCPL9strZrL8Aqdz1VqyyMGQGC3fiBi
	trCG6uKOzrytWWKB1oVB2i0kATvMA7KmjyipQLskhyNccKWShaBCaqpSoXYtDQes5bM=
X-Gm-Gg: AZFdTZeGOv7rqYQeyc2HQIqmPJLZ9mYN7ipPF8/Kuy9exof52fLNuS8iR19qahHROxO
	aqNdlMXzXwe05tSei3+z5HyLUgBSxWR0Sg03Atkk5oDtC6YP0gn1B2jq6wCMboFYZKvM8AcePl4
	6uOaB6/qs2dndFMCyrJh2m1QSHhr3hWrlNGV5DIJ6Ng1/iuCV1XYWrMXUZujVjhLufrF2/sIgWI
	ha9jPZY0OEOwjuHOmf4KKwUR0d9xrJN2BdAwkRDwGOlfYGGM3bizTdQ2E5mHas7x9hTMU69haya
	22+ctmMbaxFnBmNB/YErlGrSTBs0cNcU9MHT2WfzCH5tdHJdsuP95kBICoDShFkZI9akEyLYt0U
	OdtBopliDIQK247Ijmg+i2gTR1aQSbynNdDuTCtDHrVqHQf3/GRO6VSUatmNF8rT6/jH7Fc6znp
	K7t2CpBqzflK9gjRnSle/x3zFmT1LjOh3+QARfMO69g2mtPPmt8v3FeXMTuZkbRlbNLbYlKwNLK
	0VTOsjm5Y4qjpJTj/ZsrbWQyBrUBgfzmsUS7qLTKlytkx0/OmFjkkvPmLRBya9unDxz3JWS9cQO
	6Az1+mZk2iplMSyw6csExjak/ANNpT9r+45/upnR6t3Vo23+1tBnFWAK/48zZnW+I6l5kGc6QRj
	5b8C/W+QsxG8mJMxtxSvCas8El0prk3+LY66Bm7AD5dEpqgy21l5tSnik8ITMMWRQVhiugtCgNZ
	agyFp5vcpk3BRvAoEesHlswhoAwCVRSjddUzws7Oetjtqi3YCLWj788jVPiIvSMt6E9yNxx/v7d
	7Tv4pXIEq814mRE8Zmp7twFdtemJr2QtTlOvbLYkbZy51wFybEEfS0PPFZ4rHFuDAHgJUGK4xYE
	mbQcmp6SZbzyabrQzTy173o+60IxJmCoqoHWQUNKQ9rovbs=
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr15782772eec.19.1798233557889;
        Fri, 25 Dec 2026 13:19:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/7] python3-aiohue: Upgrade 4.9.3 -> 4.9.5
Date: Fri, 25 Dec 2026 13:19:08 -0800
Message-ID: <20261225211914.3868265-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135047
Content-Type: text/plain; charset="utf-8"

- do not report the event stream as connected when the bridge answers with
  an error status, and do not emit repeated disconnect events
- fix the handling of resources deleted while disconnected
- do not emit false state events for bell buttons after a reconnect

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-aiohue_4.9.3.bb => python3-aiohue_4.9.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.3.bb => python3-aiohue_4.9.5.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb b/meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb
rename to meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb
index edaea9b3e3..b2973f4d3e 100644
--- a/meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=dab31a1d28183826937f4b152143a33f"
 
-SRC_URI[sha256sum] = "f85f136702321e24c8f467c2d5623b82b22cc422a59ba15dfe45fe9d44830efa"
+SRC_URI[sha256sum] = "0a59883182653d37fda1eccea7dda9bc6e582cfdcad2cad809cc2d058be39e41"
 
 inherit pypi python_setuptools_build_meta
 
