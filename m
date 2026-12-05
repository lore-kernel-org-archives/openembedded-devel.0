Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1951.1796453656924331516
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BYI42Xwq;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so2021899eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453656; x=1797058456; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zsSeWHzAp4wS/Iqu/9OjSvpQj6jVunxGgLlp8SfXDog=;
        b=BYI42Xwqeq0Jn6FiLOd+IrCcv/CqnEC4lMdVmLIPZH+yfnPDeSvygEKbjX6wDcmJY1
         62DMEAKagmdOPj4BIh9lEYe6F54oWSzZiIGNBjiPlCnEWVOMXe7k6MT3WdfBFHgcVheJ
         5bNsLq8bfdSELxN2NMaKe0KEykDEkXWEesFi4WefxRmxWMGMjzNUei6BVEBABeWeRLuZ
         ksRAaBiPtRQgUWWjKPOsGTM+nsbSCHMW7RPgteBhWv2MZ/DT3Uf+LGPde9gIHcNm0t5s
         qE5k2LMlxHwqcLiTKxzAZkokI5Itwt6hFP6UNxHafLKBVfbz0gZFDeSTGh4r8twgWYPM
         xcDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453656; x=1797058456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsSeWHzAp4wS/Iqu/9OjSvpQj6jVunxGgLlp8SfXDog=;
        b=TQgzA6Zdd6xxefyDzZ/IIwRuWFTmv5N4YJuxq5MH3KTjlEFbEsBL1DEHDlOqh13qk0
         mr++PAkbz1pC+vw2qhLBz2l1YE7b+S0Yi2CRz3rZvOMkk5wyiy3JEXEgCG6mEIjPoHwq
         1NDm2NwwL0A4LMduI8LI5Fuwd1fnRVO3hhRWhI8ngLr4pLdE0lCMAShbzwiPUSUVMhIv
         VGlRDb30QqeLw/IFXLnjdtDkmVU5FJ1yL6vi0kHe3zNmvtGWH9FS9WYAzFbst1CLdiJp
         cL+q0FaiTEiXVu6GaFdwjbn1zW2iszLelBo28E7RHIBsaYRSjxNrcbEsedQ9rgmT7M1z
         kbCg==
X-Gm-Message-State: AB4q+uH58ijHQqMdbc9SqLu62kA+/AhE2zRZSahF1t12mITCav62Xrl/
	9ys6pjF4TBkdLl9vsu5T5tWIqgibuV4lvyvW3BhZF3H4DnJMBTvIinoL8t0iiEOzDf0=
X-Gm-Gg: AZFdTZcTAbxFlbW6uUNnBnHhatXqOBn0qVqEQL8sFSQi5UP8m46swqTEipxfxiqJbfC
	KHY6hd5DYICVV6ExE6fn0K0U2v30Ff/pEc0my0TERmvVbs1tGnlvFRR1dTc6C0pfzh2RjjAeF8+
	ppWORUmvZ1LgfkVPhZMweU5eTKEa8hiZCXyYiQ1Fdj9A4Mi0Pn2KlrgYX2RMqMMXWQKDQQG0S9R
	c1khbupYogb7pvvH4mqFHfgbwLYfcheaI3t7S6be5dfFk71N+Spcbu5WbMpCkipcu23szZtOicJ
	/pD8qIwVRRxQ4EDyWveSKW/YMhHeRMozk842Nhz3IT9OiNHlca3RykRNuUk4JqCBV+CMWTlJ5wA
	zxXfmKQH1Eeb/piXrf1HdVTGDiBboIW4TB6qtcBV/likPylkqM3o3XWJ1DP7JLhq3JnByuQi+lG
	Dx80LECaWtmS1lj9ycPCrTXBHi6QzB+eBMRv+gTGplxbilkTET+f1HTXdcM/PsRayxBc1fan3vh
	UcWLBs/ae6DzjADv5SY8umOFx2itYptz5d7fwZ6YArdQNGkVuBVv+jGT6MLAMz1mQOILjurybuu
	Qeh8NwX+DMKrboEdaFcbdDFKCYk3f/z2wxOBU8xY8DwNSLEDz0cHRYRSl7jspQeXft542iy9lNx
	4PaT1SwBzCq9EZlxCX5HTQmB10pd15CWyr6doyfaQLB90Chj0WagFRrCEbBSUHVYUkz67CslYOS
	+Wmrk0wXniP/oXHP2inZb1lNbtUEoAoEAeASW8+AB8AP4m8zJ99JAKpFuK/gL05T5evxS1DeHEs
	u+SPeVMiw7YTsspGqxsPh2MNAovcpVhl63+MsoZIbjtLeqxhm5oGMMW7Y8ZHdqqTI4bCf8GUlFJ
	hhoY
X-Received: by 2002:a05:7300:d0b0:b0:386:b494:864e with SMTP id 5a478bee46e88-3875218f964mr4057048eec.15.1796453656157;
        Fri, 04 Dec 2026 22:54:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/6] Use libpulse for PulseAudio support
Date: Fri,  4 Dec 2026 22:54:07 -0800
Message-ID: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134090
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so PulseAudio support in
meta-openembedded recipes could no longer be built. Switch the remaining
users to the libpulse client libraries, and fix the libao PulseAudio
plugin, which was never actually built.

This depends on "libpulse: Add recipe", sent earlier:
https://lore.kernel.org/openembedded-devel/20261204183211.546018-14-khem.raj@oss.qualcomm.com/

Khem Raj (6):
  meta-oe: Use libpulse for PulseAudio support
  meta-multimedia: Use libpulse for PulseAudio support
  meta-gnome: Use libpulse for PulseAudio support
  xfce4-pulseaudio-plugin: Build against libpulse
  python3-soundcard: Drop the pulseaudio-server runtime dependency
  libao: Fix the PulseAudio plugin build

 .../gtk-vnc/gtk-vnc_1.6.0.bb                  |  2 +-
 .../fluidsynth/fluidsynth_2.6.3.bb            |  2 +-
 ...issing-include-warning-for-nanosleep.patch | 24 +++++++++++++++++++
 .../recipes-multimedia/libao/libao_1.2.0.bb   |  8 ++++---
 .../libopenmpt/libopenmpt_0.8.10.bb           |  2 +-
 .../recipes-multimedia/musicpd/mpd_0.25.1.bb  |  2 +-
 .../openal/openal-soft_1.25.2.bb              |  2 +-
 .../recipes-multimedia/sox/sox_14.4.2.bb      |  2 +-
 .../recipes-graphics/libsdl/libsdl_1.2.15.bb  |  2 +-
 .../libsdl3/libsdl3_3.4.22.bb                 |  2 +-
 .../mikmod/libmikmod_3.3.17.bb                |  2 +-
 .../recipes-multimedia/mplayer/mpv_0.42.0.bb  |  2 +-
 .../freerdp/freerdp3_3.34.1.bb                |  2 +-
 .../recipes-support/freerdp/freerdp_2.11.8.bb |  2 +-
 .../libcanberra/libcanberra_0.30-20.bb        |  2 +-
 .../python/python3-soundcard_0.4.6.bb         |  1 -
 .../xfce4-pulseaudio-plugin_0.5.1.bb          |  2 +-
 17 files changed, 43 insertions(+), 18 deletions(-)
 create mode 100644 meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch

