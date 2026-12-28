Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25717.1798440295718196530
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VhOshYJw;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so6630796eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440295; x=1799045095; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YNXdiZ56yhRdzYIidTB5mD2qdSBqjSC2VVeLWeFDezc=;
        b=VhOshYJwTmVUxPxwIdONmbA4Aj4BoLSWbDiOCYWlmrNSqtHREUUCWbM7cfSBGFyVDP
         XbjsedNXdpmZ1gVMrpjNh2w/Y1lg+7t0p4il92ch9MVmd8EM7JXuLNUPDTi02zJcpaf+
         uljxOqDtB/swMoQvXZJPvw18r7tfm0Xe40vFdXeghjuAiZcshH9IWrBIhlSWJ1YUrhna
         hoGEkDGLp6sDnvXglrS8TuFvxvk85hrnDqkFVKbi69A3unlxkpghjgO5Ro8VCH+NoMAM
         aR86JwPJcOSt84Pe8Y15ZyYHOvWMv3+B1GWLx0qZoupH9vgaGy5bEjLonozO/QPItlDh
         AOLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440295; x=1799045095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YNXdiZ56yhRdzYIidTB5mD2qdSBqjSC2VVeLWeFDezc=;
        b=HueFyYz5b0bfl1h/TYi34+Fe98W5/XM0AKBC0PcAloG8zIF5HHfQ4WE48RAfpE1PDV
         oreOWJjljUiw0YWSBvIxpCH6boY2yKowtBPt2CwQaPF+xLYr69yc3odopqXx9XavsVCg
         0Itxo7mqfyhmoqWuiSFkXYVgTWJqnLce8t5K9yXA45XVO49lxoCDrsKHjp9/26yCnG/b
         Xef8DMRLid/lZP750Y+z3+zWFTs7EJB2F7Xvua17BnrjzfWZyhYaBz8ya3//7m4cB2Oq
         i1SpYRDjItxKSMV3PPWZBUfzFhzL0APTYKAos5h0TUyqt2+XjBU5hzSxUzz1Rd6uSV9M
         d8yQ==
X-Gm-Message-State: AB4q+uFU4Al5EOdJs3dtJmrK01/Jy7Rb3ZKL2qp2xqG3nI1lIjZsm2EL
	vInqsvUVQeCS6pw31m4rR/T2noDUp17FWQTDUV5KCBsz6fb5ud9rCy6z+zBPxX33VKo=
X-Gm-Gg: AZFdTZcTYTJ54VxmgRmlbMmRy5y/vdZDtIgnzE0WoDshxrtfZeNcGEGNZyiUKqS9leA
	JR5a3XYwswzoPK/dDmaduII4xsepT+tGJJw0VmCIbr7LLV8GFzQVAAO/cPOVtrMS6vZBnE0OFk2
	bFFhPPIRHR/LqnorccUNbHI0D2IJIFOUs+Ll1uEyX5gLdSrY0KjesDuXpyxdhra21BWtzhKLyUu
	QeqsrhWJOw4574/mTPuFilnftThzBjXNCKjE/cdmFTglzv7A16PqKl3fMcJAIocWovJOkMOXDpt
	fUyDyIuevcP5mCajkIexYz1+eBTmBvPmigrlHW327hlauEx4lbmo9KuLxKWUg6Q3v7biDRYc/42
	/JX362oktr2IXYQw7e5YHGj3sVrmblMsszwgVSjKNMsdrcQM0erJGWIxAXDzpNL65z3lSS4Cc/4
	QUwtyPskICOPR5FE7F7XYPIQ/OWJeWa5BHWggv7MUvN7lCrTES/lOK8Pgi1h5o6DhSDi1GarCia
	1sVaAD8vfjKNVFrry+UIlF3qEQOOpzxAUHBNGh6Cb8MY8b/wMGtoNA/NzF2iaHiD09wPD0mmFOW
	7n7pn1A0IA+pw9lT2Ng2ektT/KEcTpAGb3j5cGfzVoDBhnxz7a7TNiOv8xCVJSu6OYHWkMwnNEU
	jvkgQ0wo9ZamNpv270RatJXCi/2FwaXdeAxy48014Xx0s6T52X2WfxxKaVKB1Ig5d1G3SMay7/J
	ZsQoaxhPF3MzUM5skdHSJfrj+W5C9hKvT1QIjKt4jUQH3I+CXk8wX0hd4zM8xTU77EzsGagfabe
	19kVDOMOibW1CZoBFdeUI/9hdl6rPt+2zpMmurmIw6uqWorlS7GnZsmHjE+N82XCzSNLOPavsop
	v4D02NH4cVPl6n4xw3jwSi/oeQ==
X-Received: by 2002:a05:693c:2281:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38b18231599mr26297754eec.10.1798440295100;
        Sun, 27 Dec 2026 22:44:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.54
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 05/19] ptest-packagelists-meta-oe: add five passing ptests
Date: Sun, 27 Dec 2026 22:44:34 -0800
Message-ID: <20261228064448.1120267-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135096
Content-Type: text/plain; charset="utf-8"

double-conversion, hiredis, inotify-tools, magic-enum and memtool have
working ptests that were never added to the lists, so CI did not run
them. Each takes less than 30 seconds on qemux86-64.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 1dee904177..b4c6f42651 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -17,6 +17,7 @@ PTESTS_FAST_META_OE = "\
     conserver \
     cunit \
     ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'dbus-broker', '', d)} \
+    double-conversion \
     duktape \
     exiv2 \
     freerdp3 \
@@ -25,9 +26,11 @@ PTESTS_FAST_META_OE = "\
     fwupd \
     gcab \
     googletest \
+    hiredis \
     hunspell \
     hypopg \
     imagemagick \
+    inotify-tools \
     ip4r \
     jemalloc \
     jq \
@@ -48,7 +51,9 @@ PTESTS_FAST_META_OE = "\
     libxml++-5.0 \
     libyang \
     lmdb \
+    magic-enum \
     mbedtls \
+    memtool \
     microsoft-gsl \
     minicoredumper \
     minizip-ng \
