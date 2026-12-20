Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782705;
	b=bWsRo6Cvth1odAWaaJP4SDmaq6cuHa6ceLbGsaToFj1KG3i0Zx3Oc8sSo2lg6IemTXrk
	 Oa/oLWxJfX402dVHKsZ7Nj1tTzvexTNYgx3AvoBn1Qvp6e6T775vpqzoE8c7wiGFBq1uc
	 4gV8VnnDw7RA7wkhyvGY3LsRO6FWOXd6HyvyFOU1EoAhLWlHSgSVUaehKZcCSHIvv7lGQ
	 YV8aC/y2+2npKoR6nBbi3W8OcLt6o/wvfajcP9mOOfnKNDNs8JxWBP/plubLDVcvqPA8u
	 l/k9uLqCoh2lb0sda3CYU6PmOs+sJPWGRmfSW7VuxCMZ7Ch2MHi3cfoxgZW2zq42tYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
	b=q4Lu3ye1AEBbmBXVCBEEnU6ZvkB4qfZp8HwYQ/R4bB5gCphbA8z5W+0h4UTAgnorBcU5
	 +cVJTeEEsq6vDOguFJkY7CnCGJQl6lZd4ztq5ABXIh9LG80BjMAEtgtBxzucuNnR+mlgT
	 zOyhdGSsEIsIxxepCzLRW3jyQXS2GmBGNghPAvgCxrrK0ZpyRHDGT5BRmuFwyNTe3jjWd
	 tdXXJTIF/q2itWP2jM45BTnlyAHQuvKD+OYTvXhdU3nFkkjH89tlyGVkY5Cjz0llhqpte
	 KHqwOfI0Rbb0fzMCzZZnlzGNl1pDuqyQD1xg7FAAmrXQgsaDL9R0DFyQW/JazUWIOyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=anconafamily.com;
	spf=pass smtp.mailfrom=anconafamily.com;
	dkim=pass header.d=anconafamily.com header.i=@anconafamily.com header.a=rsa-sha256 header.s=google2 header.b=igg4oJWv;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E53D606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E53D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=anconafamily.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anconafamily.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anconafamily.com header.i=@anconafamily.com header.a=rsa-sha256 header.s=google2 header.b=igg4oJWv
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so2023424e0c.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anconafamily.com; s=google2; t=1797782703; x=1798387503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
        b=igg4oJWvbB5Px3sVk5/BGmg36oclXf02lkpIUbyl6Z0aBaSDKz41mF7iIDeNCkUbx8
         aEcgAg0D6K0v+oXUK4ZQBEkmkhOnk7A8Nj2Cz3uabyoKw4Uoay4hyN/k7zbqz1iEueFg
         RKOZ6uqiEfBSsT8aG3i75acATMv9TBg2Ho2A0ofq4ER6cGVOppEX/jLIOlRkHNVnzk1m
         yDnd9hN0KAErDIEuDtUUK0jPCovGgx5wNwfLbR/wofhv2i8b5RCR/8V0dAJYDNZCe6Ax
         ebcSv8YPTQLdwHrbGd2u3zG89eyxFx8A6Mn79+wdKaa6kVp6vGfTmFHRJZX3duv1AEGP
         CQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782703; x=1798387503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
        b=DD6doKcfxmgl/hAplKSV0nXZwkKTcFRo+ohHZ1s6+pbAW38NbEvXmXV25E6aUjHbbY
         m8YOmzG87SzvnQQ0/nN6gU0mxZnmidP+QUfdIk3AW3Sj9EkaAB5tRD0IS/f0blKOFUgZ
         OXK7L4msuTBgskoVTd4/6gvhM8B4bcR26c9cY08+sZKwFPvd9SZCYPvSbEhR0sYra3j8
         bDNWfmrj20Ll+fA+FD+KRtxpKxQPW4SphTBc5zCzIEEC/Tye6sb33s8uc9Z185C/0EdF
         j08qYXSnGzFSFQziCpCQMYxR/v5XOxMvZSO2+e2kp+0R0vi7Njc0grtTAjd5YXfxY7aa
         nHsA==
