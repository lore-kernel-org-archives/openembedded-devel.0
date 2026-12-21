Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47409.1797848311147727023
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tifJovOu;
 spf=pass (domain: gmail.com, ip: 209.85.215.177, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1905280a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848310; x=1798453110; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FfcGDhsYrNC1FVL5nQ761neIs7hkuCcroWf6fx653Y=;
        b=tifJovOu58xeGlVklMlGJOCYffq5W469PF9JCzGoxskredB5EkcR3zPFc16uaOMyK/
         dV3J2e5EY3Srie0dzbhYpFyYlPbJbM0fejs/WDQylyd39Dc1mL9kxy/hRx0QlabeLmtO
         cKna2tDT/bjQmtQxoBQJXz11gSHlSWUxH9kG6CDTJcBVkAmdr6cQdax1Glv9KLeSL6sT
         4KfXBk/VbwDQR9Sl+DtR31f9Z5agdbbrcj2LMSRZ+dAo83MRjq2374wjYrAefT79pnHV
         MNlLzYpgjAkEnw3pc2xttqCHuEh3Uu33yoCISbJfltToSQsjcqPM86qsZ6VWVmSEdd+w
         eUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848310; x=1798453110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FfcGDhsYrNC1FVL5nQ761neIs7hkuCcroWf6fx653Y=;
        b=prRm3ibOuf0KBAtgtkBkBrplOKOxiuc//53EoTAI9zK+lfQDAG6ppbxN6D+cnRErTg
         O82CLDIB+hn41SJa/srZObfKpdE7DEeXzRGh3VW5cnK5LsmRwouz1RLtahyC+O2zCgTs
         SWRPNWkjPTsWiE5HoB+GdE2Y5ovsVi/Lu+5T4sIr5E/T8q5ofMzdI/h7rRt4Jva3ai+S
         KFDEwh/ZD5QVwfdS8NFzoYtT00vqasnsLvFrI4iyrHtsI+WRUXLc/RCY1mZ23x6etfjI
         5fF872Xy539ekY6I2UkI9CwEbTtg3q+ssUmShLeqMvezZRS7ulv/bhi1MJoT8I9NTzDd
         iYzQ==
X-Gm-Message-State: AB4q+uFdujKCmIDRt5qTztUWo8VlswI/iFRXDxpHPLqJ30csDxm0tfR8
	7nk4VmVzpNvsYV7Ihf7BV0VX+y2mJW4IXynhryy6OM9lfRCBuOIH1Y5AirQdBw==
X-Gm-Gg: AZFdTZfM72Hr+MDtLCZT+JYgo0+kJQ7a8gq2JO0/Yj6GVfc40Qq6JwhW05nAboK+vgU
	dSwwdQIm1jyVEtAhGYs8gKaSdgYkGWzSXdETFlLEzScoWXBv7ldDOT4eSXOBfGahAwOd4/7k2vd
	YXmP9ECASnkOZGlYXYtiOMW2/cFXEEkaJPDZ2BlHyjC98hIp8+nar765YCNmJhJN1sOdBp4vDm1
	bji3GrdS3hnfV5Ne1FJ9DXXdB7C/3rUiDiV9PiwBsvUEWBY33i94CMslpi46ByYCuJrzSF+2+a4
	7L1jHGZIcE4KWMQzYi0SmbOvRf43MsgfnaO/CerkxfOo3KXjSxXX2PcyAcVY+Ibxpc8XpX3zrtU
	4Ro1P7sxRBt6LM5pY6nzNmaqmNXewgrQX9MKWM850vLvIyIvwXaqkOQBdIe6UPNNz3KBDzs0EG1
	l63+fHILnRAqrzcgOGaZvuVf7mjQUJLg7F02RKqtLNl+75Oh88/aFquYR0mWTrd+pyPVef0oIBE
	kayDBRIsTWJD1oRQm0/oQ24ufdiMi2gIQIVuFCFP9fEv3eIl45Nw1vW47XrkS7cDVTV3NcmNQRU
	nzr6lFRtHBaKYahAXkvOZQ2YAN3QPBzpPmMmSkMyx7cAMckywc5OUB4JMFOmfsAnux3sEt8tHY6
	1LN8WR4HgYy1g1sFXI6k6mmIarG3JGM2DKDthhO1sKIp+
X-Received: by 2002:a05:6a20:c902:b0:42f:5df7:7088 with SMTP id adf61e73a8af0-42f5df80678mr1612425637.51.1797848310531;
        Mon, 21 Dec 2026 02:18:30 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:30 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 17/25] proftpd: Upgrade 1.3.9f -> 1.3.9g
Date: Mon, 21 Dec 2026 23:17:27 +1300
Message-ID: <20261221101736.2032361-17-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134748
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security and bug fix release on the 1.3.9 branch:
- mod_sftp: NULL pointer dereference with a mismatched public key type,
  key exchange messages for a non-negotiated algorithm are rejected.
- mod_tls: several TLS SNI / session resumption / PSK vhost confusion
  fixes, stricter client certificate checks with OCSP (nonce, signal
  handling) and CRLs (future-dated CRLs), session ticket keys rotated
  on SIGHUP.
- FTP HOST commands can no longer avoid TimeoutLogin; mod_ifsession
  resets on a vhost change; <Limit OPTS> honored before login.
- AllowOverwrite off uses O_EXCL for uploads (issue #2541).

Fixes CVE-2026-145552, CVE-2026-145553, CVE-2026-145554,
CVE-2026-145555 and CVE-2026-149063.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ee3ac33202530988d49a76fb2f5d68fdc8355b1d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../proftpd/{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb} (99%)

diff --git a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
similarity index 99%
rename from meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
rename to meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
index 7e04874f68..289c6d46e8 100644
--- a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
+++ b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://www.proftpd.org"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=fb0d1484d11915fa88a6a7702f1dc184"
 
-SRCREV = "d06d978448e2f58007873f30ac14ce74873b00ae"
+SRCREV = "d8176df984d2a6dbce8875bc4027de43b0ad2c39"
 BRANCH = "1.3.9"
 
 SRC_URI = "git://github.com/proftpd/proftpd.git;branch=${BRANCH};protocol=https;tag=v${PV} \
