Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820966;
	b=HHojI65ymEERRV16N7waptx/e1wQUDZ2uoUI8XwDNhct6CbqS/XkORkdoVPxbVGgQY+s
	 /uTwmAcK2wjFT6F70yhJm8f5ZdjPUKt3nx64VdTIfJqiUjPvT7Da1FDWT0I/TYwVrctNK
	 UWFNzQGT//U9ol/HnoWCPgGSAO+E/ew2XeKqnvcsFdie1+YRGGDD9aMAUIxIq5aE2iKqM
	 yxvsz7IlTiyHtClIqhAdWRuRz1k4Z0lO+8iJwt5wZkzIQkktVWmq4/qj7TOCBZT47fUtp
	 TvsG2iwV3esFfqeIAfmqqNgSnl53twpx7sxqHHmG7HeAY0Q7NUUCU36KmuSWpnBJlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820966;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9pHDsGHB1gMOHpvlbKwsHM5J3b0WEhO1hQ4xzbAMA9Y=;
	b=hDsWQzbU7VaAjBts+yj24UclDPHqpphcCLrBcrvfZLnMQoLWhogAmRA5gSs2VX/++oC7
	 QPrWfupgFFQPLBTlszJ1Pijt5x3T/XfjUtt3A1thQDVEetBESsMU7CY7eMSOq5h/Kuawd
	 VFOpLYbJI5LOnxORBfMzczG1SvJL731BIcBmW9wmGh8EjE5ytld3+V5f+BVPmGFx1Tj2H
	 Eh7kgfscgNYpel27OwPxlWhiVjjUdX8rQLTCrGiwQbsL+bId7Uu0jdvJkHB3wAj0BC36U
	 ROcUB9HPNjI1Z3U0O6aVZ67ZuOVitTKtkayq5o/IaQYvy/6x6IF+phs8UmswCsm1nDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gdN9MR8h;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B779606A336;
	Wed,  9 Dec 2026 12:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B779606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gdN9MR8h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796820958; bh=9pHDsGHB1gMOHpvlbKwsHM5J3b0WEhO1hQ4xzbAMA9Y=;
	h=From:To:Cc:Subject:Date;
	b=gdN9MR8hL793I+XsW7ChOT4dt/PHhlyInSowR/KZBNpZcFlHXeYL5Wg8J4GaMN0JP
	 uTRv/oJmIxlJMW/pdo2gQQ22kzxaByeyLImisqy2pKC3yxfp4LLafdAi92fU2eFDSB
	 zG52xYSAavreKR9zuX4HyikU6NIZsdPZ0hx1U6kg=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id DF105E3E; Wed, 09 Dec 2026 20:55:49 +0800
