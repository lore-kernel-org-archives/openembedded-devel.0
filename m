Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4227.1796376391573565141
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DMe9WlDe;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso418657a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376391; x=1796981191; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9c9iexJFWvb8RAfC+ojt06PDJTelM8d+aN1BDx76hd8=;
        b=DMe9WlDew2gKUs/MLNToqUXtV+aV8fpmjZz4quE42Bob4OccLtPeT2pBe/fsuUsNpB
         D6hxF5ZMxNwcqQWaQPjpl/MBYthxuWnWsAB4B3VmPK03O+WOqb3hp7abhOoV/Atx+twm
         XG0FD97ykaXVX2/b25OvP9uvBzvM2OUFnJN8ONQ3MtaDcarRwhoVVr9hNc5WrVkoXCwJ
         DIQbeSfqYCivAdb18psF6p97mmJlrYCgHEgNNMPXWtrcbqC9QxikW76UnxC5YKyhhnGf
         ymP0v9xP9ZSlTIezg1aXZwsNVgn57iGHp1+LQUq8zBFCHY+azxMhyH2vp0//K+BNcDsd
         YolQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376391; x=1796981191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9c9iexJFWvb8RAfC+ojt06PDJTelM8d+aN1BDx76hd8=;
        b=IMfsearBL7ATBWSsPCtojxCkpMcOD7OaAh5qGsWm5eRbV0o3iYO1VBQ+W4fFQPsNdG
         z7E1WdS+mevS/4FJ5g8pM6tJftl7Y/bVoDDzCgPM6p16BiMrdZGppFuN1wLA8GCqPd6V
         i9kl/9CrocY5J0iahTZeHQo0apxg6VskzPU7EspEBdTbQuhaUKIQ0PwlIT0k7poePuXa
         QTWpGZTb3a9Aq+BmQvmggNitjfgpqSdj6SqpBIwuK+K3KGE2YMPpQUYnJpbdQm/NXEr9
         hwlFUHtfVrWvXRt5Fn9FJjH7eFZ/p2jnsNL0XVaBiQRzXPrOY4bZLRvWBV1Dru52pPro
         4Gow==
X-Gm-Message-State: APuU4Z8QtHk1nqmUZ5xpJEZGdY5T4LI1k4yaTD7YK2976EKta0hyofUv
	BlNv+a5mV1m1uSA1J5paWQJKM7VoArI8ab8MuUhFyb6Nfocrkw83zogB6Gy5DfeC
X-Gm-Gg: AZFdTZex7auKs8EcSeee+bfEsNPzamaWkyAt7GPZyMe10WQeELcWIPSWDszoOLEutUb
	RIusmadUYAKR4crnVo+sdIhzpGIrMPTnh+JETHsukrJWA2vhnq+znD4Zwr25RXCtdgw8hHfpl7W
	GU6eqiU5ZIfsfpSbXJAmzjYtHe/srYqwTFHqg+/tv6W3Y0+k6UMWuFELgHa6iSxKbMME59wObxK
	dgnKtJIyAF9u+eRhO8ajsn21D4ec0ztszg6BlEscNrim4KXP+vL0+WqwII6L4MyxUhx+jrswCh0
	2bT6sSQCIv12S+wkKA8hN/ENtZgakfO5JjEgNJL3byLh21GSYQXL0iEvWlEo8zi9AGrll6kIux4
	WdVDFdjW0i1ptA3Gl5iYifMaiavvg/ZGl4/NgcBvKwGWiMVZbWgbeaufmbHUnaHJX6l+ruv++S8
	F84sFoOiZ+conZhK/1jq3PFXjzNZzX100NdG8NTlboIw5xAS2gaYuAG5Rwzqe8ZhQ+mMwwCFYqO
	dQ5r1jtJypVyN26uz3iWAugcHmR/A0dc5QqnzEzhgm2PNCmE+loLy88GYQkC4aPClAxWF7Zf9U9
	nq7C+gVspPeCvEnhZWvHEpwP18pgVp87ur9NbNEFEN+187zime5ptyw58IqPCtSTbgD6ll54T11
	4To6XwLU7mgGXCVLeyZvPKQ==
X-Received: by 2002:a17:90b:57e5:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b5e061c0d8mr1234463a91.19.1796376390913;
        Fri, 04 Dec 2026 01:26:30 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:30 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 6/10] gammu: patch CVE-2026-138163
Date: Fri,  4 Dec 2026 22:26:05 +1300
Message-ID: <20261204092609.2479561-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134022
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-138163

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gammu/gammu/CVE-2026-138163.patch         | 66 +++++++++++++++++++
 .../gammu/gammu_1.42.0.bb                     |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138163.patch

