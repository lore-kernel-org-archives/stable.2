Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199414;
	b=Zr7WBYPs7V+TmtOkuyuCbQ3cMGI0FFU+GPpIbQmWHw/V2C2+1MWgWtCqk83sP7uvbpmM
	 aeP5344aLo+s0pUCIb3STXEJIdkcSvrFvSu52+QiAoaKxCKglBEjHrMft9PofcAwl9LrW
	 z0nZUmuwACsZx0irRWbU8p/tlVNjZ621Fwwde97wZixESc3M97ra0HBl7aYCtb6Aac9Qc
	 JmTVhFFj96RtwZn3/EsRf28TLYqyLD2amabn3xtX7VJYCNoCRt9miruDoKSFSTgpjNxrV
	 sWvgp7aQ9XaOXgT41cwh3d2cPKn9SyLxf5CmrXcWOapRopZSjqFEViPkocIAbMAWZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
	b=siLcSCo76/Fpbp/+EB7nijDPjg3VWRX8czJltsMonpGzGqPrGx/NUsSz/ZIWzsORqqpg
	 Hf1ZUo2GBr4cunRtYoeny3dSXu2nw8r5y7ZomkuzJA2XD7atyVSTP6VOMtMhVAqDtYWvl
	 0hu0zTQ6EaVBTqEHvt+mp0uwl/Fe+Xxp/lUKv7IK4PLqkBioEy1feWVgn59GvYDC6IbgD
	 hWgK57aRNJJolZYHXOZZtqS85eAJJcqYWqMzYzIpT+8G9eIDQBA3UibtHUKqSukpZM12P
	 AKxsY7CrjQ3lWLU7w3zmzORM5Wj9YWlGPQL/u33fb/LktJ+LLtEQa0jwdppq7noLZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="ovpTINy/";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D76606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ovpTINy/
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-844a8bf7e25so1442690a34.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199413; x=1797804213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
        b=ovpTINy/us913dSjFH6pWyp2/MVmmN0a2/SLAevsGSXJ9IdA/FK6CkukRkyt0hOeN5
         r6yvMq0CWT6ZOUP2rLuQGPQVpZlzWOzSIvDNxKFM8cfTijw963mrGfTYEninZ4/xqMyr
         sKwwBw+WSQEe/skbBVoTjjyvtsIBmWLAEOwhGVh7b+YF/5Q9i4ShmnwKciHwZx7B9Q1A
         /NeP1qJ3DxPPzizhKVF/Algm9kQ3yzEBKWYxAwcyvWaHtTUaKbc+W0xqRzOCMH87163V
         bIa17aquf8Vpt6oSGdcxboUXJWxTWX29Dm69wymzTS3XPx6GkO+3O8Es5BSwHgLEFKDj
         AF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199413; x=1797804213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
        b=ku8KZ5498kRg6ruHXGfz+HIeLNPUxtN8NZDIPTQR7tz7c2uOVD0ul/U5cNr2uKbiqH
         hY5Z+HvUShtsYgHZhu/2ij2k7XYUSxBtIVQ3On1X0KFAOd6nXs5U4fBoZa5jPK/5HaB4
         XB3JAHWyTfiNweXx3q/TdwV1COTpiEdBLdTMPqH63gWDXi7oSaXi6GNNbvrSTk87aWdq
         YF7UKP7wKKi1s+G0YmVb0mYXh0uIp9GHKRfxBvFMkVo7x3yoVjxt7bv/sRByzAzO/Hbt
         Ka+TVBLIxw1dRThqbZTEjDKQFJqXHuohWbIn8K3W/X6rxlkxSBUmVqtqeZqxaeBA5mQw
         c9vg==
X-Gm-Message-State: AB4q+uHwa4ol99xkslsyjyyJMvZ+WkCXj5+RE5Vi6Zy9kHoaOSPzdYz3
	d4Mx7TAvEWQSbbaGnEDWoIkVOt4WSRiPBZF+UcWBzggYvfp8S2uZ2SwC5iS5TrV/1/97CDvYNl9
	h4uV9E/0=
X-Gm-Gg: AZFdTZcjoKExiv4z06l8ZOLQTDY9bT6G0YSwZifFKYmy1zbYP4/A2gdqtcFEDDnPf4X
	GdNpon0lkKslWj/a7QKNk9freLr81gBwCiIcP/Mj2oBKljFL9GED7ysN46Ihio5dOgyyDt8zc5X
	yhqze2EGfcl4RdW+ooKOtEJz2BW+ZqbQvZrp29ixp+2ugK7ZOJeqgoSueo1OFHVqQpV2PpfBxDF
	vDE/B1l+7nSBA13oSV6ADLIfAOFjjUFyBVDFOnqHr/wquJT7iIm6vNpJp0gyFWpjO3+9EpbIq2V
	Sr4jeZc5R0ZHEyxp982m0SEAzU38Xbiyqp034IIGahBXuMiW4/EV9epeV21tROJkUtLKUZuc+5l
	dXPrniU9VfW3tjzvKvHMWsUAfNpi/lCQpsZ+o39hZ46tJMMe0vnPJgBoo57AuBFESWx+Uxp7ZJ4
	tAIF85vG/pqNbms5Y/jGUsuKMFe+x4CPBe4RugZ3l1QypkhTZhXJfA3PCnYWYFQFGFzn+kACgQf
	6q0hFfzWQv7fFnAySPyDpoNEL90v6kurjvQO36Q2uvaEp88wlL7uRDnjjJhcptW5zzSBW5o5A3O
	Or2tQbER/qIgxYkl4NI1PYyTnesoODTlCraqSoxa/S+NFWoszUsKAySr+b4Zujpd0TDaphSdWsN
	HT0IkXT3TnJSpYHkrgp8SPibDX3Km0RGwHgFu
X-Received: by 2002:a05:6830:640c:b0:81c:e293:7d66 with SMTP id 46e09a7af769-8646f74ff0dmr7183444a34.21.1797199412930;
        Sun, 13 Dec 2026 14:03:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 1/5] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:25 +0000
Message-ID: <20261213220329.2620146-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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
index 130da8f8f67b..4c8fbee2c86a 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -349,6 +349,12 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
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

