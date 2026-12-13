Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199433;
	b=CS3VijZG32bWdJfqBesAgolCNpMyNyHOHviJC1RZuRbQL3sTYyIX7jK2A1kbVHboPPwC
	 Omo4cAV85oosyxsvn+k2QQ4t6TZmNQ/3MBz+WVisKFPU2GjqHOzEX4VClmn6c7Ia4QTGy
	 mgvQW82VHFaF8LWr5Cqa4SPW8x9yxNfQ20zd2DJZ8LJUFqwEPHuNnmuwhExfVTNFUIAXO
	 pH0rAXiVymkDMo7xpoQhdV9V1j/5PeXqaKpKN9t8TBwE+HJhG1tWpC5gqX3D93eoKpEDV
	 KKRoUI/wMK+kiJnyX1qRw1jByTxD2WVr9fb8Cnqt83Iu6CZo0MGlc3F2Od2nTAlZsKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
	b=C5YUy/nVoC4eoZb1sT2QL1B2zNOOI5t5J1Wi5K64lEPlFJ3Ztwrsgmkc1C4+5qujieWo
	 wjVwwsuv61A5qUdJnCenygoQwVHfxhLZ0M8aG086LP8oX73mAjxaBOkL+yiWmXu4Tbaof
	 4dSddai/LumTFXzuMJwRSdgeI0J7SQWVZiytMWsQghJzzYiEeOEndOYMW/1764wXqr+8S
	 JkAwE1Y3uXUfFspGgNvfVGWUdte6+y39P1jcEDuwbqm2NjXMio3WDy3zImQekcSIP/2QI
	 NVp9SUndV39y0D2JLHjAB7VrgeBKvxg6h7KRov+XqYY/Gpq6WmHVCW8Zf5xYHqrRstg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ce+zu77M;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF02606A330
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF02606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ce+zu77M
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4f14642adb4so1253617b6e.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199432; x=1797804232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
        b=ce+zu77MoegLkmn3edamtJd0FJuAoJDnbgTd2pgzErUTpxiMHMzmzVjlXKgbBcB7iC
         HCtJ8e2CNgLdwdR9Q3FuKSeYSjNsBROLHQBzEoNT4BpQkqaXDWPfDGBH7h6ICV2eNqbI
         2ujt7bcPQcE5S08oe7xqRyGA4tYo0yDTHMc/Wsgx6QoOc5n0lwJuazpRPh+X3/y9zy6w
         tVa0xQAfSDmrzxCQ8/eNofXO6Ixv75erm2CUxohj87a22ezB+K3UBBlbJuhqcZdnJmVY
         S5QAGf/lGQPhnC/Un4vvwZ1IAAnYfQSbTfI6ylIclnGJVUaJaotjrpL8wVL8mabkIJOZ
         6WWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199432; x=1797804232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
        b=V8oXfLGSOo+8S1l2A0yev5cuIBv9b+kyCT1yEqVKvdM2zdZ7YNrM2BFCCwWYsWe8oV
         ntwlEMnf3tIABISUumBcGLGsKvmEPrjoXfdokLLnpBYOfi3XizCuEqgTmQAM7k67v8N7
         A0UbY5yvc+h94y7PLStW51hmCuxSt/FayOs6/H76TzxJz3L45g3VpvNf4gqBOklakRr9
         fZ8tF5b17CMIENSkJ20VTi1DMC0EZP0R/GC6hguotMSltmXkq0XgNGl1pIREkbWR5T2M
         t2jJN5df0fLCf9TaFfJvP7rWFBG7AjT1mbGTq6d3yFYpncDSiTMoMgwDwZbw+Nvx9mEE
         vbkw==
X-Gm-Message-State: APuU4Z/ALrpRqzmLW7n2lNJyDAKVrOwzGAvS63x4M24uVcXykyDZqVVs
	oIXKwZ3LC08HOCiGUsH1EW2BE5cPWMjeqN2JIyqfyI+SauT3Jxd8bWwsyk/r0wLrO9GD8MnzDFr
	2SS75KHY=
