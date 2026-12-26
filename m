Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256598;
	b=XAzuOKgLyoIjIPawBx6NxzqOara+KT55g5YY1cnLNs8Pex8e4L79+q9cbziKJnZZmK5K
	 bHW/CfOMyd6JBQWw31i91dttgLRZDIGvTDBLRA5Jobvk72J9uUaEPX35py7pYcbAs6BPw
	 fxlZFk8axhklwVmIDJbA5KIvdqcVt/18Llu+lxGLK1R0fwi3gn0xPYlfSvV/J68Qli+mw
	 nqY+SDtSOnNwXJtDHGuGc7vN9X/huP7IInwNOMEajJpHeaxvL2LRkYfydkkiVNV3AL01T
	 VEv6kA9M3acxr+s9rP/gaswvTqitMRiYXeE0OY5NnaUT35+1OLNub9ku/40aa8DkQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
	b=fwmNs9kirvGWLIbFlovmZE97Hf0Z5UT4C+tgTi/3FsdRqPj3tjm59x7JHrsJg1j26yPA
	 PtS38YMNIu1zdyquMj9cdV2V/n+X5+X6kNga79/Up3tm8Xim6GNyA7htK+BoscHREL07W
	 rgi57PHA3Gt9/1MA2e4Yk1AfiZ15pDCJWLVaYJkEt2S+A3pxB6hA0Wim2znXwXG6FX9lE
	 q86n3VRAFQszDFn8Tmc6D50Gl9scVriqYwP8mB5pQf7WGH0nFGRizRVO9doKSSKZcQRyE
	 8HslvhROQfUSvsG+fK+BS8FuUZCYj7Uwg+wvSfYrRUrHzZi6Z5F3MwtbGSzdCnvPQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lx4tn7zk;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E7A606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lx4tn7zk
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-734e9f2ab98so2340173eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256597; x=1798861397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
        b=lx4tn7zkKwKQski6QHF28XGXOXcPw5zBmLa9xKtkcfJsmRCbXbwAsCVKsfKbrPDBpt
         Q8olj933JKlQvdikkBRcKNhzAcloq6YtHrxRCu5GK2gNjlLsqb89/XUVaJ75iAwKs92f
         2x5sGPmj7H3lSrgwL+ADALx+0Njxw066u7p6h1lgkTW178izFXeu89Sg8HsYw05Uf/B+
         JQv4XMyyPnFiHdfr8sP4gq8HlVtdLe+xx3D7B6czX7RcnpXwgd2mRlj5tmMPvN6+YU3u
         0XiVHKMfb9Ht1IjnAZHJa1SKkxseZMAzWXoMpC9CtLBFI2kbCYaDgz7x4kbjxMsBRPxc
         Ehiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256597; x=1798861397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
        b=C6kayv2BXkapXV/zZEXVGBAVPydG1PmEkXpdhq4lf0sysb82pRP7YzYRUe/0B/PC4G
         YeaiRtTRVZg7IQ/xgMn3YICzFlki5STZ1Qe+mAmkw7hNa+q01x4isGSuWFksynx9kmT3
         zoBSx0fIlHZ/6RlPL3PNV8kKM+QZXA8Rs4LItvnnBWd3bOcsVPrdTxhoKbdAub5m+vbe
         4jsrsho1zVGCrV/JaSBoRhXW9WyxE6M4W6pv0tlmAcB+ROr4BYBVm8SY4Rx0ZuUlSo6X
         IV33h+9/y2g5NMcP/iSjG2oyWNUR2QnbZysCDT1aED+nwKREZlAecpwnH/DU2VYsCtHj
         344g==
X-Gm-Message-State: AB4q+uHMG/vbqh72KUw397bxwBP02yjsOOLCllXXZB37LdB7E/R/G17F
	G6kY8ZyYX4WsO2XRtwSZvT4HyAZyF6gNSzb8p0caOyzbRlazpF0hFpO72iPFfPLJ4bNBmw92PyQ
	lYIMTCio=
