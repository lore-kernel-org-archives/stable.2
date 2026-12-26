Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256564;
	b=oad0LuHlsjSZaZNnt8Bdn1ZhRgu72b2BrqoTUKN6SYX3lmoIBnvcUjlxiGippnuk9Tzb
	 nkpPV3ovqjaw9DY8qlWSh5EDVMIs+PRaqItU4/Xa7P4tPyfCrXEyKfMpPX6zywyeEGksH
	 lDsfGwADj1SFtVfrRlSIXxaIAUUsgvoQAhean64l6jqia1fvcMKdjRrTjM7aAW+lUqBgE
	 Rg7w8zqW5DBlCWdRNRfH98mt148ZVWSVziwhqXa0Y3ahfv4v6+P6SYbhgf2Wdk1dPzi5Y
	 gFDydykEelaIu1+OZ8QQNkhgReLGrGsPAI444rZRqSUwZTTbVc/hWDTT39Sf4fWIJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
	b=PbRQcRrQJR8PR+yL3omEXnNwRpMD86hEoUPjpSrhWpg6jeIOx+c7cYrTM6/dsNN/IRYk
	 aEvZ4yoYmWy1Q+/T2q35rNl8vUP3pB7cGzRImem7Uo3sn3sT82zZ2Ue5slPf8LyGzloL7
	 KjsIYkIXRTqH1WURCAvXlGFWyHkPHDpUG5faZR/iZoVCJZDGNNuOa93Eccz7vXB7PTiHO
	 vDqQhx13IbQX7txU76gHm1sBSVv8yyZtwt6xabwi+bMt9w5l2x8BqZkbzh1sbtWMvAkng
	 +gBjGnRNIX12MvZabGpt4HZNwNnPfMDTfPtitAfm+XLU1rHUYpSs4HB3MHu5PG+C7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GMVZqO5i;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D261606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D261606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GMVZqO5i
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-702fd86d674so4290843eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256562; x=1798861362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=GMVZqO5ipDu1OB0V4/JQenbJAFmCTRoklckV5AWF84t4RV6o8hPEqcL3XaUxDrEQXF
         gPU3I7BTzSlnLbDFyxmVz/3cnybk6qBo9Jv7s09p52Y15fm4Maq9TV25oR6KSFt8XS9Y
         M+X83x+y0u5T3YqaEx4ZFfCoXMP8q6BPH1fp/rmozfuEqnb2xBlXt3DgwVAmYX991XzW
         B++26rs/WiRZSuYZy0GU7pxx5U+9YllqKh0op4SLRtP8cZyyxvEC0qR6ZDJNHW5IPTz1
         JTSbOLslVMpO17LtfDgqWUz4hHAK71n/DWNj3NxodsuGUmCp+0A7oULCrdfi5YDYGLtm
         1+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256562; x=1798861362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=E3m7Ox/VggXokwFTfy7UY4BP222P7K5TxvE1ZH940NN9uFU3EyKx0EdbEBBuF+oKDp
         CMeip9YYlWa3FPxOY9Jv1YxVJ44mcDi4DBY7NgXII5UlkFMJQBU0t8gWgRipObbp9Fjp
         yyGYsFegCGMzufXzXuFfTGkKYHMtwFZF8U9n2hjllcHy3SM28YzWzrvUXtXPWVHBqO4c
         xBdaiHQwIU44cZRnPJjyfd3mljvnErAy5UpyWs6g063OrOO38jS/aiEb8oaYvTEKIX5n
         B4Soa0+2Zq+EQMcDnpmqGkQIhm/TahGpqDNHkg8dp5rkE0XRXBodIFMR4SLJ/oNfBcH0
         zp9w==
X-Gm-Message-State: AB4q+uFNlMkCO5HcbRy87Is02shh7F8zBcr9cyLX/Kq7sgmxBLwPl0wB
	SkaU7K1dQr0WLnLUV07UbVQW2RdyLvvNe78Q8qqxnxaElQ31Zyii6IFyS0xsr97ZT+5Smht0szr
	b9KpgRz4=
X-Gm-Gg: AZFdTZcp9wnz3Upbx4LpdXU7vdHhyjgMUwDvRM6AYao/WABU7rHYLvfL4LxuupIjNcC
	rnvUUM1e2enyO/5lyencGl6TpPOxWraAF4OhBEsx33qh7aQW/u4oEoBPfujP739nQVQwe2+I9ku
	VYQkjA50vVmkrjn1DPn7X0zX+bcw1/rXjuMYgD8E7FX1/BLErmRW1KVzBlKu07aL+M8AykzbR8u
	U31qEqqgk4+Y8KkisF8zQiXDZSIcURpoXGQpnBOhONfRE6xq53mjiza+qq9VaJz4s9+pzYV8aIl
	V4JYtjMMvf8PLM3Ph0yaUgVKYOZIRY7fycC8kcVq3wP/u5M6XhK6TOuZzwNOORv8nB7eGZR+QAP
	XwYVndQan8FgJ2g5zizPGhtCExGEk02KR6VcieW05lOqJjoUCHAiqXejOFmmr8MIQMir/QYp0A3
	64KtyWtXqgpM9Pd173zK70sXJ5QVieaEcuCKLaxYHFhu84AUwec1PBXzlwkMs8Ju+BoZjFaLOLt
	fAFxFR6R0UoaEss7zDGcvKEUGfVbhZtbK9pCmfWIa1AjMs5Zm55gnalDVq3jSFUobn6AzjQ45Up
	MjPaEMlQ2Vty2IbOd1vWcqTXyYntElIGzMm8XZtSZgCc/dz7MBLIMkYUGGevzK2f9HU/albIESE
	WTjZL/mErxTl8ui1WIqr1BtIqHAirBTQfgo9NKWwGbMpxLVsiLPkZYoMsbg==
X-Received: by 2002:a05:6820:2014:b0:71c:5a3c:7d35 with SMTP id 006d021491bc7-73ac76d80bbmr10491835eaf.71.1798256562548;
        Fri, 25 Dec 2026 19:42:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 04/24] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:42:11 +0000
Message-ID: <20261226034232.3326424-5-axboe@kernel.dk>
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
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

