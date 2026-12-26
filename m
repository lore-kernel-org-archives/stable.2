Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254981;
	b=KcxRP51giCygkawA+iIT5OJhijaIfnZ/hdQam4ZrhRkOHTJhn1flbsSMOkNdAxB4/gXr
	 sS06CWjsC00rtMhjQPel7fCssPIW3uawZSOBujIvAD3G37hrvRsGZCXfr3s6lxM1Q3VGl
	 AnYkr1WNLjr5d3FLvybhSsu7JQg3HWzYrFHrZhFtOF0a4jQmu87+kla+1olvk6SePVy6u
	 don0wwz4L80lZSTBaCc3htP0qkWov7ezqKI4UrKimXt6D6W+h235KB/Sstyd2/9xR+wOv
	 mwtCin5eQU7038+rGDOs5bPdUFp63TJwEmSn2D5S66SUbh0NiwL9BeGIMgoK0uxeCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
	b=vb/i+dEH+CYvihF8hPN/Q4MZc+HFj3szCbCM4991xS1azcO5Gz+Ha8dGUejDik2ohmGr
	 pZQ5/7OEPC2GbqPKChsZUO7S2scIR7DeasPSN9jeax2pzw8okld6unwE4LbdhxZgCdUO9
	 LPudAuyMlXqeNKT311EOh5H6HpNnZfKzRBzv1imdUodhafw2W8barrAVIQNJ0XoJZKMk4
	 1dxnAHZsjUqIlNWfV9ue4xQtZfDWb3gwRvcfShsuUbCrNuAckcIMFYwZvZFFKVySlPfnt
	 H/ELvejrMwwEpdn3964yq5IR6Mzgt1benYAMiYicmB1dAxPGhPVtF7BaAxf3Y9nrS7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CCBEYv8K;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FF1606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FF1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CCBEYv8K
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86611ce2fabso2417771a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254979; x=1798859779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
        b=CCBEYv8KdTAnJEXtPsIaBRxEApuEKXti6iyIX5qlkQhIPdY43WChxEdbQMbwoxS16q
         JGNiGuKDEs0RB2hAnjLA+s33i6GsVBkveI43ZyZmwgOCK+449Frfiy0IYcgTbWm2M7OQ
         VUJ96Are3uvFsbT8MxX1g8Uhw3CKpMxCYXLWAn5ypjXq2GY8fiO3UTT0nWJb0LFWJiYP
         17QBWI6GqkanMdQO4RMW+Hzzea3C3AkaKKDF6dLrwsq2LzolUEWNXsWTIfH8mD1KlK/c
         0dFc90B4UBLvr76fsAKoYp0SO2WImYTcxfehjmTJkjrUYNt+mK+CrevaCf/F65zDBJlG
         2VLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254979; x=1798859779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
        b=RZOkvDW4nTWDmLuXxP/kAL37petH7xPOKExbkdTKQXLpnvbAoeQuOadRXXavbkieqR
         CLHEytw8uDdvmhx6TSBT6szQdWDxxPIkS3uI38VUqZfHGlPEhafZtwOJbQbvIFmMlOtN
         9xRMG/HPv46i9Dt2mX844c+t9Sf1PAdL1igt/A48iFnxWeeciEcnFcG5US/HXIyQ8cVR
         7DePt9jUC3e0N2rw9RPVFv95HOKHHTmfKU/48AkDV4anzaqJWXV5zot54FKFl1OyeXcW
         y8T/LgS2nDfJG00YX9b1QIZZdj1QSTzcEeL0COvOd1WS1U9sw+WScre1fujC784+79XX
         5kRA==
X-Gm-Message-State: AB4q+uHVXdkI0oOE5Ollhy3uvjTYxdibUFbh4U8sWpuVSC/ToOybVpEE
	XOixA78Jj8UnEgzVeC5hoDW5TVAD+tahbBFxVgTp1ZC4d71hzSFDojU4CO3rKbS1rJGZYNwXYgT
	dnMdWFWw=
X-Gm-Gg: AZFdTZdGV3jhi/MfkeN6HHkYa+5t9G1oIpydrs2I4dey9fguibG0xBRjVF8q2RndBky
	YP8h6sPJiBvfQ1fCxhB+MzJ9F1CszUQDHVzF3yVNUxe6k5SceFl1dnVWReaHlPdKnmF8R0Exbz2
	I/INJ4UTHrIyUVUlZbm2XVPg3fzEUYW+84jaZuSeIllVsRh3kQyZ6pPChewQ8NsGXW1NeyKx5Ry
	FuPk0Axhs7dridqc52mHnrYVIKPIDZexz44sL7GSIjUpj8y87jPB855h8xehscAgQx8CpRGFlve
	ezP19JEU/8jFwhmT8H9d6L5It4CCZY2M336Zd+aiGffPMF5mNVkcPxDr1+5wWsnKQV0p3wc+z0A
	eUCZsyfHhwbBcqyLtBCTNA7NdV3X+byoLk2yH2tY4PFgOLSOsVeF+EPjF+NooD0DloKSCAsaVXh
	e5XK+w0Ir60HSIm5Z1uoz6Rnq1RFHfelv3d+lG2QmAaTiI8/mVPtzSz2pqbWHQjzK5p84ZLQs1n
	nHH/BanqRgegG8oYJ84C8lHSp5y3/qIQYFQLTuXNAhTbB0BmtOtk3u1OpCq5fuhURmwx+DWw172
	kOSEbnPXDLId/OEyzKf84SMjdjCz1wscFILRhluwi8zRAagTNv+4j9VkjqMGvU8Tas0cl3HoII9
	1/ktjCLTMREPq98s6Epe239gQ2TJOmylFyHTWzNz1/6zLoymzU4EyYgQh2w==
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id 006d021491bc7-7403e633cd6mr6685625eaf.54.1798254979574;
        Fri, 25 Dec 2026 19:16:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 05/13] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:16:01 +0000
Message-ID: <20261226031609.3146085-6-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 task_work callbacks take the io_kiocb directly, so there
is no tw_req to unwrap; context differs]
---
 io_uring/futex.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 59b679e1e26f..5efd33c3911a 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -46,6 +46,9 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_kiocb *req, struct io_tw_state *ts)
 {
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
 	req->async_data = NULL;
 	hlist_del_init(&req->hash_node);
 	io_req_task_complete(req, ts);
@@ -108,7 +111,6 @@ static bool __io_futex_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

