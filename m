Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254976;
	b=KgE1UzfrrWaRATf7+y8ileoOgefRbVq5/9wc17LYFE7GyfoHM2Njz0UR83sKBykVrGQ1
	 8JGMhlIN0G3Amspa4Qeb9VynKbbk2cTFSKVzVugNKDGS46RURJZM2x3/Rru+V0mftP+6e
	 MkV2xzZ1Vg/BVvxKZHPMyTrbwEvvlk7Ns9oHO8N3KAWx7A1vUR0ICU6XbsNLy1nhno/Mp
	 VuUoSGUuzCqqwrbFYSkXBZcQ6fhpXF8gacPqztF0117mqP71u9BwO1p5gFp6E1wvLLY3o
	 QSaSNmo5PcieFslf9fcW88HYhuQWzn3/9FcL0fBgauV3gd/j1FdhcQ4vZYXRGrL50fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
	b=H5rZAPeBurbx65Mydj7S/fk/y4f2YfPotZA5CUGPUI4hTKBlMC0jWjAB38BBuX/Dp+0o
	 ayKsuvnjL/GIHaX4DljiDWPJ1GRZ2Yt1s/P0M9ynOfA+7MQMJVeqL1ZVGCq3GuiWQuprD
	 7ZchYGDp3uOpZ0nU+3f3SygHZgDylSCB6//JkQQ+PbjQGnnaxITzEv0rCRDlkCGViZAAT
	 TOPayaCmXnxqFXDh9k7MarDUUPq6hP5joGx2KoHBTMjqsaD+WYQBLotRD1jWGg5kxr+fr
	 SQqqcrgP8ypQWC2NaA0dGvFoz1tkwG8JUf3kxCUxU6c0PEWOKNWg26Eez3K50lNP4Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vogw7exG;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8541606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8541606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vogw7exG
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-865799869e1so2668720a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254975; x=1798859775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
        b=Vogw7exGmt7SPI4yhqJs1/9MkVnBA1gpoJXwfB+y90ZPc/VW5XDugVhdt2QB6fUduF
         JrLrzjTfwOc8gS3DElK+wMV6FN/1apb2F+wWC36QRW/Q5t+NIkAffY2C6PhCiB9eqbXp
         JRStij0tzUc1Wrf16tUhbU4EW5yBmj4hTd3PLfKDoagWkAydwSNFDT0qYNg8k+Nk9h4O
         ehVCxiLiZt5KRKcWqxR3qcNsv5xMBcbgxh7pgqvviCVt8/wwD3h/0+lyraqeeZ93dls5
         NxAVnEBw1dZ8J4HDvF1a9VTAtHBlYFI5BumRVZS1aLojo0eDLrJ+wIIuJRvpgJ5kFaVW
         ydzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254975; x=1798859775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
        b=VIAQ5kTO+k7GYBCu0/TjamgTsAuARMQOnCCxwhmZM1tq6ADwzhbhcGULri/Lew2f6e
         Gbz3enXPi4U7JfdpRuKLsAQSEQuULLvai0t/sXf/F2ZjKkgwmNDf8q7+zBcXcSLjhAbM
         xjRlZxLhcm39DUTmKRO5tzceipVrqYH7IiF0s44YMjTmQfGfkvFQVsANZOJ/OdjUxOK+
         vE3lSPGSeRzoSqQIf9Jg/BidvD8OOUplsQn2hrgX3hMbsF+cO0LPWB/92NDiisjwAGzK
         526LwkUUPEQDMkBUd9WRAuOypMkTQd/Ae9e9rWOlpYwlMGZWBpJsTBR4vPFOk6gVGqoA
         LoZA==
X-Gm-Message-State: AB4q+uGe+7nCzAX3Mli7TxaNl0e3f4NYyN7G2LBcMpMW29ZbSYmgRRen
	GrxtZPZ9yYRTPO9ubR/2EPQz/homdt9AuMNA9oIHcQJDim0WijW+bCi6HkPoAK4Xzh9DWwMl9m3
	S1/Hp8do=
X-Gm-Gg: AZFdTZeU9YrfajuAvKcd5x2NvdHreYBgPx02eSo+T+anypEH5a528ul2W2A6xyxbUaX
	iHrT+1PcXWE8mOz9EVn+EGi0g26VTPl6BWmd41HM3wpfxQ6kOtJ7oUx+gJVJ3kLjxse86HnLuCM
	yMaOWydpoHtMEnkIR2w/FQp0jEH3TgsgDURfzWcGbxDkabPvgz9SujO9j396ImgGhBbMWuBfpdE
	BLH98POrwHCyB0kUYgQil2j/GGrUCIcWJDzzFeqOSDIbsL5HqNrbgtOmDVqHDK5xar4NTGw8pOx
	9PUP+r48k3R3TNO7YlyF/hGbtkHTBNvcRRM2CJv3UaxdzQa26qzFsdJJiHyKHJWMfpxhBVyEAD9
	0Pg1A33sbpDMTjHgP639uha9bJfjV8WcyaIxpEyV/Zg5a8U/6bXZWE6t+cIvMD4PpQD3BUreMUa
	Gezne/MbOo+sG4Kn+EgJLzMELgrblnHVBjKuCwDpmVeXSd+YBsqtGZa7J4khUiuFyZ3EOSItiiv
	xCqoC8wac5d3l5g6n1W8P36m32hd0FHonwCbWaYkkEuDDBrR0qYq8WSYiSD1h+cFf2pAM0gTpvX
	g2jsBMget82D3kvd6CVFkGE3HnKfySebeDTUURkkYkUR6VBfKktJAitJZdGQKnN+rC+nVmrRWst
	NDq36MCRQG5y4HwjYGgEsXKWHmYHEh2a13g6Jmphbq8Xd+/1Byi4/S5g54BBtJlKy+LUaolFVyN
	txf/8=
X-Received: by 2002:a05:6820:c746:b0:71b:c1a8:c6eb with SMTP id 006d021491bc7-73ac6962288mr8685446eaf.69.1798254974864;
        Fri, 25 Dec 2026 19:16:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 02/13] io_uring: silence false positive warnings
Date: Sat, 26 Dec 2026 03:15:58 +0000
Message-ID: <20261226031609.3146085-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 60495b08cf7a6920035c5172a22655ca2001270b upstream.

If we kill a ring and then immediately exit the task, we'll get
cancellattion running by the task and a kthread in io_ring_exit_work.
For DEFER_TASKRUN, we do want to limit it to only one entity executing
it, however it's currently not an issue as it's protected by uring_lock.

Silence lockdep assertions for now, we'll return to it later.

Reported-by: syzbot+1bcb75613069ad4957fc@syzkaller.appspotmail.com
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/7e5f68281acb0f081f65fde435833c68a3b7e02f.1736257837.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.h | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 730e32b06b6c..26f281997248 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -121,6 +121,9 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 #if defined(CONFIG_PROVE_LOCKING)
 	lockdep_assert(in_task());
 
+	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
+		lockdep_assert_held(&ctx->uring_lock);
+
 	if (ctx->flags & IORING_SETUP_IOPOLL) {
 		lockdep_assert_held(&ctx->uring_lock);
 	} else if (!ctx->task_complete) {
@@ -132,9 +135,7 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 		 * Not from an SQE, as those cannot be submitted, but via
 		 * updating tagged resources.
 		 */
-		if (percpu_ref_is_dying(&ctx->refs))
-			lockdep_assert(current_work());
-		else
+		if (!percpu_ref_is_dying(&ctx->refs))
 			lockdep_assert(current == ctx->submitter_task);
 	}
 #endif
-- 
2.55.0

