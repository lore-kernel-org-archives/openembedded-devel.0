Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.637.1798569904609235724
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gZje+FRC;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9657398c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569904; x=1799174704; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HMcMKIf9A1oqPnlNWyu66XDYtKBIGxGaG7hh3YtoQSc=;
        b=gZje+FRCkrWoajyKzs5b6zv0gnvO5eL4n21TJUDte+4GF+fVbh6AubJylMz5CccbfS
         T5/GKuSSA7m4gSsQLWl/CN5WREbJYXp+VV+Y+O9OMfpbJsbAr9n+Ty8sqtO92ds3dTQn
         sXnHhQOkSMtQqTlJYBIpL6bAj1OgtcQS10cHcLr6GNK3yNZiq1YHkMFQ55xL+OXd8oPh
         GL1KtNDIHg6BjzrX+q48JfOw4Jz2gP/YWcM8xKC7l9qpq1m6nb69ml37zmRyuQJMx+oS
         KuZbzgQ9c82EOIvRD0Qtzg9DOXKoU4Fj6ltyjVpIYmOldieOFXHGu51YAVeN7uy9nyYr
         RSFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569904; x=1799174704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HMcMKIf9A1oqPnlNWyu66XDYtKBIGxGaG7hh3YtoQSc=;
        b=Z0hXMIJDARgNOJs63M35H+8FbBBXRZ2+Fi4b7vMn3APQHgBkmveFORniPR2sys6FFD
         X4tummt320ENXtqfhlX4V+PMAP98ngwaAx65PfBXMXNNVAvXt5zE4yDnJphxFSNlAU7C
         Z04y9MatIs4M+8m6l0zZA3ryQbh4aO2JZdvi47rJ/rENc3EG5KtWKwvzrKs+J7sayBrm
         YXm4nMgSLmEC0RMGKbCUe7KriwMLMSdv2WFlPH3fp3DjAeUU+h3Rewtg6V7y2tiuXFcC
         23jDX2oW7zx0VBQA4Mekk+jfCaMeE4rTajXjuqUNlMvsdsd/wGjXUUOr59nlIckxP04S
         IuzQ==
X-Gm-Message-State: AB4q+uHK4T5k3Cy25w0i/6pn9NI4T2ebRrYHduhXYwVipaJZfmskES1V
	6OwKJlGDr2rJV8oBeywT9SKTVuvXYMpRCh95VRLhXwW28EUmWGZIgEOWxgykAwoSSdM=
X-Gm-Gg: AZFdTZd6xfSah7Xdrs9tEJ2M/9by76zd8Z/sGYszubLJ6dN5/x1GVf7pFxIs0rpfMSc
	QeVkiny4gCHPyb75K3VY9Bt2BqNp14i5BRONl6jAUNOisBE6f9SYMW2p7gLxIKl3/IGNRWTzh+g
	lJEr3BsqPkcegnXFp1w6DsiluUex4jk8aY1vhm3rEm9WpPP5WD3mNlmk9V5PzK/MsmvsPYM6DZ7
	+1YvhWBnJ1jem/auMA8G99Md1jDRBCuYc20pRdZyMU5MtedIE/jnQTcKwWji/rVzjVndmIY6noG
	xDlaSPCsGN65lqBZRrTj2mNMGxUrTsuRFZQc9MdF9C9YltgRnEeMAwkZqr3E67KtMfAnSVCaE51
	B+/WiSjoQkBCt7ps6PQWEDzyX9e/zX61Na29S1tBZk8dyBFJBIKwFg4ffbqIci4mVAQaRFfCXKW
	O/PP9c3h5Z1O0TQP69qH8JCOg1RCn3bF1QeT6DKuRMUb8UkH/7z12RTS4ddtYVGNhjZ/rI/J5rm
	F9WuH+g/gPRRxUAW9Dljy57V5FXHxk56bAFfKF9Tm3zPQOa+gbTWNWBjNkizbx9lecrMXQ8cI0+
	MJHCXfRJjjopv+SlUd7jiIjInmw5PsTCImceMA3zvC43VPM3c6uC06DOsRy1RsjSQpRzNW6rX0k
	Ps1OzlAGBxv+5QWGJxg4Q6r4iXcm5wJwd5IFuhkaFz8HhiknXjv0n8KmNT5TgawJoqXrF2/csDA
	fPaa9jtIn4nnX2dV9cLlP5qbELiNPXXVsvpqciHufy1LPEei+h+t8T0WIDnb0dYa9qIepqN42vf
	gFXlrVRVyAYKHnrn2z8ANQGHVIS+QYF5cvwqMRddokZaszKOgz8uQ5fAwRFblqwyLIRwQ043bh/
	hJph3aDPklLN7+hHVA==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr31968327eec.24.1798569903878;
        Tue, 29 Dec 2026 10:45:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 06/11] jasper: Upgrade 4.2.9 -> 4.3.0
Date: Tue, 29 Dec 2026 10:44:51 -0800
Message-ID: <20261229184456.3644234-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135135
Content-Type: text/plain; charset="utf-8"

Fixes stack buffer overflows in the JP2 and BMP encoders, memory errors in
the JPC encoder when an allocation fails (GHSA-8r8j-p3f8-hq88), out of
bounds accesses and integer overflows in the JPC and RAS decoders and in
memory streams.

The soname changes from libjasper.so.7 to libjasper.so.8, because
jas_matrix_t has a new member; users need a rebuild but no source change.
Invalid or out of range numeric codec options are now rejected, and the
new max_tile_comps option limits the tile-components of a code stream.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../jasper/{jasper_4.2.9.bb => jasper_4.3.0.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/jasper/{jasper_4.2.9.bb => jasper_4.3.0.bb} (92%)

diff --git a/meta-oe/recipes-graphics/jasper/jasper_4.2.9.bb b/meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb
similarity index 92%
rename from meta-oe/recipes-graphics/jasper/jasper_4.2.9.bb
rename to meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb
index 004231d556..296e9e0971 100644
--- a/meta-oe/recipes-graphics/jasper/jasper_4.2.9.bb
+++ b/meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=a80440d1d8f17d041c71c7271d6e06eb"
 
 SRC_URI = "https://github.com/jasper-software/${BPN}/releases/download/version-${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] = "f71cf643937a5fcaedcfeb30a22ba406912948ad4413148214df280afc425454"
+SRC_URI[sha256sum] = "c7f3f2678696fd9479c10ccacc3d8239993a11d9d5e909f9e1b93a20298802f1"
 
 UPSTREAM_CHECK_URI = "https://github.com/jasper-software/jasper/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/version-(?P<pver>\d+(\.\d+)+)"
