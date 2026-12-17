Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494180;
	b=o1gFtilrUZ3OpiERqFZqtyx8QQ2c6fvURP1k/CcNRvW1Kz9YiqH+gd8CrnnjcKFu9mGM
	 JsfzoK4sqITJGCvgDbQhMETyTpbTjQptydZj/42Qf4MITY1ui8mDvWpndF9Go4LDDx0I5
	 CTAote/Lv5yHfr5Ftpk7brXI/9EM38iZUt7umUaIDxFNzvQBW4mYcg4HIeyoKQZ3KuAFR
	 2XZ+/4zSx0v8i3jFdbs0A1OqW7fTdeaapDxkinz+xl3kGzmm9NlJFXTNDC6qs6RUQvaAt
	 UOlz7ig+KTjJjQR8wEIJ68oR6tba4ufII3xTMsJH82ji4SLsboRptN7StX5aljGwrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
	b=FuJcPifjA07JeVuJF8/OAPwIDb/zrzYC8VYyQZDxJr1G+/SlFXr5IgIB7aomHBK0xRCI
	 7inkGXmS9f92epdjRwQWmYbP7ggXU98icl51gBYHMYZg/6C4U011vv0mBTTHNvzXY7/r+
	 CVjy2hGtBkeSgpJK3tKu14maHiWiGTi6QE+1stQiyCSQa+21nCFMcMRCjPcbm1z596z0c
	 J/e1dice0UmVeqDbqydf+1xRxI7UoH32IC9EhQNEVsWTxvkVO6A/o29LaJ7aGJayZUOYn
	 fwBvDdi5X5GdeCnVCrUTvfOevGcOZAqErryNa9OPNp1vNhRE9F+EDD0FD6iiXr8z4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC53E606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC53E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso206681a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494179; x=1798098979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=ZxUxOS3vuZiKO/PMoXHl43qW+b+Xe5uXXg5oSewfgr7WqEx8n8GJbsZNGvjBxRT+On
         u/2Psy9tbfBWHyI2/OqKDaqFfWf4uGp3AhTDoXcHe6eE2o3ngATQaebAXN2bgkdqNW70
         bkzRKyqSI1Pt1OvWv3vWDTHRTaJgm/7AwwYdAgmN1pQOK+FL603NjkK0+PeGIQqxq9lI
         cJl9au1ss+dT6F1dXJ1DZDaUErw7vUveEfEUDOt7hHBqonPJQQXXjZxgvf7/+ZkC7jnV
         B+DCo+NMuDKFT1PKSeVkGmK91FjtmO44ivJ3oC4zzDjSWBoCyfkmCLXjT7VCtfvSaHlE
         Qlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494179; x=1798098979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=j44fnKqvBsopLZz7UXKxP72JJ+IgPedvgHbqjDLuyINuEOMgWVex7R0dWRwISbO+9R
         6spFBhtDRmC9zhvzUWUSAP2S8krYG4fOWpJDt8gaeOUxMPzW8ECub3L0f8gF2yDSazOi
         eGpHtCdbkgPEzkQtvXPZL+oUeMF3kDJUDWo/BE1XSOCC6GNdRIZdxhx40fph/b5/36af
         TwwWpu/pjP7QWkNamx76pogMDI3ipnX6Su+KJKuYgIfxxyjctNDT4ewuKJqu+FFoW9Zy
         4gd1nWM0czd706Dvi+lMLyMj3ZdGn1mKPU+BsoF17VGmbDYOEMIM23/hWicnL5GjbRGN
         oNsQ==
X-Forwarded-Encrypted: i=1; AL+hErG4eL04Fl8kk2jnuvRxU2wiIYUAXVdGXVcGDssx7fuuQfNDHVzrEOVd/5LvP2yOQmxzT4muaw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7SbwbsQ0u3Xi8KryiFo5J7Zkqe7FOeJp6kolgplnShtuq4O3
	01d+sB8jUHUtVX+ltOLzV9y8mpklngYLE7JvNvGGTGDZ2Q5xRJLl0m70
