Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199441;
	b=LIjwfja/4uFS0ZuCbEZTbdRyZRdDOaDpVMz6rFZSQjOv5D9b1wACvCEJhqDfKyhi1Kn+
	 knj5I3xGsRPCnvKwqbXnHgGroJnG2UjHqnw0N6NKjoJecDpRWuw2C4/uNQyhdWQfmJhc3
	 2LfaSVLVas9WsAsLav5Lr3Q5vOmM7l6XfDdy/ZvJPjs0zSHO8BkN+1hWyRV1n4l7ceaXK
	 tdCZ9re+hq3eShqrJWT5OxfUCBK6OVqSiMDDH3q53yfkwdyBC8zQI4opl94YA+sXUeebK
	 oc8MN5aYC6Jd0VlFIyhRdT/40Atw0LTx8jKq4ON3nE5ihy2mmikTlpFO1vvl/NRaa+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
	b=NADcPPUgyBIW2sAxEAbYfOXaLxNehwHedCdu7/mk8RDank8F75ABUkpLF0MvF9TXKJeH
	 VigwBrftsHpz+bjE2uI2oXLXICAJzecJS4X+CZkYYLLtXizDe4bmN+GAzSPoQALwxXc95
	 LcT/kHOwUK/MeDBgv+NwFJj6nbyKfStSLgrNMi045uTLQVAT9rChm3Al2g47mtd7Q0nC2
	 Db5hmeJ6j3p4HFb61fSfXhpslNovb3hX4dZy7k7GAh/vt797jStnq86uTqJLQ8NzzCLLU
	 3cqusokyhVsMl5RZKc6NevfvljjAP3p/+FCke5Pz+pWy+x7ZSAkRBdhNF8DNPvjGJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sc6hL5yp;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6456606A32E
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6456606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sc6hL5yp
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71c3e90bf4cso1707570eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199440; x=1797804240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
        b=Sc6hL5ypW4WYyuu8APXml4hRqrzw1WHshtqdtMGRWPz6Ot35em2UoF4JU6We8+gc7e
         lVvuR75W5U7zlFVum04PZ7eV56E9/ijRSlnio2Rsnt+ilxHiARelT5KnOucHwXNxVjSu
         ZDRlc4V68JFdUpnPbl5IqM8n4NmiNbkXItjCTFsrovjZYErOcWHsKSUAlFlUznodB0Zm
         wDpvohXLRVh/cRADMMMnfF52gl+ymK/j8DN39bmE7kC7wWvNKTnGgteXOl7v9SFqJI9m
         AExCqKUy3cSHH944YE4m6UeIpzwflFfV5WcIFrcmyr1AVNEtMEUUmXWSMIvrSFu4v6uo
         B15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199440; x=1797804240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
        b=0eUpERnO9801QwkyPwhGMKO6KPOrb7qwbHuVVXFveKConKGlF1ITHIOssfQOYmAQvU
         Kfo74RfwlkxjuuVSRbn5zKy3AjA26RhI9nB7Zfw7I9s0Vog77LcYU98xhhZIJHeX8ji2
         RpiOijc966f9kSo5CQVxCmp2aJck7X+OuH27QA23/PdAeesLYi66XNTfNOQSTzNMr4aC
         ci3LGLMUIFuLDStUoUQtp/vZQUjXkzfKMgpKnXhGeHHi55La2urAzn3DcWKHGQO9EY/S
         uReSWKN1lu9TIn/dtrHyVP/HQvQF2vF7I/g/+2nI9fteN+7vO1AA/OExPrTSAtjiKJDk
         lRUg==
X-Gm-Message-State: APuU4Z8Je97AXKKN3b8TUiXEoMnZhK6s7mKCsRqGZat1RIKE0lb/TJJt
	BzHGvsMklnO5WHeSxUdaZVJyWbsEOs7A3Ty5L+ZV3wbkGbc4HLtETL779K2p7THyibbbD6B4yhc
	FBaYwUlM=
X-Gm-Gg: AZFdTZdvBHJlnyK+2n4nJitZipbeZrtXdsQouBYCO5O4aVi1hT/VzQyR0etCDePLc+d
	8ClY62kfWso+AQZR3xKvb/4sAHpxZ8xEWpSJ7YzLmGI1yprbt42pZ1WHL666oFvcRCB4+40rAEl
	hOHhd+4ip+BuEk/DGipQfr+Usa/9kFi9abXqRjofvtA9v5DxYxt9D/tAVaFT2ijXAAgG/9+YWW5
	dehn2EWwXEV9lqUbIbw0uUWbDx1uamS4tXTUERQxbXCvgskFfkz+qA+N2S9TVm+0qqYkHoi3LB7
	AyY7sOAfcA9110C72Stsmp1n2ncNcazQh9Cm0X0p6YkrdmrhKMHPt2sGZWbupLIMUcnp6QPOtr4
	EqaVdfUzgYFWL4lEMJwUuvSX6fTAeC1WOboKksGuX4O1BgnZ5+V+ducFeqJt0WN1JsGyWqoV9V+
	I4gR/35B9/NbVSlYKvdgjBypyZFAtj6P1v3MEcYg9PQVrRZe+ZdHn2SD+jcB2AwctZts3GnlVz4
	onwPsONzkpxwoYrAwvdfva8hdgLVFESG4kE0s+vrqCj+igHBB5y5+1i2fKxLE7YojRZQ29JadNS
	JNkQC+xDtiY0LKIFJtzpFdS83s/FjaMeQw6ptGRjaisPJ+Zs0I7yr4L6Pw1ci2Xa1iMt9eOMyQj
	ruLyWUEdqFYnVKYx75uexeRYyuqDsZVjrQ+tw
X-Received: by 2002:a4a:e915:0:b0:71a:fb0f:810b with SMTP id 006d021491bc7-71c62393deemr4657550eaf.29.1797199439746;
        Sun, 13 Dec 2026 14:03:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 2/4] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:52 +0000
Message-ID: <20261213220354.2621924-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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
index d387488db2de..144688e08225 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -343,6 +343,12 @@ static int io_sq_thread(void *data)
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

