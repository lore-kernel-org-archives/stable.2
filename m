Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254977;
	b=Wr61sdsQLr0O+RNv304PJc6sS3WO7ZsOaZA0kMetU6hjwguIq8N2QnpVrjWQ9zfUonWn
	 rFfXlYzHNEhgs1+Rh7UEyS5vyYp7DQJjTPAWgk6ukfurwTTdzisyYRrZwbCea61AVVD8P
	 2jlyZoq6D3OOBKoLv8JFgXDL66xlJMhv2RUljzhOeKNKFEooERr4Z2x6zPlTeI9YViKRF
	 PeXv0MhZDdp1B1zpuX3ti0HU5mqb7vJUcRv17MuY/4qtDQWD5ahJwZCO4RrIhx1qyOUKG
	 aD6V27yjVW3ZGjlCMVA8x7kaFuPicQu5H1OICFWrNSV9yvX9IHb5zXoeSB7IZe2KDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kBofCM5usAgMnykXKuz1Uimsp66QWcd4QIEk3iw9qOs=;
	b=bVHe6+gWinTEzlisV3mZvPu+Bu+kwYk+dodnZnrpA3IrK+J6H7Ty4PV7mIHs6PZKD/A0
	 a5qIGxs8LocWsHhIbfP5cHIk0TSpzxGgQXovOi0oJzftBqgIPpBwD1JbCLdW5G1Z8xZ7e
	 4LknEBujQO83Fp/n+7AwLNJpJubBceIdf/MIkqaE+KzV64DWjGS0UO2Ra4k2HfQCVtsWa
	 2VIDEZWV/0fo2nTIptd/1EW6eZbdfzwTFo52FBX8tWf7x4hlbZvfWiuCg6iOYNr3wBmoN
	 e/4CkJ1Kd1P0tX69Z2DpXJzPqGTJwdyTPSz+do0t7bAhscy7Apiyxc5usditBdG5lkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IyIxOzdM;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83942606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83942606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IyIxOzdM
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86652a70a63so2614110a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254976; x=1798859776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBofCM5usAgMnykXKuz1Uimsp66QWcd4QIEk3iw9qOs=;
        b=IyIxOzdMFNsCiyfE3C/e08wcZfPfEgKTpCK6TAP52gIj2pPlDPHvBp2pMETh9q9JtR
         qYBipuuR267EgdbFRY8phDQM4p69sgGsH/Xnz0rf8DFymuwHyk/pSblHQ+78pAuGkD9O
         KdjMTYBgmaMs9LqZEHpLDUXSDH9IKOMn/685HGezURpjECNVTdNkQuXMvGl7OV8Gc4cF
         6vg5lL7aYRua2OZo6g/uXMAb256mLc6C7Sa3A0ss9yHzoGasJJhSnlIXAo7mr4E5LO7f
         I+uOSozDs5RAaG2szgCQxGNT0nwUCTQxe3WeH8f7FT12Sa7jfeA/qKlxosQfHuYf4ffn
         9fjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254976; x=1798859776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBofCM5usAgMnykXKuz1Uimsp66QWcd4QIEk3iw9qOs=;
        b=ere1J3p6n8nELNNpNM/hf6oLjfUtFlNvIuFEpeAw+AhaK3lw2I+x5ji6iz/QqZIP0A
         kITSfgrDSB9FTa0EqAc1OhqUNtbCo1tGdfTwEGJ32X9bACo34qZGtloJwMvWD6p+SAWI
         j/eH6R7C95Q7NRpxvEvCvU/+mpDho52Nruk/FEX7A7cppaGO3T8I5ecNKqzkXHMuMYSy
         9D1lIDNONI/FiXylbz/O7eHoCn9DzeSDOaNz1En2DdA5Rp/Rgwj8rysCKS23cPciJ5MO
         uufA35VykutSjro4lXA4JOgclXvIkp2f1aIHLFqkv+vAOK2ODZZi2vnKFkWMtqmg82n/
         UPPA==
X-Gm-Message-State: AB4q+uGZmpktBu75e4tBWpNRHtnoYy2c+YxvzcPxp2TUbPUbQ+D85gHa
	jr56j6gVXiTamXsFIjJnOcZDUU6Mit7njVfyga+d08JYFjPZRu5yjlK5tUOTPPO/QIzJB4WR7R1
	kQQaylWk=
X-Gm-Gg: AZFdTZeGZJnA2dY07Wbf6J0W1+KYqqFtG+Ikc3m6ngdtqIDTXTISn0MxdjSQzNM7m8j
	nky8CZK0TW59zfUYowwY2nfM/K6QcNAGI8RU24ziYW+ppoSQeIMZ/gEiuuaEB3ISb7z4PvgW77x
	7aG3wMtxNlc1mgmhZkY7CPlV3BwKQBCKvc22gObkCFxJ2Zb8Pf31ynYeG51zLuRP5YiviSQ+bVg
	5yq50CncmBRH/0Cwkgq+jQSSc7RyMQAzlw4vQ4p6vIv/HJXdSlBN9BM2WsDXUDjH9SNCJxlRMQW
	BdbuBUFpkEz8VePAXZk/A4m/K+qxsQlZ/9zKo+r5W2076eW5t7xUHmD/a4KRIr+ca4djnp/yhXU
	woygpDDyUrM8F3EDqvJbSZAfoxFcDq/bMmI6bhf8mk4k6KkuZVZ4ZiUonnP5Yr9iVp9djMFrXRE
	f9rpsU02tX1vierKf2TTwLfFj0wg5czbZkMv5ZyHq2l/HR93BFpo3VJWss8om/VXNzQa1Qprsfn
	2wSmg1ZF+2EMs90goWIywroY+9VOCToS8V6el3zAJoVhtUfnQVM6B/N0417nz4ImNsTPVyl+iC5
	B+T1CeGkhVvmIK2CjOo99I7jSEgbfozVe+0WTxh3LlNL1vIiCB20jaawIRC5yJvsten0IxWGI5t
	OOTgL1Mn4wC/2Yvi7jBEvJl6Qe4+pcfgDWeyV6uEUJTn2d1Krnoq3eiEe1Q==
X-Received: by 2002:a05:6830:680e:b0:866:d94e:bbe1 with SMTP id 46e09a7af769-866d94ebc35mr1769408a34.28.1798254976496;
        Fri, 25 Dec 2026 19:16:16 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 03/13] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:15:59 +0000
Message-ID: <20261226031609.3146085-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
index 91b83751795f..dce1f337f4bd 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -12,7 +12,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -109,8 +108,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -128,8 +125,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1325,12 +1320,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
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
@@ -1410,7 +1399,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1425,49 +1413,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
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
@@ -1534,16 +1479,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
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