X-Forwarded-Encrypted: i=1; AL+hErHtl1m7QJ0ooBpUrXNIq8a9UOwFc96KxPeStyj/juiAkx7CvGqikoBBZ4kuxMV2+5heJoREA20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoz/gym3N1dfId1DVkT+iwxYyiGXrocaqDm91kurGDXhe2xRrx
	tj+LJfZlLBVKhPVu8sdf/sCrSIvaZY2qEm9EA9q3TGuWtsIUv7p2TRdBIP1ussypJ/o=
X-Gm-Gg: AZFdTZeP1nyvnaBGSJPJWkLnAqYA2Ne7+jaj9HlXZYt52lnjJXggh5GaI1g7YPSopkq
	ZlTc8gVBkFef1ZPeyGjfUm93YAYghpuE9dTHqAft6ba9x2edprmMe4YuzTLLHuRK4Wf/YVpxLCl
	0ofvQISraFMO/4DqfQbNIT3TfZ0Dn7OmO1oNg+Zk5rj9SBu4FyDoHKeVmXdxDtcroINTjy+2n4a
	R25bzTQz3v5L4Pb4rAVcnSFE7yIFkuk1ea9mXJYjgY4JIPQu/L/A9uFEUOcX2CcaxQ+Zga97jY2
	DwXJtG3l82pmeAJc0hjMGP+oVEAPxmR5IjVE5K2xrItzIghvV3ICwWxS2lxlNrzuCuA4kuxe6Z8
	N4A1wsTwwik7HMr1RFfrkekYDez1qrIpd+fzBShvLSEcO1q8SEfDPKP1Y9bYtQXUNNpAuxo/QII
	jAd5KnZzuiHEYb9WWTF0NYWuTRkOQfRh9HJrBnL10UiRMlT9SATECdWEvV4GkInXI8ZTFAsgAWZ
	OM5eddVSROxc0SYwUPoBeZb7oztFY6ElneQEHxzo0kOBQkKxVztNtV2iy2jgGgNs4nO6zycJtz3
	pvr4xLk+tTd7SBupCYb2zDnjDjgDeNxLuEThEr+Uh3ySRvzlhYJcZcvCimcvfPwv+Zy0yu4pCor
	O20Yg5cBGtgr/9aVu1P617pPrTDc4RCRuJp/YevTX7L5zNQQDhZAG0MxGE0Hv7Im0u57SYcGVI8
	gZnQxoV5G20qWR1h/NcXaLl3r0wzW94ft+cWD7jfnA7HDM+QnPtmUKNY1eCg==
X-Received: by 2002:a05:6122:3676:b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1d4b38d72mr1058394e0c.6.1797782703438;
        Sun, 20 Dec 2026 08:05:03 -0800 (PST)
Received: from jim-mbair.home.anconafamily.com ([71.181.76.200])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm25554056d6.19.2026.12.20.08.05.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 08:05:02 -0800 (PST)
From: Jim Ancona <jim@anconafamily.com>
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
	Jim Ancona <jim@anconafamily.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/fair: Fix 32-bit overflow in group shares calculation
Date: Sun, 20 Dec 2026 11:04:36 -0500
Message-ID: <20261220160436.49345-1-jim@anconafamily.com>
X-Mailer: git-send-email 2.50.1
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

__calc_smp_shares() computes the weight of a group's sched_entity as

  tg_shares * load / tg_weight

using 'long' for the intermediate product. On 32-bit, scale_load() is a
no-op and 'load' is the sum of the weights of the runnable tasks, so the
product exceeds LONG_MAX with ordinary values. For example, at nice -15
the weight is 29154. With that as the group's shares and three runnable
nice -15 tasks:

  29154 * (3 * 29154) = 2549867148 > 2147483647

The product wraps, usually to a negative value, which clamp_t() turns into
MIN_SHARES. The group then competes with a weight of 2 instead of 29154,
so raising its priority starves it. As the starved tasks stay runnable,
the load stays high and the group doesn't recover while there is
competition.

