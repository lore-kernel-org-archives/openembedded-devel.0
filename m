Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1965.1796453678528744395
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=u3Yjf/2n;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1082677c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453678; x=1797058478; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ic0PbfaX/OytKPmI5eWzYmw1aP0jjQVQ0o6Z1dcU2Gg=;
        b=u3Yjf/2nSzErt8PcnDwRVSyWvYjGZsnqbSeaaOHKtpgUqSeB5u9hH/TWeCn+/28jnp
         rRxgFh8a/ArSj7UxmKKmrQA7sUssL9/n/xz7ChA9kwsvtaX9goFtwnlaviBLh8NBx2GV
         ClS5lUcPlIvFlfwgdfs2VF/IHduPyGgO3JjnfnHV7RCl+9RGebFeJxQpgLH0lsT81NGU
         ILf3aRsQmT9CQl+5uDun3xT90fxBsynuii9oAXcMOzp/kyc6hwS6SOrq2J5zGWWwtR2e
         dx/aojFqeYoLmXIOPcMMYTbY2tz9AszGxxDdBiAH3pmslct01foog+UnbJZOFGBJgpXq
         2rmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453678; x=1797058478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ic0PbfaX/OytKPmI5eWzYmw1aP0jjQVQ0o6Z1dcU2Gg=;
        b=b4BJRNcMc/Dn4nngLV5lGMMWL92CPRiCxvGCjzYho3aiv0PBCnNMhg2qNDdgCKq5CJ
         +ME+WsIR5YefF1eWiCqf1NOwKYrBCBqipTUPGH5WMteiRUKnKWQToKKmau9RZy+32MqS
         IUwg+jK6jtbO9RweeJyIz+OCcempQkqSiF4QWAn20rjHunf+DBoj4DPGoQjQxg3MzmBJ
         MooT7MhxRF/9lPIPrksNjO2CwXgzz9nGs2uDod9rNZWY3em6+5IRXxW1O95Arg1eKeky
         ZCqzB7VdLtcR9mLsi1BuJRizHZsBK+35gBUrzYDWRc7iGHgvGdiZ5KrPFlSnQ5Ukh7jI
         lKlw==
X-Gm-Message-State: APuU4Z+slguJvuFXtTD2sYUsJpO4f/8DTHWqspwrekXdq5NctMAvzAj+
	jT96cE4i87aj4drb3Rm6L+XKSTQC/uMwcRvu/GqYOXDUq11d2g3Wo1JCTa/QMUSlWbo=
X-Gm-Gg: AZFdTZcNEFhYw+kLG3EkE1dJkYKXTdBs1IqqKBEDWt0duX3fitSu6nB0YyAob+H2x5c
	awFO+9ZupZ+P9CaDgFyDApKuGAspwGVa8C7jqSkSqj+7YYscfCNzQRmly5eBiUYgX+ve2/rx+em
	4Li4xWxt8CRMpDNr4Il8WTZKlZ/hdsKaUpvRoKSYZUETYZe0rPZmI61QxdEr60fb8Tpxih5hARt
	il0FheFkk8iPdbZOw+cnJbLG8/Ozvm8PukRYtWXN8DcEVmqFT22I9qla+/N2doFHRpC+YFjuRUj
	5ELQPTmHDr4FII5I+ubfQvflc0Q2Oo/bnjcUsrBs6MD7Vh9KoabxQwuvwQ8haqMRYZZm5JFlzcI
	CK4YtDw+KN8Ab7EtquOHyzfESG+QA6mtaj7gAmmvVALQIUWdayK0ofyi6gOMMRrWiAS9VV5SqeP
	qopd+ryWPdRXOHRiIrXA7vxjfSP4BbKDjz2dP1L+Rws84KF7+gm5D3Lb5C884nrVQCxW9gJQg7q
	Hs9QOhxVdjHjb/AZFA94fSgZt1sRE96h8ov6uJb9QmYiE5IW/4d1zbwDdeG7CXrFHIajmRXhg5A
	iV89R83mIvZI1YPIumpf66sEJU/oapRKxXfmft8kBo1QquF5xDTfgQDLKExVwGOviVVB6EkIZAU
	e3sYGoaWIQUm9jMUCeu+4EvJXVp/WxhlGJW9UUk3sTVUPOyzVVo/D1EatbWz1uu6xY0aCArXG2d
	P7uOcsUTbX1ram85dZw3zopsUJ9Eqmcs58flJWGt2aSqDR7XAbI0BBJv37NFA6QwnHUJhZy77dR
	tP7RO6sZYJy1F9YzNGIsuIaoNP6rsnI3SMTXGILQjg7qoEUjcHyVbW8sPELUPyk56umtUb0fDls
	wk/Jkj9TO7L/QBBEw65nkzrLgA==
X-Received: by 2002:a05:7023:e60:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1b5d70c6341mr3536295c88.6.1796453677874;
        Fri, 04 Dec 2026 22:54:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm13300574c88.7.2026.12.04.22.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH] cockpit: Upgrade 373 -> 374
Date: Fri,  4 Dec 2026 22:54:36 -0800
Message-ID: <20261205065436.1022868-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134107
Content-Type: text/plain; charset="utf-8"

systemd page fixes hiding the tag/priority fields, networking gets an
Anaconda-installer interface details page, make-sysext supports
openSUSE and SLES; translation and dependency updates.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-webadmin/cockpit/{cockpit_373.bb => cockpit_374.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_373.bb => cockpit_374.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/cockpit/cockpit_373.bb b/meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/cockpit/cockpit_373.bb
rename to meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb
index 411290228a..f1cfba8442 100644
--- a/meta-webserver/recipes-webadmin/cockpit/cockpit_373.bb
+++ b/meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
     file://0001-Warn-not-error-if-xsltproc-is-not-found.patch \
     file://cockpit.pam \
     "
-SRC_URI[sha256sum] = "31a668a73691ec31adbaf4a8b35d54c9395446f613b9d19804b2eb3bdb6439f6"
+SRC_URI[sha256sum] = "1a3cfd15fa3faeebeaa70eb60ace47a16161ee3325d0a7d99134ba8320b1c8fc"
 
 UPSTREAM_CHECK_URI = "https://github.com/cockpit-project/cockpit/tags"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)*)"
