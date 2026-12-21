Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53141.1797869139549662878
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=bUEQZv8w;
 spf=pass (domain: konsulko.com, ip: 209.85.128.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso41702975e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869138; x=1798473938; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWFm9HWGSGtq6k00Y8DB/nfdpW0heHu+vg9LIHtkI4s=;
        b=bUEQZv8wnUIb1ccw5TZ1nOqwcZ+vKosT0/Lv17XKYG4R7cDdzvpakrm6uKatYcs3ev
         wI675/RRilWqaL65a1M9hwWQOazbrSAK359Y80ewgSpLSAPB+Q/Rg0+IojMLY1lPM8U4
         fj8XE8jkRL+CkHoT3ukyiehjDmHiisn4rUeUU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869138; x=1798473938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWFm9HWGSGtq6k00Y8DB/nfdpW0heHu+vg9LIHtkI4s=;
        b=KhaZoJiUU7uHe8L9N/+rK2kphp8ghSXQ3xh0L3+Nromy9YGjuhkBgSOXPFXzw35ebj
         M46GCOEZV6v3jX786i/up6KFjy2nh5RPaEWU1SkTn+bDAUWttrWwPHWbb2K9xOJzvWU7
         KkxVgZqstFUrHkz5Px5Ms36ed0MybSwbqqX73Jvhl4+OIqWQsL7XMfOgSA7vY0gzZjcm
         h++NA7iW2XCk8smNavuwoWCmRfjZu2pCa9qN/Y56ciYsZssSS1ovcpS8Qu1GqeFIHFU+
         8jo6eQk50lGMGaRRRt1CgUnQdPGJZkZxqBirP9v6VrB3MG5LmLA8L6paeVTPLifxFgC7
         JOCg==
X-Gm-Message-State: AB4q+uG7+/R3hxPeI+lOEGOBRfhgf0qDjfM+R4BOpBU6qAtTCHjlpzYx
	WmVUcOWdb/JWvUWyo6VSk1GiRGO521cqprNShCDTpsRCINwzQpiRvEWJSozY3YWnZCpB4/l744J
	pOs2V1Gg=
X-Gm-Gg: AZFdTZcaNP+39FRro/4oNjCTefyE9C4VkvAT/p+qzPGxq8WC0ypWkqKJDcuSxj++knL
	MOezpTlIo/69xQ/C46ZlQ7aBHkpH2x6q9N3e5qGIpZALDPryvm2GioaTr79zoRkQy3Y/PjEot8T
	2HJfSWfpHjbmz0dGtf7iXgMwVWNw09FYfSENimsJwrA9av/gNUd5htj0t0ARkarDIDnYSxqXYiK
	gWFJl95wuIgVJUPaCVrFP1E1/514QPRTV/H4z2TgTTqYwm/A8vIcjQidxtxLvMhtZQ+eys0jLft
	A/OoZCqzLZbjiaUisyexjDq9cJO5gk8JwvRVOukTlkeibn/WtJjBcG3cY+fqxO6YfPZ0oT3VUyl
	zD1uFs29llIfjLUTdYEf27breSOpWmxrpDfA+SPariRTD/y+CI1z0HQDNIdT87OhoZq2VCAexl7
	sFeWPNyl7+WrKHCYNertnyJGUl9PX2MJItonxnxlmK4X7FIXqZtMjLcTOB5p958cKueVbGptX6d
	SxTB5LkXj1XOls4q86hHhh4L7lsx27qNI7yJ9CRDKonX5sHkbV9r7rWrEPr01Po01eYAylasF7Q
	qoOpOEHbxDZDFm0PAe3XSdsgoiDLn6lvK5ZGONMdA1f2AzPQdIQXCNogF+bH+bBVfIKWYu7nL99
	JU0a7oglrrEaMd7tyHEMYKpPPNM9bHS7dxlLcApbQOpPFAPcKeZlBRIc8OFXRFJzVwn3PPPcsw+
	wHKtx9hCvBjmClLzdkUq2U
X-Received: by 2002:a05:600c:1d02:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdb2581313mr121546615e9.20.1797869137453;
        Mon, 21 Dec 2026 08:05:37 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:37 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 5/6] python3-apscheduler: Upgrade 3.11.3 -> 3.11.4
Date: Mon, 21 Dec 2026 18:05:30 +0200
Message-ID: <20261221160531.164329-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221160531.164329-1-leon.anavi@konsulko.com>
References: <20261221160531.164329-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134788
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.11.4:

