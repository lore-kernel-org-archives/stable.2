Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512407;
	b=EM66ZBuVdD4GxyB61FNpnNwtdhTO9R5azkhfkbT8YN7EvcKRpxiboYyrUX/eV8jSQPbu
	 0LjoYxJVewoy1HD5l4FHUceMPW84bASh7l3CiRTXrZO+lgsU44oXjlJG3eW3CZYmmahOJ
	 4iMhMl3j1lyG4YzOFelevWvGLKLdpKPl5NSfBE07vPeTuW23MjtYyCNgT8ry6fUNNbb4K
	 0K7OsGwPrkljTgdj3lmGP3LuEZpxhogInkSB9cYi1EbUmpcuOeI3uTKeCgkkCXdWlADiz
	 vl6ml7OkSL4I/LTqD+ahEHRLGqo2oVPnkUUi4zOSHTTa9BzJRaWU1KDtEDoGhlMoW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
	b=u172YK//6zY/o/7emS9+4svSN9F5FDciQp3kAWZJQuS1QdoNRSczsWFammWciE6E1/ei
	 nx2cf214Od7MiAHKaI1zNrYhocmI+rRmq9MNriVpnES1TGYkp+ORivQw7SPaEQASQsU62
	 iAxwC4/df7iEPynviwCYYC09jm419QvqO6VmAH6Q5ziLppKacXu73YEJ5Xc4MOtEZlqCJ
	 mMEV+4YRV+i3JgFpzRO8t2CGnkKkab0T0dgJNNbIn2iHVPbXDdfb0IiUkF0GYRGjFfRYf
	 pTL1VjvYicdZ5mnPeAIrJ21N/YRhqtnYVTiWbC16zXsiZcXkxlni9AxhZUOw44GNSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rjALWU4h;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FF8606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rjALWU4h
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86103aaac12so1862822a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512406; x=1797117206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
        b=rjALWU4hsva8ByvyirDyhxm8cl79YWNV65+MxMaB4rDANVdivNyZhGVwvOXR3q+5tz
         h8+vNi87GXbFRJyMm64vEa9ybxo3vc/dAEyRZx1ZaO7zrZnjV/gLzOpplQ11PKO79kR/
         ExXJBCXo8L5bMR/E1MgoZGOmMnpqI/m47A/KJbx3vSddIoywr+wg0qw+4H49+Ojfwwh0
         2Zsh6q8xnWq45TdMdiptfdhylAJr+zJKs7aON0nqJP4+L3i94IfDYVPLZjgs6EFpLQaj
         NWiENa0PFREmhj4utlR/OEn1sTFlBDlTLVjoHb+j3gElbaEV/ZKsbyS0q1zI76KEtDWY
         Fmeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512406; x=1797117206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
        b=Co6/CxOHVLOrQE0whI2cY+b4bmEijk00ndLMmJZw9XlZAHTbUDxtdPPJiPj0noIcsB
         qx4OBTkHG5wlh+x/ejGge2Tcqwx7y7YVnct97RzRPzQV+r5uLlo5Gkw0DO9HO5PFEsNR
         TkNtDBk8ebrfHRijm6vVzJxC26L1m04Z25pZbUNGjehUQZhcFFhwvWIjXyu3Tp5ZeHqB
         fqpnUhQ6m/W9Ef6Rh+d2S7tJyhiotDkqGyLRv3ML88iUJG49/sQyiDmUGbR1StlCdNse
         RYAOz+9TPxzeNKPcGqMMHpnm6VRFPdXTCCVmRKMErVklepbaljHQWw1k3qrH+BTr9cuM
         69kw==
X-Gm-Message-State: APuU4Z8WnlDL8jXRFPFMRfm7VNEg3Ith8o88YHrgBBuEvZ853Y9ct5Y/
	aBZBm8+gVnDGfNnHkMJjlWh793cx5a/t/Gtb11smnjYqlo1+1bXi6JMfEDOwDz6cOyYu0BXL68s
	mltaj6u8=
