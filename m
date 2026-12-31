Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32068.1798708456858802663
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 01:14:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LmjE486d;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so11961067eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 01:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708456; x=1799313256; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tlj6knGnbpA3q2vIz08ZpmLtKUW+3+LMUFORvoIUvvo=;
        b=LmjE486djwFW1xWXEdYNTxH1ShFMjTpUOXjNrqGzNWOlquT+IxtpS8sgBzGYZpaH1Z
         bGQYRMdaB+4CnzMJBl1c0kcI6LPEvpduyZPBE2tpa6t0DuENnVP1YICAcI+qUfkA2IXw
         B6oB87zn9awJ9Rc/tg+x2z9Y4bOSGXv6qg0lCnUDJX5xzeKng6nNp77+nsC8K1EDX+zO
         ex8iqEIGxT8sj/ov4OY/hdjjJvvcyWMblGUsQDRIt6nQFaAy8BQyGaXcuk93VNSTtChA
         niy6b9t+XYamwqKnFNXm2AnP2yECXpyriHYfud+1y2FX5I8534/A838eDHrEX6DoGWCo
         Rg3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708456; x=1799313256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlj6knGnbpA3q2vIz08ZpmLtKUW+3+LMUFORvoIUvvo=;
        b=p1/zSmYOvG1HGVmv45OJXdUc21z/0D2XVg2d4vWnQEP0WMOrTTAyN7cN7bmTpAAVPC
         hyZbiVsUt5uWqcP3dDzcGcC+Rquua7RPe32L/8HJk3YJfGAvOuYYm1uQq6YagdQzp5D8
         lSPuMUVDnAd8JG1EyA1msBtvZsChQbdepyDFuqtBWTm6zqPHTWYXoulV4fBk4NwKZz/G
         st7u9yv7ZvlrQU3WnUvWDLluiYWMO4Y07KJHuj1/z+xGXdMXw1Xsfy1plvtt135P7oZ1
         Snz5DDC4ZnxOIC+RdTs2XIu55+F05WDHTwnODMq7d6sXKqeNjLnQqikVDLPMcS4qT+JC
         393g==
X-Gm-Message-State: AB4q+uGAcIsu5wSeN/ObiLSeDwtTJ+p2cvxLroG+dFyV4WjNKYYnLrnv
	7JXgzS/H3wTtQVU+kxzkrj6QIUioOqAK39kVTYNRzod1Tj5XlNanXzpx
X-Gm-Gg: AZFdTZfh5irQ+2Z3GQC9HOIyhujOmtN/74nNzquBUrROBQB9a1UAEz2xmaeyxQdMM7a
	DZwtxJE/SF3Ljr5EHhytKoZZxEVRu2+a63k8bbnp1vJw2VVmiWgETowKYV08xN/wn5rVTuaBW4x
	rIHZViXcd0TdOhwVQ3ozdGxPz446SGTDqumbvK8+aOJjFXBpgV3HMXuKzRvdK7BIK6qlQ2Ts47A
	EwupyKWO1e68vK7W2hJumY9z9E30VsefKeZUZ1IZr+x/86T+JzeGFLTh+CQo6dheJVYnIjOs86H
	nNtxXZrBc0VRo+ltAeByvAL6xvs4Ulk8fYCAD+K4qeED1khDzdOz1l4ZIid+pruP2ID2pqAVbjP
	ffMwKFYPh3QGjxMSp6YGjaEBLrB6ywd60idG1kJaUqmchTYQgehH3qyOVSylxhYjLH4d/dhxzdM
	TQB9qn/hTLloO19zAUPwHxQNHA736PipAWlHW8Pz/KLh+QE4DM21YwG3j3qdsF28PGGEa6fXw54
	EO6b41PULxDvr61ga7oq6K6yYHprPaVpTiZDPAGmMorbEMMpFJFe5lQ/HKD8pWMHrYAiw9Nmy8w
	KzeYzmE36DmHeF+Ftuh/woMkkeBMnNaFUbgimpzwFB3HSAhZDisCsgCx2V3OgYwFQy+tSAhD1kY
	6yHmXIxpXHZZYinw4fv1TJbjABNt75DlXlMoL05O8sCy/G61ZA+xWMQQ8KXcNPdbzLUi+1LfXbz
	fI4FpwJ4MzVeMxiY7q3ufwSY8xFX6V/XvcPtcV5B33YIGlTvaPd8kXovac8bE5r00n9XOL912iu
	pWrstq4Hc2BvZR3rgPk8lPjPYkfGmIn/J+ZoWfNGJTkdYxVYDb4clhmrAafmpzDI1pyk88Ue3l1
	wPO9LaowyG8Rb40iT1r/unEkrtc=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr43250766eec.3.1798708456058;
        Thu, 31 Dec 2026 01:14:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm134908397eec.24.2026.12.31.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:14:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Ankur Tyagi <ankur.tyagi85@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [oe][meta-multimedia][PATCH 1/11] gerbera: upgrade 3.3.0 -> 3.4.0
Date: Thu, 31 Dec 2026 01:14:13 -0800
Message-ID: <20261231091413.3434229-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 09:14:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135198
Content-Type: text/plain; charset="utf-8"

Hi Ankur,

Thanks for the upgrade. It builds fine here on glibc and musl, but two
things in 3.4.0 need handling in the recipe:

- INSTALL_ICONS is new and defaults to ON. It installs about 64 MB of
  container icons, and the gerbera package grows to 77.5 MB. Please turn it
  off by default, e.g. with a PACKAGECONFIG for it, or put the icons in a
  separate package.

- CMakeLists.txt now looks for OpenSSL quietly, and enables
  HAVE_RESOURCE_DIGEST and links libcrypto when it finds it. openssl is not
  in DEPENDS, so this depends on what else pulls it into the sysroot (curl
  does by default). Please add openssl to DEPENDS, or make it a
  PACKAGECONFIG.

Can you send a v2 of this one?

Thanks
-Khem
