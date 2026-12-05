Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512398;
	b=IBesO3rtv+NajuGa/NGMzFTc+2HzoY/LXJysOY5xcVBWHZ4/G5TmkjyYGwSFm5x74I8O
	 cw/pUExJNWCq9h634Yi64drTHGyDfAJbLM68v06pP7134GII2Uos7rk3xLNGtI9p/KsAE
	 gZihavEVZTykM8TYY9raZtyKzbuaHVhX+Z0MbRBoB90rb/MLgDZwj+27PgTkqMZbFiJPR
	 bSRR19x8d+irGPhzMGFGAFf3+EKUdRLhxXONbdvyPTnysIzzxmEcWwvnzKLnnINMelrcM
	 dIsOD6s4NG0EnKcDDnua6v+ypVJnm7IZ33H6oGYdV+wPG6cjWe3jRFdYuC3EeqY+GUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
	b=NfASfbj5Eyi4OzqUGtDekiySjGYf+uJaknbQpyXGlGMU6dxNZww0rLFKC4EwJAvqAKXz
	 YAnCS6KawFXc5SQPIeosZ7SwPAx4CHqTukiZdJztzRBLqz+P7TqhLfCZsz8hPJNBOOuuQ
	 bj+xllHgl5JU2N3oEfjns/yad0LqQ8bkEcNi165WAvpZBZjwsKox6ZTPpNoVxvaJQL5IE
	 10ysTdSJVgdGYsaHLCeGgKh6mDFZe4Q4MIQ8NBSmTMGc7gc3J4FAntd4rKjohKZH1E7N8
	 sXbciKnBnVn8Mly4c+Nj0Dijh6zPMnSHnyiso1nUzMXbXYzWBV1+PZMSl5xsQIeD2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eKrcTnLX;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F33606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eKrcTnLX
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6e560e00a86so1097434eaf.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512397; x=1797117197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=eKrcTnLXOvh9eOH39HQcKxNJja/Bs+D6wbb41wyNz8+QV/s9Zs3QR7zEGKl+T64ckC
         nQvdvv9a3L8daQJbRUE9+ss3n9G+fbOZFXYNUX3A+5Zp67A9YA3ekm1agYlmMKCvfYGb
         XQOrNFjCSmlNOLSFM+mA1yjLhpr5tB3beH2vqdT8vojoLYbBsr6IyLYSogd2TkWDkUym
         cEHCvug8q/W8m8q67cJTW+xFPhYMvt0OnPfQ/1RXKV5CjaTUsXZU2n6S/sHhrLTrWCM4
         UiqI33Bp3dCSdvNJzDhWerjC2CW18PdWTzFvMSVOJ0Ai/rCUKwWdZEaGetOF77IBhUJ/
         7MZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512397; x=1797117197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=bgKS6K/CyZVJS1xGNMvBqj49fdnjNn0cHfLsxyfm9rPKFoYh4AemmobNGJQBEi0olP
         vgqSSOUSxIJu+n1oqw3h00gNgA8TUsKISKJ1vZJtsIkXL1tllFGwsic0eRTNh/Pl/3wR
         yRokvfaI78ki6YvBmdfArFX827lKAUS6nIRmLWvpU4pCvOs8pJuErsWmQIkfFHc6pD6z
         //FYTJ3FA6LNwLXVypNwh91ichJUzBuh+kGq6xjLOhN24R7qtv7Cpj37YP3WsSixAvjx
         3tN3pZI2aZy1lLH3mibsUGgF9RHcKzJ1YCoIR0kd1/BNlxb7N6RIUg+L0H2vWXJm0lFW
         bCEA==
X-Gm-Message-State: APuU4Z9UwGkftqR170UWq8bVaA0G+1N6z8ulzabMDKrjQ8dEqvoCxEo+
	VTAv3pMqO7CMtBDkG+uShf3WBh1/5cvy2CbZ6X8ct4BeujU08OAx6LobOL4O4o047tKLN+XE8Jk
	T3AzN9RE=
X-Gm-Gg: AZFdTZc2v0EShgeblKV2e6GxvoyOxHWL/YjdkqnImNzHKVCBAtHk4aovL139si9JqXk
	Adjfhj7hK0E6iHlP5+/DJFGJqHj5Ix5TgVdccFUQufMPjocReN9ub4Yu8JLg7KlX/4NW7eLbhq6
	9kjcKjMfwEUT3PFj/ikZ/QE+G4oXrXR75xdyOGYUVPDIsYtJFy5g7L1qs5lkxjkNfesXCUwC4ak
	euGbHh/w3d7nPP3NzD55DcomLHwS3kqjVKEXLtrlNTNYZVFRDwCRMOyPrnQGCtThLTRwxYOW+Mt
	4fMWeRqIIuAwi83Om+ioVjrtADR9NH+zFOSaO6xz6CIJiA7jyay0QI1kopgg6xxmY2F/bf9Sec4
	pbjFerxZiQOQUxVcWj60MYTyWrFt/ETE3Uby4IRN2VuPPx4T1JXQpLTPt5S439SokbBysDwZ+LL
	2LqY76qf+9ed6c9QcMclNUWA6HYqgdJGhDFTUBYE3y7X63sg6FndrZF0PLyc0uoo4GutO8Ur45A
	mIP6sJJiVRyKU+VUxCI6P3EdCqs51K3WOWnpachsSfUg8vJgxCVrE//8NBuOC/gBZTkZ0HfP18o
	UJjV1s9VLfQUz8GWCY784GnbXr4LeR/vfipLm2/guuZqY4WtmYt467GHrc+m+ZLpq1vOKKWiC8r
	81wEvEWo9SjlDhm8YUNk20McusS3/kwpm6nC+O+6i4+UYm2GsfT7YtJ7FIw==
X-Received: by 2002:a05:6820:a508:10b0:71a:ff98:1734 with SMTP id 006d021491bc7-71bf20673b4mr3751841eaf.45.1796512397534;
        Sat, 05 Dec 2026 15:13:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/15] io_uring/filetable: don't install O_PATH files
Date: Sat,  5 Dec 2026 23:12:55 +0000
Message-ID: <20261205231305.4158103-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

