Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255004;
	b=P5lm0opigYHVNWwArZnvFouT29CZWmz9AFNrWUn2cWhagL4GM1DaXhTyrEoTF1bbteT3
	 0+RDncJg9eJcjLgy17oM+3Ygw06d5+vcUZJddmKlAyh+u8fVKhUqrQjUNVnboOJ8kr1OQ
	 r9XfNJmu2axE74dQ410yLPE0b7oukGDFTKAUruHf7R3Xp8dk65VQiXdyx8QWJQw5+DPgu
	 aj+m+nv6B8UP/fax8gIi+T4F8j8R6AFp83kqlhbZUbwsq7vnNEim9aVPa2AJPZVq2Ja/W
	 5COt7v+pGZk5LJA+I+Fi3yMUlTyHNswv86Hnbdb2O0ZpZXUBluHeFbMYGlqaTJfsrdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
	b=PIXV0B7jjBgJCpuzX2zWvLKVzqXTzFcPiYN4mjNWeqig2kMyblNuQx9giXYnym0sDlaW
	 i7jpbaUY+BeCdjdBVfgnKKSY4n2ipZLYge13mtQgO+rUG6+LsWb7rubSB0ob13DyA1xAp
	 Le8txT68zxHFAjGqyOhoYSw7Z6mjvRYcJ/yAf7mC7UNGFZbqZk0HzXThleBYKVWZs75w7
	 LRmEnUFh5YHkMDWWhRhKN5p/YNUjUtZ5YUcmRu+WKOdQLObqhxy5LjQx/fABxtAybf+de
	 XA/cjxCInAMJ0EjpvHBAvFek9e8nx+R/UZphfbD6SR9d/Xk2KWzMXLKz0ZzURcdb1jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mgbhl34x;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1B2606A324
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mgbhl34x
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865799869e1so2668871a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255003; x=1798859803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
        b=mgbhl34xcrmrhQ+RoAINSxLVhzQRO67Za3mBPth5ifmV8VQJ/LtFYJpBepRDCrCdFc
         xd5x00bL9Z5GGLZc9g9B/ji0P6LWQAygMyxG7Tij79u3FqNdZ8RMPzj8YVwrRngCBGiC
         2d/+ypxjm+3/1kvQ6mntf35Wi0Oa3FJXqaXbuqSf+QE7XryUwy4ZTaXQw5hFXiTGgDAN
         t2+2rEYGGK6joxFgu7RRJt2buHYCuPzp96fQIts4h+rYUFKNXdXS3X6smSmMCFsavoIp
         M1tRAtp1+uuGQ+a7f9C7CElhXfs6ry05YMelfAnwLWWPptM0MytwqrC/2EyCbaFkp4nr
         2t/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255003; x=1798859803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
        b=GgDlyPBmpcVeIVQUyZxA1HxhIBO2jyRQ9ppeFYfFmlzt2ImYt+Ghwc2u56EbScLb+C
         SyzbanIeKmT7/RhfBaAWAIO7d1CDEMyF7pkrjBGdX6+QsH5D1mDb+6oNztAt8KiF1TvL
         RW2kGrO0JMtdoorzNwz3pXuET++iO2+Ovlkv7hGq9Cbo38Rs49znok/+bupoI92uMJI5
         AUrwZ0TxfMQJalEah+0pyarg6NAVHYA7nKEXojCX3xpVJolLWIQfVwGZWgUeST5hqfF0
         4YT2z3byUecxX3AwZ4ePwa6Vx6BUHDGNw7q589i0BcYcNpWUKaIHSclQgo1NnYbo6Wxk
         FWcA==
X-Gm-Message-State: AB4q+uEOMGXwKOnobkczgJcVQHfp+6y7gx/REMlkDNkLlCB6kD+Sv30Z
	NZCyF5dXlQ+nA7Y27GlEsCFpauVOenTkvs8ll2PwC2I1hVestLqyAySbBfSapqHxsI1+5Sc5BbY
	0VZ3/ifc=
X-Gm-Gg: AZFdTZfZiuHC4JeGCzwwrSJBDEI7rD72mgS8bCunS26usoM6DqPnkXfSeUbq1b5w/2u
	sUb5bOgELzu5eV4MMW8gSYOKuDGI1Y+DOz+3jHepMu6cGLAk5P71eTpmUtnhOgvXlqf+5OcxQy1
	010Ekpg8Eyw+agQ38k3vFSCwT4SG74H8xVe5AzfGihidSmkwIK6vGPVHBOK62bO+KICq+6F7BB8
	lMx3QgXzUu9xbkZb2Ny89h7YT+kvG0JBXA49ngNY8X4CiCEYLMOVRmIZg939bG4Qp8GcV2MJg5r
	07YeNdv86I/P11a3RdorNznjN5KfjGocqjGMfQOFr6QYYN6ZaSg3iI3FFtndbuQmeZ5fgTH68mR
	WEE7KF2CwLEpgV8YrqmgzWfb/pH0Qx/zOjRXwgsfRpqq2gaUTmN5N0SfbvTKnerv6j7QEwZ9FTz
	AvYJoGII6TbXjuF9FVAqfDlxHl8E+BPE4Z4iDpstO4Qu1TdyfadaxGAnoZ1Iz/bs53CcYJrenCp
	/QZCytMmQTtVX5ZNaC6XuHghmzY5AZGLQ7NbPSJVyVJVJvjfuky2qyqENYx+yK5jtoMQYaKCNVY
	ZPqN3yF13hQQIBkxq9wiDAi0p1giGXn7eZ8ordA6GB/n7xG0tO0gEoczBDAa3Uh2poDVFTBuqok
	+drWs9IeQmbgXJjuG+n0G4b5Nb+zgfh64hm5UhCJaPJm2Fc70EoxrYTkDBOj5kEusSfO4SbdTtS
	jZdb8=
X-Received: by 2002:a05:6808:17a4:b0:587:5249:5900 with SMTP id 5614622812f47-5899cdbd1b1mr12408953b6e.36.1798255002852;
        Fri, 25 Dec 2026 19:16:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 1/4] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:16:35 +0000
Message-ID: <20261226031638.3146773-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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
index ee0506b8de42..ee46d747cf95 100644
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
@@ -1323,12 +1318,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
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
@@ -1408,7 +1397,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1423,49 +1411,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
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
@@ -1532,16 +1477,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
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

