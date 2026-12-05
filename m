Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512284;
	b=ovIUqYGAObs2Mr4QtyFR7mf+l/+lpp1VFjEbEgCOl29q7YTOaQzGfJsbaVDtb8tvzZrs
	 at6kIgBoSYtuOBtDtWCU3ATtxRSa3Oc/QKr0W4mcOVu0L7defPuw21e+NGGR/MTBx+xth
	 ksDGDVSzzTyql6FfgECrBXhHySIfO5yDskTClnGf0FNWx4G/0IHb1rk9m+ZSWyMI43p+/
	 8yQa5Ifb5FWe12d7i208TNC5ZUVPq1O3bISsYwvaeoBK09A0tpR38W16As3zu17g+lBkO
	 I55roV4PLushrqfT1YI3xjmnyJzRwYAfJ9LJpOETXHhBWHsTk/4ohqT0teQrE6mFQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WMjYj/MlgrOBtvw8uIYPaIjbAXmWi1qtl5kw0g3oJe4=;
	b=0HaXjY6N16+Tkntfwj7/ATGMMGW6burGlIfMCzDmrQkKE41BL2c+ARP6XvDHI+Y5+MRk
	 2Q1o9hAqBpzxXytVKABSaIquh9DPgpanX+w2dQoqkiyYbzBeIw3+Qr/1yd2pvn540eF62
	 xbckoiN/7Uom8ePfDFzQG/iExmJ+qxQ0z421opnrJmDa32bab+EB+0+AeYISvUNnQOBeg
	 8Igg/W3934f/GCw1l0b/SRR6j/9QbJPs9AlPDryyVkDsmlbFqXo1VTnOH9W0YrgDIiInS
	 jOvyVJdCDbYynhC1UZfPFdvqGB3volDWOIR9jKkG/Q7QRShdfUFshillAK9mxtx1SJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eUXzNPJh;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81920606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81920606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eUXzNPJh
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8451a619da7so1452271a34.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512283; x=1797117083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMjYj/MlgrOBtvw8uIYPaIjbAXmWi1qtl5kw0g3oJe4=;
        b=eUXzNPJhR3zmyuVGaKuw8boIsiSSRyv0z/+QEcBDHRxHIxwFjkIzEWIr7rDNg6eK4b
         43Izm5FucunWFjuUXTiky3jJHWt6rEY4KN3G5YnSVvPhwiUxPBYHv4wQK/W46wPedUFh
         VcKr/1p/Z3aLkhIh7kdOtZw3wwl770VMroge9Vcy8U12ZoeS63njVN/e0Y1ZlHRDujWB
         +CIiHM0Uo+RE8hg2dN5wzf/MJAbEmu8p+NfngSgekVRvDptuysKZSdfLcisPlT1ky75c
         qAEnzFW6K07etSI/zKVMTdp1EFKpNLVxGQjwmdqUXdfk92F/L1mzPhZ/KvSTGX+MWOkQ
         CTAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512283; x=1797117083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMjYj/MlgrOBtvw8uIYPaIjbAXmWi1qtl5kw0g3oJe4=;
        b=LyAMKMGV8TW2KXuEFD2QfExmCYSDXVaVttPJIRVCk0xRdMGyR6PnDP3wuHM2Dm7DnN
         qk4QOYXMDF5DCpwIdYPBWCDMX+Gy1fnxWN0wYLCUvbHyK1v4RJmLHM8X5S8/RKHiG6CL
         YRn9vncGqNLrIffCeTCrPGvLPqShvCmbVRDfL3E2uo9F34PizjmalLQrjzdkboZ0h5wN
         QU7hqt8t4HvCGIba6yzjWZs1Bc2L6TWl67FolGCM2DtMIEQKkSzo2Mjm5mDleY0VXn4O
         +deG0kEw9+aSm/+fdJaU5UULS1dv6ydP2xtO6780WT2FSWaa5DjKQvemgzpxR6FMHwjq
         N+Gw==
X-Gm-Message-State: APuU4Z+M9aB9MUu5RZOo9+IaDQQ9FxIhz1b/1d7KFNxcwHowXx36tO4Q
	r+PV7RFoh2puvOXqdXVf5XfvVDA2p7asnouWov3BQoG0xEQ6vrVaRViC5JVC9FsqoeU2b2+MsIW
	M326GiNM=
X-Gm-Gg: AZFdTZdZw1LEo90n/5B9FlWoK4iriXmWzH4hS6xp012rSEgBmq8cVC4t1Xc4ssQJzBJ
	JvDhu3INAFzjH9wsWa+FxVlXmAv3zimTdr6VkQPSbgf9r3drsL9n7TZeFogO6HNw3uVpTmnhvdt
	dlpWFPZGcZGS7wy8X+CZ2hQ3cm4umlTXXRqX1+51AdVnqD7HXeYjrv+kMZU9AWvw8j+X0DGEtQ0
	gAoaemW1esKERSiTWlVgzesX34UlFV7KE7YtAGY5dfe26AZDnQwaCK9iY8oMtTdmSx7MtkwT0XH
	IR2LQc4jn59U8yNMsLP+WJCUgbWU7N4jLxfO+IW65KbDvDVsxR6GX28jiEKaYVDcyZLsfZRRKsI
	1IRZjB2w/7fEw87hHFEUxKZyWbYKjYWlHGosbAbIaVRVDUHBrDp3v4UD8yaLJt90jfPYIaY8g6c
	u4AttFtc9sAlsJZlZVmKP39H9HxEzcChncyNZB+qsWWutyc/LFTjGSDZsLg6snD1Sk76Ot6RlRZ
	Wf/44U9UPdn6RezEVV2L3f1eyHRDMpKbWDq+0p4NUYB8sxBVHHApofXLCU71pXoo0VZilYHKnVi
	LYipb81XpiwJG9+ftLCWxpvGzhIAJbp78SMQjkm7sbhPh0428d8aRDk4cxQ/VeUVx1k7zegBWDf
	ij19YqV6FxEhGwRc9zjhYYve2DeVQ8/SWPuU6
X-Received: by 2002:a05:6808:159b:b0:576:1161:cfeb with SMTP id 5614622812f47-57f20876907mr6383507b6e.66.1796512283594;
        Sat, 05 Dec 2026 15:11:23 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 07/15] io_uring/filetable: don't install O_PATH files
Date: Sat,  5 Dec 2026 23:10:59 +0000
Message-ID: <20261205231107.4023506-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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
index 72423e27e5e1..e68a6ddae682 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -73,6 +73,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_data)
 		return -ENXIO;
 	if (slot_index >= ctx->nr_user_files)
-- 
2.55.0