- Included job IDs in scheduler and executor log messages so
  adding, running, and removing jobs with the same name can be
  tracked
- Fixed AsyncIOScheduler permanently stopping the processing of
  jobs if _process_jobs() raised an exception, as the wakeup timer
  was then never rearmed
- Fixed compatibility with pytz 2026.4
- Fixed CalendarIntervalTrigger skipping valid dates after a
  forward DST shift that crosses midnight (backported from \#1138,)
- Fixed ZooKeeperJobStore returning jobs with identical next run
  times in a nondeterministic order when they were created within
  the same millisecond
- Fixed IntervalTrigger returning a first fire time before
  start_date or now when they fall in different occurrences of a
  repeated DST hour
- Fixed CronTrigger returning the same instant twice when the
  previous fire time was a wall time inside a DST gap that equals
  the first wall time after it, as with a 30-minute shift
  (America/Caracas in 2016, Australia/Lord_Howe)
- Fixed trigger jitter being applied as wall-clock time instead of
  elapsed time, which could move fire times backwards during a DST
  fall-back transition (making CronTrigger jobs loop indefinitely)
  or onto non-existent times during a spring-forward transition
- Fixed CronTrigger comparing end_date by wall time during a
  repeated DST hour, which could return expired fire times, reject
  eligible ones or unnecessarily cap jitter
- Fixed CronTrigger skipping a fire time when moving to the next
  day, month or year crossed a forward DST shift (for example, a
  daily job at midnight skipping the day after the shift)
- Fixed CronTrigger skipping a day when it arrived at a wall time
  inside a DST gap by incrementing a field (as with midnight
  shifts, like in Africa/Cairo), and returning non-existent wall
  times when a field was set to such a time
- Fixed AndTrigger and OrTrigger comparing fire times by wall time
  during a repeated DST hour, which could make OrTrigger skip a
  fire time and AndTrigger hang or return a time an hour too early
- Fixed CalendarIntervalTrigger returning past fire times when no
  previous fire time was given, using the wrong date when the
  previous fire time was in a different time zone or had been moved
  past midnight by jitter, and defaulting start_date to the current
  date in the local time zone instead of the trigger's time zone
- Fixed IntervalTrigger accepting a negative interval, which
  produced fire times in the past and stopped the scheduler from
  running any jobs; a negative interval now raises ValueError
- Fixed IntervalTrigger calculating the default first fire time in
  wall-clock time instead of elapsed time across daylight saving
  transitions
- Fixed IntervalTrigger sometimes skipping a fire time when the
  first check landed exactly on a fractional interval boundary
- Fixed date strings with fewer than six fractional digits being
  parsed as a count of microseconds instead of a fraction of a
  second (for example, .5 was parsed as 5 microseconds instead of
  half a second)
- Fixed the scheduler computing its next wakeup time with wall
  clock arithmetic and comparisons during a repeated DST hour,
  which could make it retry a failing job store without any delay
  (or an hour too late), or wake up too late when several in-memory
  job stores had jobs scheduled within the repeated hour
- Fixed AsyncIOScheduler, TornadoScheduler and TwistedScheduler
  running due jobs and trying to rearm the wakeup timer when a
  wakeup was queued behind shutdown()

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...hon3-apscheduler_3.11.3.bb => python3-apscheduler_3.11.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/python/{python3-apscheduler_3.11.3.bb => python3-apscheduler_3.11.4.bb} (83%)

diff --git a/meta-oe/recipes-devtools/python/python3-apscheduler_3.11.3.bb b/meta-oe/recipes-devtools/python/python3-apscheduler_3.11.4.bb
similarity index 83%
rename from meta-oe/recipes-devtools/python/python3-apscheduler_3.11.3.bb
rename to meta-oe/recipes-devtools/python/python3-apscheduler_3.11.4.bb
index 9facd84b6a..356f15eeeb 100644
--- a/meta-oe/recipes-devtools/python/python3-apscheduler_3.11.3.bb
+++ b/meta-oe/recipes-devtools/python/python3-apscheduler_3.11.4.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/agronholm/apscheduler"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=f0e423eea5c91e7aa21bdb70184b3e53"
 
-SRC_URI[sha256sum] = "cd2fcc9330039a81a5893472ad49facf23a6d5604cbe1d918c835c6de7834d5a"
+SRC_URI[sha256sum] = "057fc1520780346156f980dfb74e67ac37a447f09ae0502d0acf814b2d157ed8"
 
 PYPI_PACKAGE_SDIST = "apscheduler"
 
-- 
2.47.3

