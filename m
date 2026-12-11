Received: from mailrelay-egress12.pub.mailoutpod3-cph3.one.com (mailrelay-egress12.pub.mailoutpod3-cph3.one.com [46.30.211.251])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11931.1796996069635894245
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:34:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootzero.one header.s=rsa2 header.b=lozckCeE;
 dkim=pass header.i=@bootzero.one header.s=ed2 header.b=feh3s6Zr;
 spf=pass (domain: bootzero.one, ip: 46.30.211.251, mailfrom: thomas@bootzero.one)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796996067; x=1797600867;
	d=bootzero.one; s=rsa2;
	h=content-transfer-encoding:content-type:mime-version:message-id:date:subject:
	 cc:to:from:from;
	bh=XL6bazoJxjXAgaUNp4dn0ngiAlZpV2RkHYTROSUSZvs=;
	b=lozckCeEw3g0W9HO4iaQir5zkV6qWdjARdERFQQkLmYfv/ItttUEZqI7Qyb4JjD1nN0GKLXfZxSCe
	 5gz70mx5C7oz9UPYPGPsYYLslz+VFKMfBPw37fGx3H56nWsRFR2SlWewLODGvrXeuZU4IwTh/jp5Gu
	 GYXInQGVWTk7XJY2PSaoeZRitCg4FvJ8f7R867dBJfAGw+H8E0+/4mHksL4ksYLQ40zBm+4O6Ym737
	 Dvxr42VTyVC/ABX/j4sxV+2KMmyVRM7xHPRaRqWIWCkYrzLFW4vhcQlqnx+sH7DUvrHJzzDaQXX8WZ
	 7dcgUK4r/Q+CYMgXHEMb+H9txHGDNOA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796996067; x=1797600867;
	d=bootzero.one; s=ed2;
	h=content-transfer-encoding:content-type:mime-version:message-id:date:subject:
	 cc:to:from:from;
	bh=XL6bazoJxjXAgaUNp4dn0ngiAlZpV2RkHYTROSUSZvs=;
	b=feh3s6ZrBGA5qTudYTagwJbolhYghtNVddcO2VfDPKpVx+P+pwHbDX4s4EQSneTECCCT4jTxIVTNl
	 eBQ4ythCw==
X-HalOne-ID: 92f088e1-f567-11f1-941e-c96c54b4d3b1
Received: from pvs-thomas.pvs-electronics.com.local (d54c7ee8a.static.telenet.be [84.199.238.138])
	by mailrelay5.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 92f088e1-f567-11f1-941e-c96c54b4d3b1;
	Fri, 11 Dec 2026 13:34:27 +0000 (UTC)
From: Thomas Vandenabeele <thomas@bootzero.one>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Vandenabeele <thomas@bootzero.one>
Subject: [meta-oe][PATCH] syslog-ng: use /run in the tmpfiles.d drop-in
Date: Fri, 11 Dec 2026 14:34:20 +0100
Message-ID: <20261211133420.3926393-1-thomas@bootzero.one>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 13:34:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134343
Content-Type: text/plain; charset="utf-8"

With systemd, systemd-tmpfiles warns about the tmpfiles.d drop-in at
every boot:

  /etc/tmpfiles.d/syslog-ng.conf:1: Line references path below legacy directory /var/run/, updating /var/run/syslog-ng → /run/syslog-ng; please update the tmpfiles.d/ drop-in file accordingly.

The warning was already noted in commit fee1274169 ("syslog-ng: upgrade
4.7.0 -> 4.8.1"). /var/run is a symlink to /run, so the entry creates
the same directory; point it at /run/syslog-ng as systemd asks. The
volatiles file used with sysvinit keeps /var/run.

Signed-off-by: Thomas Vandenabeele <thomas@bootzero.one>
---

Notes:
    Please consider for scarthgap as well; that is where it was tested

 meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf b/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
index 32a7953211..e469fe9cde 100644
--- a/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
+++ b/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
@@ -1 +1 @@
-d /var/run/syslog-ng 0755 root root
+d /run/syslog-ng 0755 root root
