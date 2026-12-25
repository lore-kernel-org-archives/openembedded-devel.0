Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33401.1798233549429377856
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uVnRlXcY;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b961so2481356c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233549; x=1798838349; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7MMTpxqagISvkG85prjHlp/XUdeQN0fx8sv431aYXrU=;
        b=uVnRlXcY+02MzVbWXZMyDKItDQQ8fqKKARDf4aT7lbySYVgoWZxCc+BTehqm6yaR5N
         vp2Xdt01Skfkeb6UpzxbjwCnwhddOv/SNYovvjHwIG9hgFCkPDMOhClnhizVkrLTk+7R
         HLJFKkK6GwkmB/EVisQ0n5T2J2XVic2isgvUqAbUvR21eePDJjmFIRxjAMYwyCW5eZho
         ox/Fw/CrdO+y1RcoMkX+bTRRxjJawzOrDsHKArhqzRr4c8e02YIgD9BU54HGL6aJfqQ3
         VjHMq10l2vwqZYU6X9wgfAYTxX0ypY5gYGpAH8a0Z8pw+REuGReMJwHW7O+6Z8pL/lBs
         2WNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233549; x=1798838349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7MMTpxqagISvkG85prjHlp/XUdeQN0fx8sv431aYXrU=;
        b=apEv4iQoUN4KvwYelp2/0Khzj4hXpYZnl6JWWY0MH9i4Zh3836AcgJNYp/bEskkAV0
         p0zcz7ZVYJAxvOS62Fc4EWr5NBgaz1xRACRKnlYBpcLZwc7fPPbiu32SW5bkAqdZmigH
         fcEXW2+YY+QC+mL81T3uVAqukGhLDCxHsxBrZvdbx4mWvYiS5vqBsIEk0xbGXlYR8cJS
         FCyofLROBS1VT9Q1PXtTXJ/iC0xEYZoWfzhntziTnMnH0S7wdBskxou0cMxa4q+f0aMw
         SDRYU/hA3jzUDjg4BNKIkV6NFa0+S50z49X4faFnGqW0nlBREBSanZx4pjxdv8z1aNec
         3+jw==
X-Gm-Message-State: AB4q+uFziWjFEVzReVIaiyi4b67qLfs9qHVSw9ki1LDfa5kHbHuEOs/Q
	U/Wj8m/SxAMHmEFwn+lGoq7cAFQZfrS5bwfptTGvfKBH40eFxvRsSQo1T2nllsj6NlM=
X-Gm-Gg: AZFdTZf/VBEeLBW/dhnPG2Vgn9I8uKoe83GlDLKyneHXPmdElDpuIMix8Bvqx3D1/bm
	ZSLUWK+sR5q86LeqYdV6TdRlQwugPrZMGYL59mi+AwOxLaNf2UeRoUUgIEsuYdQNuQ6A1U/Ls5N
	6E9fZp+y7tx4+vTcd2pvKzzoaYp1DetzWIXJseDbm4A5hr0tmwSY5rKk0o6eRtbJvf8baEeX4M3
	5U9Z+/hmFfd/TtyLqn+5FEf4HGrhjkjdf3BWtjT8GguUZd/y0MRaQqh3PXgzrB5iCw6bev7ranq
	eiL+OnEg9ZTQB6nd9+sJXXzaUFus0LUV8URdnbcWrrKZ+lZOHoAl1mMcJcVgUCdCLMIQ7Jel9N8
	a/5mibiRV6fl8/5kvSpLJHibyKPiyaF9DaixeXCXRV/+9nd/kgCo7z/bLOPIttGowHO6s9Tgx19
	gG2OHYW6twU/5x68AtvzHTsc007ZFSPiFi52B09moG2SMUeuc9bbhi7uUOttAF4U8RcGK8VK6Ko
	WOLKAKR4dgZawiLUPfs1l3jtWGbcCSMojgb/00VcM0SgUDX7SBD2WdMYY4UDNC4RuMmsq/JC0tJ
	lGD3GjCuedZ3sdPiAx6kgAIHCHyeuyZ9cnEjGefy+SnAuSAu4KRb910gVXz7go2M16sDuqNj+zY
	yRW+IPYUl96ac6VIbRXOhlQf5V8Y7SrhEJDaMa+Zjr4A4WVqKNfB9LsjJZXUybFefLeRMHd0i0X
	aYp738j/ee2IR/Rzfw1tAF5AbuBBE8lui4k5dC8SNgDltK10LC9jiIDzM5bbg+6Hgew/rQP6kTr
	bqeB2g1VpoccGf1RW56A7/LZAZcIwmPnDg0mCRJez24XK2RXlCNGesEMLiM0RcVz1FDYCfyldG/
	Py4/Wy9WcVSJWTn6FaLtEUctOQxKwotSgiZnIW6LoUzO99U=
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr20098458eec.11.1798233548751;
        Fri, 25 Dec 2026 13:19:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/9] hdf5: Upgrade 2.3.0 -> 2.3.1
Date: Fri, 25 Dec 2026 13:18:57 -0800
Message-ID: <20261225211904.3868210-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135039
Content-Type: text/plain; charset="utf-8"

Security and bug-fix release:
- fixes CVE-2026-120759, CVE-2026-120760, CVE-2026-159030,
  CVE-2026-159040, CVE-2026-159041, CVE-2026-159042, CVE-2026-159043,
  CVE-2026-159044, CVE-2026-159045 and CVE-2026-159087
- in-memory buffers are now read through a bounds-checked cursor, and
  version 2 B-trees and virtual dataset mappings are validated
- virtual dataset reads and writes now fail when a mapping selects
  elements outside its source dataset; for printf-style mappings such
  reads used to succeed with undefined values
- small negative floating-point values convert to 0 instead of the
  minimum value of a signed integer type

The library soname does not change.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/hdf5/{hdf5_2.3.0.bb => hdf5_2.3.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/hdf5/{hdf5_2.3.0.bb => hdf5_2.3.1.bb} (96%)

diff --git a/meta-oe/recipes-support/hdf5/hdf5_2.3.0.bb b/meta-oe/recipes-support/hdf5/hdf5_2.3.1.bb
similarity index 96%
rename from meta-oe/recipes-support/hdf5/hdf5_2.3.0.bb
rename to meta-oe/recipes-support/hdf5/hdf5_2.3.1.bb
index 6ed91d2c06..ba9437c487 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_2.3.0.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_2.3.1.bb
@@ -15,7 +15,7 @@ SRC_URI = "https://github.com/HDFGroup/hdf5/releases/download/${PV}/${BPN}-${PV}
            file://0002-Remove-suffix-shared-from-shared-library-name.patch \
            file://0001-cmake-remove-build-flags.patch \
            "
-SRC_URI[sha256sum] = "cd462ef0578927ae75f9e010a806b0dd28f19152db2abf6919cb94f9d5b9b8b0"
+SRC_URI[sha256sum] = "83775fe2e37f50d49ad4b18a60a86158fe2641b2473cb209206f8da042aa86bc"
 
 UPSTREAM_CHECK_URI = "https://github.com/HDFGroup/hdf5/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
