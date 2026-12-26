Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3761.1798321878292927716
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 26 Dec 2026 13:51:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OcLByaZx;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d46385cc95so1057111c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 13:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321878; x=1798926678; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GeXnP+sHVLerk5haQR05DOJetwfabpOQOyALI5IwJZg=;
        b=OcLByaZxPnnPM5llMjvoQ/o9wlDe8Rct+c8c9e1QiVhGCSsk6Vsm3TwoMnpKKUZPA+
         jXwOM7rzhQZTLIUI5oE7Lp+0xY3rIuNbIF7pl58DRi73+zeBFnQN2JVPyHeu7XimXc3Y
         M7mStpNJQbxYipP4q5zgRmPupIIHaSDIPVdfokPbccooR4/sFy+rshNIw2dWiwfR3kTb
         fw7i8fGhpr1t4nLjVU9WPozhbZIYpf/3RUacZKDBQapc8zowM6n6KWeDAszPt/y2oyKG
         RrN4lCdUhcUrKq0QySHsubjEXOaOLc/1bHn3Jl/N+iiBCxMMdDp3fBCv7JbjT0xsYI6m
         MWrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321878; x=1798926678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GeXnP+sHVLerk5haQR05DOJetwfabpOQOyALI5IwJZg=;
        b=coO7ITpUqzYYJmzuatiX62pPm6pl19RTsYC/WCjc9kg1rBEtIsC0njME3vI6AUIwwP
         6mk3w39rvy/jNyIJG8jwaGa1gn6DTQUrLfehLJsqC/V16iQEsjSqiGKKXhfYNHgECanv
         1sOAqj/10pdEv6qpfeYn0YohISFIZW3XiC86Oi0DexNRceBrJcrt0vHZ1STjVHC4E8Pd
         lFoXbHd/6eqIPUMFK013W+djYx6vnN4yi81Ac3gmLHnPBRkKZ60+4lG8MC9NGCSX1Ulg
         b+q719SJqHbjKIeIdVb/d+YMRDkzJqtyp54HOn7EY7s7PXpuY14lTTbHSINnoBTKICaM
         7L8w==
X-Gm-Message-State: AB4q+uFIWy9pSY0rcq9PsKSkdN8IkEdnP5By7jh9/j+0l0LngtM1CT0h
	oa/V55INnMkL9hhwtb1k4cyj/IobJRMP3plvzeN9nWUeNNbD1uLxt7E/
X-Gm-Gg: AZFdTZd22l1cJy2yjXDQwFhnPRk+lcl/LyQPTOWSyzNvRpZdSeoPIvYe7Vl1UyrVVZx
	2mMjskGQS5t6J66h3Lwhpjg4mav8qVkAeiaKgyIkM/4LcR736TV/ZT7J6D6at7pjTNAdteNR8NC
	sAQW9wEtRxTT+hjdtvjnvLJJfwRfyZftuegAHhoKS0luI7AKFvfUWbBbAL12w+IfgO+fMLbyKFa
	GhrB3980KbQTqXJmam2as21eVr3FoAoxUCAal3Sy8B/UQ77rlQYRN7/Luz0Me7SJNeX32/PotMn
	scImbJKs24mArb+tqrYkKNaOnS4DlWkxWuk0MORGhTE1uJUEQ0Y5hCz9uxzn1Xm10r5Ws1OR9IG
	pBxmMJX0XeGN7RqbKBAx3ImynUzYY8gyQvJLuLsAzHpKV6AvGovcTXk7oruyhDR3xSfVV+KDDmf
	aAAVOGVQ+5XdKiEPB9U6d+Qxcc+t4Xer/9YIeLsvgVq33+gy43qgyVWjD7f0w/epHZoqYQv+5u3
	91iHVz01L52qGXfcG5208O+1DFNv0q5wnxUC1s7pmzwq9Z9ZZJsU5AhwogRnNTXEaC9bBxaR6NJ
	Qjip85Ix7WPDzMyDQtN16hPL3YvI9/21dmUDrUBm6HLXF6UiKOOoaD6oPKJqXgAL1ifQSwHI3pM
	HamYEw087AjbsK1mKFvSF0dVkAEVBu7j3iXmJmzXZhARfVO6quwhB/A3ipRi0QtWxbZcbT1CQB4
	+2BS8IG/lgLrZpHqlm+Owml5YO1edZJ3x+u8dEDKtAlvINPD4QjEJ23NZozDKJRGueWg5tWSfoH
	QDE6UvWniyoXxsKPKKyHWGH+l+imVIKF1+XGhBPL+/FARlBW21oJSRHhYucACEq8ZCZHlwzqdrl
	LYdojaQ7qvwzQA5o
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr14439498c88.13.1798321877560;
        Sat, 26 Dec 2026 13:51:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm80093144c88.11.2026.12.26.13.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:51:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
To: Jason Schonberg <schonm@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-xfce][PATCH] xfce4-session: upgrade 4.21.2 -> 4.21.3
Date: Sat, 26 Dec 2026 13:51:15 -0800
Message-ID: <20261226215115.2369430-1-raj.khem@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226193943.222179-1-schonm@gmail.com>
References: <20261226193943.222179-1-schonm@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 21:51:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135082
Content-Type: text/plain; charset="utf-8"

Hi Jason,

Thanks for the patch. This release drops Wayland support for
compositors other than xfwl4. 'startxfce4 --wayland', the
wayland-sessions desktop file and the labwc config files are gone, and
we do not have a recipe for xfwl4.

Could you send a v2 which mentions this in the commit message, and
removes the wayland-sessions and labwc entries from FILES, since these
files are no longer installed?

Did you try to start an X11 session with it?

Thanks,
-Khem
