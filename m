Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32572.1797073470529751922
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=U/KqHaSa;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4311680eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073470; x=1797678270; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fqdXAtOFUHgzArg+QPIuGE5ZO0KejEZTtoxy2EL37lQ=;
        b=U/KqHaSa66QfhGObADGBmXY9lkfJ3lWFaKDmHPB8+gsZzZ9dgQJOaqzQ9ZB4XK6rB9
         E0sIEgnppCDVDEGtcbK7jpy7m3/Jw+K+7ZNUkOG0lAQvDj+5bW0rkgSVf661uk10j+au
         m7MDusgxnbu/LQ0YLZIy6n+QhUWvuWbExYnIkalxy/rz0/5jF1ePBE48Sdm5JtKJBGOa
         GU3QXiPLo7jkbRXh3XbZ2BlgR1spJBRvB7lTqjuMFXIIMDVT3uEzsWhII7IuZbJWsNnZ
         mhZhU2amTcHz16+cAze3aEOY1MxUnYLyxxcXxIyOwPCqIG88/WTTiSaywoH8XpGrn9Ea
         j/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073470; x=1797678270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fqdXAtOFUHgzArg+QPIuGE5ZO0KejEZTtoxy2EL37lQ=;
        b=OvBRhSOiwUVnYa+JQG7jfv5VYex7AjxW9l3cghrqNRj5FFS+Rp5SyzcaW78lmaml87
         vTowRNqpbqmYY0R9IQ31mXlVx7LXIsRfzJqjA1KPjAS/CQVUaWfOU5jHTfuMWqge39sW
         af0b1ydWme56+fTqtpFB+tEfjdxqNNk0C6yb0K80zFqPxKjxurkz0eXkUEtwzKCXK94V
         Qdgdlu+DXcO907lQUFeztCcGAi+PUQoVMtOvVJoVY9IKBHltl1RoX2QCuV5YrkjPwt4S
         Bo3o8LFWmIdf/K3cDqLI0dwLfyxmxmZA/8fXWi3hWMjrhmYW29v5Q7Hd7rkYWyOeGcat
         kfew==
X-Gm-Message-State: AB4q+uHyGkyr4nnEKEHWjzjeHE5E2YcJ7ilFEACEpDt0QSwMwGKoraE8
	tAXg/lJg3i30FFYlNjQ1dsXdkDxHspY6EOvgOu5B0ag5Kkec1ipXoMS6BgQ9gSfKqcw=
X-Gm-Gg: AZFdTZf6L8crUJPUuwJ8UnlY5MDvjOYhOD8xxWvDb6sRE2CLHsONVHyryKbaMbIdqX6
	O9008mnsJCIZSnSqG/oRxv40zLqRWAalgI5TcbSEXT1mdhbO9RPIH/XmUuFFvSYmt6vZGr99jkv
	a64B2Z3MQS3PmAsDUCvKWNV+fGY3iHZKNBjzLY9WVaWMYVm4haDI3xNM7N0Hf8h6y1hHG426w38
	UOj1XE6BqtOybcA970u0eJtNYe6t51LZxCXjpKktF6QS9NpDtySwPbe2LSsAcMwzKqmRAxJpRph
	dTjFqvcjIhWBVjaZgNtrjLx9IXQOZC6fknUAiOdFbpqgNlPbMBc+enKfeokdnr1b684kMoybkBg
	Z9/777XYHqb4E1h44lUwN2oIH3IzF6c4R3Am/B+/D7wjv9UEJrdcNOLZEG00GraBFR43nZk1k8/
	hzbsf5+Ltbnyd+BLBbMcLA7zqyriJyrr2ES7YE0s03GHIQbrC41BAuRxawdQ7s248DDPHeuReLm
	dBR76mNvVNqW1VMO6WijyxpIdvXndccIABgrVYbUyI6IHQukzYRc5FdimMIqRtn7jlCbRcQ0aaR
	4hRtf4dKmVEARaksnwT3na/fHeQiRa5jNnMaDKlduc+RqUaKahYBNtg3LH59yXVNdy5W+6vV3zf
	c9WCNY2gdQiANql0ShAfXMckSG9VHJCg4MIZUf+DSU+85U8qJd7naYOy3Zqux/eZt88p4QAJy24
	2ue0W1WEbw3E8nqoMv25bTx/Bo/GmM3r2PwBovo/cROvwN2OuXz9e6Q11pe7r5CMVrdyyMjU1rw
	5cGphupK83vQuuW46UuD2s6xf2DgpVToZ0tAkvM+IGqF7rsWcaAukpt2Il2IOftod36X+oF073Z
	zXWzfA2mBKtcN+EHAtLqwkSJJQ==
X-Received: by 2002:a05:7300:2153:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-389fc99044bmr691769eec.41.1797073469845;
        Sat, 12 Dec 2026 03:04:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/5] plpgsql-check: Upgrade 2.11.3 -> 2.12.1
Date: Sat, 12 Dec 2026 03:04:23 -0800
Message-ID: <20261212110424.3650877-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
References: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134363
Content-Type: text/plain; charset="utf-8"

- add plpgsql_profiler_function_branches_tb
- don't set total_time to NULL twice in the statement profile without
  stats

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{plpgsql-check_2.11.3.bb => plpgsql-check_2.12.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/plpgsql-check/{plpgsql-check_2.11.3.bb => plpgsql-check_2.12.1.bb} (93%)

diff --git a/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.12.1.bb
similarity index 93%
rename from meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
rename to meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.12.1.bb
index d046eab1f6..da05475bea 100644
--- a/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
+++ b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.12.1.bb
@@ -11,6 +11,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=ea648cd65ba33a15b34c3b1ca0007916"
 SRC_URI = "git://github.com/okbob/plpgsql_check.git;protocol=https;branch=master;tag=v${PV} \
            file://0001-add-alternative-expected-output-for-musl.patch \
            "
-SRCREV = "e4ac8784f36d9a5730dc014d75e222130c3e2441"
+SRCREV = "12c9e748218eac6c04a5dd57b4a6974826fbbf6d"
 
 inherit ptest-pgxs