UP kernels used tg->shares directly until SMP was made unconditional,
which exposed them to the overflow. It was noticed on a single-core
Raspberry Pi Zero W, where a service started by OpenRC's supervise-daemon
with --nicelevel -15, which sets both the task nice and the autogroup nice
value, got about 1% of the CPU against one nice 0 busy loop.

Group A runs busy loops against one nice 0 busy loop in group B. Group A's
share of the CPU on a 32-bit ARM UP machine (versatilepb in QEMU):

 group A                             v6.16   v6.17   v6.18  before  after
 autogroup -15, 2 tasks, nice -15    96.6%   96.6%   96.6%   96.6%  96.6%
 autogroup -15, 3 tasks, nice -15    96.6%    0.2%    0.2%    0.6%  96.6%
 autogroup -20, 1 task,  nice -20    98.8%    0.3%    0.4%    0.2%  98.8%
 cpu.weight 10000, 16 tasks, nice 0  98.9%   98.9%   99.0%   99.0%  99.0%
 cpu.weight 10000, 24 tasks, nice 0  98.9%    0.7%    1.0%   13.6%  99.0%

Compute the product in 64 bits. The quotient never exceeds tg_shares,
because load <= tg_weight, so it still fits in a long. On 64-bit, s64 and
long have the same width and the result doesn't change.

The cause was found, and this patch, its changelog and the reproducer were
written, with the help of an AI coding assistant (Claude Opus 5.5).

Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Jim Ancona <jim@anconafamily.com>
---
"before" and "after" are mainline at the base commit below, without and
with this patch.

To reproduce on a 32-bit UP machine, as root:

  setsid sh -c 'echo -20 > /proc/self/autogroup
                renice -n -20 -p $$; while :; do :; done' &
  setsid sh -c 'while :; do :; done' &
  top

The first loop should get nearly all of the CPU, and gets nearly none. I
can post the C program used for the table if that's useful.

The same multiplication was reported overflowing on 64-bit in 2019, from a
UBSAN splat. That patch made the variables unsigned long, which wouldn't be
enough here, as the product can also exceed 32 bits:
https://lore.kernel.org/all/20190413033234.30002-1-cj.chengjian@huawei.com/

Not covered:

 - 32-bit SMP. It has had the same multiplication since long before the
   Fixes commit, so by inspection it can overflow when enough of a group's
   load is on one CPU. I haven't tested it.
 - 64-bit kernels haven't been built or booted with this patch.
 - Debug options weren't enabled in the test kernels.
 - v6.17 and v6.18 need a small backport, as the function was named
   calc_group_shares() then. The backport hasn't been tested.

The assistance was one long interactive session. It started from a service
that missed deadlines on the Zero W, and went on to measure the starvation,
read the scheduler source, build and boot the kernels above, and write and
test this fix. The table was produced by its test program in QEMU.

 kernel/sched/fair.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b..326d0a517 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5054,7 +5054,8 @@ static inline int throttled_hierarchy(struct cfs_rq *cfs_rq);
 static long __calc_smp_shares(struct cfs_rq *cfs_rq, long tg_shares, long shares_max)
 {
 	struct task_group *tg = cfs_rq->tg;
-	long tg_weight, load, shares;
+	long tg_weight, load;
+	s64 shares;
 
 	load = max(scale_load_down(cfs_rq->load.weight), cfs_rq->avg.load_avg);
 
@@ -5064,9 +5065,9 @@ static long __calc_smp_shares(struct cfs_rq *cfs_rq, long tg_shares, long shares
 	tg_weight -= cfs_rq->tg_load_avg_contrib;
 	tg_weight += load;
 
-	shares = (tg_shares * load);
+	shares = (s64)tg_shares * load;
 	if (tg_weight)
-		shares /= tg_weight;
+		shares = div64_long(shares, tg_weight);
 
 	/*
 	 * MIN_SHARES has to be unscaled here to support per-CPU partitioning

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
