Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512333;
	b=tzutp2Njj+wm1jMQOxUv9fAyc6VngH9VtxYd606AQ6SfKWGDhSeq/4HUnrcOPYbfYAQ1
	 oDLkZKftGfSEDIsnLy3+zASAFmXhxAMWZqx6I4Mx4H8qSY4HIYlTC4ISDK8hFzwZP42Am
	 x+On0QnS69/hzUU8zQyOZYInvrkA6DDqNH2BGuHbHVb53rvMTIQCvE+mYLiqFZpwTCBcA
	 TahX32NRAWEnJ9AkFOssPfiGZqCT62X0TK5NlyB535f4y3ZO7P0GBJIcOeCqKByajeb++
	 eFbTl/0BmUEFrc86FsjSTLAhhiwOq1PlSfVlXduaybqZx0XWotCwC2HMf4l7q5pcq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
	b=qYbzod6zpwjhlTOooSiYyEUST/M8R0CGfZwB6WoYwUYjqHZYHLFrHk6VoaD7M6VfrXWW
	 ebKyTRpy0E7c+gA0My91odhHspLiDY+kWSJoxmqQHlne3qPa8veX11eaBcRb7Lbh6TMdk
	 mfmmLdF5HGZLgemDyb5o8dKdiG1rXdnUgS4p3GGs808g8Pve3CrgkSZrPTXJb424pvyNc
	 bgCtvf2Ic8zgshF3RqsloI+c70C86/6L0UpQIkGF+9viBQ9RpzpP5q3tgJh3Kqag3t3KI
	 MlllenodH8BkdpbyilgVAWfySUGls5aAu3N1wMvR7KAxNcg2zKRJbm41nrQukzNUDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MKqiM8oO;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17A7606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MKqiM8oO
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-563a0462094so1301454b6e.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512332; x=1797117132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
        b=MKqiM8oO7agF5PMTW9CsPpPmrqRJ2buXP2A05/SaVemffAXZuWvXDE1NEw+ifJ+fxI
         VykaQrTHOLYAyaqi3qh3RVtuFlsrwBj+Y8fJh54NarSAvYh60SA2FuUbMiuwdxQ7XXwM
         sBnPfxWEb64uNBa09Gfx2hT+lJ/l4o9A6L/vSSK7NK861rGO4PXDSJdLbjJX4h6Keqc0
         TCoPZDrYEb05BO8SnJldp/DSSQeGwqxQgXlEYLjRprZ2Vh3FRJJjUX4mZ2sPklzY6hpS
         VegzeoOt3ZPLvRuVjex6qmBb9QSssed2WGfsh9KTepawciGgE38IG3Pxvz+I3Sm8DpRz
         3wNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512332; x=1797117132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
        b=hVczxcIILgu4FSrNsyBPZp1qHw023BYuiZ6j8Qecf91JTZZtobCxZNvemSx8aPXDJ4
         jWeZIa68Q4FC4ClQxPtKGa/2vcmoWBLYNp0Ngu3ZhNt/lgto+m2NC4+3cejVxWrElKpW
         2yZbTlU1lME/czo9wlyd0jJyKyjajZMKdQhnfj6+umwX0rnJevHcbApmK+EIQ0LweTyL
         xunS/8UhivqHNtavgKSXtzU2/SwHZDzHPyVvWpEa/GAUdghBDN4rC1sESFPcRid9F2Fg
         9gi+hbwHPlww9rUuMkcWFYKy3eAKbM54RhS3P3/vXMBH8OWumXwEYfeBGMbTzPoinIYq
         EDqA==
X-Gm-Message-State: APuU4Z+WeRo3U4TTjcY5zP5kTzxJHPkAUqpAmv6j6LZat5kL7nKIPfD5
	tkQlZTSLDBl99biKDPmPRkOMrngj3Nh8mJAEvBSW3tXTvqTORhe8WaEQtMdD0VYr/tzwIW2kVRV
	G+DP/oUA=
X-Gm-Gg: AZFdTZc5WRHT3T5Fx4qi0TyphXS4B0BZGVJeRHzGO4kOU0qokHy3nSlHWJUO0BLmxA1
	jrSN+a475GwSXu5nq5iQWwaVPE41dmvlDZROb2imalItT1LAYTcyv9eYy7yRmzRYS0ONELbVgnm
	kNxb1SfoZQvcZyM5chHg3p5WG3fEUaQiRATa3kk7Y2Td56vsHwyGQTSkiG9o2K2Ax8fpmbf0Smw
	sMEF9ZBawFbYCyCUsdiKpp1iCKoaNBB1GMUGliYQgmJ8fheZ1qvlxK2xmjRr22JFFhQ4vsVA4Fo
	cwQs8Y+laeQQ55y3MrtK0DWvkvFKtGon9oE+IAv61PxGEzX1bY4M4gbZHyvfjWF1HsUzvPGq2/l
	NlwfFWMYp6miLXrsDOQnXpcKdT8jgJFSB9pqdSNjwp6pBsuAsMlJfCLe/3igoBVhGmE/Ks/PsDg
	dbaHEnT4U1Mxls4nIf+VyVzyqZ5pa1zWNK+a+Hl/hePjPWt46FWqwuCgfoxr4deWKxbgKBw7Ah/
	zL335uZsutWVfLd85BG+pX6C9z6xPAMAI/6Fs7V/17KHQlBIXVNp9roDw0NG0c0fXYsJcNA+gG8
	ETWsIjOlwis2+Hsmz105bQ85jPWM+2J0clImkHcTUGluGPBHqPcCtj1e3ElJEbT4ryTfqVbFUXj
	OVILbbcg/7elFsZDj88mEHRO1GC/tgFPcSEjH+ssl5m9M+k6VAH76hdH9qg==
X-Received: by 2002:a05:6808:13d6:b0:574:6f37:6727 with SMTP id 5614622812f47-57f203ec6a8mr5679003b6e.3.1796512331843;
        Sat, 05 Dec 2026 15:12:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/14] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:11:44 +0000
Message-ID: <20261205231147.4095031-12-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d300026c74bf..2a8fb7a43c80 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3115,13 +3115,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	rcu_read_lock();
 
-- 
2.55.0

