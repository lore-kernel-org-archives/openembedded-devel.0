Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32817.1798713022524030279
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 02:30:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cRuMuygH;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so13948076eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 02:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713022; x=1799317822; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tV/cAgIPIt/TVlUJaMZt7RRv/NhJUd/vTlS7glSf3aw=;
        b=cRuMuygHOHtZvhR4g++fraPJuhWI2EZLnJ5JpZ8Zzd1Tplk7MUDztVEQpeM6VsmIL9
         T/u+i12aqFHS3i/UmZZ7BmFWqR0gN/3VpjOvJoi0IiULPmfc+Qf+FFwdg+dR/UhAIPLt
         LFeqqcOBK3VR1oSoDlwr5QXphMwoaAYgX2/H0HqsA4tQDDyMwcgO1MaEfLHqVIxwXz3I
         EwLQDuG5YYupMiz8NZGJ2R16223DivE+oMySUH3xNSscDL8tIY9Kmwtmoo+Hw/pJLouY
         QP9gRLw+75zcA2GgH7j6PvYx67aSYkljkIUTawdn8OaXIFHywBmyFjdL002En2MpQ1+o
         qqGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713022; x=1799317822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tV/cAgIPIt/TVlUJaMZt7RRv/NhJUd/vTlS7glSf3aw=;
        b=X1km/OKC77y7QaGPbK4eQl17w7QJsZJ5zIO2G6Bn0WhJfwH9/yOX3iu3HRYroH4eOK
         jHm5FmKcENb2t9dl2nBHXzLyQ3kaFEm7+EZoldpBNHUsTqRbWogMEMIbZusXsPfhktt4
         U8mTP6MmTjokuFYfvorHZ23w7gBHWhDnSXAOGqRvlPEL/hZ2QQDoyADdMHqvT3QXEpOj
         RkuGultjoyTqk+dD2a+DBwDc2CsF86uVb2BrscAo40v7aBMEgAGlpBS+59QqflfSqnEq
         0U2g57NmKjSYXa1SvWRZAIW7Bc0kSKoTpe/eriLqQuxsjIKJE+7EQX/FOHoVnMP8909g
         54nw==
X-Gm-Message-State: AB4q+uF6l0htFOIBS0c56Vrzq569ipAz0WbU7lDhmpnNd1qJhezvV82J
	f6Fe9xVrKtR8pyPIfH4P5rLWjx6NUlOElGrq9olzD+qFAKKzqxH12Euf
X-Gm-Gg: AZFdTZdz2kh0jdYlzgz4BhmdTF2HdHO6vkIJHTNaFysczZJIpvhLMQ1C5ltj0g8P7O3
	dLXnJQjYh6mMdrZS4aP2njqSSDz9Ckmnt8S0OZVA8eDJgsm0fk7Y14zNnUoYhpM58xncqWJS5Vz
	MH9QS4MgWlJP7a41pVuiudGc+9kI0POKo4WnozO2A/DCzJWOzgCgrSlWXvb/h2uQ9bQ5KjdYdRv
	6p4gJVPRf1rVGdMYzmdP3A2tk2UeXd/Xc1n6JbkvS3bm3ehWNvcoIXNYZyZVQNTXww+2qOfMibB
	uZm0RLjH7ODf9U3rAgSI5+EpN8ok6CulsDyBUOb3Tv+CyeX1QlwN4j99eANsb/CKtYzj8eNYN2a
	/dGVIRj2yo0qLrlBlykfu1yQ0A9l9+F0cFDwM+94ABUN1Rwsf9Nvr1HVNiYYOdqgx3/QCUspmIB
	nZOn9/CrQlKyqRMR/rBYiL3hwWcr+3lfXcBwqVgwxmQHeg0qW8l0X9y6AJMy2TM1MPQCtXgSsWn
	bdCEbXVeiP7HJXNBn2zr2E+6kVwDawMdDN94o/Yo3lujUAFDRYY3mBtd7PkpHpLlIrQW1OXOZkU
	QcNZkrvrk7ZPgEM0TTo7ECvPOQil8aS5X5vbBjLN74d+UuAJIA/w16zQCsC8BPAaC1lXT4nkyt7
	zw79v1JS1y/2iJOGLUVwjAahf1LN6wSlxeSIBSDXjeVFVbC/ruxYRe7WWbiQj+H8wyD7cixSmYc
	NuAqAZ5oFAbOMFU/O0A4ECy2NsDlcz3lwMMNsxOU9oT1CKMm39Eru+ARWrdZg0G6qVeCXyhp2dA
	/60D1eufF9Lppjuud1fGjSNSbdKjecgRE8D/92Z1h2+03+DyIQ4LI2zRzng//D70MieQaYVRQBL
	X5s+QZCcItgkRSn7yGRccETnjKUPNN/bB6aw9ZA8+yvllUY=
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr37867520eec.21.1798713021778;
        Thu, 31 Dec 2026 02:30:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm77055214eec.29.2026.12.31.02.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:30:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Ankur Tyagi <ankur.tyagi85@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [oe][meta-oe][PATCH 6/11] remmina: upgrade 1.4.43 -> 1.4.44
Date: Thu, 31 Dec 2026 02:30:19 -0800
Message-ID: <20261231103019.3461797-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231005812.2017834-6-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-6-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 10:30:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135199
Content-Type: text/plain; charset="utf-8"

Hi Ankur,

1.4.44 does not build when gtk+3 is built without wayland, e.g. in an x11
only distro:

src/rcw.c:5767:6: error: call to undeclared function 'GDK_IS_WAYLAND_DISPLAY'

Upstream has fixed it after the release:

https://gitlab.com/Remmina/Remmina/-/commit/06e622c7dcfcbc97b598f042181cb033c3023e78

With this commit backported it builds here with and without wayland. Can you
add it in a v2?

Thanks
-Khem
