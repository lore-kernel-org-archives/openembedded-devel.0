Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.647.1798569907237215402
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jn4Vyuso;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so10861710eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569907; x=1799174707; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X3+e0WClzM3kiEGqCEgrHYxfXvNN6fgXItxX3hskr2g=;
        b=jn4VyusoNEoi4HGvH0GmrGWyZDLvZ4F4qlTz2au+Hlles8/CseATPQmGuFL5PDtBhC
         T8RWp64LHlTOp6bGHhqXPHJRW9XLFaegtmYAYU1QP0Yj73pV+Bsd24tf8UmFdA7xi7h+
         ITpe5tCPhuVv6krg8pbfnNqskVuhkt6C3QwG8ZDczoqxVqZA+4KFpJsErc2wTQAs2Isu
         9w/NcCcpnKJX/vSURl4ZbZcA62esAG9kQFys6YqyIY+psRNyaEPKGHsbLXIH6YRWvKuv
         FbrmOFvYWy+kfQLpoQVyjsAFpbl/SXfjv1qaMTQXY5Bqz3x1tYV/JavZNU9OOndhZ95p
         bR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569907; x=1799174707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X3+e0WClzM3kiEGqCEgrHYxfXvNN6fgXItxX3hskr2g=;
        b=TkQlxqXwxc8VqN9f9l/ygBHoevWSjP15wRRcDQIin+h3W+HFElmb47aMCBUwWZvQyA
         UQGPZg5VcvDjRdFn/P6PzW1u2KlGdHKQ1rs8w6dydGkLepcnn1Os4czIFV8AY3zM8RJD
         3Ynab4noe3rHa9q7y5GG124NFrieCFKbQWzkrXZfLFToYrruQmZLbzUKPHj/u6a36uJW
         kU4LOMT1D6ze9Mz88Z9HHIcKdCI9O27IVwuoSzRsAwcggyyjli4tyz7Q7CI8gqURsEn5
         1lX7N6oV388kHkeBdbnse5tZ14iukNF9Y1jDK1nKXxCaLmGZ1AC/Vuy/0X0R3sXei5pF
         ZX3A==
X-Gm-Message-State: AB4q+uHbAZg8zSSw9Ijb+ApYxvFMcxjCcmqT3IMHCt7stY4sJ1KuCdDW
	Qu96q+Gm3CcNU6xanlQa0j4jRre3aS8pxECjvq1VpBOTpRELQL/baayyNedPhHoRaI0=
X-Gm-Gg: AZFdTZdNNcizY2+3gLb+Z9trAE4iGaoYJQD4KbmKxEd0y6BTkkuZ/JBMI1DzfT+tahZ
	X4FS3iWbZtLOQ+zlVwtUUyATw2Mto3t491Ve3jQSysfqOHRHW/FDj6Vzg65mgyGAsiRz3tLCKPx
	UBM6unpWppgl9pNdHCGZPiVDksaXEubjoVY2KUJXkQeAP088AQ67zYXke7mgsozazgw/+ScLC6+
	Q1NIrLyFnL73GSF/xO526zKEauneoGfBhCeb7yKCgOtMHua3IZ4uA5NGELXVNZZ3raq8bcFgknE
	LZPTyczu09fyXW8mafOekDW52R/NUcOMTImymSA1hj+d8oV3VCo24htCgI5s32S9g4+TUIO+RNl
	yXsq7OIaF+MVU93GcAiC+j9m7WaqyhCbHtm1d+HPcZ2wpBysqAtOTL6UjVYav7o3R4EZR1f1/gc
	QRaRCfU9tTo9yLVJZhPT/kNI8dJ+n8OyR+PmIFu7r4gAPNiF4aJ+KSSsC90Dlx97WiniZgovpkE
	P57ugbbZUMvVev6M4pxv68z0uar3DNi+wOWZqHNn9fSO8TkhcdpaURmqDUkZH27FG2HEVq/wXW7
	qFg6SbVuWpBYjl850yF7qiJf9Xr4n2m/P4gpBv+ZY4N/5Bu1AsNu6mv4ZBgFkakFmM5MtBmR7iK
	KC+OND8Y1xGoo60rgsib+t6oiYtnxqi+jUxVnZGhoX8/DqRz/yx3I7pMDWMzi0MWvw+0pB5f8ID
	qvaTyBYcYLB0/uGShZrCQRjEYq+ohg8BfvY5m8BsKn6kZix3X1XJmUo5itlYxmHcJKCL+iD+Uxv
	XS012roDe4k4krL5L4LH6ArPPPhTjl4CnS7LSptBO69fmtW0qjSVdtPONNu8j/JlQ7fHG2MriPH
	nF/93eVhesyKStctLzw=
X-Received: by 2002:a05:693c:2d86:b0:38d:5509:3528 with SMTP id 5a478bee46e88-38d55093983mr10607396eec.24.1798569906549;
        Tue, 29 Dec 2026 10:45:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 09/11] psqlodbc: Upgrade 18.00.0010 -> 18.00.0011
Date: Tue, 29 Dec 2026 10:44:54 -0800
Message-ID: <20261229184456.3644234-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135138
Content-Type: text/plain; charset="utf-8"

The debug log masks two more kinds of connection string text that can hold
a password and no longer shows password lengths. The driver does not log
to an existing file that other users can open. Transaction commands run
with SQLPrepare and SQLExecute are followed like those run with
SQLExecDirect, and conversions between the locale encoding and Unicode
work on big-endian machines.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../psqlodbc/{psqlodbc_18.00.0010.bb => psqlodbc_18.00.0011.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0010.bb => psqlodbc_18.00.0011.bb} (97%)

diff --git a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0011.bb
similarity index 97%
rename from meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb
rename to meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0011.bb
index b873c473a2..d653245d33 100644
--- a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb
+++ b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0011.bb
@@ -26,7 +26,7 @@ SRC_URI = "git://github.com/postgresql-interfaces/psqlodbc.git;protocol=https;br
            file://run-ptest \
            "
 
-SRCREV = "200118da20fb62e7143ead56b74302079dd017c7"
+SRCREV = "488f389eaad103eaeaecffdcb570e15771981485"
 PV_WITH_USCORE = "${@d.getVar('PV').replace('.', '_')}"
 UPSTREAM_CHECK_GITTAGREGEX = "^REL-(?P<pver>\d+(_\d+)+)$"
 