X-Gm-Gg: AZFdTZdEvMHW99ZpcmKk/jNiaKCIb6eTV80qCMjpPqyDdL0tC5s0JYCEjTkETUlJI3t
	L4RGOFr/pybi6zSuII/5pXGUFmzixQEMAnHCGM9zfWVMyOgo8Qro3tY6Wnc8C+CWWd0pBdBfQcz
	8tqKXA5fUxmM8TKfPx0M9NSXur5CY/1IM186XGbOzhkFqqe7Py3Dxlp6bPVKGgcP//xbcooBuKx
	BdmipShSLz6OB/hcYcScP2gHmh9JVGJEjT/nw7/huVX8AN2v5WQXZMohLDOZ2iadVvR/3UlEwKo
	hVrxNVKElruzvCd6j4DNOzuZM3/N7hbIwk8N64/5dgNr4jCufycYDwp5pohdonnm6gFa5O9D/eg
	ajPYU607O86oCSoIM9nw0aRDU3hVtThwukQ/pAjeT3Y0tGmIEWqwvyLUfROIExHrdg9SQC//a38
	2+YXMGdlDPAQ35l0pMMijJJOliyJ+zGqXr78PjmGnpudwi314Qy9EZxsJDOdnSgc/qfq0olPz8Q
	vxQq1eIBh7MNQifLIhk7tdzdhuUEfRYNVUn4EMWZsTJRxb3Sf+NOIiSaIYpvDnqYJXULRVIBg4D
	fjGbP957WPCsUrI6Gjl0eSZMJ8NffCyL7VQJiyVsTYc0WM3XkN2ELVq6Gq75cw+mNWVm1Tife7J
	Bd1Ws8ZK7XaGiQlSbS4grGyQmdP/IC/oBQjjP
X-Received: by 2002:a05:6808:c2f9:b0:531:7f68:842e with SMTP id 5614622812f47-57fe97cdc13mr6206050b6e.8.1797199432401;
        Sun, 13 Dec 2026 14:03:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f71esm4293822b6e.8.2026.12.13.14.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 1/1] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:48 +0000
Message-ID: <20261213220348.2621347-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220348.2621347-1-axboe@kernel.dk>
References: <20261213220348.2621347-1-axboe@kernel.dk>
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

Commit 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd upstream.

RCU Tasks only takes a voluntary context switch, the idle loop, or
running in userspace as a quiescent state. An SQPOLL thread that always
finds work does none of them. It never sleeps and never returns to
userspace, being preempted doesn't count, and neither does the
cond_resched() it calls when need_resched() is set. As long as it stays
busy it's an RCU Tasks holdout, and anything that waits for an RCU Tasks
grace period, like attaching a BPF trampoline or unregistering dynamic
ftrace ops, is stuck until the thread goes idle:

rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
INFO: rcu_tasks detected stalls on tasks:
000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
task:iou-sqp-2487    state:R  running task     stack:0     pid:2488
Call Trace:
 <TASK>
 ? tctx_task_work_run+0x118/0x270
 ? io_sq_tw+0x3b/0x80
 ? io_sq_thread+0x2d5/0x800
 ? ret_from_fork+0x197/0x2a0
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>

Report a quiescent state at the top of each loop iteration. No request
is being submitted or completed there, and all it costs is a check of
->rcu_tasks_holdout in the task. This is the same issue that commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll") fixed
for threaded NAPI busy polling.

Cc: stable@vger.kernel.org
Fixes: 6c271ce2f1d5 ("io_uring: add submission polling")
Reported-by: Sil What <silwhat96@gmail.com>
Link: https://lore.kernel.org/io-uring/20261208141559.4153-1-silwhat96@gmail.com/
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 263da37d45ee..8a61597e79be 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -312,6 +312,12 @@ static int io_sq_thread(void *data)
 	while (1) {
 		bool cap_entries, sqt_spin = false;
 
+		/*
+		 * Ensure that even a busy thread will schedule voluntarily
+		 * when needed, so that RCU quiescent states are handled.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;
-- 
2.55.0

