Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26867.1796175472954259712
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aY0PR8PG;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso6351126eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175472; x=1796780272; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=93eOonOLZCGvrRkOxkZqSt9t10+kXR3Hc3Onoli8M44=;
        b=aY0PR8PGfFi4MhkGFUnpG5Bd/pqw0FbRIlfxTn5hFMaWhJjqyE9boYuv0j4kfwxc1r
         0l5EjM5XRW9KLgev2jGe3S9xaloyn5AnFh6qposjusFa3HoyS6CO2dEFwdhZYYa+tiRa
         MTFX68dyxp7zWSibvD+RD43KBxOT2oMGpXvhKzgIt0CQbAtBPeuLg3lrhqgePJRrRbIR
         SYm1OxvDaxwC/8GW6kVx4Ewv8ukNz7U9mWNFNJWv+8964Nyo0tXdJpX3RZonJYTeTEzT
         w/uW7PiZHLP2t5FJgUgIFDKkgwFCpLRBCDj4QvWB6DXvBiZYUuUF5vgihMKnqfrM+3cl
         9N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175472; x=1796780272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=93eOonOLZCGvrRkOxkZqSt9t10+kXR3Hc3Onoli8M44=;
        b=09vxUdE20cnAEXac7EZCK8zgYNcj9OgoKxeeWv/t5Pep+hf+8P1otlgIv3byxoBBvl
         4MwuyU1UCNqA3fuIZMt4PDk2KNsvpZMMzKN7rosaBCeJDVWTST7NFXb58S6wUZlji0DK
         jhsloi6KNSVYumYvD+zTMKL0evZNMHEP3B2nezGLA1uC9bOdNwKjGg1eHSZew2auxxyF
         lqDP3Dq3c2strH1s48D76EK3NQ7MYsdwUoZnxLNLtE0LESGfGLK7qaYl+w7WJGH0IrKb
         tVleTKMWLHaTvJ30UB7xdv8PUO+a9jYVo8xjBizBmAbEIZMDJBRybP6jKh6uwTgiiGB8
         sqUw==
X-Gm-Message-State: APuU4Z+iqUZQO/FwoA3hax1DXF6d78JboIOKjNgcN4447ZWV2x6afLCR
	MUXZ4Sh62CPtv4yxbM7rKIRJQv4Cmynxyr+gGV7cJcIfwXneaHxG5731DPAZXFoi
X-Gm-Gg: AZFdTZfDljBi5gEfT2fwzGCfybBLtUdWjCrmZoq4ikRKffaRG/oQnCLMIjiG5IbjxD5
	oC2uTDByWcs5AgwVQo/KGzjEkQz4rhYrDlDp2rae9efKo/n3jNPygf5zftt0/FA5HvFApn7CAcu
	HFYARrBeAyxsFH0M3YEUolJvZy+/HfNCIwne8MWv7NYJNnyTTnVtPBYy9UKpnZi+npMyX9UGALn
	IgI9L0DBNBdRzNpP4g9QvQsTlwAVxQQmZsnBl2A+fXCVkgCNe1ae6xyOMP7XliIUnGgjoZK2xnF
	QZWUYmIlrr3x63S4EOW4dkPFskqBaMATfOP80WtgNj/sRw3hymIHCxAUaXmh66O2rwnH3A4hbiO
	Av0uQf3OCcuwYZDsDQZACQ8IGLhsUK5JihwlQTu1JAOX5lYb0QcdszvQdinrqEdDH98R0ZpJqkp
	+0Y5XaI2zv4SiZF5eucbrltQjmUbTHNJlShvD4NnrhXlt4ZVYTXYjbbgKrzbj65z1CRVA3jf2wn
	xHio5Zjim1IP5oxbiejhTjnmv+z+mnq+4hq/s5MzK24U57OvKZBf/2gOFHNb57ka6E7nnNWeWHL
	H5w9BJDe+Y8s17D+HXVNGjoEHpb/JZGnVQOYWWq+vF/sdyj/mxYZ0Mj9KGBdt424EzgZFpK53y+
	Fsd9oTc2jjHIqY6Ii2qiQCKY5gTLor4NlotAQK+PaAv2udlwrmnZFLewmZtOG7HroRAk1bRhYaW
	Mn3vTfCPPrta3faq8YtqznIbZrjV6dUQgNg1F0hmbM2lCVP9sy61ebLM76N23rjhg3C9xRxClPc
	Qr/bjnxyHUn26Y6/2Hi1ogScDZPNXAXi7NpCTWEy4wRJConHYyYLtt5VMiAvFucQCqwMJBjbfXQ
	3SUA
X-Received: by 2002:a05:7301:2426:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-386ebd4c5b0mr16008322eec.16.1796175472289;
        Tue, 01 Dec 2026 17:37:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm78252186eec.18.2026.12.01.17.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [meta-networking][PATCH] pgbouncer: add recipe
Date: Tue,  1 Dec 2026 17:37:50 -0800
Message-ID: <20261202013750.1713469-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201201715.7-1-bbnpreetsingh@gmail.com>
References: <20261201201715.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133797
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:17 PM Babanpreet Singh <bbnpreetsingh@gmail.com> wrote:
> +PACKAGECONFIG[openssl] = "--with-openssl,--without-openssl,openssl"

Without --with-root-ca-file, configure picks the CA bundle by probing
the build host (lib/m4/usual.m4:481-495, "if test -f $cafile") and
compiles that path in. A Fedora host gives /etc/pki/tls/certs/ca-bundle.crt,
which does not exist on the target, and the result is not reproducible.
Please pass

  --with-root-ca-file=${sysconfdir}/ssl/certs/ca-certificates.crt

and add RRECOMMENDS:${PN} += "ca-certificates".

> +LICENSE = "ISC"

The tarball also contains PostgreSQL-licensed code (src/common/*.c,
include/common/*.h), BSD-3-Clause (src/common/sha2.c) and BSD-1-Clause
(include/common/uthash.h), so LICENSE should list those too.

Also:
- the only startup method is the systemd unit, so sysvinit images get
  none; upstream's etc/example.debian.init.sh could serve as a base for
  an init script.
- the installed pgbouncer.ini points at auth_file
  /etc/pgbouncer/userlist.txt, which is not installed, and is mode 0644
  although it usually holds credentials.
