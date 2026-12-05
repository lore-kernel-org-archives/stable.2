Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512371;
	b=zOAzTrHWbbmKfoFrpcQxcDRTRS0if/Kp+3d/MU/McqZVF0fgGi77JZZUV9k4dns51Fw+
	 5NNQ8V5Qercm+sphMbjla5qnXfq7Fg+0LaXiKI7cV5l8WOf1o9SZ+8ZKbYCQ6FfwB86eF
	 FGCYDsXSV+OMiFE9yMXQyhH44g8Orinlw7TuJ7O9X9MWdgbKhtc1WxxzMLuqel7zyFla3
	 3agGmkrBptN0SZscqrTbxOX3x12qT5lmkS2OV2oMH4o8orrqFoj0G6QLcZJIrelexW/cd
	 XwQw66vvkLkCy3AEszke8jCWxwDiFAWx9huxo2XTyYD+3L+OiVNw+XuzLu9h/um+R1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
	b=1uqNXutE5Au8y4mWRcKKC5HH9IH6FJJHasQ2antBrcJgp8m0jqpSmLcrblFFu/0VkSco
	 Sm0fJfVsoofkggtzL6jCgRmkLjx4/13iEg4u31XHMNQm0lmx00W4Kr+Bho7SK9+Mf6z66
	 Tb2EEv+aK4L7L6ORlLkgwCzao1kIj+BMWbcEBU5dLPy0ybhKcQjXMTlWPgqM8mhn6SVJ2
	 K0eMKgt/EDwS0cPMuL6KxaFb9n40H49hZT+WJhrHDxRhOKf3Oj7ZfTJiKkQZHQ+DcgtU8
	 Msqn+tbttDRYXZrNZoT1wkNTdG7slLXXbdtd6OUX8dE8fOS92Qu/+HmZNFF/WPOSQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pSQnaP00;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB56606A33A
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB56606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pSQnaP00
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6df5e315bd1so2205957eaf.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512369; x=1797117169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
        b=pSQnaP00+VV6zw4oheut1izUooxmwNnJZ8qat1RgdrF78J0E3oKdraDSTkHg7cYd8T
         mqZXPHwIGplizquwqPgPgtdFWg61kRvk0pbDluRAwfJs2O/Hkwemg6/gR9zddzj9Kpcy
         xO44XNdKs9/UtNQ7dQ0lrJFhuSjTyCVnv9l56tM3tuy3BX96MhdmK1Xtkx0ekhmCnSGb
         b+8wLLM+my4N8vJ8mciKBE7i6/zkaj4Wyz/jsizKdveKuYN4Hc5bVlE19izx+JEkrjb6
         DYRSp1lBcM47Sz2HuGU6++Cxnt5YZZ9GVOttLCwnKCd9GBvnE1eJQfxt5dpX/fgxF1nJ
         gKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512369; x=1797117169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
        b=kvy9Ac+LgdhYRAojeKEpUPm2JZymaSZAYosA5EQpnfAi/ewXTCd0J6DvkJiQgumPHi
         XJ/h4svVYrj0MeFODB2tjhQiEQUIm9MENyCBLEZU4At2WgXUon7mikv7OB5BuFRF4w98
         9bmsEmdV1RCnydIfsLrtHTqhlkYj7c1NAzezFMV9DmB7RYdRZd+UD69scaaNRqLZxXjA
         wV1YZCgSa/TRtG5smsHZhKRygqJq/Rc7jr9Ye5h9O1TmMTENm4UQ2VsGoSd7ReKK+LGR
         QhpK6UDzzkrieBMnv5Ah4VtVXEp2Ao79xcLf/tFVLGOL2p32lQRpn53hbo2RMz4EWPEO
         QUFA==
X-Gm-Message-State: APuU4Z943WRjzHlJHhXKcXaYzTfn+YwN4pPSU+pu1Pv2UpY9dG40ezU7
	KvuB9SCBCLhwK0I0TUtQ4HDKv3zqOWEl/GKJiTJCzTHDO/GFFLgUdx4lTrCCrs8Z8shZRT4BoaS
	sIrooBi8=