diff --git a/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138163.patch b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138163.patch
new file mode 100644
index 0000000000..2af114f541
--- /dev/null
+++ b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138163.patch
@@ -0,0 +1,66 @@
+From a16aed99245bc99ba2c0b65f1c7da982b3bf346a Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Michal=20=C4=8Ciha=C5=99?= <michal@cihar.com>
+Date: Fri, 6 Nov 2026 10:31:06 +0100
+Subject: [PATCH] Reject backup WAP settings beyond array capacity (#1293)
+
+CVE: CVE-2026-138163
+Upstream-Status: Backport [https://github.com/gammu/gammu/commit/e0bf2fa08a78afebd493f7f00ea12ef9276ff52e]
+
+Dropped test changes during backport
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ libgammu/service/backup/backtext.c | 12 +++++++++---
+ 1 file changed, 9 insertions(+), 3 deletions(-)
+
+diff --git a/libgammu/service/backup/backtext.c b/libgammu/service/backup/backtext.c
+index 017625c47..c443a620f 100644
+--- a/libgammu/service/backup/backtext.c
++++ b/libgammu/service/backup/backtext.c
+@@ -2760,7 +2760,7 @@ static void ReadSMSCEntry(INI_Section *file_info, char *section, GSM_SMSC *SMSC,
+ 	}
+ }
+ 
+-static void ReadWAPSettingsEntry(INI_Section *file_info, char *section, GSM_MultiWAPSettings *settings, gboolean UseUnicode)
++static GSM_Error ReadWAPSettingsEntry(INI_Section *file_info, char *section, GSM_MultiWAPSettings *settings, gboolean UseUnicode)
+ {
+ 	unsigned char		buffer[10000]={0}, *readvalue=NULL;
+ 	int			num=0;
+@@ -2820,6 +2820,9 @@ static void ReadWAPSettingsEntry(INI_Section *file_info, char *section, GSM_Mult
+ 		}
+ 		e = e->Prev;
+ 		if (num != -1) {
++			if (settings->Number >= sizeof(settings->Settings) / sizeof(settings->Settings[0])) {
++				return ERR_CORRUPTED;
++			}
+ 			sprintf(buffer,"Title%02i",num);
+ 			ReadBackupText(file_info, section, buffer, settings->Settings[settings->Number].Title,UseUnicode);
+ 			sprintf(buffer,"HomePage%02i",num);
+@@ -2906,6 +2909,7 @@ static void ReadWAPSettingsEntry(INI_Section *file_info, char *section, GSM_Mult
+ 			settings->Number++;
+ 		}
+ 	}
++	return ERR_NONE;
+ }
+ 
+ static void ReadRingtoneEntry(INI_Section *file_info, char *section, GSM_Ringtone *ringtone, gboolean UseUnicode)
+@@ -3531,7 +3535,8 @@ GSM_Error LoadBackup(const char *FileName, GSM_Backup *backup)
+ 			}
+ 			backup->WAPSettings[num]->Location = num + 1;
+ 			dbgprintf(NULL, "reading wap settings\n");
+-			ReadWAPSettingsEntry(file_info, h->SectionName, backup->WAPSettings[num],UseUnicode);
++			error = ReadWAPSettingsEntry(file_info, h->SectionName, backup->WAPSettings[num],UseUnicode);
++			if (error != ERR_NONE) goto fail_error;
+ 			num++;
+                 }
+         }
+@@ -3559,7 +3564,8 @@ GSM_Error LoadBackup(const char *FileName, GSM_Backup *backup)
+ 			}
+ 			backup->MMSSettings[num]->Location = num + 1;
+ 			dbgprintf(NULL, "reading mms settings\n");
+-			ReadWAPSettingsEntry(file_info, h->SectionName, backup->MMSSettings[num],UseUnicode);
++			error = ReadWAPSettingsEntry(file_info, h->SectionName, backup->MMSSettings[num],UseUnicode);
++			if (error != ERR_NONE) goto fail_error;
+ 			num++;
+                 }
+         }
diff --git a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
index 98ba6204e7..b5f88f167c 100644
--- a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
+++ b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
@@ -11,6 +11,7 @@ SRC_URI = "https://dl.cihar.com/${BPN}/releases/${BP}.tar.xz \
     file://CVE-2026-138160_1.patch \
     file://CVE-2026-138160_2.patch \
     file://CVE-2026-138161.patch \
+    file://CVE-2026-138163.patch \
 "
 
 SRC_URI[sha256sum] = "d8f152314d7e4d3d643610d742845e0a016ce97c234ad4b1151574e1b09651ee"
