Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12605.1796635064449161020
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:17:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YyqmLBIn;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3560395c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796635064; x=1797239864; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zBCcoRVo6CQp09qlM2ArtqUFu4nvhzsU+xQGG0HyHM=;
        b=YyqmLBInnm9bLY3oU4SKZcs+iHNgSCa2EZi+CajTIEM4JIEaWGs+K2DA5bv+FL0ljZ
         gPjErsUJtQ7hVa0Vwm85PbW5EWRb8OR+VrShC2S/eeZSXDInXMNg5cxqH5lG4tOWTPvH
         oAXXm43BRYkO2ZdRXg/qdi3OBw/a0/LhBIMy5YpAR310VPczXK2oQDaBWCsrYIe+SZMg
         msdyGnLBCtNtjfeODxFXRZ88RL7rK8aeMoplU6y8twgjDdOzf9261uZgLVttf8bNqlt1
         5153s/b4PVw4bOITQLONcIYcdIfTgYQ2/2t7Aez4BwVeQtYNU8xGa8rXENGsOlAHRRLp
         rFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635064; x=1797239864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zBCcoRVo6CQp09qlM2ArtqUFu4nvhzsU+xQGG0HyHM=;
        b=KIDaZGGHw3MzzZcpRTuVyW7ihKMqtMymtz/Ti3oFzAXnVgoxjYZliUrvMwQEfhFfCL
         d/oGt9HkEwayJRaeFZBhwYM9aMR+kmbrCoBheBB7D4IGo7stY55exqCNgDiyz8gw+QGL
         3ExcYQnOKJlKtIV60GYSfN6s5itXRVrKfeWgbEXMrdpB1xBwLjIxt8cSgpgndj7HAGwA
         P/9IZtmHWXzvM+R2qM6LP60S5QrnSB1iPPuhv8e3PSSqW47ETvIH2OgBGyzQWDsJIfHH
         hS9ebFinECWBoRc1/xBSXw/Ync0efVZ+ngXCVpLwpY8hNeVSxvEWyViojN61ZSafB5cf
         4XIw==
X-Forwarded-Encrypted: i=1; AL+hErEf3UW2xqleq8m5y+K7BWyef9Xr2VAssTcqaVQTCJTcZ2/S/52sPTr7TQLQmesQJjf4KFMdjvEHLL6dmk2uDVbaDF8=@lists.openembedded.org
X-Gm-Message-State: APuU4Z/kGU44BwkUaTmsi0h4Hs086N8vo+UA+umJX4UBeq++pw+AvAty
	WOrFcdOSnBq73GWY2k1JAIgnp4b4f8HWwG19u6oCkOSX0UuB0PolDozlCHtKmrlS4o4=
X-Gm-Gg: AZFdTZer8Y2cS1sI1LPp3F+D43CDQK/kv1itCAbAtMlQfadOKZDpugs24PEY7dCRr3C
	Lkkcl2kSvy4lpxGXmDEM0F+Oh9RL+8HfpFWzC8GRhdbLTKY53jft7gldrWTBFBOPUo4MELV+FON
	JkFSJpALOYD8E9x44pZnjCKwLabY3wd5r/UBzdvb9K7c5phYZo7G6Rb+ncMCFtTn3DObZqZGyfy
	/7J9OdL6379VOpefU3tJPSLdHoj2wVATMdmF8LNo8iSxFzqACUjsjtz30//lpFrVb7L9H89rDp4
	2QhqrTemhv5SKI1fh0Ll7GMg53PE7Am6HYVqC+kmhbPhI2wAsC7iXeYnKODSYMw+d3k//9UMBVD
	4BN4Tt6d5B3Abrf/jBv6euogeDHp4ZW7fWC7wE1tS+KpE8TU4uyo2dPlYK3jVGGRAGNVRJdvuHM
	JA5i2UzPc0ClCeXzEf0jOkzyBgDJ+E7XdQ5LAhtCh+waCSRnAcLfPLdpvKxrAbiKpwram19NGhu
	uA4hzJpfwiY9/bHCQe7hjHl1YJEzFpKhLD1zZIce3Zp85Z2btZZm3d2tZB0xiAZhWp8ANRsyyxF
	T/9Xx7c5isOTPGOqfh+5uxoEZd6+OBg15ENNfKYPOqFw5cWjSBIcwA0OStiSvUO5nPwz8QBF7dK
	RvbIn559JNJ98PgCVK51236N77wiJOZEC9XxBjlQO5/twgSQ+a7MJLDm0ZsK5vbJ8M0n1m2Gi1s
	n2xIDb8X46mYyo57vdEShWDNhC6P6FtZjYr1gqAURENw0nKaCwF0wyEx3Zk9T722og0hA3rLj8Z
	aFGnPbb3sy124IQ7Qd4Q9uprekV0E4KJhEwC0yrq4B7zSPk63scW606J0VgKN0sVYQw4N92xqNl
	PhME
X-Received: by 2002:a05:7022:b15d:20b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5d705cc39mr8746426c88.4.1796635063746;
        Mon, 07 Dec 2026 01:17:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm34419967c88.4.2026.12.07.01.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:17:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Alex Kiernan <alex.kiernan@gmail.com>
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	openembedded-devel@lists.openembedded.org
Subject: Re: [meta-oe][PATCH 1/3] fatrace: add recipe
Date: Mon,  7 Dec 2026 01:17:41 -0800
Message-ID: <20261207091741.3768515-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206132627.3617509-2-alex.kiernan@gmail.com>
References: <20261206132627.3617509-2-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:17:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134194
Content-Type: text/plain; charset="utf-8"

Hi Alex,

Thanks for the series. fatrace fails to build with musl, on qemux86-64,
qemuarm64 and qemuriscv64:

  fatrace.c:863:47: error: use of undeclared identifier
  'FAN_REPORT_DFID_NAME_TARGET'

glibc's <sys/fanotify.h> includes <linux/fanotify.h>, but musl carries
its own copy of the constants, and it stops at FAN_REPORT_DFID_NAME
(also on musl master). It is the only fanotify constant fatrace uses
that musl lacks.

A fallback in fatrace.c would fix it, ideally sent to fatrace upstream
and carried as a patch with Upstream-Status: Submitted [<PR URL>]:

  #ifndef FAN_REPORT_TARGET_FID
  #define FAN_REPORT_TARGET_FID 0x00001000
  #endif
  #ifndef FAN_REPORT_DFID_NAME_TARGET
  #define FAN_REPORT_DFID_NAME_TARGET \
          (FAN_REPORT_DFID_NAME | FAN_REPORT_FID | FAN_REPORT_TARGET_FID)
  #endif

Adding the two defines to musl's include/sys/fanotify.h would be the
proper fix there as well, but that will take longer to reach us.

I have dropped this series from my staging branch for now. Please send
a v2 with this fixed, and I will pick it up again.

Thanks,
-Khem
