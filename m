Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28741.1796028458412798602
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rdqBeg4T;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5796352b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028458; x=1796633258; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXFWIuWNcxRElnqWSt7hsEzmxlHDgXLAuA9e4wB7ZGA=;
        b=rdqBeg4Tep+72vQ8Dihjs4aJXLFnm/iHUIXvbIMeUWa8+5lvLJQd1l/PX5XGMSVn47
         gXoEDSn7iblbSXOu3dPYoJ4RWXNE41l7Zm3mNQOo7vzvIOZqKWOni3OSY5o7AbNFNMED
         R/gfVASeew4FrUozFCYhSozA+BA4OcmpRnVeVJcZfuOG2szvMDprBbew0HwvuGsikpLv
         JUhliJB2fDEv/pUN2hAYe68lXCv+KueGy5uNGBxMZU4c5Azfbig/fazLF+xG8vE5K0FQ
         CYvVHXee/+2xrRWwIjSuTNPHrd9lVtXX1YgFo5I5DqQ5S3lpcGfmTaCNkQix7yj+LIEA
         Envg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028458; x=1796633258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rXFWIuWNcxRElnqWSt7hsEzmxlHDgXLAuA9e4wB7ZGA=;
        b=fO/V8U3dO/Le/Qp/U0tYniSI2xD7W9DoHsktVCL8VHzjRN5Fl6MBKDKF0A0qWDLjwT
         ZJ8Fziqv6KdRO5oAvml83lH4lgAyHAzjQPwa12rULmV9atML3lCGweJOK1Htwrdw1vFN
         vP9JRzKH1i2wJCYUL9le6QlGsKe1glTJdbyybuoddi+O9FAR/hLwl5oFtlMAMd0L19fG
         zTCufM/tLEbiyoJZTG+TnGwF7QvHwQxX0D6CxUTL0ZczfDUaitdt8a+yy0pWktLKTINw
         zhlR5SAnBbLtxrhMQDtX5nJA+SDbc3mZZEaeUQjmYVB9aB/1hEH9ep6UBtThZPlAy4Gg
         ydsw==
X-Gm-Message-State: APuU4Z9Nf1TU+r0DznWbQXpA2nLVolGVXmRys+oVWJkmQzYKOcTC5UFV
	U2EgjiUSri77LdApewlkXZ7lrEXx7f8jL7AaBoHRen3pmHIcnISluz4StKwQOCez
X-Gm-Gg: AZFdTZcfDyaz7vId2s7l3G7z1z1qWzkDbepzChiyA6Nlt7qcMhXU2UqKj1KqmodqwvN
	qEVyAC0T5rVb9u7xc8WdXYLVmDNm+qFrGl41XD5bVMxVyeTp2vRrn2tzkogkRPLuPwzSa9WyAfq
	URKdXL8hbild2sxQvCeFAHj5pXhJ/8NHe5CEGZJ5IF/71FLqxtYHOG4Dnwjcv2Gv/AxhDAvWTSE
	u3zXcMehycGhuUMloNbFBO8ugK5CBRsvIM991lj2BpWQXf+jyOe0yoNHakYzPDEs5eP/bX4AHxk
	z6KuTK8LuIBMwAMXbaZN1SosALv2cQslg/7cS4lKhLf0GLAcx7tWhjhAShTojnt28bJQPQ0yUco
	HGs3ffU0pc0LJ37GpxXLBqA0Om3w7EkPo724XEwj/dI0EJ42XCynuUzl9QwNiENIV9uJjaLMIR/
	C1Lq+OnM8tKjU9gK7V5/ZiRlF77cNRp8BiSiyPH6kZ/DtdY7nf3U8TMslQF01+/Z2SfLiX2KcqC
	y3FE/ophTE4HNQ9YXHAzL/2knYG4Chkq4D3yMBbLdr0jS97HAMEn8l5UUAziflGcJNu3Na+aT5L
	oqwANR2tu9w9tMBHT+lUGMd9M6E132j3bM1mjEH5lD4I3rXi5t1hzWF5eLS0T/iZK5ZJ0RB2uBB
	SlJ3Vd7mIKaNm98MIiEXyxbcGxVU6MoQNuIE54U8g4ERa6VwFe3eA9hH/8rZ3+Vs9/IztjEwv9O
	TCpQDf7N4gMilQv3Va6ABVoKJBqWcgDv/XO6Xij/fY2UEQk7zw/tl50USF+RO4bp7x3GEnpQ0HX
	hia3zkiuzqFAhoY2Q1scSi0z9vbWGmVyDpRn9vpAC2UDg/2NjYvXcL30x8gEomF+toxlRlqOs5O
	5O6HmHjUGySGmDg4LHDgsV1JOA==
X-Received: by 2002:a05:6300:808a:b0:40c:440d:49c1 with SMTP id adf61e73a8af0-40c440d500bmr5905059637.11.1796028457141;
        Mon, 30 Nov 2026 00:47:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 50/72] trace-cmd: Upgrade 3.1.5 -> 3.4
Date: Mon, 30 Nov 2026 00:46:21 -0800
Message-ID: <20261130084643.1500716-51-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133487
Content-Type: text/plain; charset="utf-8"

Covers the 3.2, 3.3 and 3.4 releases; requires libtraceevent >=3D 1.9 and
libtracefs >=3D 1.8, which oe-core provides.

- New "trace-cmd sqlhist" command, and "show" gains --hist, --trigger
  and --max_latency.
- record: -K keeps current settings, --subbuf-size, and /proc/modules is
  saved in the trace file.
- report: function graph shows arguments, parent functions and return
  values, plus interrupt info.
- list --proto shows function prototypes; reset can preserve chosen
  dynamic events; split can select buffers.
- Several memory leak and memory corruption fixes in record and the
  library.

Drop 0001-Replace-LFS64-interfaces-off64_t-and-lseek64.patch and
0002-Drop-using-_LARGEFILE64_SOURCE.patch: upstream no longer uses the
LFS64 interfaces.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...LFS64-interfaces-off64_t-and-lseek64.patch | 1136 -----------------
 .../0002-Drop-using-_LARGEFILE64_SOURCE.patch |  145 ---
 .../{trace-cmd_3.1.5.bb =3D> trace-cmd_3.4.bb}  |    4 +-
 3 files changed, 1 insertion(+), 1284 deletions(-)
 delete mode 100644 meta-oe/recipes-kernel/trace-cmd/files/0001-Replace-LFS=
64-interfaces-off64_t-and-lseek64.patch
 delete mode 100644 meta-oe/recipes-kernel/trace-cmd/files/0002-Drop-using-=
_LARGEFILE64_SOURCE.patch
 rename meta-oe/recipes-kernel/trace-cmd/{trace-cmd_3.1.5.bb =3D> trace-cmd=
_3.4.bb} (85%)

