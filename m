Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512324;
	b=oK7Yw8cJmObyVj0lLORVhakSrNrU+nvAYHcwDhssuc72j6Hqkv4tg4gJ3cQnY1HdlCMu
	 dLiHiFMrD8SK3uNA6w3XziUQU2da7VNI8lV8f4SRlSszbt9NIuwVU0jJjcnqvfM/EJRKh
	 QwIWAKBqYqfJPZ+RprG4UocfE0Udsatj5ScBe9HIE85kfKXzDb9PeoCqGRUOJso5TJtHg
	 Bl3Rf6mrEa36Wtmzf88sr1DxK4Tcwh5N1bYpPSGjCgEiowJ7va0wf+xG8ILSX+eTisw9x
	 1xFdRTVdeODULQDQuskqdemkwKzgbr6Ia62hrEEAVJ/qj5Dyoql5l5gZix1ljteeM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
	b=wSOvE2CUMMDTeXNDLr0WZZhDKBoZyrgWITJVegeN1M9nEsAmsU8xXMOWsA0UgPB7eXTO
	 zcD0eP21Z5tiVkFu9d2e0GMrKZCFdjZC5aX+Lh7EUCN8CAuS1skcZmHroBGOvyMEiaGae
	 7tbbVPCfM6hO1nLT5Shrqdcbm0K8Ry8R9Nj7fj3YLa0rtfJA/jYT4W8MOpSxfeIiS8mgZ
	 EGHk/olNpI9l3LroYUkQaYTasn3grYF7RaumnYVc543YieA4O+mdKGHu686atBckttTBi
	 TIOy+Xj7tfyea57vb2gk3kTJ/WoPRKqulz1HbVQIVnTir8NZ5pM+chBPo69ExpwEAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TjEhbH32;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B79606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TjEhbH32
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57e47de950fso1300710b6e.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512323; x=1797117123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=TjEhbH32NAM/YqGWm+wDLFsSJhgcio1uF/wGikw9ScZC7XLgYa5CHJu1DmFMpfrKbm
         QcSwAUEx5/0z/zIb4DzfRVKpoMulp/vt0G0GPJwyDOanB7VLDt7fhNZ94F1//JkMr3o6
         4Q6LWYjvc1m7INvS6sZHksCsbXuXkawLJKiICoK0Z3wdWd8ELd8kuEosV3ev5oSGOZmK
         zXIFwxkeeRXRGBoailezlexRPT1/alJoRMANv6QLiNQsCYZzarw7Th3bff0iBt2Zslu+
         lhQ92KehdD/wDON4c+Y8Zu9Z3J+7v6OWUffTvOPsPINBO3RV+OMldkPPGbq2GQ+OHV6A
         AuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512323; x=1797117123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=w/QGRo225EiVHxgvsUckF1NOk1yjoXGzdPsq2xfrkXJV2kqcx0JKO0FIf4+csUEc9U
         +H+kbRVRRdh04qNsIXCWKSBWZsaFUW1mp2OWdNtSbZ0LXYuI6z1exV8oqbiISrugmilP
         BgHDwvBY5myBgpL7aq+LFwhxmoKv4cs+/gqc3rMp9QGiGKHuBDlmVCRD2dTwJCF1iYNr
         rnZl8IBdUKmwh4FfMsxvawO3hAcy7C1ORtK1aJVKrTUfbq6JRIwQm09fyHqoz1DBMeKN
         hOlucix5w12IytR/qeXcSpidwFnecFFgr6u39HstGNtMYQvPyCP4UvMfonIK7Sqhru0v
         4gaQ==
X-Gm-Message-State: APuU4Z8ykDkAl8+V8CY8bGFUYexCSf2gmn00ggzfqKymBmUnruvonIhX
	Sg/Etxw7HthIqK36miqpjCyg2txp/O+UeBKiO/fSAfCQcozfm2QZXXZW3j/DEQW9fFGIqXCKXgn
	XAqgmbNs=
