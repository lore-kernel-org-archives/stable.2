Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254880;
	b=T2Jtsanc7vuCqFd+CfTOvPvgqMDRcXCYH6SvnA4Vf4HpHIXQbBAZrHsjz/wApgK5PDRq
	 LE+LfDtIIkoOnnHerAlgGA6zJLxOqmXdY0Wu0EbWgHZzlq933aOk6PrBDB7ptNAuw3y0I
	 Ee+Rckdv4HUwWAJNrPvG3znAnykOaQ5SIvKEMFj+2Yb4gFuFXa3hUo8aHB8qLrXRQghAQ
	 EzTTruyfdezvR6J3ea9or9n4RdX8NWBH257EouCUu8S0F/oY9eU5y2JnRcEo6Jtzo3oLQ
	 hp9nf+OvZl8EZpvuUHCBLxY2499RVyfIX/rKWr0SimUNiStf/qojGQzR839NebX29pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
	b=LXXuhhPJSSzv9yAdlU2wYpH26bnEr8rKd57nlyaW6kb1IFIBTa6wbqnIjJTu4H4GMrLv
	 1VGZVBL128G6o0fMi+ATIlbt17ZRc4UKIZSKbVIE4D6x6bKnpuormZ4xt7YghYscDY3O7
	 waHcNbNQ+fTCDseKQyF5rNOM9JSmLriU+e4McUL0GnUPSRiDC6x1oWEkRs4CWulsaz7z6
	 Fl0fV3GIVBbWV4rZPgzHkTl29qGJ0TYlQVJcMOfpb5UkmzxzEjnMDiDX10tKJKiD9UeEb
	 qtvPCo7mpdNeZhqpVRs5CPtVXQRsyHUp6bSL4WLBq0Kj/3Qw525JdRkqoOo0XyD9Gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nD2ecUg3;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B94606A323
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B94606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nD2ecUg3
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8654be80da9so2789116a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254879; x=1798859679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
        b=nD2ecUg3GY2piMjKEmE80kUKOzf6CQRN5Ll8OUozV0dPIJcs4Fb8unGcU8zUscCOun
         0xASDloqZe/KGJ7ZpydS9X2CHcbkrWRSewn80bysso7prMJOYRV3RkRO4OJur9cUYTIV
         2mvidCtLc6j1eEaYvWVjRTF81aymvVHMsJYhK2hSVFlIujFLbql/JWDEmgTEyNGbqis8
         BhvBEvaMUAuV8kkR1lp0W9kFODQdPzo5uRgG1HtKVTn6Iwsgb1MTOvbSH+VO6PqJRybv
         N1h1DjazmRpHVgUBbX0EqvPc545NfV8f3+/K3fdQz73l+MQggiLSjU/8gGlDcjj8CE6I
         s57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254879; x=1798859679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
        b=syb+NFfUZUxedPHIJpRb9S8xbbXmMb/9ZB8o+7UQwWXvbqErIFppy6ecPgPLDf45pG
         EndQEAuHL6Nn/1Ydknve+iYRv+ArC7bX6HXoI5PR/jaONseLFf59fJIMEcuE91e47OPx
         Y+ts9n6No9wbBCUvjNLDXB6fytFYmL3pu/zO79BeP7bo2jisN3ZlnPkaZZZotQzIzMos
         RzptpUvjbkg53qzrf+T8kqlPJT81y55j0eGWzcwde5p2JYAUX8DXGDSKF79rRJaQgkoY
         U8uuSgjlYLeUYtzKxsWuKdQGmYy3SZ+4WF1AgZU2kamrNHd/DblvL+VpnHiRAR32/4kd
         xcCQ==
X-Gm-Message-State: AB4q+uFfesB2wBfiij74IxwdEHcKprAzDuEtFhGMthw30HcEn5VwolvP
	M8mW36Lhs89YLP5hyZ/T0smRLeHI9pc/6p0h9WsY2xdhJ7zY4d6uM/fuuuesbk4QwVHIZlSvHhz
	ucIwPKDg=