X-Gm-Gg: AZFdTZcLgjjf2V7XXTNySZqfgZQl1hEbjTGfy8Q8NNK4TAXromefShRGICYYFSUvsF5
	Ohc6+MRsMKaxDm9Dm81wg8eyo+Y7usBckORX6csCJ4exOCLRv6XC67TkISvK0NATEogMNkeT2oo
	ajFTjHUTeiwB+Ub8TforMyQPVGdgSlQ5ZVxSpVSzDvG4tdbnuyhKvDNNAHkNiY5LemAq7XOeD5r
	hnaoPh4LXk5hUYSREKjBJsZgXv0ZgyYCOriIx7OwD1BFT6ZibDJhH9ipcSFLWzYocueSv0JMaBO
	yiHJwa7kTLQRaE0HfVgK+iBvm7Gf8y8PWi60OiqhsKT8Oal/y9X9Ez5ahHG0xvo/ojyz8RFPC2C
	/GrcLpSEqibQRVmLQYENuZWC2zVEcXSbGJ1gBmhemHBxJrqaZo0IIJMGiPuGS+V4VTUfJd/OAo0
	5ZZM6gYl3G4ImOnp6jnv52QYWiZNXhBnG09nMb01ZBDot/aQCJPk9TcjS0PJmMCoFzO8q3r/Imf
	PWEIEgDB32ZwY5EO+aO1kcQDTJqWP/pNTzLphqDqvWHxEjL/p8Y6qYyaglMZBW4wzG7QPY4lHxV
	OoK9SDJkcK3fNMdyw2Bj5w3v6tT4Luq3RphlFRWtFFDl3/6bZh0t+3HHO9v9j6owERplFdN4Zo+
	mBsjiNeOwg0lJeALpsJyP1ry7RSKCAAXOPAZC
X-Received: by 2002:a05:6820:c751:b0:71a:ee95:bfe6 with SMTP id 006d021491bc7-71bf20524bfmr3658052eaf.35.1796512369459;
        Sat, 05 Dec 2026 15:12:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 08/13] io_uring/timeout: flush timeouts outside of the timeout lock
Date: Sat,  5 Dec 2026 23:12:28 +0000
Message-ID: <20261205231233.4140988-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

Commit a9c83a0ab66a5b02e914daed502fb8d3a8d3d619 upstream.

syzbot reports that a recent fix causes nesting issues between the (now)
raw timeoutlock and the eventfd locking:

=============================
[ BUG: Invalid wait context ]
6.13.0-rc4-00080-g9828a4c0901f #29 Not tainted
-----------------------------
kworker/u32:0/68094 is trying to lock:
ffff000014d7a520 (&ctx->wqh#2){..-.}-{3:3}, at: eventfd_signal_mask+0x64/0x180
other info that might help us debug this:
context-{5:5}
6 locks held by kworker/u32:0/68094:
 #0: ffff0000c1d98148 ((wq_completion)iou_exit){+.+.}-{0:0}, at: process_one_work+0x4e8/0xfc0
 #1: ffff80008d927c78 ((work_completion)(&ctx->exit_work)){+.+.}-{0:0}, at: process_one_work+0x53c/0xfc0
 #2: ffff0000c59bc3d8 (&ctx->completion_lock){+.+.}-{3:3}, at: io_kill_timeouts+0x40/0x180
 #3: ffff0000c59bc358 (&ctx->timeout_lock){-.-.}-{2:2}, at: io_kill_timeouts+0x48/0x180
 #4: ffff800085127aa0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire+0x8/0x38
 #5: ffff800085127aa0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire+0x8/0x38
stack backtrace:
CPU: 7 UID: 0 PID: 68094 Comm: kworker/u32:0 Not tainted 6.13.0-rc4-00080-g9828a4c0901f #29
Hardware name: linux,dummy-virt (DT)
Workqueue: iou_exit io_ring_exit_work
Call trace:
 show_stack+0x1c/0x30 (C)
 __dump_stack+0x24/0x30
 dump_stack_lvl+0x60/0x80
 dump_stack+0x14/0x20
 __lock_acquire+0x19f8/0x60c8
 lock_acquire+0x1a4/0x540
 _raw_spin_lock_irqsave+0x90/0xd0
 eventfd_signal_mask+0x64/0x180
 io_eventfd_signal+0x64/0x108
 io_req_local_work_add+0x294/0x430
 __io_req_task_work_add+0x1c0/0x270
 io_kill_timeout+0x1f0/0x288
 io_kill_timeouts+0xd4/0x180
 io_uring_try_cancel_requests+0x2e8/0x388
 io_ring_exit_work+0x150/0x550
 process_one_work+0x5e8/0xfc0
 worker_thread+0x7ec/0xc80
 kthread+0x24c/0x300
 ret_from_fork+0x10/0x20

because after the preempt-rt fix for the timeout lock nesting inside
the io-wq lock, we now have the eventfd spinlock nesting inside the
raw timeout spinlock.

Rather than play whack-a-mole with other nesting on the timeout lock,
split the deletion and killing of timeouts so queueing the task_work
for the timeout cancelations can get done outside of the timeout lock.

Reported-by: syzbot+b1fc199a40b65d601b65@syzkaller.appspotmail.com
Fixes: 020b40f35624 ("io_uring: make ctx->timeout_lock a raw spinlock")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 passes the task rather than the tctx to io_kill_timeouts()
and io_match_task()]
---
 io_uring/timeout.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 9c536c797a4c..f9dbdfd3e776 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -91,7 +91,27 @@ static void io_timeout_complete(struct io_kiocb *req, struct io_tw_state *ts)
 	io_req_task_complete(req, ts);
 }
 
