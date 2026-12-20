Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36799.1797794954984656943
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 20 Dec 2026 11:29:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=eiVa4Eh1;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15524125e9.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 20 Dec 2026 11:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797794953; x=1798399753; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UAhc6HebAcoq3k4/koKdEJgzZFzxmiAmRN+ZrdqR5ys=;
        b=eiVa4Eh1o2xRU6zMEyWENJCpq30cRi5+uumyaafSjp47r1lOQjcczVyj1ZKLF3KZ4b
         Od6Fdv7nV6II5iCvZH4gxwQ5s1ssUO38BZ9JunBV36ScyP5i4RO3ipCtCfY21pAz+cQ5
         xG5WrT8TOqZeKSmiCAVokbslwEf+14Z1+r0DI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794953; x=1798399753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UAhc6HebAcoq3k4/koKdEJgzZFzxmiAmRN+ZrdqR5ys=;
        b=k3Hmj4ct0bzDHz+cNuS6WQh5zs3DpFWnTCfMnOEAR6DHSYGpnmMS681SXe1UtqZumi
         dHg4d/pNCoGmeqcc7Mw1K/DcBOr26blBcuTCzx/eMdM8E4rxeiUYDYd+Ml2ZJ9U6ZZJR
         uAUKFCS7VD8bFffPV2ND3ZVusCMZyqBEB71CSukcJEv28frCgg0UVE+N0zHXFl5lTmHA
         aRCFMMfBVmSdSXOhjJaujToSIYVCkdCiY6QsYul0RHpiJYoEMWWA1+1i4qbFbtyC/ARS
         WmAtPxknl6vsA28TuK5sy5z4U2SA/dNbrB9th/J4lpvVrOfNcYckAA1AW6WDXWc3OEXQ
         2cuw==
X-Gm-Message-State: AB4q+uG04mQllU2ztaRcZueCIM+2nkzC3TrdSc4VUJJqq8qtQuOtTRDR
	K26pzAeskmFKT6JQ8KOQ7dxvBkPndRea7+j/WnI3KByinQ7LO6I9bQ9HiPIRMgxZMavLGYDVKKb
	JYizObYk=
X-Gm-Gg: AZFdTZcHE4LDQgDncOyMeo94551AO6yASpDe1euQ/IaJh+oyG5E0tV8hjajtD5ZGpvy
	61QtDv//IyknAzUFiHMUfTp6/DNWdySvCJlvw0P3OAj+Zazi/bAcSWHdYI1iHEOsRMlGr9wRVM/
	H9Vc3GHRLRBiba8ofShcKrbyDlj4p2vwwq+GrU5dkQKdk2N6MuFVBZqH1zAU0tptmpTuK5map9W
	EoiX9PZXKio1tx+mWxJ4bubzA7kfDuE5NE1nuslqYbA9/onzBNiZm+lhkzXoqpL01R6Hr37tJfj
	HLiBJ8j8SsYVE5ynz4XLCc6XiJbuvjX/IoDlOrJAMA2+b08ppwMdsbQAdsetcNQXVRpSSaOHc8G
	ocHyVZJZdb0x3HSAIYsbakeWxocZVkwSi1zOOaLSbf7ojhAaRrbzOH1VWUTT7pUV16DLawRBh6F
	jAgjgtYs4VWbGS3fMey4j17oMKn9Ho44Cabqp0sZARUTSvNC7YYmDuUmOizyOFY8DZfxDuX9G3a
	1pZFXuQWkfKCh1QIzLNV9qPuA9DIVfXunhXHz6193CXXWbAw0O1JvV86xBwfA19gzQEzn4Wd9gV
	/5ETbQIx/LW4Ki9htEBJ2owW22d60iF8I9rzllnxa4CsxVPRud2scS40qmuK0ba34ElW9mVA1PN
	vZg==
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr99378665e9.7.1797794953136;
        Sun, 20 Dec 2026 11:29:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:6e80:533:64f1:d497])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm13477036f8f.13.2026.12.20.11.29.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:29:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH] meta-python/bandit: Convert oe.types.boolean -> bb.utils.to_boolean
Date: Sun, 20 Dec 2026 19:29:10 +0000
Message-ID: <20261220192910.527720-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 20 Dec 2026 19:29:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134730
Content-Type: text/plain; charset="utf-8"

oe.types.boolean is due to be removed, switch to bb.utils.to_boolean
instead.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-python/classes/bandit.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-python/classes/bandit.bbclass b/meta-python/classes/bandit.bbclass
index dc1041e466..26eb7084b7 100644
--- a/meta-python/classes/bandit.bbclass
+++ b/meta-python/classes/bandit.bbclass
@@ -41,7 +41,7 @@ python do_bandit() {
         bb.note("Bandit found no issues (report written to %s)" % report)
     except subprocess.CalledProcessError as e:
         if e.returncode == 1:
-            if oe.types.boolean(d.getVar("BANDIT_FATAL")):
+            if bb.utils.to_boolean(d.getVar("BANDIT_FATAL")):
                 bb.error("Bandit found issues (report written to %s)" % report)
             else:
                 bb.warn("Bandit found issues (report written to %s)" % report)
@@ -53,7 +53,7 @@ python() {
     before = "do_build"
     after = "do_compile"
 
-    if oe.types.boolean(d.getVar("BANDIT_AUTO")):
+    if bb.utils.to_boolean(d.getVar("BANDIT_AUTO")):
         bb.build.addtask("do_bandit", before, after, d)
     else:
         bb.build.addtask("do_bandit", None, after, d)
