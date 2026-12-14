Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258490;
	b=tYjt4R01MBH1YfTMT+AjV+e6nitgoMZ15lQvtnE280I/w+yiC/O5PyUSN1xOjnFZQtU7
	 zOOP6VyWXndoNVs5Doa0PXBSCFsgeSIC56dBJisOHcP6tBwIH52Nxj7lyApQfVW3QyuYi
	 91HZZznezWhpScqhNbDUNZ4+L37fcYcFwQaJpCJgN+WuCzUGC6msnEy+0pSC4zZnVsIvh
	 2IK8rCZo4lN7yCn+Ofl5HkHY7flM3IG+t3lnvp6r28av19cl540ZmpwWGkHAlaRFIDpuZ
	 IriQNLuu8do7RwueMUqQbWFt+eR0ZVob09Xmy+upWJFNR3ojOj+ZvCWquZEJ2Sd6qGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
	b=dj4bn6JmT8EcGc+dGNsDD/WZtqGSgPtwqYaLbeyeEAjRms+++IB5D8EkBAULtWpdGk+L
	 eP9ODdJQEm/DfROI3tWBK8MWMpFSjx/UzmcRdht3G5dgTOAnQeBpNVVcvg11XshJOicrm
	 Xm9EaJgEBBxSHDfklYxjGH3zB0NPbTzyMOPS50hH4KDzLgxi3nsPKFL5PBATxCN93abSN
	 bGhLZze1iNVLGaVmi2lv9IvAuBoN9lTU/QzSv3gYi0ChmycZdIhpTBWmI+CAqUhS5SQgI
	 cf1ow9aawdzg8kV3WyIpuwaJ4ATx/tMjCV6PNhcBrNYhNGDR5XZpzjqZsumwFtsia8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fFnnpXYj;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BC606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fFnnpXYj
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso17614125e9.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258489; x=1797863289; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=fFnnpXYjxVF3ZhGuPFlHqVApo7G/g57JGwINZtvxjos3Ol5d5Hjt9w8eyV6ZnnRmz5
         Tzm/qF0NGPIfSvQDh2nuFDrqabshIvkduLAtwHJaFaT/+Hbs9a5GT45d9dBnHEU7X4qX
         DjN1mjxGr50nxNKryY9/4UdxNJxmka5i/lHD1dwVPyf3sRIt44YI978f3GBhqjd0JPog
         lPSmhfaPj60iVSENPKd+xYMQDtoGveRfjLxjK5OrIpvKs3vmmRwaw6IjHftKA2b4p3K1
         +qRwO/EtGPCwu40RpWDyFAJZhx1LU3rDBoI1gywJ7VidYPBEUsBirmvT1xuupbQttccN
         Pp+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258489; x=1797863289;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=pRvGp/H75rI2cFNCBv4c+VCbK+aV7tR6fh0sWjcxVIDCsUgsCoFC71Zx7F5qN2zegs
         6IDkbbqDkWK7bfi7VqiQYsiG3ZaSKlizZVbBG58TsrZXfJ9TlRifeTM2x87CboSeCArb
         LeCy8TufwEZWuo/lG8fKOiYRLGXqsj5xkzGslPJpUSfurI0qO69cGXDC4Wr12geMwatp
         iMOWNBfLl42nqLLa0TgZrs+6+qzFMmS6gbLHDW2a4N5mZ8mUcvVnz5EW+uaeskphuLsp
         zzCsIh7INoswNIy0SwlPCAdNb8P02QQkPJxTL7/ogciU93OhAwjcNpuhyftDSixuEjMV
         AOXA==
X-Gm-Message-State: APuU4Z+261pWz9TJl2owW4ou4nYN8njPuTHU/QQ44jM0u4CK7AUQXD5f
	uZ2iJ1yFYQPkAW35A4vfFRBUaJ2R55zIrsg1+K1b7hUbcVo/Qfj5W3x0nvo8fNmFChOd5TnnHL/
	Zm1K01254XMxoGPTWSif8acq1q3PQMldZ1BmU6w2HBevcdjGGFUpR0ZV1JZK5BCQ/xM8404fgIQ
	SlmH7RaMzti/Uh8U8sGLG2qse0mnn6OoQGH9pWldPK6JRMN4k=
X-Received: from wmqt13.prod.google.com ([2002:a05:600c:198d:b0:4bd:8131:2517])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc34d3da67mr125879335e9.7.1797258486678;
 Mon, 14 Dec 2026 06:28:06 -0800 (PST)
Date: Mon, 14 Dec 2026 14:28:05 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214142726.3217537-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Drop unlocked scx_rq_clock_invalidate()
 from scx_root_disable()
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit d44093323131a42a85184315bb9b6da4813cc39b ]

scx_root_disable() invalidates each rq's clock before taking the rq lock.
scx_rq_clock_invalidate() is a plain read-modify-write of rq->scx.flags and
every other writer of the word runs under the rq lock, so the unlocked
update can race a concurrent flags update and lose one side's bits.

The invalidation doesn't matter in the first place. The cached clock is read
only by scx_bpf_now() from a loaded scheduler's BPF programs, nothing can
re-validate the clock while sched_ext is disabled as scx_rq_clock_update()
is gated on scx_enabled() too, and the usual rq lock cycles under the next
scheduler refresh or invalidate it before it's practically observable. Drop
the invalidation instead of fixing the locking.

v2: Description and comment updated - the invalidation is unnecessary rather
    than subsumed by the rq lock cycle below.

Fixes: 3a9910b5904d ("sched_ext: Implement scx_bpf_now()")
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Changwoo Min <changwoo@igalia.com>
[ jpiecuch: Adapted path from kernel/sched/ext/ext.c to kernel/sched/ext.c.
  On 6.18.y the for_each_possible_cpu() loop in scx_root_disable() has no
  dl_server_swap_bw() work and does nothing else, so drop the entire loop
  and the now-unused local cpu variable. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..ed1a4465b32f 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -4094,7 +4094,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	struct scx_exit_info *ei = sch->exit_info;
 	struct scx_task_iter sti;
 	struct task_struct *p;
-	int cpu;
 
 	/* guarantee forward progress by bypassing scx_ops */
 	scx_bypass(true);
@@ -4165,15 +4164,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	scx_task_iter_stop(&sti);
 	percpu_up_write(&scx_fork_rwsem);
 
-	/*
-	 * Invalidate all the rq clocks to prevent getting outdated
-	 * rq clocks from a previous scx scheduler.
-	 */
-	for_each_possible_cpu(cpu) {
-		struct rq *rq = cpu_rq(cpu);
-		scx_rq_clock_invalidate(rq);
-	}
-
 	/* no task is on scx, turn off all the switches and flush in-progress calls */
 	static_branch_disable(&__scx_enabled);
 	bitmap_zero(sch->has_op, SCX_OPI_END);

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