-static bool io_kill_timeout(struct io_kiocb *req, int status)
+static __cold bool io_flush_killed_timeouts(struct list_head *list, int err)
+{
+	if (list_empty(list))
+		return false;
+
+	while (!list_empty(list)) {
+		struct io_timeout *timeout;
+		struct io_kiocb *req;
+
+		timeout = list_first_entry(list, struct io_timeout, list);
+		list_del_init(&timeout->list);
+		req = cmd_to_io_kiocb(timeout);
+		if (err)
+			req_set_fail(req);
+		io_req_queue_tw_complete(req, err);
+	}
+
+	return true;
+}
+
+static void io_kill_timeout(struct io_kiocb *req, struct list_head *list)
 	__must_hold(&req->ctx->timeout_lock)
 {
 	struct io_timeout_data *io = req->async_data;
@@ -99,21 +119,17 @@ static bool io_kill_timeout(struct io_kiocb *req, int status)
 	if (hrtimer_try_to_cancel(&io->timer) != -1) {
 		struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 
-		if (status)
-			req_set_fail(req);
 		atomic_set(&req->ctx->cq_timeouts,
 			atomic_read(&req->ctx->cq_timeouts) + 1);
-		list_del_init(&timeout->list);
-		io_req_queue_tw_complete(req, status);
-		return true;
+		list_move_tail(&timeout->list, list);
 	}
-	return false;
 }
 
 __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 {
-	u32 seq;
 	struct io_timeout *timeout, *tmp;
+	LIST_HEAD(list);
+	u32 seq;
 
 	raw_spin_lock_irq(&ctx->timeout_lock);
 	seq = ctx->cached_cq_tail - atomic_read(&ctx->cq_timeouts);
@@ -145,10 +161,11 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		if (events_got < events_needed)
 			break;
 
-		io_kill_timeout(req, 0);
+		io_kill_timeout(req, &list);
 	}
 	ctx->cq_last_tm_flush = seq;
 	raw_spin_unlock_irq(&ctx->timeout_lock);
+	io_flush_killed_timeouts(&list, 0);
 }
 
 static void io_req_tw_fail_links(struct io_kiocb *link, struct io_tw_state *ts)
@@ -722,7 +739,7 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 			     bool cancel_all)
 {
 	struct io_timeout *timeout, *tmp;
-	int canceled = 0;
+	LIST_HEAD(list);
 
 	/*
 	 * completion_lock is needed for io_match_task(). Take it before
@@ -733,11 +750,11 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
-		if (io_match_task(req, tsk, cancel_all) &&
-		    io_kill_timeout(req, -ECANCELED))
-			canceled++;
+		if (io_match_task(req, tsk, cancel_all))
+			io_kill_timeout(req, &list);
 	}
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
-	return canceled != 0;
+
+	return io_flush_killed_timeouts(&list, -ECANCELED);
 }
-- 
2.55.0

