Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467758;
	b=eZ7qYt6gOKQwI7oEFt1Cc3sQbEY2pKKX3uNpiASVYAmTYyhu5zcAN6YGyaQh7dxPGWmh
	 AAZVpH3leBnaQlcXvSxox6qMEIxn0Qi0hY2bTqR5nXN/u1bbx9CpaYV/APrtZnKFg7pk0
	 YaEECY1zlyuT/QlB2l7vRXWxU5iEOmreTQ+3PoueCWknn//NKgiJF2TIXKo0iEwBeIMr6
	 jDwppzt8hy0PZmU6wiqMQcXTREqR1OKPAxfgC+/dqBCdVSkHLGt4/gEZcHnQOgBSDvI4v
	 dG+0JHkNAsHWh4UoPUyEH99iuql1k1uD0FBGP9HrdEdUYYS3QcIagNHsMCjJC0q4DkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JZ2f/cr0FSRVtyZiCxAT/Wr+cz/TgyNzddRjbRsGyCE=;
	b=s0+oI3YWW/1B/GtU/6r3By8sTaCgSgUKp37Al8mI8Yr5S7xw4sUZjfLUVR+w4IrkQpci
	 DGw+pifS7xWxVcAPa+25BI1QG3DyqzFyo2ZnimzJrhM9Z72f5ziXXmYOHDtbIuj/9AqNF
	 beKTvPQJKAWMr25l8rS3+3qECYjL0It5oBzyPlUJCcSgV+r143+YEMmbRZxMDGUdSc7V5
	 1wSA1oLCAm8HYvWiHNpI4ANL5jU9QoV2Rm0K7W7F+93QiZzlBlfRavKebtMVDwMtaUW/9
	 qNviyAzmaL5S1Iq8QOmox1s+2sT1mqAN7Qihoa6+ItOjFZimmxphtVo5Ipi6owdJpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U1U3/sKu";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C2606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1U3/sKu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so918855e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467756; x=1798072556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZ2f/cr0FSRVtyZiCxAT/Wr+cz/TgyNzddRjbRsGyCE=;
        b=U1U3/sKua1cJTfTFxVBPnjgAsZfyGVS0g7JLwsLO1dLpQ6/L4mcug12FksKOh1h55V
         SL7nEwCBs1AP6S02YbCYGVlvUDIvgDoGM35mWXIGxvse/2pgn99oe8QrUDkhTY0g8DZ7
         TbdnDJ3ip/3HGTRrQ8zvnG8k2T7zchPGR+L8j40fbarSNzpjgz2ZkxDFS3WIjbDrTq0g
         XpRwhVeXO7pR7b3oSJKrdhnL+0viAHX1C+omugxWT3eZqnPojg0uqmqUAHwk2KWygtoC
         B5ggVUHQFdfVP7dL0zXU5OtUEus9SXoagCSDaBe2xDemijP6SM/jl7XYj0EvDGc+7clW
         0RlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467756; x=1798072556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ2f/cr0FSRVtyZiCxAT/Wr+cz/TgyNzddRjbRsGyCE=;
        b=TT0hkFqjB/53fkREtxgKsXUb4MDAcTtBBAjDni7YI3f2ywaeJ3de/RVca8sdyE8sU6
         lqGTeqiVPCevczwU3G3DKZZZpsxvLJ9CacZ7vRfco6+I9W7vycjOwKWq9lyfJfb2+uTn
         k3+ymWSDliV7BE0FYj8vfwICTr5fuL9QUKz/+ocnoBhBsUYVO1sbw3pM142FVp97oyT+
         oKnJy0ZusanRkebxI38Wnl44wSN5++eDmU7+/RhhM+HCLCy7eBpxsiuJt68cc2WNLMQa
         mNWn1fTDY5djYNssQctJJNqv58ElMdCiVKDoFDPcanuljgiGkQlhtQ7eXt6aoLFB5lvv
         L1jg==
X-Gm-Message-State: AB4q+uFu9cTHU1DTxjVyjPYghBbs26R6H+kmsY/MQyQ7fbTD2VVNa5f0
	k6KJZyJINApB+Az12zK6FM/izzOHvDrp7hkuA6TqJ2QsjrVtnEK2X/vDWFJMn8b8c+M=
X-Gm-Gg: AZFdTZdxgQNiqrduJQzd7MYiRFsECfEp/HF55SNsZswUYsdBrt9yuYlPpdrtgrbFJHd
	/ZJJiPOYJZUsapkyl49tgkjIPCPPdUvtBr0ECz7BYzuZAtl/28Mbgm3XgcxL34+D2+cpG4tfFxZ
	cZs4yAB86RckL3hiU6A4i2W0C2d7+QNUHC8Rxynl6OAujEZPnLcp4tgLOMPb6yMkW5pfS7tZkNU
	W0gdldP+wE6SERLMNYIUXOZKInCClYr2ovd6YXJ/qThtVRNnPYKwe7o9IrEe9Dnkc1RLe+ot7Jv
	d9Vv1XQID+V6kQLkWcYI2BO7PsqYRMmB5L+ZZ8aMWX44IjZgCOhHIAaUHdh4JfK85bkIaSwAEM3
	GsPv/NEpuD24nC8S9bq9AEmgiBVHQ/Wc+oleVSWDTg/bM/8+JpShFBILIlecsuSMOp2RD0cWBnU
	LPryp6k7a9aH/ipmrYXBIXymPVwYEfUdsaSCItGKrM68hchJ5YDAponVyxIt2N6nh+V9M3X+p1o
	nRaUtKZh771zr5PQ5sC6CpED93+jv0Pf9rbkAEYo+XsKjC3OsbpXQM69TnJlKXgoMqKoJsT8Sb3
	RtsYhSYdaaXjqbZwkIsmHsu03y6A6IH4hE/ER9E8SZLRqbw3YN8atcjgE73ykQQi1SLXNV/4Wks
	0HfBZef0t3wJCHPY=
X-Received: by 2002:a05:600d:82d0:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd9e0fb8cdmr2780745e9.33.1797467755886;
        Wed, 16 Dec 2026 16:35:55 -0800 (PST)
Received: from teg-Surface-Laptop-3.taila2705b.ts.net ([2a02:810d:80b:7000:3689:ed38:68d7:fe8b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm2208050f8f.49.2026.12.16.16.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:35:55 -0800 (PST)
From: raskteg.dev@gmail.com
To: stable@vger.kernel.org
Cc: Peng Wang <peng_wang@linux.alibaba.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	He Rongguang <herongguang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] tick/nohz: Reevaluate the tick for kicks flushed outside hardirq
Date: Thu, 17 Dec 2026 01:35:39 +0100
Message-ID: <20261217003539.39979-1-raskteg.dev@gmail.com>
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

From: Peng Wang <peng_wang@linux.alibaba.com>

[ Upstream commit e389ae428847a2e6a3b698b5967df68ccf90361c ]

The nohz full kick relies on interrupt exit to reevaluate the
tick. However, a remote kick can also be flushed from task context without
an interrupt exit guaranteed to follow. If a tick dependency is set or an
earlier timer is queued after the idle-exit reevaluation, the required tick
update can be delayed until another interrupt.

Reevaluate the tick directly from the callback outside hardirq context.
Keep the existing interrupt exit handling for hardirq callbacks. The
offline flush remains harmless because tick_sched_timer_dying() has already
cleared TS_FLAG_NOHZ.

Fixes: 4b44a21dd640 ("irq_work, smp: Allow irq_work on call_single_queue")
Fixes: a5183862e76f ("tick/nohz: Conditionally restart tick on idle exit")
Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Co-developed-by: He Rongguang <herongguang@linux.alibaba.com>
Signed-off-by: He Rongguang <herongguang@linux.alibaba.com>
Signed-off-by: Peng Wang <peng_wang@linux.alibaba.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261023145101.8217-1-peng_wang@linux.alibaba.com

Backport note: 6.6.y predates the tick_sched flags refactor, so
tick_sched_flag_test()/TS_FLAG_INIDLE do not exist there. Test the
underlying ts->inidle field directly, which is the same bit with
identical semantics. The rest of the change is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 kernel/time/tick-sched.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index 55cbc49f7..60bcc644f 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -322,9 +322,21 @@ static bool can_stop_full_tick(int cpu, struct tick_sched *ts)
 	return true;
 }
 
+static void tick_nohz_full_update_tick(struct tick_sched *ts);
+
 static void nohz_full_kick_func(struct irq_work *work)
 {
-	/* Empty, the tick restart happens on tick_nohz_irq_exit() */
+	struct tick_sched *ts = this_cpu_ptr(&tick_cpu_sched);
+
+	if (WARN_ON_ONCE(!tick_nohz_full_cpu(smp_processor_id())))
+		return;
+
+	/* Task-context flushes may not be followed by an IRQ exit. */
+	if (!in_hardirq()) {
+		if (WARN_ON_ONCE(ts->inidle))
+			return;
+		tick_nohz_full_update_tick(ts);
+	}
 }
 
 static DEFINE_PER_CPU(struct irq_work, nohz_full_kick_work) =
-- 
2.43.0