X-Gm-Gg: AZFdTZeE5gjMzzTYMWS2T8F5EmBIGGlsJuuIzjJDwNg9apiOlmXqBKP91onGjL1vbiZ
	sa3G3AvGk5XZnZfa/O3R1F1cJ2Ycdxqyudpk6M37uwdPf59Fs43afY9M8+WEvrV8Isih4vDzE6u
	1gJ/6vkEsfvg88uPv3hiRwOQz0rGn3aoQn+03PKeckL3hQRyPT2JUzB71kJVsDYbRPc5X1yrk/E
	JgIhLDdO82oOLJEoz5uHZ90C1w2OwMcshTUZzCD7mNXSqZk9cXdxACRvHeVFULJ1HswZYB9jMis
	MSla7C0QfOwlHhhg2/eMov/myvwQ3h59/ids7dFehWzZKZ8Vxnpj8NsQCdAQE0nQ9T9Q1on3mlr
	HEMXG+HjAt7Gp3DztblJrbNphcedsgtvBi7BoYix8PWChgbBRzA223hWEltGY+K/r7vuGHi7ZfP
	XkMb95yOBLnzZ9lIBTTWbgJX3Wiyg44+G3L6WVOuQX0zKdhUB90R2w5vBz9Ga6XJbOYc3rHyEZ7
	eyPw26i3Ku1EnAIw9X4z6UETTmTVF+RICAcH3Ip1pyNZSUZPAijM9C2RlZLzGXe6gywThM1y/Ur
	mVpWWKVuTrJa/U4a+0uQ/fYIuV2D4nAo0IP1WgQ2ueHEN06IvIWPH+ac0RqAzcq3FcYNs93j8sI
	HWvQKeQiutaLJAt+UA1wxwpDHgC6Z9P7a0PerQeyir4StlK8hdzVvopWBRw==
X-Received: by 2002:a05:6808:250e:b0:4f4:6421:5efe with SMTP id 5614622812f47-57f207e26a3mr5688595b6e.36.1796512323538;
        Sat, 05 Dec 2026 15:12:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 07/14] io_uring/filetable: don't install O_PATH files
Date: Sat,  5 Dec 2026 23:11:40 +0000
Message-ID: <20261205231147.4095031-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chris Mason <mason@kernel.org>

Commit e49d115878796b7b7f77f821d67b7b2f7ccaf400 upstream.

IORING_OP_FADVISE with POSIX_FADV_WILLNEED on a fixed file that was
opened with O_PATH can dereference a NULL pointer in the readahead code
of the filesystem.

The opcode handlers are written like the system calls that they mirror,
which get their file from fdget() and so never see an O_PATH file.
io_uring has to keep that true for req->file. io_file_get_normal() does,
with fget(). io_file_get_fixed() checks nothing, so a fixed file table
must never hold an O_PATH file. The register and update paths take their
files from fget(). But a direct open, IORING_OP_OPENAT or
IORING_OP_OPENAT2 with sqe->file_index set, installs the file that
do_file_open() returns, and io_install_fixed_file() refuses nothing but
io_uring files.

With O_PATH, do_dentry_open() returns before it calls ->open(), so
file->private_data stays NULL. generic_fadvise() has no check of its own
and starts readahead with that file, and fuse_send_readpages(), for one,
dereferences file->private_data.

The fix used here is to refuse O_PATH files in io_install_fixed_file()
as well, so that a direct open gives what an open followed by a register
gives.

A direct open with O_PATH now fails with -EBADF. Until now the slot
could be turned into a descriptor with IORING_OP_FIXED_FD_INSTALL,
passed to another ring with IORING_MSG_SEND_FD, and used with
IORING_OP_FGETXATTR and IORING_OP_FSETXATTR. No program that does so is
known, and a fixed file can't serve as the directory of a lookup.

Fixes: b9445598d8c6 ("io_uring: openat directly into fixed fd table")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/filetable.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/filetable.c b/io_uring/filetable.c
index cb1838c9fc37..f547ab1193b1 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -67,6 +67,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_table.data.nr)
 		return -ENXIO;
 	if (slot_index >= ctx->file_table.data.nr)
-- 
2.55.0