X-Gm-Gg: AZFdTZcN0nYnzS3O2AdI4/2yn8fH45RvKsEPI3EiLppBc7KlY89FRFp2SbUOqD9+mgt
	h+QHc4xAXgmVBzipGu/CktfcJ7ESKQCk9d8dVPF6C7lxmDNOHSEaqA9Zmpx4dS+7bs61wgWOLTa
	/wGKD7jTPR8/fpbc6anWG9Dvqzbb2eTDKccx9eJBGifTk3l3QdirQt98BzEM+LSj/m0g+3bXnIX
	3BaB5TiN+uUHApNHWSVzYTzKV7G4BZ44aJ1sbWJRagthlNqOiXCJAThm1RpldSlbe1EF+0rP6ZV
	Vh9ADl6NsYxQLd6s+cjv2bPESzVeAP/KxMvUFclYwOj9F7BSCihX0J1WoPesVfajmN9Aq3cPRqa
	i004pV8LUdMUsAWmqHyjWelqMei0dHr795boc5tsZLn7+M+1PTLiTDx4aJ/mC4x5pTZRHQmFhjB
	miNRIJavGW+tFii+TXcHQGmjdpaAynq+4iDV37OMtWgTecRia0sH2M34pS7yfDx+jSxidfeMile
	448iwxfia6cbr9xEVpZW2a+5qqNl5LjJy0333jXFmpUKLuVQkcjhbNaOqq8Yu652vVCpcVvFoPT
	6ehNDrqEcAW05zj91gdbvETxc7NGe/e/+aA55GpjpVIdIzBok/VEpS7avkhHw0XkE+4NnEJtcYo
	LH0gBG2q15/Pp5eAFDzcBQnigRJ7K0z0pfSirtf6rZkQWm9N25MWOBYFcNw==
X-Received: by 2002:a05:6830:449f:b0:861:5924:c305 with SMTP id 46e09a7af769-863f89871a1mr5473524a34.3.1796512406282;
        Sat, 05 Dec 2026 15:13:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/15] io_uring/openclose: allow an empty path with O_EMPTYPATH
Date: Sat,  5 Dec 2026 23:13:00 +0000
Message-ID: <20261205231305.4158103-11-axboe@kernel.dk>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

Commit 080434cbb0e9bf03e83f35ebc1cb339546ff6e1a upstream.

Commit 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
made build_open_flags() accept O_EMPTYPATH and turn it into
LOOKUP_EMPTY, so that openat(fd, "", O_EMPTYPATH) reopens the file
behind fd.

However, io_uring also uses build_open_flags(), but __io_openat_prep()
still copies the name with delayed_getname(), which rejects an empty
name with -ENOENT. As of now, IORING_OP_OPENAT and IORING_OP_OPENAT2
accept O_EMPTYPATH, but fail on the empty path this flag is meant for.

Before 31cf44efa6df, both calls fail: it prints "openat: -1" and
"IORING_OP_OPENAT: -2". After that commit (v7.2), the result is:

    openat: 4
    IORING_OP_OPENAT: -2

Copy the name with delayed_getname_uflags() and AT_EMPTY_PATH when
O_EMPTYPATH is set, as io_uring's statx already does for AT_EMPTY_PATH.

Fixes: 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261125180817.3682397-1-hengyul@cs.unc.edu
Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/openclose.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 24cf3ce2e2bc..29fe31f16a2b 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -54,6 +54,7 @@ static int __io_openat_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe
 {
 	struct io_open *open = io_kiocb_to_cmd(req, struct io_open);
 	const char __user *fname;
+	int uflags = 0;
 	int ret;
 
 	if (unlikely(sqe->buf_index))
@@ -67,7 +68,9 @@ static int __io_openat_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe
 
 	open->dfd = READ_ONCE(sqe->fd);
 	fname = u64_to_user_ptr(READ_ONCE(sqe->addr));
-	ret = delayed_getname(&open->filename, fname);
+	if (open->how.flags & O_EMPTYPATH)
+		uflags = AT_EMPTY_PATH;
+	ret = delayed_getname_uflags(&open->filename, fname, uflags);
 	if (unlikely(ret))
 		return ret;
 	req->flags |= REQ_F_NEED_CLEANUP;
-- 
2.55.0

