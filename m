Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28710.1796028409731630970
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eLDkRMGb;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5232046b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028409; x=1796633209; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yipC21kNkLi5MH2nQpLezLxohIY3UQC6pQ1/Zyvzsgg=;
        b=eLDkRMGbB5HdARmZcluvC/wCx762m9CJcTjZjWin4TjGv7Ypkh8gv9vO5TKqa6VvD8
         +iLOmAPLjYya5DXtmAb6pQJg8tbSGazkL3YWRiHISqx6me2JV85OTCPdc4ksqllhiBLI
         H/9+v1J6gqsKbrR5pJCjcYVyRXyPE5vcyCXWwYMWa3Q6OR2cv9sWB52jXlbTWhIT1BMt
         s+uEysCJOYWVWS9zCc7EfIJZ+su0NtEq0TavXevs8v1DeWFu6LRO3tMrzVmnYiK81w4D
         fDSwH5vtkublRU2yAApaVACwUQZf4ivvvLRsO81jkLGd8N3WZcroNP7wsrz6OV9gd7X9
         ofpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028409; x=1796633209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yipC21kNkLi5MH2nQpLezLxohIY3UQC6pQ1/Zyvzsgg=;
        b=rSC9hQZofuS1HFsfmTaBjMI2muFvkluuy9GJJQfcudGyTSAGb2zaEoS/ZHVhyjgptl
         8xjHx+fclrGMygnE3YyrKdb/ocXM1aDA4H+p0L0cNuznvmYF5/BBQQxihojVq0XJzPNr
         60Xllabw2JI4kOi/g8v7OC8ELNlRno37ikqe6bfk1/XK51k5IIYiVXy9535WeS9ReJJN
         FAW8eGC6o1+ZkvrgMoOxvad/K4XNXZgAZVToxs7KJEv8hno8O6Wx/Ee3IsnXhKfMHE5P
         lZFT7DKMICNw1pxZIYQ/fSLM7Szl9vFqlFi+NwQ1jCUCl+5p2Eb40ouC83RXShSLtFaK
         cvJw==
X-Gm-Message-State: APuU4Z8cdBWzXVLhtfvYW49joHNSYapLy0jPuVVhnyGFoVlLL3Wch9it
	UNIEYhPsmY9T1+SX/qVQhGgUJDD3funiUUB6gcyNNocxtUZ8N5G/zH3zZUamRQ5S
X-Gm-Gg: AZFdTZduEslkTqLwf6I0BQOuVmXxrnOS+hMxMbRHXt1UdKmRbwqWbqfjFbgcYTDkrEr
	VnEdy3ZKTglL2FEo6JKkcoayFCFdMPRgug3W4ozppImMvvUdT9UJca3gRrU8BBuEoypW+HJqMSX
	U5P/XUL8/eogBoIVecO0ne/nnO+VhwlJxQF3XieWC9mXXrsZyhktaEkSJX8KSOeghZycKJKw4wl
	GARA2Xp1FgnBOahwsqvgxw3nJFK8QnIgFCHdMdMYPqkHT/u1KBL1MWG9P3465/owpDSAMUS8fcQ
	Er2Zh3iNfHadAM/Du2dtxRfSCXp2BLHoA8xgVwfYFFK1jBAdbaik/TSME1D22JQUvQjztKGdRwt
	jkejKhKk6uq5Pol5qYK98qUZAEn6+g0z+VvR4+7dIRYrkTsDTJB+0YaifJI7RDg7AbLv6c6aTsi
	yBa+Qyk4qE8DjrdnrVB2LSWprEeHppaJ97+sF6ZQNUGOUuaoKe6UYrtE64oKD31K89jK3DcSio3
	YOLBQDnSkBytVDerDGqpSdn62A/9H6uO+Zpz3DhLIvlaJr71gAlIdEPfQ8BZm6YzrcbrDO5VLI1
	anMBmsmZVx3G2ReMI03WmgdEUJU1DyARce4sY1Ib7WikhDJIheCpdmTokq5VzzpbnXRQ9RhoWbr
	OOK3Pt8/L9Yd2G16dHLOdQNiqvj2OW7sL7A2CZ6bKoEruOPQc3Sof0+X2DCQWPuca5S0+rsLF5Y
	5PFJDM6apa1IOyc64dxzoHsxds9P5TWyhmXzpO23CxB3mtxwy+WxVBIbfte4mUf+1/ZibqwBHOB
	wxQ118P4uUw5Q6u8V8FcUCf/ASkq2jEsAaTrPbFJ3eYXuytp3QtBa9JqE/wLu46wr7gi6qYFOYn
	cFee
X-Received: by 2002:a05:6a00:3c92:b0:88b:7712:6e21 with SMTP id d2e1a72fcca58-8c87c48411fmr31840768b3a.33.1796028409002;
        Mon, 30 Nov 2026 00:46:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 02/72] ttf-lklug: Use the upstream tarball date as the version
Date: Mon, 30 Nov 2026 00:45:33 -0800
Message-ID: <20261130084643.1500716-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133439
Content-Type: text/plain; charset="utf-8"

PV was the Fedora 24 package version, 0.6-14.20090803cvs.fc24, which
the upstream check compares with the lklug-20090803 tarball and reports
as an update. Use 20090803, which sorts higher than the old version, so
package upgrades keep working and the check reports MATCH.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ttf-lklug_0.6-14.20090803cvs.fc24.bb =3D> ttf-lklug_20090803.bb} | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-lklug_0.6-14.20090803cvs.fc=
24.bb =3D> ttf-lklug_20090803.bb} (100%)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-lklug_0.6-14.20090803cv=
s.fc24.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-lklug_20090803.bb
similarity index 100%
rename from meta-oe/recipes-graphics/ttf-fonts/ttf-lklug_0.6-14.20090803cvs=
.fc24.bb
rename to meta-oe/recipes-graphics/ttf-fonts/ttf-lklug_20090803.bb