X-Gm-Gg: AZFdTZeP0Wygfo9v93TZ6vG4cojj/AqfMIaB9QEn9hMC1F8vZaW/+3L5gn81Ez4fk0I
	zbQOu/KLHIv6vUaRAHmQp8rgNpgeALzcptuqWEpMU+5Fpi8uY1fRRdALefWK/PUZU+ChyL2Zql5
	prmdoNdbvtmJzEaK6qMEuTXWz5Uo26gCQ53HkqJV1gQdd8oTDkJC0Gct28NFq5kscJTsG5WSCE7
	8hSZCxw+qH34iR7/PlIezwal08ln3MR0LEJZidJvjpTCImMIxi9IDy48GmBbNE9DZgf079EMaVZ
	nooySnbJOSLzYn0FyCc++v+GXaUr+VZuaS4rjfheFwabrY2OBAx4VKqPRNsPKW4lNdVeS1iruJr
	RnzP4xPCdjvS4ZQScJ9Kab1rRjj6nOJSyWncRkGPP/APzPtzmiu/hlbUAaG+6WIoNTLk+CRk2XF
	WZr2x2xaSGcxe3ThB6Mn6vtInX/tVU1KPjavWbneTZWwN3W6ibta3ZBLEWj0TAtAR2vACrS3Sgz
	n1jK0FNiqaBUq/5S7xqR9yCcdvHGdJZMAmwsphOR9gVHEmjYgnmtabIIlSQpkuctCUsvy7RDMb/
	4Jxkijh6NwBxdJnH2gkC6GFML5p2+dCcJYLszY6OLxJlvuSBVL+96f160X8E3gMUASHPYVx5zcT
	IWbg+v6OcKjEPpKScq21RgF5GiPl2N6DorC/HBKE9wdta0yMT0133SB1pWjc=
X-Received: by 2002:a05:6830:2302:b0:866:1c15:a466 with SMTP id 46e09a7af769-86684026007mr12279313a34.22.1798254879405;
        Fri, 25 Dec 2026 19:14:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 01/21] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:14:13 +0000
Message-ID: <20261226031434.3144574-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit d7b3d59c8d1e1db3ab5461d81f86dbf4f1dae075 upstream.

The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
online and clear it when it goes offline, if the io-wq has a worker at
that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
cpuset to new workers"), that mask is the affinity registered with
IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
the affinity:

- A CPU that comes online is added to the registered mask. With CPUs
  0-1 registered, after CPU 3 goes offline and online, a new worker has
  Cpus_allowed_list 0-1,3. Suspend to RAM does this to every non-boot
  CPU.

- A CPU that goes offline while the io-wq has a worker, and comes back
  when it has none, is left out of the mask, registered or not.

The callbacks date from when io-wq had one mask per NUMA node, started
from cpumask_of_node(). The mask now starts from cpu_possible_mask and
needs no update on hotplug. Remove the callbacks.

Fixes: 0e03496d1967 ("io-wq: use private CPU mask")
Cc: stable@vger.kernel.org # 6.6.x: 0659e44ce739: io_uring/io-wq: apply the current cpuset to new workers
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104926.1213768-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index d2ef08d65ec8..41b858e3db90 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -13,7 +13,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -125,8 +124,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -138,8 +135,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1422,12 +1417,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	ret = cpuhp_state_add_instance_nocalls(io_wq_online, &wq->cpuhp_node);
-	if (ret) {
-		put_task_struct(wq->task);
-		goto err;
-	}
-
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1545,7 +1534,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1560,49 +1548,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
 	io_wq_destroy(wq);
 }
 
-struct online_data {
-	unsigned int cpu;
-	bool online;
-};
-
-static bool io_wq_worker_affinity(struct io_worker *worker, void *data)
-{
-	struct online_data *od = data;
-
-	if (od->online)
-		cpumask_set_cpu(od->cpu, worker->wq->cpu_mask);
-	else
-		cpumask_clear_cpu(od->cpu, worker->wq->cpu_mask);
-	return false;
-}
-
-static int __io_wq_cpu_online(struct io_wq *wq, unsigned int cpu, bool online)
-{
-	struct online_data od = {
-		.cpu = cpu,
-		.online = online
-	};
-
-	rcu_read_lock();
-	io_wq_for_each_worker(wq, io_wq_worker_affinity, &od);
-	rcu_read_unlock();
-	return 0;
-}
-
-static int io_wq_cpu_online(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, true);
-}
-
-static int io_wq_cpu_offline(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, false);
-}
-
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 {
 	cpumask_var_t allowed_mask;
@@ -1669,16 +1614,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
 	return 0;
 }
-
-static __init int io_wq_init(void)
-{
-	int ret;
-
-	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN, "io-wq/online",
-					io_wq_cpu_online, io_wq_cpu_offline);
-	if (ret < 0)
-		return ret;
-	io_wq_online = ret;
-	return 0;
-}
-subsys_initcall(io_wq_init);
-- 
2.55.0

