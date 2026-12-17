Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.930.1797526181597231648
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:49:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=bkBq2Wnk;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 47CB1143D
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:49:38 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 94D4E3F628
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797526180; bh=kvl7SIPnsAvw/YmMpMWjkPjc5qtacMQvh9pFqaJlue8=;
	h=From:To:Subject:Date:From;
	b=bkBq2WnkTUORxXrzBYejX6mGhbD2K8Svr2JYYxrfXajAhu54Ai/XZ+NbMEJ7uMb0p
	 fJvaJ445Gv1nNHlV3O3AETgM18UxcZXgfEUyEm0ICCdcchaI/s+Vwh80ZRPtFnZmbz
	 zxCmfCwlbel0L08ZifZGnFGdD5Zyik6S6FM90BfY=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH] audit: add linux_audit_project to CPE
Date: Thu, 17 Dec 2026 16:49:39 +0000
Message-ID: <20261217164939.1846946-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:49:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134622
Content-Type: text/plain; charset="utf-8"

There are historical CVEs (e.g [1]) which use linux_audit as the CPE,
so add that too.

[1] https://nvd.nist.gov/vuln/detail/CVE-2015-5186

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-oe/recipes-security/audit/audit_4.2.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-security/audit/audit_4.2.2.bb b/meta-oe/reci=
pes-security/audit/audit_4.2.2.bb
index c7bf65ddd5..d31fe45d17 100644
--- a/meta-oe/recipes-security/audit/audit_4.2.2.bb
+++ b/meta-oe/recipes-security/audit/audit_4.2.2.bb
@@ -104,4 +104,4 @@ do_install:append() {
     install -d -m 0700 ${D}${localstatedir}/spool/audit
 }
=20
-CVE_PRODUCT =3D "linux:audit"
+CVE_PRODUCT =3D "linux:audit linux_audit_project:linux_audit"
--=20
2.43.0