diff --git a/meta-oe/recipes-kernel/trace-cmd/files/0001-Replace-LFS64-inte=
rfaces-off64_t-and-lseek64.patch b/meta-oe/recipes-kernel/trace-cmd/files/0=
001-Replace-LFS64-interfaces-off64_t-and-lseek64.patch
deleted file mode 100644
index 1e5415ef6a..0000000000
--- a/meta-oe/recipes-kernel/trace-cmd/files/0001-Replace-LFS64-interfaces-=
off64_t-and-lseek64.patch
+++ /dev/null
@@ -1,1136 +0,0 @@
-From 9c3213a3b64e049c1aa065300b01ee751699b01f Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Fri, 6 Jan 2023 16:53:06 -0800
-Subject: [PATCH 1/2] Replace LFS64 interfaces off64_t and lseek64
-
-Musl does not define these interfaces unless -D_LARGEFILE64_SOURCE is
-defined and that too it is transitional until apps switch to using 64-bit
-off_t. We pass -D_FILE_OFFSET_BITS=3D64 in makefiles already therefore
-original lseek and off_t are already 64bit
-
-This fixes build with latest musl which has dropped LFS64 interfaces [1]
-
-[1] https://git.musl-libc.org/cgit/musl/commit/?id=3D246f1c811448f37a44b41=
cd8df8d0ef9736d95f4i
-
-Upstream-Status: Submitted [https://lore.kernel.org/linux-trace-devel/2023=
0109225315.1284538-1-raj.khem@gmail.com/]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- .../include/private/trace-cmd-private.h       |  12 +-
- lib/trace-cmd/include/trace-cmd-local.h       |   4 +-
- lib/trace-cmd/trace-compress.c                |  30 ++---
- lib/trace-cmd/trace-input.c                   | 110 +++++++++---------
- lib/trace-cmd/trace-msg.c                     |  20 ++--
- lib/trace-cmd/trace-output.c                  |  64 +++++-----
- lib/trace-cmd/trace-recorder.c                |   8 +-
- tracecmd/trace-dump.c                         |  34 +++---
- tracecmd/trace-read.c                         |   2 +-
- 9 files changed, 142 insertions(+), 142 deletions(-)
-
-diff --git a/lib/trace-cmd/include/private/trace-cmd-private.h b/lib/trace=
-cmd/include/private/trace-cmd-private.h
-index 05c084ce..f2cf8dc8 100644
---- a/lib/trace-cmd/include/private/trace-cmd-private.h
-+++ b/lib/trace-cmd/include/private/trace-cmd-private.h
-@@ -106,7 +106,7 @@ const char *tracecmd_get_trace_clock(struct tracecmd_i=
nput *handle);
- const char *tracecmd_get_cpustats(struct tracecmd_input *handle);
- const char *tracecmd_get_uname(struct tracecmd_input *handle);
- const char *tracecmd_get_version(struct tracecmd_input *handle);
--off64_t tracecmd_get_cpu_file_size(struct tracecmd_input *handle, int cpu=
);
-+off_t tracecmd_get_cpu_file_size(struct tracecmd_input *handle, int cpu);
-=20
- static inline int tracecmd_host_bigendian(void)
- {
-@@ -336,7 +336,7 @@ int tracecmd_write_buffer_info(struct tracecmd_output =
*handle);
-=20
- int tracecmd_write_cpus(struct tracecmd_output *handle, int cpus);
- int tracecmd_write_cmdlines(struct tracecmd_output *handle);
--int tracecmd_prepare_options(struct tracecmd_output *handle, off64_t offs=
et, int whence);
-+int tracecmd_prepare_options(struct tracecmd_output *handle, off_t offset=
, int whence);
- int tracecmd_write_options(struct tracecmd_output *handle);
- int tracecmd_write_meta_strings(struct tracecmd_output *handle);
- int tracecmd_append_options(struct tracecmd_output *handle);
-@@ -394,7 +394,7 @@ struct tracecmd_msg_handle {
- 	short			cpu_count;
- 	short			version;	/* Current protocol version */
- 	unsigned long		flags;
--	off64_t			cache_start_offset;
-+	off_t			cache_start_offset;
- 	bool			done;
- 	bool			cache;
- 	int			cfd;
-@@ -543,8 +543,8 @@ int tracecmd_write_guest_time_shift(struct tracecmd_ou=
tput *handle,
- struct tracecmd_compress_chunk {
- 	unsigned int		size;
- 	unsigned int		zsize;
--	off64_t			zoffset;
--	off64_t			offset;
-+	off_t			zoffset;
-+	off_t			offset;
- };
- struct tracecmd_compression;
- struct tracecmd_compression_proto {
-@@ -570,7 +570,7 @@ int tracecmd_compress_buffer_read(struct tracecmd_comp=
ression *handle, char *dst
- int tracecmd_compress_pread(struct tracecmd_compression *handle, char *ds=
t, int len, off_t offset);
- int tracecmd_compress_buffer_write(struct tracecmd_compression *handle,
- 				   const void *data, unsigned long long size);
--off64_t tracecmd_compress_lseek(struct tracecmd_compression *handle, off6=
4_t offset, int whence);
-+off_t tracecmd_compress_lseek(struct tracecmd_compression *handle, off_t =
offset, int whence);
- int tracecmd_compress_proto_get_name(struct tracecmd_compression *compres=
s,
- 				     const char **name, const char **version);
- bool tracecmd_compress_is_supported(const char *name, const char *version=
);
-diff --git a/lib/trace-cmd/include/trace-cmd-local.h b/lib/trace-cmd/inclu=
de/trace-cmd-local.h
-index db0b2c21..ebd6f152 100644
---- a/lib/trace-cmd/include/trace-cmd-local.h
-+++ b/lib/trace-cmd/include/trace-cmd-local.h
-@@ -94,13 +94,13 @@ out_add_buffer_option(struct tracecmd_output *handle, =
const char *name,
- struct cpu_data_source {
- 	int fd;
- 	int size;
--	off64_t offset;
-+	off_t offset;
- };
-=20
- int out_write_cpu_data(struct tracecmd_output *handle, int cpus,
- 		       struct cpu_data_source *data, const char *buff_name);
- int out_write_emty_cpu_data(struct tracecmd_output *handle, int cpus);
--off64_t msg_lseek(struct tracecmd_msg_handle *msg_handle, off64_t offset,=
 int whence);
-+off_t msg_lseek(struct tracecmd_msg_handle *msg_handle, off_t offset, int=
 whence);
- unsigned long long get_last_option_offset(struct tracecmd_input *handle);
- unsigned int get_meta_strings_size(struct tracecmd_input *handle);
- int trace_append_options(struct tracecmd_output *handle, void *buf, size_=
t len);
-diff --git a/lib/trace-cmd/trace-compress.c b/lib/trace-cmd/trace-compress=
.c
-index 461de8d0..1b852f18 100644
---- a/lib/trace-cmd/trace-compress.c
-+++ b/lib/trace-cmd/trace-compress.c
-@@ -117,12 +117,12 @@ static inline int buffer_extend(struct tracecmd_comp=
ression *handle, unsigned in
-  *
-  * Returns the new file pointer on success, or -1 in case of an error.
-  */
--off64_t tracecmd_compress_lseek(struct tracecmd_compression *handle, off6=
4_t offset, int whence)
-+off_t tracecmd_compress_lseek(struct tracecmd_compression *handle, off_t =
offset, int whence)
- {
- 	unsigned long p;
-=20
- 	if (!handle || !handle->buffer)
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	switch (whence) {
- 	case SEEK_CUR:
-@@ -135,11 +135,11 @@ off64_t tracecmd_compress_lseek(struct tracecmd_comp=
ression *handle, off64_t off
- 		p =3D offset;
- 		break;
- 	default:
--		return (off64_t)-1;
-+		return (off_t)-1;
- 	}
-=20
- 	if (buffer_extend(handle, p))
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	handle->pointer =3D p;
-=20
-@@ -678,7 +678,7 @@ int tracecmd_compress_copy_from(struct tracecmd_compre=
ssion *handle, int fd, int
- 	unsigned int size;
- 	unsigned int all;
- 	unsigned int r;
--	off64_t offset;
-+	off_t offset;
- 	char *buf_from;
- 	char *buf_to;
- 	int endian4;
-@@ -700,7 +700,7 @@ int tracecmd_compress_copy_from(struct tracecmd_compre=
ssion *handle, int fd, int
- 		return -1;
-=20
- 	/* save the initial offset and write 0 as initial chunk count */
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
- 	write_fd(handle->fd, &chunks, 4);
-=20
- 	do {
-@@ -760,13 +760,13 @@ int tracecmd_compress_copy_from(struct tracecmd_comp=
ression *handle, int fd, int
- 	if (all)
- 		return -1;
-=20
--	if (lseek64(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	endian4 =3D tep_read_number(handle->tep, &chunks, 4);
- 	/* write chunks count*/
- 	write_fd(handle->fd, &chunks, 4);
--	if (lseek64(handle->fd, 0, SEEK_END) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, 0, SEEK_END) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	if (read_size)
-@@ -796,7 +796,7 @@ int tracecmd_load_chunks_info(struct tracecmd_compress=
ion *handle,
- 	struct tracecmd_compress_chunk *chunks =3D NULL;
- 	unsigned long long size =3D 0;
- 	unsigned int count =3D 0;
--	off64_t offset;
-+	off_t offset;
- 	int ret =3D -1;
- 	char buf[4];
- 	int i;
-@@ -804,8 +804,8 @@ int tracecmd_load_chunks_info(struct tracecmd_compress=
ion *handle,
- 	if (!handle)
- 		return -1;
-=20
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
--	if (offset =3D=3D (off64_t)-1)
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	if (read(handle->fd, buf, 4) !=3D 4)
-@@ -822,7 +822,7 @@ int tracecmd_load_chunks_info(struct tracecmd_compress=
ion *handle,
- 		goto out;
-=20
- 	for (i =3D 0; i < count; i++) {
--		chunks[i].zoffset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+		chunks[i].zoffset =3D lseek(handle->fd, 0, SEEK_CUR);
- 		if (chunks[i].zoffset =3D=3D (off_t)-1)
- 			goto out;
- 		if (read(handle->fd, buf, 4) !=3D 4)
-@@ -833,13 +833,13 @@ int tracecmd_load_chunks_info(struct tracecmd_compre=
ssion *handle,
- 			goto out;
- 		chunks[i].size =3D tep_read_number(handle->tep, buf, 4);
- 		size +=3D chunks[i].size;
--		if (lseek64(handle->fd, chunks[i].zsize, SEEK_CUR) =3D=3D (off64_t)-1)
-+		if (lseek(handle->fd, chunks[i].zsize, SEEK_CUR) =3D=3D (off_t)-1)
- 			goto out;
- 	}
-=20
- 	ret =3D count;
- out:
--	if (lseek64(handle->fd, offset, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (lseek(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		ret =3D -1;
-=20
- 	if (ret > 0 && chunks_info)
-@@ -872,7 +872,7 @@ int tracecmd_uncompress_chunk(struct tracecmd_compress=
ion *handle,
- 	if (!handle || !handle->proto || !handle->proto->uncompress_block || !ch=
unk || !data)
- 		return -1;
-=20
--	if (lseek64(handle->fd, chunk->zoffset + 8, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, chunk->zoffset + 8, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	bytes_in =3D malloc(chunk->zsize);
-diff --git a/lib/trace-cmd/trace-input.c b/lib/trace-cmd/trace-input.c
-index 594eb74a..9b128403 100644
---- a/lib/trace-cmd/trace-input.c
-+++ b/lib/trace-cmd/trace-input.c
-@@ -37,8 +37,8 @@ static int force_read =3D 0;
-=20
- struct page_map {
- 	struct list_head	list;
--	off64_t			offset;
--	off64_t			size;
-+	off_t			offset;
-+	off_t			size;
- 	void			*map;
- 	int			ref_count;
- };
-@@ -54,7 +54,7 @@ struct follow_event {
-=20
- struct page {
- 	struct list_head	list;
--	off64_t			offset;
-+	off_t			offset;
- 	struct tracecmd_input	*handle;
- 	struct page_map		*page_map;
- 	void			*map;
-@@ -541,7 +541,7 @@ static struct file_section *section_open(struct tracec=
md_input *handle, int id)
- 	if (!sec)
- 		return NULL;
-=20
--	if (lseek64(handle->fd, sec->data_offset, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (lseek(handle->fd, sec->data_offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return NULL;
-=20
- 	if ((sec->flags & TRACECMD_SEC_FL_COMPRESS) && in_uncompress_block(handl=
e))
-@@ -593,7 +593,7 @@ static int read_header_files(struct tracecmd_input *ha=
ndle)
-=20
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_HEADER_INFO, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
- 	if (do_read_check(handle, buf, 12))
- 		return -1;
-@@ -800,7 +800,7 @@ static int read_ftrace_files(struct tracecmd_input *ha=
ndle, const char *regex)
-=20
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_FTRACE_EVENTS, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
- 	if (regex) {
- 		sreg =3D &spreg;
-@@ -875,7 +875,7 @@ static int read_event_files(struct tracecmd_input *han=
dle, const char *regex)
-=20
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_EVENT_FORMATS, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
- 	if (regex) {
- 		sreg =3D &spreg;
-@@ -962,7 +962,7 @@ static int read_proc_kallsyms(struct tracecmd_input *h=
andle)
- 		return 0;
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_KALLSYMS, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
- 	if (read4(handle, &size) < 0)
- 		return -1;
-@@ -999,7 +999,7 @@ static int read_ftrace_printk(struct tracecmd_input *h=
andle)
-=20
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_PRINTK, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
- 	if (read4(handle, &size) < 0)
- 		return -1;
-@@ -1173,7 +1173,7 @@ static int handle_section(struct tracecmd_input *han=
dle, struct file_section *se
- 	unsigned long long size;
- 	int ret;
-=20
--	if (lseek64(handle->fd, section->section_offset, SEEK_SET) =3D=3D (off_t=
)-1)
-+	if (lseek(handle->fd, section->section_offset, SEEK_SET) =3D=3D (off_t)-=
1)
- 		return -1;
- 	if (read_section_header(handle, &id, &flags, &size, NULL))
- 		return -1;
-@@ -1181,7 +1181,7 @@ static int handle_section(struct tracecmd_input *han=
dle, struct file_section *se
- 	if (id !=3D section->id)
- 		return -1;
-=20
--	section->data_offset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+	section->data_offset =3D lseek(handle->fd, 0, SEEK_CUR);
- 	if ((section->flags & TRACECMD_SEC_FL_COMPRESS) && in_uncompress_block(h=
andle))
- 		return -1;
-=20
-@@ -1225,7 +1225,7 @@ static int read_headers(struct tracecmd_input *handl=
e, const char *regex)
- 	if (!handle->options_start)
- 		return -1;
-=20
--	if (lseek64(handle->fd, handle->options_start, SEEK_SET) =3D=3D (off64_t=
)-1) {
-+	if (lseek(handle->fd, handle->options_start, SEEK_SET) =3D=3D (off_t)-1)=
 {
- 		tracecmd_warning("Filed to goto options offset %lld", handle->options_s=
tart);
- 		return -1;
- 	}
-@@ -1269,11 +1269,11 @@ static unsigned long long calc_page_offset(struct =
tracecmd_input *handle,
- 	return offset & ~(handle->page_size - 1);
- }
-=20
--static int read_page(struct tracecmd_input *handle, off64_t offset,
-+static int read_page(struct tracecmd_input *handle, off_t offset,
- 		     int cpu, void *map)
- {
--	off64_t save_seek;
--	off64_t ret;
-+	off_t save_seek;
-+	off_t ret;
-=20
- 	if (handle->use_pipe) {
- 		ret =3D read(handle->cpu_data[cpu].pipe_fd, map, handle->page_size);
-@@ -1291,9 +1291,9 @@ static int read_page(struct tracecmd_input *handle, =
off64_t offset,
- 	}
-=20
- 	/* other parts of the code may expect the pointer to not move */
--	save_seek =3D lseek64(handle->fd, 0, SEEK_CUR);
-+	save_seek =3D lseek(handle->fd, 0, SEEK_CUR);
-=20
--	ret =3D lseek64(handle->fd, offset, SEEK_SET);
-+	ret =3D lseek(handle->fd, offset, SEEK_SET);
- 	if (ret < 0)
- 		return -1;
- 	ret =3D read(handle->fd, map, handle->page_size);
-@@ -1301,7 +1301,7 @@ static int read_page(struct tracecmd_input *handle, =
off64_t offset,
- 		return -1;
-=20
- 	/* reset the file pointer back */
--	lseek64(handle->fd, save_seek, SEEK_SET);
-+	lseek(handle->fd, save_seek, SEEK_SET);
-=20
- 	return 0;
- }
-@@ -1348,7 +1348,7 @@ static int chunk_cmp(const void *A, const void *B)
- 	return 1;
- }
-=20
--static struct tracecmd_compress_chunk *get_zchunk(struct cpu_data *cpu, o=
ff64_t offset)
-+static struct tracecmd_compress_chunk *get_zchunk(struct cpu_data *cpu, o=
ff_t offset)
- {
- 	struct cpu_zdata *cpuz =3D &cpu->compress;
- 	struct tracecmd_compress_chunk *chunk;
-@@ -1398,7 +1398,7 @@ found:
- 	free(cache);
- }
-=20
--static void *read_zpage(struct tracecmd_input *handle, int cpu, off64_t o=
ffset)
-+static void *read_zpage(struct tracecmd_input *handle, int cpu, off_t off=
set)
- {
- 	struct cpu_data *cpu_data =3D &handle->cpu_data[cpu];
- 	struct tracecmd_compress_chunk *chunk;
-@@ -1448,12 +1448,12 @@ error:
- }
-=20
- static void *allocate_page_map(struct tracecmd_input *handle,
--			       struct page *page, int cpu, off64_t offset)
-+			       struct page *page, int cpu, off_t offset)
- {
- 	struct cpu_data *cpu_data =3D &handle->cpu_data[cpu];
- 	struct page_map *page_map;
--	off64_t map_size;
--	off64_t map_offset;
-+	off_t map_size;
-+	off_t map_offset;
- 	void *map;
- 	int ret;
- 	int fd;
-@@ -1544,7 +1544,7 @@ static void *allocate_page_map(struct tracecmd_input=
 *handle,
- }
-=20
- static struct page *allocate_page(struct tracecmd_input *handle,
--				  int cpu, off64_t offset)
-+				  int cpu, off_t offset)
- {
- 	struct cpu_data *cpu_data =3D &handle->cpu_data[cpu];
- 	struct page **pages;
-@@ -1851,7 +1851,7 @@ static int update_page_info(struct tracecmd_input *h=
andle, int cpu)
-  *        -1 on error
-  */
- static int get_page(struct tracecmd_input *handle, int cpu,
--		    off64_t offset)
-+		    off_t offset)
- {
- 	/* Don't map if the page is already where we want */
- 	if (handle->cpu_data[cpu].offset =3D=3D offset &&
-@@ -1895,7 +1895,7 @@ static int get_page(struct tracecmd_input *handle, i=
nt cpu,
-=20
- static int get_next_page(struct tracecmd_input *handle, int cpu)
- {
--	off64_t offset;
-+	off_t offset;
-=20
- 	if (!handle->cpu_data[cpu].page && !handle->use_pipe)
- 		return 0;
-@@ -2122,7 +2122,7 @@ struct tep_record *
- tracecmd_read_cpu_last(struct tracecmd_input *handle, int cpu)
- {
- 	struct tep_record *record =3D NULL;
--	off64_t offset, page_offset;
-+	off_t offset, page_offset;
-=20
- 	offset =3D handle->cpu_data[cpu].file_offset +
- 		handle->cpu_data[cpu].file_size;
-@@ -2183,7 +2183,7 @@ tracecmd_set_cpu_to_timestamp(struct tracecmd_input =
*handle, int cpu,
- 			      unsigned long long ts)
- {
- 	struct cpu_data *cpu_data =3D &handle->cpu_data[cpu];
--	off64_t start, end, next;
-+	off_t start, end, next;
-=20
- 	if (cpu < 0 || cpu >=3D handle->cpus) {
- 		errno =3D -EINVAL;
-@@ -3064,11 +3064,11 @@ static int init_cpu_zfile(struct tracecmd_input *h=
andle, int cpu)
- {
- 	struct cpu_data *cpu_data;
- 	unsigned long long size;
--	off64_t offset;
-+	off_t offset;
-=20
- 	cpu_data =3D &handle->cpu_data[cpu];
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
--	if (lseek64(handle->fd, cpu_data->file_offset, SEEK_SET) =3D=3D (off_t)-=
1)
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
-+	if (lseek(handle->fd, cpu_data->file_offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	strcpy(cpu_data->compress.file, COMPR_TEMP_FILE);
-@@ -3079,7 +3079,7 @@ static int init_cpu_zfile(struct tracecmd_input *han=
dle, int cpu)
- 	if (tracecmd_uncompress_copy_to(handle->compress, cpu_data->compress.fd,=
 NULL, &size))
- 		return -1;
-=20
--	if (lseek64(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	cpu_data->file_offset =3D handle->next_offset;
-@@ -3098,7 +3098,7 @@ static int init_cpu_zpage(struct tracecmd_input *han=
dle, int cpu)
- 	int count;
- 	int i;
-=20
--	if (lseek64(handle->fd, cpu_data->file_offset, SEEK_SET) =3D=3D (off_t)-=
1)
-+	if (lseek(handle->fd, cpu_data->file_offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	count =3D tracecmd_load_chunks_info(handle->compress, &cpu_data->compres=
s.chunks);
-@@ -3576,7 +3576,7 @@ static int handle_option_done(struct tracecmd_input =
*handle, char *buf, int size
- 	if (size < 8)
- 		return -1;
-=20
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
- 	if (offset >=3D size)
- 		handle->options_last_offset =3D offset - size;
-=20
-@@ -3584,7 +3584,7 @@ static int handle_option_done(struct tracecmd_input =
*handle, char *buf, int size
- 	if (!offset)
- 		return 0;
-=20
--	if (lseek64(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	return handle_options(handle);
-@@ -3741,7 +3741,7 @@ static int handle_options(struct tracecmd_input *han=
dle)
- 	int ret;
-=20
- 	if (!HAS_SECTIONS(handle)) {
--		handle->options_start =3D lseek64(handle->fd, 0, SEEK_CUR);
-+		handle->options_start =3D lseek(handle->fd, 0, SEEK_CUR);
- 	} else {
- 		if (read_section_header(handle, &id, &flags, NULL, NULL))
- 			return -1;
-@@ -4102,7 +4102,7 @@ int init_latency_data(struct tracecmd_input *handle)
- 		if (ret)
- 			return -1;
-=20
--		lseek64(handle->latz.fd, 0, SEEK_SET);
-+		lseek(handle->latz.fd, 0, SEEK_SET);
- 	}
-=20
- 	return 0;
-@@ -4118,7 +4118,7 @@ static int init_buffer_cpu_data(struct tracecmd_inpu=
t *handle, struct input_buff
- 	if (handle->cpu_data)
- 		return -1;
-=20
--	if (lseek64(handle->fd, buffer->offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, buffer->offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
- 	if (read_section_header(handle, &id, &flags, NULL, NULL))
- 		return -1;
-@@ -4246,7 +4246,7 @@ static int read_and_parse_cmdlines(struct tracecmd_i=
nput *handle)
-=20
- 	if (!HAS_SECTIONS(handle))
- 		section_add_or_update(handle, TRACECMD_OPTION_CMDLINES, 0, 0,
--				      lseek64(handle->fd, 0, SEEK_CUR));
-+				      lseek(handle->fd, 0, SEEK_CUR));
-=20
-=20
- 	if (read_data_and_size(handle, &cmdlines, &size) < 0)
-@@ -4554,9 +4554,9 @@ static int read_metadata_strings(struct tracecmd_inp=
ut *handle)
- 	unsigned short id;
- 	unsigned int csize, rsize;
- 	unsigned long long size;
--	off64_t offset;
-+	off_t offset;
-=20
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
- 	do {
- 		if (read_section_header(handle, &id, &flags, &size, NULL))
- 			break;
-@@ -4575,12 +4575,12 @@ static int read_metadata_strings(struct tracecmd_i=
nput *handle)
- 			if (flags & TRACECMD_SEC_FL_COMPRESS)
- 				in_uncompress_reset(handle);
- 		} else {
--			if (lseek64(handle->fd, size, SEEK_CUR) =3D=3D (off_t)-1)
-+			if (lseek(handle->fd, size, SEEK_CUR) =3D=3D (off_t)-1)
- 				break;
- 		}
- 	} while (1);
-=20
--	if (lseek64(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(handle->fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	return found ? 0 : -1;
-@@ -4683,9 +4683,9 @@ struct tracecmd_input *tracecmd_alloc_fd(int fd, int=
 flags)
- 	handle->page_size =3D page_size;
- 	handle->next_offset =3D page_size;
-=20
--	offset =3D lseek64(handle->fd, 0, SEEK_CUR);
--	handle->total_file_size =3D lseek64(handle->fd, 0, SEEK_END);
--	lseek64(handle->fd, offset, SEEK_SET);
-+	offset =3D lseek(handle->fd, 0, SEEK_CUR);
-+	handle->total_file_size =3D lseek(handle->fd, 0, SEEK_END);
-+	lseek(handle->fd, offset, SEEK_SET);
-=20
- 	if (HAS_COMPRESSION(handle)) {
- 		zname =3D read_string(handle);
-@@ -5533,7 +5533,7 @@ static int copy_options_recursive(struct tracecmd_in=
put *in_handle,
- 			if (!next)
- 				break;
-=20
--			if (do_lseek(in_handle, next, SEEK_SET) =3D=3D (off64_t)-1)
-+			if (do_lseek(in_handle, next, SEEK_SET) =3D=3D (off_t)-1)
- 				return -1;
-=20
- 			if (read_section_header(in_handle, &id, &flags, NULL, NULL))
-@@ -5648,7 +5648,7 @@ int tracecmd_copy_options(struct tracecmd_input *in_=
handle,
- 	if (!in_handle->options_start)
- 		return 0;
-=20
--	if (lseek64(in_handle->fd, in_handle->options_start, SEEK_SET) =3D=3D (o=
ff64_t)-1)
-+	if (lseek(in_handle->fd, in_handle->options_start, SEEK_SET) =3D=3D (off=
_t)-1)
- 		return -1;
-=20
- 	if (copy_options(in_handle, out_handle) < 0)
-@@ -5980,10 +5980,10 @@ tracecmd_buffer_instance_handle(struct tracecmd_in=
put *handle, int indx)
- 	new_handle->pid_maps =3D NULL;
- 	if (!HAS_SECTIONS(handle)) {
- 		/* Save where we currently are */
--		offset =3D lseek64(handle->fd, 0, SEEK_CUR);
-+		offset =3D lseek(handle->fd, 0, SEEK_CUR);
-=20
--		ret =3D lseek64(handle->fd, buffer->offset, SEEK_SET);
--		if (ret =3D=3D (off64_t)-1) {
-+		ret =3D lseek(handle->fd, buffer->offset, SEEK_SET);
-+		if (ret =3D=3D (off_t)-1) {
- 			tracecmd_warning("could not seek to buffer %s offset %ld",
- 					  buffer->name, buffer->offset);
- 			goto error;
-@@ -6001,7 +6001,7 @@ tracecmd_buffer_instance_handle(struct tracecmd_inpu=
t *handle, int indx)
- 			tracecmd_warning("failed to read sub buffer %s", buffer->name);
- 			goto error;
- 		}
--		ret =3D lseek64(handle->fd, offset, SEEK_SET);
-+		ret =3D lseek(handle->fd, offset, SEEK_SET);
- 		if (ret < 0) {
- 			tracecmd_warning("could not seek to back to offset %ld", offset);
- 			goto error;
-@@ -6171,13 +6171,13 @@ const char *tracecmd_get_version(struct tracecmd_i=
nput *handle)
-  *
-  * Provides a method to extract the cpu file size saved in @handle.
-  *
-- * Returns the cpu file size saved in trace.dat file or (off64_t)-1 for
-+ * Returns the cpu file size saved in trace.dat file or (off_t)-1 for
-  * invalid cpu index.
-  */
--off64_t tracecmd_get_cpu_file_size(struct tracecmd_input *handle, int cpu)
-+off_t tracecmd_get_cpu_file_size(struct tracecmd_input *handle, int cpu)
- {
- 	if (cpu < 0 || cpu >=3D handle->cpus)
--		return (off64_t)-1;
-+		return (off_t)-1;
- 	return handle->cpu_data[cpu].file_size;
- }
-=20
-diff --git a/lib/trace-cmd/trace-msg.c b/lib/trace-cmd/trace-msg.c
-index 0b2de710..3a555c36 100644
---- a/lib/trace-cmd/trace-msg.c
-+++ b/lib/trace-cmd/trace-msg.c
-@@ -183,26 +183,26 @@ static int __msg_write(int fd, struct tracecmd_msg *=
msg, bool network)
- 	return __do_write_check(fd, msg->buf, data_size);
- }
-=20
--__hidden off64_t msg_lseek(struct tracecmd_msg_handle *msg_handle, off64_=
t offset, int whence)
-+__hidden off_t msg_lseek(struct tracecmd_msg_handle *msg_handle, off_t of=
fset, int whence)
- {
--	off64_t cache_offset =3D msg_handle->cache_start_offset;
--	off64_t ret;
-+	off_t cache_offset =3D msg_handle->cache_start_offset;
-+	off_t ret;
-=20
- 	/*
- 	 * lseek works only if the handle is in cache mode,
- 	 * cannot seek on a network socket
- 	 */
- 	if (!msg_handle->cache || msg_handle->cfd < 0)
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	if (whence =3D=3D SEEK_SET) {
- 		if (offset < cache_offset)
--			return (off64_t)-1;
-+			return (off_t)-1;
- 		offset -=3D cache_offset;
- 	}
-=20
--	ret =3D lseek64(msg_handle->cfd, offset, whence);
--	if (ret =3D=3D (off64_t)-1)
-+	ret =3D lseek(msg_handle->cfd, offset, whence);
-+	if (ret =3D=3D (off_t)-1)
- 		return ret;
-=20
- 	return ret + cache_offset;
-@@ -639,7 +639,7 @@ static int flush_cache(struct tracecmd_msg_handle *msg=
_handle)
- 	if (!msg_handle->cache || fd < 0)
- 		return 0;
- 	msg_handle->cache =3D false;
--	if (lseek64(fd, 0, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (lseek(fd, 0, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
- 	do {
- 		ret =3D read(fd, buf, MSG_MAX_DATA_LEN);
-@@ -650,8 +650,8 @@ static int flush_cache(struct tracecmd_msg_handle *msg=
_handle)
- 			break;
- 	} while (ret >=3D 0);
-=20
--	msg_handle->cache_start_offset =3D lseek64(fd, 0, SEEK_CUR);
--	if (msg_handle->cache_start_offset =3D=3D (off64_t)-1)
-+	msg_handle->cache_start_offset =3D lseek(fd, 0, SEEK_CUR);
-+	if (msg_handle->cache_start_offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	close(fd);
-diff --git a/lib/trace-cmd/trace-output.c b/lib/trace-cmd/trace-output.c
-index 1c0f7b77..ad740d65 100644
---- a/lib/trace-cmd/trace-output.c
-+++ b/lib/trace-cmd/trace-output.c
-@@ -112,7 +112,7 @@ do_write_check(struct tracecmd_output *handle, const v=
oid *data, long long size)
- 	return __do_write_check(handle->fd, data, size);
- }
-=20
--static inline off64_t do_lseek(struct tracecmd_output *handle, off_t offs=
et, int whence)
-+static inline off_t do_lseek(struct tracecmd_output *handle, off_t offset=
, int whence)
- {
- 	if (handle->do_compress)
- 		return tracecmd_compress_lseek(handle->compress, offset, whence);
-@@ -120,7 +120,7 @@ static inline off64_t do_lseek(struct tracecmd_output =
*handle, off_t offset, int
- 	if (handle->msg_handle)
- 		return msg_lseek(handle->msg_handle, offset, whence);
-=20
--	return lseek64(handle->fd, offset, whence);
-+	return lseek(handle->fd, offset, whence);
- }
-=20
- static inline int do_preed(struct tracecmd_output *handle, void *dst, int=
 len, off_t offset)
-@@ -526,12 +526,12 @@ out_write_section_header(struct tracecmd_output *han=
dle, unsigned short header_i
- 	/* Section ID */
- 	endian2 =3D convert_endian_2(handle, header_id);
- 	if (do_write_check(handle, &endian2, 2))
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	/* Section flags */
- 	endian2 =3D convert_endian_2(handle, flags);
- 	if (do_write_check(handle, &endian2, 2))
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	/* Section description */
- 	if (description)
-@@ -540,13 +540,13 @@ out_write_section_header(struct tracecmd_output *han=
dle, unsigned short header_i
- 		desc =3D -1;
- 	endian4 =3D convert_endian_4(handle, desc);
- 	if (do_write_check(handle, &endian4, 4))
--		return (off64_t)-1;
-+		return (off_t)-1;
-=20
- 	offset =3D do_lseek(handle, 0, SEEK_CUR);
- 	size =3D 0;
- 	/* Reserve for section size */
- 	if (do_write_check(handle, &size, 8))
--		return (off64_t)-1;
-+		return (off_t)-1;
- 	return offset;
- }
-=20
-@@ -567,13 +567,13 @@ __hidden int out_update_section_header(struct tracec=
md_output *handle, tsize_t o
- 	if (size < 8)
- 		return -1;
- 	size -=3D 8;
--	if (do_lseek(handle, offset, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (do_lseek(handle, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	endian8 =3D convert_endian_8(handle, size);
- 	if (do_write_check(handle, &endian8, 8))
- 		return -1;
--	if (do_lseek(handle, current, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (do_lseek(handle, current, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
- 	return 0;
- }
-@@ -595,7 +595,7 @@ static int save_string_section(struct tracecmd_output =
*handle, bool compress)
- 	if (compress)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_STRINGS, "st=
rings", flags, false);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	out_compression_start(handle, compress);
-@@ -645,7 +645,7 @@ static int read_header_files(struct tracecmd_output *h=
andle, bool compress)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_HEADER_INFO,
- 					  "headers", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	out_compression_start(handle, compress);
-@@ -973,7 +973,7 @@ static int read_ftrace_files(struct tracecmd_output *h=
andle, bool compress)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_FTRACE_EVENT=
S,
- 					  "ftrace events", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	create_event_list_item(handle, &systems, &list);
-@@ -1032,7 +1032,7 @@ static int read_event_files(struct tracecmd_output *=
handle,
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_EVENT_FORMAT=
S,
- 					  "events format", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
- 	/*
- 	 * If any of the list is the special keyword "all" then
-@@ -1146,7 +1146,7 @@ static int read_proc_kallsyms(struct tracecmd_output=
 *handle, bool compress)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_KALLSYMS,
- 					  "kallsyms", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	out_compression_start(handle, compress);
-@@ -1210,7 +1210,7 @@ static int read_ftrace_printk(struct tracecmd_output=
 *handle, bool compress)
- 	if (compress)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_PRINTK, "pri=
ntk", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	out_compression_start(handle, compress);
-@@ -1255,8 +1255,8 @@ static int save_tracing_file_data(struct tracecmd_ou=
tput *handle,
- 	unsigned long long endian8;
- 	char *file =3D NULL;
- 	struct stat st;
--	off64_t check_size;
--	off64_t size;
-+	off_t check_size;
-+	off_t size;
- 	int ret =3D -1;
-=20
- 	file =3D get_tracing_file(handle, filename);
-@@ -1850,9 +1850,9 @@ static int write_options_v6(struct tracecmd_output *=
handle)
- 	return 0;
- }
-=20
--static int update_options_start(struct tracecmd_output *handle, off64_t o=
ffset)
-+static int update_options_start(struct tracecmd_output *handle, off_t off=
set)
- {
--	if (do_lseek(handle, handle->options_start, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (do_lseek(handle, handle->options_start, SEEK_SET) =3D=3D (off_t)-1)
- 		return -1;
- 	offset =3D convert_endian_8(handle, offset);
- 	if (do_write_check(handle, &offset, 8))
-@@ -1875,7 +1875,7 @@ static int update_options_start(struct tracecmd_outp=
ut *handle, off64_t offset)
-  *
-  * Returns zero on success and -1 on error.
-  */
--int tracecmd_prepare_options(struct tracecmd_output *handle, off64_t offs=
et, int whence)
-+int tracecmd_prepare_options(struct tracecmd_output *handle, off_t offset=
, int whence)
- {
- 	tsize_t curr;
- 	int ret;
-@@ -1895,7 +1895,7 @@ int tracecmd_prepare_options(struct tracecmd_output =
*handle, off64_t offset, int
- 		break;
- 	case SEEK_END:
- 		offset =3D do_lseek(handle, offset, SEEK_END);
--		if (offset =3D=3D (off64_t)-1)
-+		if (offset =3D=3D (off_t)-1)
- 			return -1;
- 		break;
- 	}
-@@ -2067,7 +2067,7 @@ __hidden void *trace_get_options(struct tracecmd_out=
put *handle, size_t *len)
- 	if (!buf)
- 		goto out;
-=20
--	if (do_lseek(&out_handle, 0, SEEK_SET) =3D=3D (off64_t)-1)
-+	if (do_lseek(&out_handle, 0, SEEK_SET) =3D=3D (off_t)-1)
- 		goto out;
- 	*len =3D read(msg_handle.cfd, buf, offset);
- 	if (*len !=3D offset) {
-@@ -2278,7 +2278,7 @@ int tracecmd_write_cmdlines(struct tracecmd_output *=
handle)
- 		flags |=3D TRACECMD_SEC_FL_COMPRESS;
- 	offset =3D out_write_section_header(handle, TRACECMD_OPTION_CMDLINES,
- 					  "command lines", flags, true);
--	if (offset =3D=3D (off64_t)-1)
-+	if (offset =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	out_compression_start(handle, compress);
-@@ -2527,7 +2527,7 @@ static int update_buffer_cpu_offset_v6(struct tracec=
md_output *handle,
- 	current =3D do_lseek(handle, 0, SEEK_CUR);
-=20
- 	/* Go to the option data, where will write the offest */
--	if (do_lseek(handle, b_offset, SEEK_SET) =3D=3D (off64_t)-1) {
-+	if (do_lseek(handle, b_offset, SEEK_SET) =3D=3D (off_t)-1) {
- 		tracecmd_warning("could not seek to %lld", b_offset);
- 		return -1;
- 	}
-@@ -2536,7 +2536,7 @@ static int update_buffer_cpu_offset_v6(struct tracec=
md_output *handle,
- 		return -1;
-=20
- 	/* Go back to end of file */
--	if (do_lseek(handle, current, SEEK_SET) =3D=3D (off64_t)-1) {
-+	if (do_lseek(handle, current, SEEK_SET) =3D=3D (off_t)-1) {
- 		tracecmd_warning("could not seek to %lld", offset);
- 		return -1;
- 	}
-@@ -2660,7 +2660,7 @@ __hidden int out_write_cpu_data(struct tracecmd_outp=
ut *handle,
- 		data_files[i].data_offset &=3D ~(page_size - 1);
-=20
- 		ret =3D do_lseek(handle, data_files[i].data_offset, SEEK_SET);
--		if (ret =3D=3D (off64_t)-1)
-+		if (ret =3D=3D (off_t)-1)
- 			goto out_free;
-=20
- 		if (!tracecmd_get_quiet(handle))
-@@ -2668,7 +2668,7 @@ __hidden int out_write_cpu_data(struct tracecmd_outp=
ut *handle,
- 				i, (unsigned long long)data_files[i].data_offset);
-=20
- 		if (data[i].size) {
--			if (lseek64(data[i].fd, data[i].offset, SEEK_SET) =3D=3D (off64_t)-1)
-+			if (lseek(data[i].fd, data[i].offset, SEEK_SET) =3D=3D (off_t)-1)
- 				goto out_free;
- 			read_size =3D out_copy_fd_compress(handle, data[i].fd,
- 							 data[i].size, &data_files[i].write_size,
-@@ -2686,19 +2686,19 @@ __hidden int out_write_cpu_data(struct tracecmd_ou=
tput *handle,
-=20
- 		if (!HAS_SECTIONS(handle)) {
- 			/* Write the real CPU data offset in the file */
--			if (do_lseek(handle, data_files[i].file_data_offset, SEEK_SET) =3D=3D =
(off64_t)-1)
-+			if (do_lseek(handle, data_files[i].file_data_offset, SEEK_SET) =3D=3D =
(off_t)-1)
- 				goto out_free;
- 			endian8 =3D convert_endian_8(handle, data_files[i].data_offset);
- 			if (do_write_check(handle, &endian8, 8))
- 				goto out_free;
- 			/* Write the real CPU data size in the file */
--			if (do_lseek(handle, data_files[i].file_write_size, SEEK_SET) =3D=3D (=
off64_t)-1)
-+			if (do_lseek(handle, data_files[i].file_write_size, SEEK_SET) =3D=3D (=
off_t)-1)
- 				goto out_free;
- 			endian8 =3D convert_endian_8(handle, data_files[i].write_size);
- 			if (do_write_check(handle, &endian8, 8))
- 				goto out_free;
- 			offset =3D data_files[i].data_offset + data_files[i].write_size;
--			if (do_lseek(handle, offset, SEEK_SET) =3D=3D (off64_t)-1)
-+			if (do_lseek(handle, offset, SEEK_SET) =3D=3D (off_t)-1)
- 				goto out_free;
- 		}
- 		if (!tracecmd_get_quiet(handle)) {
-@@ -2717,7 +2717,7 @@ __hidden int out_write_cpu_data(struct tracecmd_outp=
ut *handle,
- 		goto out_free;
-=20
- 	free(data_files);
--	if (do_lseek(handle, 0, SEEK_END) =3D=3D (off64_t)-1)
-+	if (do_lseek(handle, 0, SEEK_END) =3D=3D (off_t)-1)
- 		return -1;
-=20
- 	if (out_update_section_header(handle, offset))
-@@ -2986,7 +2986,7 @@ __hidden int out_save_options_offset(struct tracecmd=
_output *handle, unsigned lo
- 			return -1;
-=20
- 		new =3D do_lseek(handle, 0, SEEK_CUR);
--		if (do_lseek(handle, handle->options_start, SEEK_SET) =3D=3D (off64_t)-=
1)
-+		if (do_lseek(handle, handle->options_start, SEEK_SET) =3D=3D (off_t)-1)
- 			return -1;
-=20
- 		en8 =3D convert_endian_8(handle, start);
-@@ -2994,7 +2994,7 @@ __hidden int out_save_options_offset(struct tracecmd=
_output *handle, unsigned lo
- 			return -1;
-=20
- 		handle->options_start =3D new;
--		if (do_lseek(handle, new, SEEK_SET) =3D=3D (off64_t)-1)
-+		if (do_lseek(handle, new, SEEK_SET) =3D=3D (off_t)-1)
- 			return -1;
- 	} else {
- 		handle->options_start =3D start;
-diff --git a/lib/trace-cmd/trace-recorder.c b/lib/trace-cmd/trace-recorder=
.c
-index 23499f30..c172ad64 100644
---- a/lib/trace-cmd/trace-recorder.c
-+++ b/lib/trace-cmd/trace-recorder.c
-@@ -51,7 +51,7 @@ static int append_file(int size, int dst, int src)
- 	char buf[size];
- 	int r;
-=20
--	lseek64(src, 0, SEEK_SET);
-+	lseek(src, 0, SEEK_SET);
-=20
- 	/* If there's an error, then we are pretty much screwed :-p */
- 	do {
-@@ -82,10 +82,10 @@ void tracecmd_free_recorder(struct tracecmd_recorder *=
recorder)
- 					  recorder->fd2, recorder->fd1);
- 			/* Error on copying, then just keep fd1 */
- 			if (ret) {
--				lseek64(recorder->fd1, 0, SEEK_END);
-+				lseek(recorder->fd1, 0, SEEK_END);
- 				goto close;
- 			}
--			lseek64(recorder->fd1, 0, SEEK_SET);
-+			lseek(recorder->fd1, 0, SEEK_SET);
- 			ftruncate(recorder->fd1, 0);
- 		}
- 		append_file(recorder->page_size, recorder->fd1, recorder->fd2);
-@@ -305,7 +305,7 @@ static inline void update_fd(struct tracecmd_recorder =
*recorder, int size)
- 		fd =3D recorder->fd1;
-=20
- 	/* Zero out the new file we are writing to */
--	lseek64(fd, 0, SEEK_SET);
-+	lseek(fd, 0, SEEK_SET);
- 	ftruncate(fd, 0);
-=20
- 	recorder->fd =3D fd;
-diff --git a/tracecmd/trace-dump.c b/tracecmd/trace-dump.c
-index 22e3d871..11c1baf1 100644
---- a/tracecmd/trace-dump.c
-+++ b/tracecmd/trace-dump.c
-@@ -101,7 +101,7 @@ static int do_lseek(int fd, int offset, int whence)
- 	if (read_compress)
- 		return tracecmd_compress_lseek(compress, offset, whence);
-=20
--	return lseek64(fd, offset, whence);
-+	return lseek(fd, offset, whence);
- }
-=20
- static int read_file_string(int fd, char *dst, int len)
-@@ -446,7 +446,7 @@ static void dump_section_header(int fd, enum dump_item=
s v, unsigned short *flags
- 	const char *desc;
- 	int desc_id;
-=20
--	offset =3D lseek64(fd, 0, SEEK_CUR);
-+	offset =3D lseek(fd, 0, SEEK_CUR);
- 	if (read_file_number(fd, &id, 2))
- 		die("cannot read the section id");
-=20
-@@ -500,13 +500,13 @@ static void dump_option_buffer(int fd, unsigned shor=
t option, int size)
- 		return;
- 	}
-=20
--	current =3D lseek64(fd, 0, SEEK_CUR);
--	if (lseek64(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	current =3D lseek(fd, 0, SEEK_CUR);
-+	if (lseek(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot goto buffer offset %lld", offset);
-=20
- 	dump_section_header(fd, FLYRECORD, &flags);
-=20
--	if (lseek64(fd, current, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(fd, current, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot go back to buffer option");
-=20
- 	do_print(OPTIONS|FLYRECORD, "\t\t[Option BUFFER, %d bytes]\n", size);
-@@ -773,7 +773,7 @@ static void dump_sections(int fd, int count)
- 	unsigned short flags;
-=20
- 	while (sec) {
--		if (lseek64(fd, sec->offset, SEEK_SET) =3D=3D (off_t)-1)
-+		if (lseek(fd, sec->offset, SEEK_SET) =3D=3D (off_t)-1)
- 			die("cannot goto option offset %lld", sec->offset);
-=20
- 		dump_section_header(fd, sec->verbosity, &flags);
-@@ -826,7 +826,7 @@ static int dump_option_done(int fd, int size)
- 	if (!offset)
- 		return 0;
-=20
--	if (lseek64(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot goto next options offset %lld", offset);
-=20
- 	do_print(OPTIONS, "\n\n");
-@@ -1006,7 +1006,7 @@ static void dump_therest(int fd)
- 		else if (strncmp(str, HEAD_FLYRECORD, 10) =3D=3D 0)
- 			dump_flyrecord(fd);
- 		else {
--			lseek64(fd, -10, SEEK_CUR);
-+			lseek(fd, -10, SEEK_CUR);
- 			break;
- 		}
- 	}
-@@ -1060,7 +1060,7 @@ static void get_meta_strings(int fd)
- 	unsigned short fl, id;
- 	int desc_id;
-=20
--	offset =3D lseek64(fd, 0, SEEK_CUR);
-+	offset =3D lseek(fd, 0, SEEK_CUR);
- 	do {
- 		if (read_file_number(fd, &id, 2))
- 			break;
-@@ -1074,7 +1074,7 @@ static void get_meta_strings(int fd)
- 			if ((fl & TRACECMD_SEC_FL_COMPRESS)) {
- 				read_file_number(fd, &csize, 4);
- 				read_file_number(fd, &rsize, 4);
--				lseek64(fd, -8, SEEK_CUR);
-+				lseek(fd, -8, SEEK_CUR);
- 				if (uncompress_block())
- 					break;
- 			} else {
-@@ -1083,12 +1083,12 @@ static void get_meta_strings(int fd)
- 			read_metadata_strings(fd, rsize);
- 			uncompress_reset();
- 		} else {
--			if (lseek64(fd, size, SEEK_CUR) =3D=3D (off_t)-1)
-+			if (lseek(fd, size, SEEK_CUR) =3D=3D (off_t)-1)
- 				break;
- 		}
- 	} while (1);
-=20
--	if (lseek64(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot restore the original file location");
- }
-=20
-@@ -1102,9 +1102,9 @@ static int walk_v7_sections(int fd)
- 	int desc_id;
- 	const char *desc;
-=20
--	offset =3D lseek64(fd, 0, SEEK_CUR);
-+	offset =3D lseek(fd, 0, SEEK_CUR);
- 	do {
--		soffset =3D lseek64(fd, 0, SEEK_CUR);
-+		soffset =3D lseek(fd, 0, SEEK_CUR);
- 		if (read_file_number(fd, &id, 2))
- 			break;
-=20
-@@ -1149,11 +1149,11 @@ static int walk_v7_sections(int fd)
- 				 id, soffset, desc, fl, size);
- 		}
-=20
--		if (lseek64(fd, size, SEEK_CUR) =3D=3D (off_t)-1)
-+		if (lseek(fd, size, SEEK_CUR) =3D=3D (off_t)-1)
- 			break;
- 	} while (1);
-=20
--	if (lseek64(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot restore the original file location");
-=20
- 	return count;
-@@ -1170,7 +1170,7 @@ static void dump_v7_file(int fd)
- 	get_meta_strings(fd);
- 	sections =3D walk_v7_sections(fd);
-=20
--	if (lseek64(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
-+	if (lseek(fd, offset, SEEK_SET) =3D=3D (off_t)-1)
- 		die("cannot goto options offset %lld", offset);
-=20
- 	dump_options(fd);
-diff --git a/tracecmd/trace-read.c b/tracecmd/trace-read.c
-index 224a6dde..c094ad6a 100644
---- a/tracecmd/trace-read.c
-+++ b/tracecmd/trace-read.c
-@@ -195,7 +195,7 @@ static void print_event(struct trace_seq *s, struct tr=
acecmd_input *handle,
- #define TEST_READ_AT 0
- #if TEST_READ_AT
- #define DO_TEST
--static off64_t test_read_at_offset;
-+static off_t test_read_at_offset;
- static int test_read_at_copy =3D 100;
- static int test_read_at_index;
- static void show_test(struct tracecmd_input *handle)
---=20
-2.39.0
-
diff --git a/meta-oe/recipes-kernel/trace-cmd/files/0002-Drop-using-_LARGEF=
ILE64_SOURCE.patch b/meta-oe/recipes-kernel/trace-cmd/files/0002-Drop-using=
-_LARGEFILE64_SOURCE.patch
deleted file mode 100644
index 7b2ea79eb3..0000000000
--- a/meta-oe/recipes-kernel/trace-cmd/files/0002-Drop-using-_LARGEFILE64_S=
OURCE.patch
+++ /dev/null
@@ -1,145 +0,0 @@
-From 47005e155c291ee6a2460cbf9eee604997e87063 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Mon, 9 Jan 2023 14:48:49 -0800
-Subject: [PATCH 2/2] Drop using _LARGEFILE64_SOURCE
-
-Its no longer needed since we have dropped using LF64 interfaces
-
-Upstream-Status: Submitted [https://lore.kernel.org/linux-trace-devel/2023=
0109225315.1284538-2-raj.khem@gmail.com/T/#u]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- lib/trace-cmd/trace-input.c    | 1 -
- lib/trace-cmd/trace-output.c   | 1 -
- lib/trace-cmd/trace-recorder.c | 1 -
- tracecmd/trace-hist.c          | 1 -
- tracecmd/trace-listen.c        | 1 -
- tracecmd/trace-mem.c           | 1 -
- tracecmd/trace-profile.c       | 1 -
- tracecmd/trace-read.c          | 1 -
- tracecmd/trace-restore.c       | 1 -
- tracecmd/trace-split.c         | 1 -
- 10 files changed, 10 deletions(-)
-
-diff --git a/lib/trace-cmd/trace-input.c b/lib/trace-cmd/trace-input.c
-index 9b128403..3dd13ce4 100644
---- a/lib/trace-cmd/trace-input.c
-+++ b/lib/trace-cmd/trace-input.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <stdbool.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/lib/trace-cmd/trace-output.c b/lib/trace-cmd/trace-output.c
-index ad740d65..eee847e3 100644
---- a/lib/trace-cmd/trace-output.c
-+++ b/lib/trace-cmd/trace-output.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/lib/trace-cmd/trace-recorder.c b/lib/trace-cmd/trace-recorder=
.c
-index c172ad64..70ce52e2 100644
---- a/lib/trace-cmd/trace-recorder.c
-+++ b/lib/trace-cmd/trace-recorder.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <stdio.h>
- #include <stdlib.h>
- #include <fcntl.h>
-diff --git a/tracecmd/trace-hist.c b/tracecmd/trace-hist.c
-index efb790ac..62fe4f9b 100644
---- a/tracecmd/trace-hist.c
-+++ b/tracecmd/trace-hist.c
-@@ -5,7 +5,6 @@
-  * Several of the ideas in this file came from Arnaldo Carvalho de Melo's
-  * work on the perf ui.
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/tracecmd/trace-listen.c b/tracecmd/trace-listen.c
-index 86d2b9e9..e95c5711 100644
---- a/tracecmd/trace-listen.c
-+++ b/tracecmd/trace-listen.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/tracecmd/trace-mem.c b/tracecmd/trace-mem.c
-index 25eb0861..3e1ac9f3 100644
---- a/tracecmd/trace-mem.c
-+++ b/tracecmd/trace-mem.c
-@@ -11,7 +11,6 @@
-  * was written for the newer version. I decided to do some of it here
-  * in C.
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/tracecmd/trace-profile.c b/tracecmd/trace-profile.c
-index 6a2cc3d0..d12a0e5e 100644
---- a/tracecmd/trace-profile.c
-+++ b/tracecmd/trace-profile.c
-@@ -5,7 +5,6 @@
-  */
-=20
- /** FIXME: Convert numbers based on machine and file */
--#define _LARGEFILE64_SOURCE
- #include <stdio.h>
- #include <stdlib.h>
- #include <string.h>
-diff --git a/tracecmd/trace-read.c b/tracecmd/trace-read.c
-index c094ad6a..52ba818e 100644
---- a/tracecmd/trace-read.c
-+++ b/tracecmd/trace-read.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/tracecmd/trace-restore.c b/tracecmd/trace-restore.c
-index 5bf29c52..e9ca3225 100644
---- a/tracecmd/trace-restore.c
-+++ b/tracecmd/trace-restore.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2009, 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.=
com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/tracecmd/trace-split.c b/tracecmd/trace-split.c
-index 851ec94e..1daa847d 100644
---- a/tracecmd/trace-split.c
-+++ b/tracecmd/trace-split.c
-@@ -3,7 +3,6 @@
-  * Copyright (C) 2010 Red Hat Inc, Steven Rostedt <srostedt@redhat.com>
-  *
-  */
--#define _LARGEFILE64_SOURCE
- #include <dirent.h>
- #include <stdio.h>
- #include <stdlib.h>
---=20
-2.39.0
-
diff --git a/meta-oe/recipes-kernel/trace-cmd/trace-cmd_3.1.5.bb b/meta-oe/=
recipes-kernel/trace-cmd/trace-cmd_3.4.bb
similarity index 85%
rename from meta-oe/recipes-kernel/trace-cmd/trace-cmd_3.1.5.bb
rename to meta-oe/recipes-kernel/trace-cmd/trace-cmd_3.4.bb
index 7b3bcfdcf2..51e1f8bd50 100644
--- a/meta-oe/recipes-kernel/trace-cmd/trace-cmd_3.1.5.bb
+++ b/meta-oe/recipes-kernel/trace-cmd/trace-cmd_3.4.bb
@@ -8,10 +8,8 @@ LIC_FILES_CHKSUM =3D " \
     "
=20
 SRC_URI =3D "git://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git;br=
anch=3Dmaster;protocol=3Dhttps \
-           file://0001-Replace-LFS64-interfaces-off64_t-and-lseek64.patch \
-           file://0002-Drop-using-_LARGEFILE64_SOURCE.patch \
            file://0001-Do-not-emit-useless-rpath.patch"
-SRCREV =3D "18233e4c32857cb7ddd4960beeec8360ed834fc5"
+SRCREV =3D "3ce20923b3efa60d417da7acc8a327615fbd1419"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^trace-cmd-v(?P<pver>\d+(\.\d+)+)$"
=20
=20
