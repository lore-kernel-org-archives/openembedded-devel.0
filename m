Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26435.1796172803949509891
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 16:53:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CjTdUlT7;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2340906c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 16:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172803; x=1796777603; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0QLbtkz+d3EEc6eTXjuB8qfD9JKR+VvWxM3TEeMTlAs=;
        b=CjTdUlT7IkXmRUWBGmMJ2It7w9Ps+2KO1ZourH4vvW1L/HUVDA4C2FePe53VvBjUiA
         4ee+TKshQvt4SNtTSLjds8y3cbBaBN7aamkjRHQJXfFK6EaIlFJi5vEPhJmEBXuWha0D
         XWpimcv72FjV8XNbDiHrXFWRN5nB7WcGEXlZN4zyZkAaXdPT6T/ojJxvhg23rPjUVUh4
         aDLfRcjJJkmE7ApObudhrHp+pWwktAPlRXKGgi9uZxlcwTL+wO3SjLNGUW0kNVOdCqYA
         P7RzVMOKE/vF15s2rRqFh7Cf/qW2CxyK9MSFZKdWoZs/4/DaE3OgS7Xwudd0yQxoJJ1u
         52ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172803; x=1796777603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0QLbtkz+d3EEc6eTXjuB8qfD9JKR+VvWxM3TEeMTlAs=;
        b=V6qGyH4VSpbEhxvhnMqf1MLbKf7FrSoKntcYUO48vqJC0ARuhqhaK+xMkNmX5cv4Ia
         CeZO5RjDo8dMHzFE/5z2P+ufZKekGhAGLOgGSq+uGnUZyoF7kUfOCaPQ81xl8HwxN3z7
         Ojq2ey1CHkSl4Wi28QqEZpxzVQmfnAUyPUUDf3bpsaUaoBPzZgy2XUieIE2dC7XHnkSC
         MkcwzKkDZbCHwwAqyTovjT7H9F3eFz1znaytbWkVWGZGRWjPwYBrNj3+jPVUoSuspaQd
         rbsIuAxfjodXY4vqHttsmHbOLNaX1r9j2vZDKejIZRwf02NB6JtiD7tbCnc2Lwf+Wlxx
         /ZKg==
X-Gm-Message-State: APuU4Z8gXpsacVNTA/cRsayZ4EuiDc4Lg5Jz1BC3uw0A4o/75pzBTWEl
	RvJw6g4FckW1cr5dXUBqzm1GfC3HiwON55LyuYVQvhzA1qH/VqzCM8Bt98ewOB4U
X-Gm-Gg: AZFdTZd5C/5EA0gFkA4Ou9NSuavTUGStHeRNYR1VUcZQRQ6MIy4RxrZNngrEneHfjbp
	Ww5wh6OqyaFHJ2qPiTIpovDfxQkeWG4ffjhGvqMDCQokXXktXx16mQRcGO12Zqn41uY3/H3M79n
	bGnrrcerTCbZk6LJ8dP/SoZL5nxoTyhtFRpjaMYps1wsyQrwJkGXw6BFm3eKfnyvVdhWW6wW20w
	YMoX6GOHkNHMxOTaE/AV3XThFb0hi8zKg9pRLvjsQUXreyi/REX4QYlpAZsq5ofjTl30dvPnvv1
	nl8DnQPdiMLc475OUvbgAWwAejcXuBAWQ7qHruSvQLy7yTr86oUCNEBlE4Q0HR29LNdm9fPyAyl
	uqg4HexNILs035ppygk6lNY4GLQ8cmAVqIGX//e7oxsFU8MLjV/Me762cwjPRhKoPt/3Ap5dAjK
	qljMmAl+1KMY6PxJI0FwVDAFbTWgymxTlDeqUspl7OI3RO5BflIQvMPh4FhD4nuDhhM8jAOUkKu
	CJ/e9iRGys/EeENS3U8rgr7NLxutx734RxyooLKmHQ9bcu6Z7cV4qvdlIG8klWEwZx7BINiCLsj
	E9FAmhprHeqlOXomzoGZURJ28q+yag1pwBMyWX4hV8pO5P0A1UrQYEi/mblbikRPVaJkODSEBR7
	oNgI1BzMYsEsmXAVpVkYk7TV53pNFliydv3P75B2HX/anWRugZgS6vALzIU0bK/L9N+a3/rh/sD
	V2kV/iPw2amDLwGn5+0IEtfzopDS/hAxGPy/FvLxwcRSpQQ0CI9pnputPfUug9SJJCoq2yATjD0
	WaZDSgkBCnBXmlZvUaVb626jOoCuMvEnfL5PwHi3Zi+8NTsm9CVFrp9l8tIxkYBWGzhNf4FFJcF
	z04o
X-Received: by 2002:a05:7022:3f07:b0:138:30b1:4c00 with SMTP id a92af1059eb24-1b5567b5685mr43100799c88.3.1796172803128;
        Tue, 01 Dec 2026 16:53:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm112484117eec.23.2026.12.01.16.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:53:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH 2/3] ptest-pgxs.bbclass: add class for PGXS extension tests
Date: Tue,  1 Dec 2026 16:53:21 -0800
Message-ID: <20261202005321.1361217-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201201700.7-3-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com> <20261201201700.7-3-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 00:53:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133784
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:16 PM Babanpreet Singh <bbnpreetsingh@gmail.com> wrote:
> +	cat > ${WORKDIR}/ptest-pgxs.mk << 'EOF'

${T} is the usual place for a scratch file like this.

> +	for o in $(echo "$vars" | sed -n 's/^REGRESS_OPTS=//p'); do

This splits REGRESS_OPTS on whitespace, so an option whose value has
spaces or quotes is broken apart. Fine for the extensions you mention,
but worth a comment in the class.

> +		--temp-instance=*|--dbname=*) ;;

Dropping --dbname and always using contrib_regression changes behaviour
for an extension whose expected output names its own database (pg_cron
only works because PTEST_PGXS_CONF sets cron.database_name). Please
document that in the class header next to PTEST_PGXS_CONF.

> +		--schedule=*) install -m 0644 ${S}/${o#--schedule=} ${D}${PTEST_PATH}/tests/ ;;

The schedule is installed under its basename, but $opts still carries
the original --schedule= path, so a schedule in a subdirectory is not
found at run time. Either keep the directory when installing it or
rewrite the option to the basename.

> +		"${libdir}/postgresql/pgxs/src/test/regress/pg_regress" \

Minor: postgresql.inc uses ${libdir}/${BPN}; here it is hard-coded.