X-Gm-Gg: AZFdTZevJ1xVlwUKx1yroaSGbLzyFbZlSsjCs5tFBrVIvboU6M1UbA8w38qKtDfwsNP
	QCde1COLFMIHTKASKAX7MjH6EAagd/bGXgw33eU54shH0KsgJx4C1+ReSK4/MhTLK4qAW2RwACx
	JXZm7IJxZTDbzilX66IdThqaYZgPZfqiUhHix7obE6IbpwwO0nuPEO2ihafzh0EAehLCMZLb4H2
	vqBYLQ/STJi9AoByi7pGYu9FUnB99rwDOkuirWpfQE96i/A6kTKzQ+RI21h0RpgJMBxx9Aq2GbV
	QL/5bDxxzS/VMoqE8rXNG5W/PuGGmA2JQaqbBMBIJTzPwv1L7kNQbBM8Y0WaLMpitfVjD+dASMF
	qOLhq3TueUC01q/8jTFq9hHI/TDhEBNBuAfzfdrG59aO3IPV7MvBqZB94l0+1+0ZcGqU0ZgG2IY
	GQYOJRianGRSl459U0OGeeEEMdIVgJEctTUog2/Fikt6DMzSNePfWe6ekemLUWbd31fINrWTKpo
	tx4tm4c/FiryrH0L46uE0kfuCeyRjOX+gIGiEuTS59+343upYMu6YUlbZw5WakG9lJxpXmCHL+9
	tBtNyrIxSH4xpeKOcHOsBt1UuCCf4ziNeVCR4w31W0KN9JxnH12nifk5KOZgdJHGpqFILgSjYK/
	V9EaVzjfqn+EZYbihZBSWY14bRmEybhO7DRznhy0Kd/k9k6tmyB6bdxM8KA==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id 006d021491bc7-73ac505d851mr10405257eaf.40.1798256597445;
        Fri, 25 Dec 2026 19:43:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 23/24] io_uring/cancel: let io-wq finish bounded work on process exit
Date: Sat, 26 Dec 2026 03:42:30 +0000
Message-ID: <20261226034232.3326424-24-axboe@kernel.dk>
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

Commit ecb0532fecca94ad6fc2ebdf786784918b101cfa upstream.

When a whole thread group exits, all requests are now canceled, and that
includes work that is queued with io-wq but hasn't been started yet.
Before that change, io-wq workers would finish bounded work, like
regular file writes, before they went away. A program that queued
writes and then exited, or got killed, had them completed.

Bring that back by having the workers exit before the rest of the
requests are canceled. They finish bounded work and cancel unbound work
on their way out, as they always have.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Reported-by: Josef Bacik <josef@bacik.io>
Link: https://lore.kernel.org/io-uring/1797523181.64276328b089fe67@bacik.io/
Link: https://patch.msgid.link/3fb0a62f-321e-4ca6-ab84-0287c6f8ffc7@kernel.dk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 6 ++++++
 io_uring/io-wq.c  | 6 +++++-
 io_uring/io-wq.h  | 1 +
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index 3fa60e3be3e4..b262779bfc78 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -670,6 +670,12 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 	 * thread.
 	 */
 	group_exit = !cancel_all && io_task_group_exiting();
+	/*
+	 * Let io-wq finish bounded work first, like regular file writes that
+	 * are queued. It's gone before anything it may arm gets canceled.
+	 */
+	if (group_exit && tctx->io_wq)
+		io_wq_exit_workers(tctx->io_wq);
 	if (cancel_all)
 		flags = IO_CANCEL_ALL;
 	else if (group_exit)
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 044b20be2bab..f9b1eaa8f12e 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -1488,7 +1488,11 @@ static void io_wq_show_stuck_workers(struct io_wq *wq)
 	rcu_read_unlock();
 }
 
-static void io_wq_exit_workers(struct io_wq *wq)
+/*
+ * Workers finish the bounded work that is queued before they exit, and cancel
+ * the rest. May be called more than once.
+ */
+void io_wq_exit_workers(struct io_wq *wq)
 {
 	unsigned long timeout, warn_timeout;
 
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 42f00a47a9c9..4103c6b46565 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -41,6 +41,7 @@ struct io_wq_data {
 
 struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data);
 void io_wq_exit_start(struct io_wq *wq);
+void io_wq_exit_workers(struct io_wq *wq);
 void io_wq_put_and_exit(struct io_wq *wq);
 void io_wq_set_exit_on_idle(struct io_wq *wq, bool enable);
 
-- 
2.55.0

