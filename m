Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3013.1796092577250819849
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Jr7ohrl/;
 spf=pass (domain: konsulko.com, ip: 209.85.210.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5174971b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092577; x=1796697377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/QWZbJn5eqkjUe6VHTX+Z7ReX3nkRI1+KYU3wq+mTI=;
        b=Jr7ohrl/jVECiVysELiQL5Pue4mtfOQuvyTDKjNf2QjrMPNfn0rT/n5aM5cTwIWC1c
         Uvfk6HY0/yS8vJpNMEYKMGxVs7yiaevAJ3O/UzuRiWzPwtrL8ENaUckDDq1P5st/aH3T
         Z1yGANOUVdr/+vbcqbHmnRoivAMxy7Bk+xl5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092577; x=1796697377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/QWZbJn5eqkjUe6VHTX+Z7ReX3nkRI1+KYU3wq+mTI=;
        b=gkibOifRqlAvibIKrUrnI4H4ea0t8UOLxiwi3zTfyNer+9jHI0iC7aF6buhZrUlIvw
         9gvDGMMIBWrnuNou8QIoS8g/MKKySam6hIT9jDEQHFQ7eTzQpj38O3au5wogxlcAWfW7
         ulbGeLfQoogUSPYxrhbpkNbgqUg2WF1TusIw7zK7WAjx8nCr47AX/3cHRGSxuLxCosSN
         WF6NiI1mbpmh/PXa2Ox80uneDiVIQN0hlNXfHPPA4G68/S/naBe/K+U/qswT7w/NxePp
         IGOClvi38BhRo0QOKlJKGv2QGcNAkoVli8T9TZZvsbyFNfBvbQ3+YyLTbTeuEvGg1QP2
         i+DA==
X-Gm-Message-State: APuU4Z+gaA6NeZeqcabXi4P6vLmCL6rHlID5kcTFg5kg4yFvFjYBZPe+
	dYEh0beQ3/lB7UjLBYpeJmqEz7TDyKOGrOZWjNIg2el4M57sgiajA+48rKmrL3Tl158zjslbrd4
	bYtao
X-Gm-Gg: AZFdTZeX4JgJO6TM0HASZbaLBPyj/MH5c4ME0bc89VGhrPVbn6cZDxPCp/QjooPSaW/
	ULCayh4Raug+bSdEQYiNKxYh0O/fmhd5qYLyQF82B1fUOqAfTjVMOBHgsaB7dH6FXp5NvhnrB7Q
	7MaQGiJ7SLrvyyD1YkABa/leBb5fFxcz8p3Enl0ZYISdmw1Dz7+Jpr1b3RXgmRGqnqgf0bfI1En
	k3lIYOzezcQ63CgTcTsZoFGzNllge+VbmT0VU0WpkRWX7GP/DgSZs7uixk9w6me9SjYt2m9ZMUA
	NnF/lfUro2jopNHy88se0bcFxtgJ5mk7aiPd5Z4i12BaBDMjPbPu4AEg4+8J9xsGRc3NHDy/0qm
	uW2ovRkDLSOwPpdnVnrK2sX20qrMIr22REoFLdzoFte8AEwugLW565wOdW+LUDlpNHTez3GFqaW
	6f34HCkACCsvvNywVAx6/JYhSi05tjfed89aG4vVsUvo8MQ9Mogdn353dIkmzp2tKagDB6xh9eb
	YJKzywJ+acPa97uKluioj0/F2vmPdWR6gZ9atfiqWccmStXXAwSHAsXDLXLMKkDcQS/Jhy8fPA9
	nqmAqR6+igcY/AOWoTDo2t3+VY4NecpbLciSBP7MwND/Kz65tCH3L7Z5hNPb+/5+i8sRplbAXP8
	5mfGvGybPI6kMncuXTmZmY08iAOO/
X-Received: by 2002:a05:6a00:3d04:b0:8a0:adf:cc11 with SMTP id d2e1a72fcca58-8c7de586f85mr26213343b3a.41.1796092576650;
        Mon, 30 Nov 2026 18:36:16 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:16 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 25/31] libnet-telnet-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:25 -0800
Message-ID: <20261201023529.2821291-26-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133677
Content-Type: text/plain; charset="utf-8"

The modules in libnet-telnet-perl need perl-module-exporter,
perl-module-socket, perl-module-symbol and perl-module-filehandle, but
nothing in RDEPENDS pulls them in, so they fail to load unless something
else installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-telnet-perl_3.05.bb | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libnet/libnet-telnet-perl_3.05.bb b/meta-perl/recipes-perl/libnet/libnet-telnet-perl_3.05.bb
index 41f38101ed..6445fd6538 100644
--- a/meta-perl/recipes-perl/libnet/libnet-telnet-perl_3.05.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-telnet-perl_3.05.bb
@@ -21,4 +21,9 @@ S = "${UNPACKDIR}/Net-Telnet-${PV}"
 
 inherit cpan
 
-RDEPENDS:${PN} = "perl"
+RDEPENDS:${PN} += "\
+    perl-module-exporter \
+    perl-module-filehandle \
+    perl-module-socket \
+    perl-module-symbol \
+"
-- 
2.47.3

