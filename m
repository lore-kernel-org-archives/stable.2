Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254912;
	b=rwBIeK4M0bwpstw5f0Y0trXsrugQZ5W9Dce4Rmw0dS0f/aFf6seQz2i9u8FFbkwuW2ev
	 Jvuaz1BJlZzQAH6kMpSaRZ98I61XpV4Me/2P+BVisyvTl2C+U1eOlQoeDIFa1ZIjsurk2
	 76xZs7+7kHehIsiz9KyFYJ0oEK12dZyrI7b4s0oU+zrPWsh9JP1IjXrY2q5CuKNZW9bfV
	 xcdSrR2GZiGXfYw9gabEG/hpzUKx9sALavM5uzJLk+0dUBV4eEpaLcmNN//ZTX6q8Hipc
	 NdMcewReAr9Q8Dbk9f/Uq0sF3QZj66W8TlaMX3viOiJ6PRwglQ5XO8KSBPvKgWYiyww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
	b=FwQJgkhng7QAOhdRVU0Ik0/kYN/mhJQ0E06n/f4Fx1mhLDmF7xH+ZBdCFsGEOJlKaFI0
	 5gr3G/7i+rDIGF6Ro9BBMp1ycYznDqWH/R/Zi/tpjZBFO3DIqXuSsFLPpNngm0DKsEm7d
	 KPE5EoywXyN4R84q3D5DJ6vpKAdbfEK6t+68Vs+6BRGw+XKMu3GhR3Zr5Xpp7zMUQVZ1j
	 B4aK+5vChFAnqLlV8LmXQVYuSsa0PoxhzxuvAf00zt1DBUsgFdqDjqSgHwy593ohwB0/e
	 +2HX2ZfOVR614i0fsFXf41PSSiSeYO/pXmdqg1wU7mU/dl7KRHRDr4THkPAMiBsMsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yjwdVPTR;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C9F606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yjwdVPTR
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866a9a463b2so1356860a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254911; x=1798859711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
        b=yjwdVPTRSo+R8S6VB+Zi6zDrRyMetlgZA7yjkKmRR3zfz5pwpAMU1hh56bLRU/ctcQ
         wskJKogb8lzez90N7kbNLIWkokLMGMexbcE/C0A8a8c4ZkZZhMSEGQ9mW1sgv/pzZLWV
         3xm3dhDPRhOzEw13xJxQX2J9hBlA/Wo8ugyOKqFUNXm8ZrBH7ZkSJAxo6i/LhJOylPpy
         GTWDXEuDdJ9DA8ex0327YlGaaQFyK6dN6Ujen5T0WKVOG3vF/dxs55qO6qs9IrQ59a9o
         oUQ8w74tBX238EYH0bonJsKTElNHeHAV42oA1YuJyCU6VNfDWf1DzVqrkG3fQncyXXXI
         Rm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254911; x=1798859711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
        b=himRDpw2rpuYxisr6Ikl6T17gdRErm3t3PONYsBLHi5t046ncRDhaVUAAIzvgCRz7c
         JBz2bfP1W9RRyybZ6HEwEfYaEKLMTQPbWfLQ4D+7s/WUb++rsV99qmBLjSgvlitwNqC6
         eD8zMabYqqFOR5v7nAYIlnHor6WrS6vQPUU85hU81ifkx0f1BKfalpi5xXH56G1Hwnm5
         bQVfg630AJWh+fWmes/95xRXmvOBa/+q1S1g+nbUtKVyuW4QR42XQ70yE0wEHig/R0YE
         DZHMGCQcP2rAWZLcIJhY9CvQJxZ9KKtJh1Jd1wmScqCNlve3AWvzlceeUhqLPyxDoo5e
         4now==
X-Gm-Message-State: AB4q+uGXbLp0STUUsA5AKrCYHizn1CsHf5JQVtSqKXQwIyNAeWd+7rFn
	CccXfZbWNS5yXKPrL3o02U3N+UulGQ2DjrnpKUU6jpknP/0kRaIRHHGLsx3aa0O9Z12laIQh9cP
	b6zo+Y5o=