X-Gm-Gg: AZFdTZfJaC3pZkb8R+ek/d1VJEen2upBqkSrGzISD/YhACQ1PLFCIOGWqOtx5sTgYqS
	oeSaEGwf88QOuESjlBICkQ6zZsVjOCkbB/btLz2i7LX9qdzdpAFoP+pnTgjKGZOlce41A/DVT81
	kO4MPgCGrd+fXWFvjDph3axDzifCv4y5sO1h1FVbbgVcoLLlaMefuNsXFaj48PsAvztHej2d0Uh
	rJblp/0b4RVvSFEKERpyIhbYs/X/2rYJ7cNLOVgJXBN+gwJ6/3txF9nu3779ObQiYNwRmYisnIw
	kfizPWqFPG2hFMTbOulzk6VIjiCREri2PJaDuO2Z1pkbF+551KddxtUHNujBMOgx2YYbBEarb2c
	QYgANXrXHj8642VIGLPoWOXEZ3RK5NYnOXq5N8XlIL7ZnZmXbY3KiT73CJkhpkaq+ZFynqLvm7X
	xOn8AwKwYuqBNnUsELzp5yGbLqIlusYu8WlDpIoUbZt6nvPirvP/qIPe0lNztscfngQbmX+bSnQ
	ye9zOKzHkNsuBiQGfg3BoIiHnZ8PY/LuTcYCFqEB8tEkgolq9Dz8vJfvPUneU1imUd3vOr8lJAf
	qzLGYmJzQ0Z8ro/8B+ATMv8ler1SNKrzD0CAKTZA5DQTKmBIPH/ezijTt/4c
X-Received: by 2002:a17:90b:590d:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b9701eb56bmr790858a91.55.1797494179180;
        Wed, 16 Dec 2026 23:56:19 -0800 (PST)
Received: from iris.. ([36.24.96.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1888469a91.3.2026.12.16.23.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:56:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] powercap: dtpm_cpu: Move freq_qos_add_request() out of RCU
Date: Thu, 17 Dec 2026 15:56:08 +0800
Message-Id: <20261217075608.3828158-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__dtpm_cpu_setup() calls freq_qos_add_request() inside an rcu_read_lock()
critical section. freq_qos_add_request() calls freq_qos_apply() ->
pm_qos_update_target() -> blocking_notifier_call_chain(), which acquires
an rw_semaphore and may sleep, triggering an RCU read-side sleeping bug:

  BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1573
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 94, name: busybox
  preempt_count: 0, expected: 0
  RCU nest depth: 1, expected: 0
  locks held by busybox/94: 2, on CPU#0:
   #0: (dtpm_lock){+.+.}-{4:4}, at: dtpm_create_hierarchy+0x1c/0x100
   #1: (rcu_read_lock){....}-{1:3}, at: dtpm_cpu_setup+0x197/0x3b0
  Call Trace:
   __might_resched+0x13f/0x250
   down_read+0x19/0x160
   blocking_notifier_call_chain+0x26/0x60
   pm_qos_update_target+0xcb/0x180
   freq_qos_add_request+0x6c/0x90
   dtpm_cpu_setup+0x1ff/0x3b0
   dtpm_setup_dt+0x37/0x90
   dtpm_for_each_child+0x53/0xb0
   dtpm_create_hierarchy+0x77/0x100

Read table[pd->nr_perf_states - 1].frequency into a local variable under
rcu_read_lock(), call rcu_read_unlock(), and then call
freq_qos_add_request(), matching set_pd_power_limit() in the same file.

Fixes: e20b7a8172b5 ("powercap/dtpm_cpu: Use new Energy Model interface to get table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/powercap/dtpm_cpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
index 21355db..fe8db6f 100644
--- a/drivers/powercap/dtpm_cpu.c
+++ b/drivers/powercap/dtpm_cpu.c
@@ -196,6 +196,7 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 	struct em_perf_state *table;
 	struct em_perf_domain *pd;
 	char name[CPUFREQ_NAME_LEN];
+	unsigned long max_freq;
 	int ret = -ENOMEM;
 
 	dtpm_cpu = per_cpu(dtpm_per_cpu, cpu);
@@ -232,10 +233,11 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 
 	rcu_read_lock();
 	table = em_perf_state_from_pd(pd);
-	ret = freq_qos_add_request(&policy->constraints,
-				   &dtpm_cpu->qos_req, FREQ_QOS_MAX,
-				   table[pd->nr_perf_states - 1].frequency);
+	max_freq = table[pd->nr_perf_states - 1].frequency;
 	rcu_read_unlock();
+
+	ret = freq_qos_add_request(&policy->constraints,
+				   &dtpm_cpu->qos_req, FREQ_QOS_MAX, max_freq);
 	if (ret < 0)
 		goto out_dtpm_unregister;
 
-- 
2.34.1

