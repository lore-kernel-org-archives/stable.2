Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835410;
	b=FByxcs1MVQk8cfUX0ThupvJG/nDHTj60Qwa3IngmoSE7kITEzDRO/CC/g03+1/1Ci2vT
	 0Qy9cdgBNEztSb+J4KOgDjZ1nGsMbEhF8xiEqB0lanuiURmSL92w1QH1AYOGJ8Kon0q5D
	 LZR3+8oNkqCFeUn/clb6q3iih2sYzMHmhvmauMNQZ0sbpmu/5NWseh6mZbrf1Wg0j3wTO
	 VvOge/dxcqqcfObyq/r33jKIatVPp/tPwd7owmAd3YaNvSJIMS07bJ3XIfpF+n4Z3nReB
	 rAiW27RtTEQBPXWKFc1O2lqp66SFiMBOzkQ7Q/cdBHsnyng1BbkeSuNh8Yi8iQWw3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835410;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q49yGJyFyG8PkqxZZShNOSkm5Gp5Q6QT0faIrntKIyM=;
	b=5Nso5YdqOR2tiib1mGihSzsdcMQYFBxUJS+hjkMaApfVqdto74U7Re/CwAC3VJeL0wkb
	 efLVszBO5micndf2lSFfLYokhwpD9cR3f+4fOKoxQkt18N47F9M9ri+7TIQmkZgOR6zee
	 LVl3MW7OWA0IUkU7i1vX1UM1kSiRCmOOoaT/i5MHG0pItK8kVkqkk+UgpClZ4yC8BBHRf
	 5VqfK7aUT6qXT8s63IHaqZ6UE0FG9w7LbDXeX/S0YpGZkl8m0260UGIOMHe/v7hiKGDa6
	 Na5FTm+isbvNeN/qeZKtdMnMDACIAhb6xTORJ91jDV1pW4MGn8qjCL9IuVLxxCoPF3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NryaBkaK;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776FF606A334;
	Wed,  9 Dec 2026 16:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NryaBkaK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835402;
	bh=Q49yGJyFyG8PkqxZZShNOSkm5Gp5Q6QT0faIrntKIyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NryaBkaKmVyCnmVWp4w60mCMuGzc7ARuDOFr2uREw2kHOege74fWgG7cyFAnAyaM1
	 j9OSPDFiuyF0xFE6f88aQ+hnc32ocKDZm7kM//okALif0+ZSkuFVACfyXskbW5gioN
	 aEBLyrN/z/2OWzUu2kGGTacDmYKBAKqiWtC0+dtDWd2j1sVTHaqi+KL8xDY631V7nb
	 lykjOn5g5EjRQ2Q5+h4RUkMhrK7uTt5XPlvf27xBsTMI003qVZCz9bAjA6ds0ROd+k
	 t3LLD7toY4uvKKyBvcnV/5W/811DM3UX5j6RcN/qH90O2SsIvxCT5IKzhqN4cZ3/EW
	 60wbTErL+8amA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26x6s8CzbpG;
	Wed, 09 Dec 2026 11:56:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/8] locking/rtmutex: Initialize the ww_mutex context of a waiter
Date: Wed,  9 Dec 2026 11:56:31 -0500
Message-ID: <20261209165638.570115-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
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

rt_mutex_init_waiter() does not set rt_mutex_waiter::ww_ctx. Only
__rt_mutex_slowlock_locked() sets it. So the waiters of PI futexes
and rtlocks keep the 0x11 poison of CONFIG_DEBUG_RT_MUTEXES, or
random garbage without that option.

The futex code for FUTEX_LOCK_PI performs a RT_MUTEX_FULL_CHAINWALK
during locking:

  futex_lock_pi()
    rt_mutex_init_waiter()
    __rt_mutex_start_proxy_lock()
      task_blocks_on_rt_mutex()
        rt_mutex_adjust_prio_chain()

With PREEMPT_RT, rt_mutex_adjust_prio_chain() then wrongly assumes
that it is a ww_mutex, due to the garbage in rt_mutex_waiter::ww_ctx.
It does not report a deadlock, but expects the caller to handle it.
Two threads that each block on a PI futex the other holds then sleep
forever. Without PREEMPT_RT, the second one gets EDEADLK.
FUTEX_LOCK_PI also blocks on a chain deeper than max_lock_depth,
instead of returning EDEADLK.

Fix this by clearing rt_mutex_waiter::ww_ctx in
rt_mutex_init_waiter().

With this patch, FUTEX_LOCK_PI returns EDEADLK in both cases. The
futex_lock_pi_inherit selftest added later in this series found
this, with PREEMPT_RT and CONFIG_DEBUG_RT_MUTEXES. Its deadlock and
max_lock_depth cases cover it.

Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex_common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
index c38b7bdea7b3..1f56d40c3e66 100644
--- a/kernel/locking/rtmutex_common.h
+++ b/kernel/locking/rtmutex_common.h
@@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
 	RB_CLEAR_NODE(&waiter->tree.entry);
 	waiter->wake_state = TASK_NORMAL;
 	waiter->task = NULL;
+	waiter->ww_ctx = NULL;
 }
 
 static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
-- 
2.47.3

