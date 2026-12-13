Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199426;
	b=1Az3SEUCSCU5tD4zJzHUql+2hKVTwhYm21etzG1GrBhCv+jp7QeRUQE/7OOeB6Prpgw2
	 3nvKvpfah9FjTwpKmN6CdAUE+NZt9D9CE2SY4voK5Gw73J3dzkiHNUZSciL9RrNtyh9fx
	 G1SpS49QpN0YMPEAEhFgwvVYQH6KM8rNRl8pmC8QZxFHrdNAMLHb/8nQmvcplhwmhrjdH
	 EQliJLVoCXF5gumgdOumMI7p5Zkzh0b1b3N3XT2Q62cp/NEIFwBu/SNTbmJsonrDDk7Sq
	 SyJQ9aqg31AN5zRPcHQpZzsPyTTNir3lj/Baw6juW/piw0P4RippmzuRcG6doMAq/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
	b=L27PqOKh80IVrp8ZBIGAcao/mRdfzNTLykshXVqocfBtABSl/cxVA4iTGOTA7MqZcazJ
	 vcIjOK91HKysZ540SwgswTZ8xqdzVkKbSszev4vmzxc62hzAgj/7VkffB9EYY0q2ILSHM
	 djk7blij/+MgGnTBTKd6ilx3FOnsKMCR74ojoCmZO/fvSFU5ywTd2DqxDSJXQjdyaq2kA
	 pfnZ+h0aKDARKFBxTVIKEO5kY1piXKZ5JJCzWzHPed0hM2wG6OeA4H/+y0ec6Zn67DgYx
	 cDiq9NUNPAgfqUhQUyWWk+wgeu2zqyGOQqIN3NFeDUmV3rjNOL7QGeyd+/LFakrzxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dHqLKFtl;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02BC606A330
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dHqLKFtl
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71bf012f440so1766759eaf.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199424; x=1797804224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
        b=dHqLKFtlUk630DNDG937rlKJt+teZfnEUPLZT3K7dzUbW4jP9AUrzoBLVdFVHEt2Qi
         m90ULkG2KTeHQ7Upn/xZQ+HCmemFpVDGccd0FsRt/ahbNEnNBQIny6wQ1KSn4a3w0PGH
         CYFy9o0bOi7BZ+5I8wLeNy92SIrJQnAgiDbQzUZDBi+n/ct2hfy8uRX4FDsRh887CMtP
         ms37y41UWPMG0RLZvy0b/PFPWgtdsvYkSRLHPLT2UX+gVgPuYXYDIvET39rm8WRtUSEY
         sbtxBPHflCprWCW25yWx1nTDsL7TtTNL54LIk9Vy7VzXFDP4KurRJVl2ieFUkjp0rYbQ
         RPqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199424; x=1797804224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
        b=0zUebS5HQbIlQdi98tOXlHz80dJWB69UBXlTT33WkGmpSrxKQk0k1D3SsOMggAcBnt
         PaiVtIzD/K5D1ck3Cjkg1bBTZ0nkrf908tFtQmzOJFUNMjQLx+JmVAYvlDviy9V6Ajsc
         29/lILAhXUoDEjZ8p9+5BWRs0ACy4S0bLIW1CMDun9Lb+cdFBuKAVoLCdGN/wVlLyZfL
         OerU1+R23yFh/RrbB29ZwKG6jIIIIKohfCxGWHOzuen7zg6+DmLUajD97EoB3EFAD2ok
         KE3OELFM+Z9sgJ0NQSoQJgNvTWa4Fvzs0StmyVQJ/FoPA+5loaYTRMbprlzbJrSXKVpo
         Cpwg==
X-Gm-Message-State: APuU4Z/ydCKTzQOfpOKjpnwXCDXSSz7fq7kKRCNNj4x5ma3zarUPsTv1
	/Ylb34TebJqfetLLAN1J97/ZvycY9O0PdIRfyoPnQsvCcGyNaXMY9k/jPfeyoEk9wYD1/vOziA5
	+j1EzFv8=
X-Gm-Gg: AZFdTZcxKCv/qC6G0u1w3G/0BwYA2By2DR1efGvDPpe0Xa/3Whz7vetcHHFtlty28uY
	ugmow5VdN8eWTGMYTcXC76twASz09ZOk7cvsLU81K2SetoXKCll4/YapoVIMUPwl8Yh+4gk+GJs
	iZ8bdeprIUuv0ICnYTAg1FCdPdvcquLnww/rvz20ekUuljP9RzOuRL0rwaNEuxzrYeABY8Pfgrh
	KeMwQiFcAJgQtZpjofOJg+80Y6efPJrmicmK6xvUEEBeIuQC07nKy5XE0tR/5mSC01zXl5A3EYg
	qiUG87u5g6OTC7NkFK1m1quVdg5HVYXEYgSb5Lmvj3u9rsi7w3yEjysnMLzpnlGxdj/UPOEdp1G
	+DNYGOM++Qg6IhLKcRAiU+XMuS2dX5ONqND6lBWmDBo/uK3RY8Ob10SUaIe1RFXeQETAA67Atfy
	yZMjD4LnfWtNTwi6HstTh1CTS0TvAAWLjMJQR2erCe0Rohnxu1XVVd6YdFwy24gb4vXKKt6dLmX
	dEHEjR0XY4e/rBXfi2JbxD0xMyFwZiem7OtPKhH03URffxVOefjibHjhXJvIJmwFu8d+91H5uOa
	AtM3ARUeP20CmMME1626FBuibgXDN/127nBIHJ0SRC2Ig6KD9IuTKq64XC3waIrFQY425niV1Pa
	6gRKuCPharvifJbfqR2widgG5EPGAAR0LcvfH
X-Received: by 2002:a05:6808:c2cb:b0:57e:e5eb:21f with SMTP id 5614622812f47-57fedc51c99mr5915713b6e.48.1797199424626;
        Sun, 13 Dec 2026 14:03:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/3] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:39 +0000
Message-ID: <20261213220341.2620734-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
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
index 66405f4630e7..79a107c702d0 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -352,6 +352,12 @@ static int io_sq_thread(void *data)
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

