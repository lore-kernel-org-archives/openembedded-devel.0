Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3872.1796409144427368720
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CXmv1E8L;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso1624272eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409144; x=1797013944; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pT1rWy8jVFvqUAsakXLa/EDYNRTOyRrO6XeMPuSKfyQ=;
        b=CXmv1E8LU6ZPgpLTUkdW0SrBB8G2otASTz7QPBPUghf/F9LmE4BVlfTD8G7lVDCcgJ
         7kQ8CWmNKEfGljvQATDr8ZlRSJf5Foj02cKyYVglIRoINFZU8HuXt0CcXJ4q9n4zqMGA
         gaheKPpVty4KRUY69CycdE/yqWb8pRwPPmWD0Odze3xqrgVXEP7ss/ZZPeassD0zrxMx
         fWLbolOhUaOCuPOh3jqbQmugJsarYe5QXgjWoJPMRXyz1+g1ykJnJcdixASAIQsL2ukJ
         tiHjpQLPMNaneiUs2eQI1yv6gR03V4VdyjvtBsqoyWOcacr2Lemjv8ryqtFNWru4tbiV
         wP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409144; x=1797013944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pT1rWy8jVFvqUAsakXLa/EDYNRTOyRrO6XeMPuSKfyQ=;
        b=PrEUlXP29gSdS76OK3BgXnqEhCNOy1JBkPVNFwp8At8gpsFgGpn27zIsDzt+syHEgB
         bRoolfuA76+bkiTa6Lwt/Gn8ONar59/AqYXa/fGCEgxPFIVsPbyXgfJl7WdkE4SMACAI
         13c/Bw9dxfRlkNz92RwhAuZINqQRXt5mmdnQfGquOp+KRbiitasXivBMPdTCwNZQvrc0
         nNzr9WLwXP88cNAK0Dd8TifRk8mZsgJyRehTWFKuSoLXsVvdmhz1dPYdXdXNcZTT3Ys0
         DZJEALSvo/mtPLJepx+mAEqkZPVCtsDL7mKcFhL/rWWkAVBQZoSi6Zvv6c2UV919uX31
         lKhQ==
X-Gm-Message-State: AB4q+uG7ghOGTOQSHpBCoTmGwmxGp1P9dI9PzoGAnZisdwXxV7JbCpWt
	lSayrJC2/Q1Lis5pEEVq2M8MezNSyWGiNlODC4pUO/rpm6sKf0VG9YfQlZ6fLNYz
X-Gm-Gg: AZFdTZdl0waJUIl5FI6k9VIFosuRgK+7LyhLZAcsYkfcHMI2mhR5En1nSVRTeYbcnHO
	2zh9Iq6/gBVvGjzhipI4/UAcdGcWh256C0tca+YDNbTJH2PSaWpVjO8mBzVtY6G364l2uaIJjBu
	ri6zrnhAVe6NogUROrdU7UwbiRKlbAZJB56Bwvy3dbgee6Qhj+xR2w2Z7OP/DF8MaR1ccfM0u40
	SkbkPao1ocBU+WCvGagRFYphLP7ni74VF4azIRrwa/i/wtOsTrMTx6QQpss2sUE/qn+9P8DEesa
	YGWrFiP37tHiM+NSV0YcehpLaMAFBOQp8HTOdvnhVWhKZfFxwmjYl4xN/K8lWAx+qChTuPA1GDj
	7XwGVp+ndnMOHk7e7XpbscsAKxNT7sQw+VsLbzdWtK9tGipGm7yDHjcfWzDuoAxqvq0RbE5EPcG
	TxW9KIU8BNrLFbYtA369nUSFW7686XYnaSQDO/UYT7+Mo7j+trvwomNjdYlQcKjy9isgwWDrtlb
	EIrDpfgPiQThVz8DYbw1/HFYoL+SyyNQHqKW/iEiUvEJtelTJi39OsnbNyxnbbweAsOMHJodbGY
	X4SXk3siJ6I12DA2GG9FdTGO9q5CSC2nIKNi7p47Enlnj7wDdm1LYSK9kJmMf2QLR0Xogc1jSrn
	//E7S0gMLFJXZQTWAmDZ6EhVHlTYyG6PRJZBa8cGw0uUBWA3IyUPgUe3yq+DjtQdsIc5zk1OENP
	foCoJjXHbZRLIgSvYwxrnZ1gitFrvKk1H8N1+NHO73pto7xscAxUj0B/PJ3DuR0qFePW2pYLxM+
	B/FW3n57xIAtwS0lbBxxIQfZfnaPD4GrsLrYCipMxqjWNHK54tZIWYtUDCBjtZMP2ofVqE/7rGq
	BSAvrZva1RGnK8DyDcYVk+qA4w==
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr3484345eec.22.1796409143749;
        Fri, 04 Dec 2026 10:32:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 08/13] audit: Upgrade 4.2.1 -> 4.2.2
Date: Fri,  4 Dec 2026 10:32:06 -0800
Message-ID: <20261204183211.546018-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134046
Content-Type: text/plain; charset="utf-8"

Remote TLS connections now reject peers that do not select the
configured PSK. libauplugin uses a new saved-queue format and migrates
old queues automatically (records may be replayed once). Fixes
dispatcher and listener startup, V0 dispatch truncating events, and
rejects malformed GSS and remote V2 frames. Adds Landlock audit types
and fchroot to the syscall table.

Add UPSTREAM_CHECK_GITTAGREGEX to skip the beta and old audit-* tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-security/audit/{audit_4.2.1.bb => audit_4.2.2.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-security/audit/{audit_4.2.1.bb => audit_4.2.2.bb} (97%)

diff --git a/meta-oe/recipes-security/audit/audit_4.2.1.bb b/meta-oe/recipes-security/audit/audit_4.2.2.bb
similarity index 97%
rename from meta-oe/recipes-security/audit/audit_4.2.1.bb
rename to meta-oe/recipes-security/audit/audit_4.2.2.bb
index 4a764a1257..c7bf65ddd5 100644
--- a/meta-oe/recipes-security/audit/audit_4.2.1.bb
+++ b/meta-oe/recipes-security/audit/audit_4.2.2.bb
@@ -12,7 +12,8 @@ SRC_URI = "git://github.com/linux-audit/${BPN}-userspace.git;branch=master;proto
            file://auditd \
           "
 
-SRCREV = "00659601cc23dc243bb0f451977636ff77fcf80f"
+SRCREV = "6926b5ae987e6d2c8873b3e0fe55496db3eea98c"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools python3targetconfig update-rc.d systemd bash-completion
 
