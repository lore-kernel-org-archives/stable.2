Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256591;
	b=TBgB04N1V4qp+gmwvSUD2aWodNO7QNVaAAduaQKo9GlwFs6ZFUuIo1DK7qVq0rlFPRJv
	 HgnJu5R5k+TvCrPnO+2QEFymxE1u4rtNDhMx4eoBA7QdczrIihBBZj7hR/OOfiv195a80
	 sFHbkdli/vExknuV6vHeQp+4zHjxRAPqCfxI70+WT6NL4YGn5eMJKZ2u0oUJyia6XMUAk
	 JA8M5je2htShZf8WMUNuXnLwKg36TPj+QrRxX/Hv38KMNEo5E1sKcuhZo/D3/RMQWXrc6
	 ygoN1B2x/Z8YdwFxevX8MrS5P5969zK3v+YDPmJzM/AhTOzJJ8Mn7+2g+bnMvnD8lgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
	b=gBsqCjjUETcB6Ns+UfpxV0yuwXeHrZa8Nz9pvw4I40JzktszHwM1r8p0v8Dkbu1DHXvm
	 H9EjIVU+GRJ9o6ASw3kIOAzR8qTTRC4gLQAAS2SMO2kvIDkuksd8x1hUksl66945q6WGy
	 LWq+cCSYSIN3LnZys0MujMa5IahWo1SpoiQQRlBNPNqjuPt2ql6jfSp2hmHyvlSsUBwoF
	 P9iRcA4TSXM5WaHU4CEYX8SKfm4lOWcf99HlimnKXGnL5eUWZAIXFrwwtLylPqOoV0GVO
	 AG3f22gmn0Qx/uipbctkWYVfjaYUKqDe9JVAxamla26TcgTY2+xTZ3VvinwCdliUX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImjDg1kM;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE490606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE490606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImjDg1kM
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8668ee26fc7so1983735a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256590; x=1798861390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
        b=ImjDg1kMY7khjjQ8RDDUN2hcLFhBGa7L2PBENyCCXl+KO9aFmZi8smEYOz8NjPI1+G
         l8A+M1GLIeF61k/7X69Nsg3usY8JEjynArPrlLWI83AC+4/pXKCrE0JgzvVgxnbAQtV3
         Mp3reVfG33TPboGir3BeKqLuj3pqc1Hp0PbwvVszhwif7y88KhoNCfHwnvb3aZXQqkl0
         tAbz9wnuuucz87E3nQ+TMxllNoYud4qB1XbhnynDvFc6r2tTdhqHwDbMRJo8T1U6ZrT1
         uyY2x1jk+fXyeA9Sa/qqWPudcG3myi3ETQmKW461rr/3bOaqVSsB/Q2nqVVsrlA9EaDN
         DY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256590; x=1798861390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
        b=xqYwhKwsxP5PqkRhQgeRBSL78ZZEV8MuzAe9WJMGpDLi9A4/KLF5+vlbE+ZxcfK9CQ
         VCwBxZfUMv3xOmb/0HhDGtpcLglOxumpFMchMZr2KYFv/pdoiQKGIDXMRD4vQjEHFLCc
         1ySicqEbk1pFphCSgiPv6TK8LJaKuCbYRcMkfaDuw092tVlM7zd1eobvRXvpZ3ETP3Hc
         RhonSYW9UiSWPWl5bZ5TSsxnAQl2xGeVeq9r6c+NXMlNdxfwMUHXmeYNwsKSrmTDmOf8
         WAXmmmDUPLtoDXdPasAPGBkfjJQA4rqxxAcEizjEqwMHhYvf9RwpCXThwGKqu0Ekp3gu
         ebxg==
X-Gm-Message-State: AB4q+uH8sAQuMrvgHHCMTiTjqgqXGrGo8t8dUkmt0A9dA3ok671SGhgq
	HqLUGoYn9N/0rbMN4wOfwfZLH3t9oCzmXv+Yn9rMcC2BWoh39aMWDsVm1Lwx4F3b/XyD8ploRuN
	mt823YUM=
X-Gm-Gg: AZFdTZfa8ViAOcp2w5TLr//BrNhd1BQwTn4bZ0oKaA1edLeNHJNk/kYGlBRCe6aFl2Q
	aN/2ZbUqL+F4h73LzJYb6cfrPQoRlgWeFxrOofeuhVa+dgM6LEEgFgIwkXEli3zzU3spvCMi7ei
	i3kOcuwTDdYjD6o7tnElkOWPdlv3FHfcAslAtgJ9IvRhz072/weGDox3M+GwCzjyZk6jLWJASiE
	/MqFw9xGh6v9wK27zfZNZJJ9B89VIBBNi+hHk5jy8bWFpMjIqhCQpELRi+1//3R0ZjZQ3ZO1m/p
	nPhJNlkltIuCjIH/oMR/HamkaAMPUqIhvxMUqVVf7VcQaJv5LaknbCAEEVwgNIRL+gPFUponkCU
	dzuCiwzmaDxsQQJu6X+Zzqanrpfai/TQvL4BLQPB/pqVjhIVoywZPoaTeNUN8zaCk1JbUMUf95I
	UOWxjuBQHs3EHN/CZKS+S5QWhjJhW2+zP74bqAC2fGPTy1AvMTsz1uOS0IWsrJw8v3oHwUR1bn6
	vV/cL2J+/NWtCU/7X5eG+eSWigz1NXQ2SeltScC+wGw2rRcq2bDbJUriF7FJrzXLhLL/YSltfeU
	Y9hEvtha8GQIvCnjkmF5m26NljXTII6opHHuoCoJ2y6qAVZOjLPI7lFIF9tmnpkAp0yUkJi6UpG
	dcgftw/X2SwStdpCQen4Xg6zUyUCUxpMt2TFNYP3fElQPOtIXs1qowrW99Q==
X-Received: by 2002:a05:6830:2684:b0:866:5bcf:257b with SMTP id 46e09a7af769-8668403a294mr11102042a34.21.1798256588813;
        Fri, 25 Dec 2026 19:43:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 18/24] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:42:25 +0000
Message-ID: <20261226034232.3326424-19-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ebb178754d2d0c7dedf06571fd9c1d54f7b43c4d upstream.

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-3-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.4 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag in io_free_batch_list() with a plain mask instead]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e5e870e513ba..e14b69e09d65 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1191,7 +1191,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
+				req->flags &= ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 				io_queue_iowq(req);
 				continue;
 			}
-- 
2.55.0