X-Gm-Gg: AZFdTZd2RiQYZIes6l1zq1AzxAxuxdX2AzRqsJk9wTGfjn+QoXoSPgsJ6TmJz2p74Ay
	C3SrtXNwwcVfvcAiId6OG5NgI/yO/mPaMFFjgfZ7cjBq6rfBzEIjIC9beYi71Y7lbj6V7iVDo2f
	WQKQNJxO2qwz+eQNX4499+R+FCvfrOk47BcfG3h+HXyziPn8i1zgVKcmkORTnlDDnYIPq8zfBmO
	iOrwrOtWwEkxR9mqgcc7zCDR0lH5EPDEbH/y1qTOqhfadMgb2NLc755xXNrIvbKYSs2CxtvCBF5
	yY9BEeTy45aSC/ptlEX4LovBhJ99/UR+It7Qfz7uFo7WB8hYzMePMO3VnQ4nDgGRMc4qReRYi6H
	KDD7uvoQAJLyGj9EuSvH5GweNAM9aXeLWmrBjO659QDl4dV0Qn2q2h63P/SHN3p11q8TmpLWVCQ
	p5tof4EgzcFfdJsnjSCWh7TpUIKP2YZi0JiyWu86lk7TQzsQ13kmthhgNRhUktoOeXOId15Vt4q
	L5bFbT8JKb0pchAiqV+tKQ5ZhvEAbW5FeVqbDN3EAJq8T+y0XnwQj8SrPNXdV1EHd0YHDv8lPOa
	0aTwvhN1R2O4COexSyrWjxi+moxPdRLVN/xBiJA9TmA6KctQkOV4b7zTE2tBQXtk5v0gzzkeh8C
	QRQmw2YsPSHvPklHFcooIGSagqnib7W3KJHxUhcTdbJMUMYDXyub+SjkepQ==
X-Received: by 2002:a05:6830:82f6:b0:867:fa0b:9b2f with SMTP id 46e09a7af769-867fa0b9c4emr1022078a34.22.1798254911380;
        Fri, 25 Dec 2026 19:15:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 19/21] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:14:31 +0000
Message-ID: <20261226031434.3144574-20-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Yichong Chen <chenyichong@uniontech.com>

Commit dfc777925f1ce3d1e990c5da2ec6f214426c87af upstream.

io_cqring_wait() clamps min_events with min_t(int, ...), but
io_uring_enter() passes the u32 min_complete straight in. Anything above
INT_MAX is negative by then, so the clamp is a no-op and
io_should_wake() reads cq.tail + min_events as a positive distance from
cq.tail. The wait returns 0 with no events available instead of blocking
for the clamped count; min_complete = 0xffffffff returns immediately,
while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
as io_iopoll_check() already does.

Fixes: 816619782bdc ("io_uring: move min_events sanitisation")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20261124055416.1641002-1-chenyichong@uniontech.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/wait.c | 4 ++--
 io_uring/wait.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/io_uring/wait.c b/io_uring/wait.c
index fb1c082993a7..074cdf073ca7 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -204,7 +204,7 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
@@ -212,7 +212,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
+	min_events = min(min_events, ctx->cq_entries);
 
 	if (!io_allowed_run_tw(ctx))
 		return -EEXIST;
diff --git a/io_uring/wait.h b/io_uring/wait.h
index eb5ae8a6fc94..07e1e9ea03cd 100644
--- a/io_uring/wait.h
+++ b/io_uring/wait.h
@@ -38,7 +38,7 @@ struct ext_arg {
 	bool iowait;
 };
 
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg);
 int io_run_task_work_sig(struct io_ring_ctx *ctx);
 void io_cqring_do_overflow_flush(struct io_ring_ctx *ctx);
-- 
2.55.0