X-QQ-mid: xmsmtpt1796820949thkbmbp2r
Message-ID: <tencent_27B5849FC2B8DFEA5E57F80B2DC14BA3410A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQZIm7C6zw4kaK6tC2DklpB8CeTo2zQUe5RZGjlgmT
	 9eTdOvIsP58PDfofbWqTSn6BeUbOa8LUjccuzMOE2TfTAKezyibfEC0heJD2CRVM2Kw4joSWgKAA
	 h/2U4SCf3nPb4BENkTApE9kLPu0Mkx3keHMU6TEe8jC9w/q9oWnkJtxqbJ8zIsRo6RqZGd2pHAz2
	 RzsYoeTuMQ8l8/FZpLnmbIXwZywE38J1Y82oNwSxmPDms40h6m9sZivu9HMNxcTPdq3Y2nYKS0In
	 f5eaGHhDiFXjTsjrM+6edt9QasxJ3ZMzgxSIFacF6Qz7TOwNSeEFJS0Uzyo4XYHSMoLd6sr455hw
	 YlBDwJaZZ1a4JOlEphkzYOr27sVz/Qt3VIso5wAeDbMg8AHLBwPc1cb6I55PVdBl78JuHe8DDDZq
	 xoXhgmdt5D5PXwb62qtRtSxXNxHpNhCqQ11Me9wOIpjc1kWVsnGrDZS3BZBCi0b/JOHGYLZFG050
	 9XF4GjHGb97X+pkWcdILwm0moxR1Hjtpx6BpQ3+jSu3ioOQVik0z05b/m3y1lKYg2+MDzN/i9MH5
	 FSNoi5loFhtLmZ/xWLafiSVUipd39Cjd6iVvFHcZ3g+hdnFxVpXDaMzTfmpdhTvPgZPcIpPeG4M9
	 jaRkkpPp6HAV0E55+fAWfl/2J5a4vXOs8/98dYgLvV5Ef24fusc5/20Qk+L76JcZlrREC0POlb9a
	 IbpCmq+HmOTjSge7MwfAHGAD95Wv3Z8Uw2+54cnN+3g1fzyf1ulF+NdB6JOq3pbdQDCR6IYVRk1S
	 hs8aGtHHDb8PBQ+zGHxmbOFAvnsHn14nSRAIqUWd1vy1+dgu/XgtLbazFUYPyk2rf7PEWd8VEf5w
	 qurfNyaGn6IP80tJr3ZeHEDLqidZMr99UnaL1qblINQjaTG4x0vnQXWd3pLwzqZ2AcDSv2FS4HG4
	 YNBCIZ73/KeJJZOhn5AY6t3tXb70oA8Nl5W0o+zYjkkxR11Kn/AIe3w7WKYCjEGkMd7wfUUcNN7v
	 P0D9efJgCoM/3MhOkh5awe9pEHX+FbE7I9IHkpr3631EZQQlK3mCReS7xHfu5LGbWcfup14Ya9sK
	 pDCtBJ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/pelt: avoid 32-bit overflow in accumulate_sum()
Date: Wed,  9 Dec 2026 20:55:44 +0800
X-OQ-MSGID: <20261209125544.431-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In accumulate_sum(), sa->load_sum and sa->runnable_sum are u64 fields,
but both `load` and `runnable` are unsigned long and `contrib` is u32:

    sa->load_sum += load * contrib;
    sa->runnable_sum += runnable * contrib << SCHED_CAPACITY_SHIFT;

On 32-bit architectures, both right-hand expressions are evaluated in
32-bit unsigned long before widening to u64:

- For `runnable_sum`, `contrib` can reach LOAD_AVG_MAX (47742) and
  SCHED_CAPACITY_SHIFT is 10. In update_hw_load_avg(), passing
  capacity = 1024 overflows 32 bits as soon as contrib >= 4096 (~4 ms).
  In __update_load_avg_cfs_rq(), h_nr_runnable >= 88 with saturated
  contrib also overflows 32 bits.
- For `load_sum`, on 32-bit kernels scale_load_down(w) is a no-op
  (NICE_0_LOAD = 1024), so `load * contrib` overflows 32 bits with
  >= 90 nice-0 tasks (or even two nice -20 tasks).

Observed on QEMU ARM32 (multi_v7): calling accumulate_sum() with
delta = 5 * 1024 (contrib = 4795), load = 1024, runnable = 1024
produced sa->runnable_sum = 732954624 instead of 5027921920 (wrapped
modulo 2^32). With the u64 cast, ARM32 matches ARM64 (5027921920).

Cast `load` and `runnable` to u64 before multiplying and shifting so
the intermediate arithmetic does not truncate on 32-bit kernels.

Fixes: 9f68395333ad ("sched/pelt: Add a new runnable average signal")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 kernel/sched/pelt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/pelt.c b/kernel/sched/pelt.c
index d10d57b6b8ec..1df3b0ccb39f 100644
--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -140,9 +140,9 @@ accumulate_sum(u64 delta, struct sched_avg *sa,
 	sa->period_contrib = delta;
 
 	if (load)
-		sa->load_sum += load * contrib;
+		sa->load_sum += (u64)load * contrib;
 	if (runnable)
-		sa->runnable_sum += runnable * contrib << SCHED_CAPACITY_SHIFT;
+		sa->runnable_sum += (u64)runnable * contrib << SCHED_CAPACITY_SHIFT;
 	if (running)
 		sa->util_sum += contrib << SCHED_CAPACITY_SHIFT;
 
-- 
2.43.0

