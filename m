Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254926;
	b=u9ZlS1ZG73YwbVc2XooRMoP/uLf/u4CsofwaBU7U2+osogMOY1pqdJb6hzqBLIZLCDFF
	 6foAGGEO08KjKNj4k68nOsi4AW6Uuo7Gg50HRT2SLT2UGD4zDrDLCYbqBT9+dSLyt1Dtr
	 zecnq0Cv2SIGsw3HQlqf6Nf/C9/bOU6bQju5ZoQiE3XWUFD/h59d03RW9Dd2k3+P6L+A6
	 2mz6xwMBFCX3s/jX8Be5vb+UlBy1R0VDfgIWT4jzn0wNArus/vtkTwxhvMnUnRFX91yag
	 fZNz71Bp1ONsYvb/FTfXeqMgs6sWjlai6TeAupUko3EdgMmcvc5HxxLrRNRtmW9I14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
	b=IK9xEzSuwE/cib10M52JtQ3w5sqsPhreUa6mAtL44ZkrfF/FdONEp3MLdEG8uDTPHYhB
	 B8EaQHrV7qPIek/76U5z6K6yy4zfzuKo90gPlYgmLXb6iVxUow59pUK+bQFt11wk5WoTj
	 x9crSDrxMNC9lPTrFSep3JoUOcFJo7IUFdZ8Wi6co1vdrQb2wZur7st1yYvKjh6uPlBVB
	 OfbiU00zv6g9yhPmVGDbKZNvPtSRLbsc6Fh0bEsvDKy7v27bQT2fIEWG2/RSTCK9c1AsU
	 1FhuINnABxRj7fP+bkUpFDHRoTJ78NeQGST8UbAAb9v0sY1qW0Odpfzwbln1fPDIuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aFpL4mRA;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423BC606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aFpL4mRA
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70059e4dab6so1918505eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254925; x=1798859725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
        b=aFpL4mRACk2esTzAR1A2dQZgxnENns1F2qK28Z2xJ+hMaezRNQR8QqlIeJddSCMj85
         RsvmnpYiBdSVuu3q1qJvkO5BZqxSzX4mM00buPYLUU1ESBEW7j1Cq4gxkyqrBPS7bSyU
         aFydaoyoLXbnO0G99f/SPwq32Yhjtrhe06EdogtfcupzDb0CKtL7hZg/4fBOhkYHKwp0
         bMN9Ues3DLKsUX5jL2YNgbORwtoavQyT5zFcEQQni34xdw6jVvuWJ3BskzWV3KnZhQxS
         wIT8eIGQO/W5D9SVIdyKU747N22CZRIgSqh0RtPz5PThukC7qpSrxRt8wMtQpG+m6eem
         F9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254925; x=1798859725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
        b=gM+HkNC3uMHYcIiszj0jUjWRFbwH1PeqwFPEM6UCOLGMwVrHEEm+uoOlNurURtLjN9
         MJ8EOaETVENhU8baN80B2HrY2eZ7/IHk3C2naapfZ2Ea9Tz/k2J2BvuLKuFfwyN6EXz6
         j7FoT4oPtZ4tvDEiJIzEMDiUVPcHTpAfBTJiNicp1PP+PsfjSxh2WFDK9fJio+3tVLEh
         W84BfcM+z2EXS3TsT+/WoBzbvc8QTnzKY542pLs/RgYzlg39FpDfLK5iuC5pMn+tCkoz
         riAWk7x1I7olklo1tUnM/0oWX0P7FMOIjYqb4izicBvp2IssF4oqq2P8+Ios+DtwiS8U
         Y7MQ==
X-Gm-Message-State: AB4q+uFfRHuOrqGIBF3DyRucBZNA6Wpzj390+iX6pitpO3f5EUkU1eiX
	BjrgOrH1tNRlh12f8Xs+7aaJduUjkDOI/k7vdWHZ8CWkyJbT80667pJQI6srPyqt0QupYz7LnTZ
	FfOl85mQ=
X-Gm-Gg: AZFdTZe9AH3A9ci5DV55oMW1uL2MXUWADgEVtpWzjNZh7eL6hQR2XNVwcAEC7mUvpgI
	hvey1OmxJsf3HuW5z+WfwEenoUj4i+6CamGiGWXgABXi7ccAt08lWgwfvdcmzH8uPHEXiHsU168
	kL/DRjaDL53whonOOEOIVsQmH6sE0LsUfoM13pgFhXREt3EKxxfwj9AseHjeMTzatiVSWmBO85w
	aEqBbeP8O35v2jOq9V6uQpNtvQx4fkcFA5o5rzneaRfssrFgzGBjJ0i5p2rDyxaBzZs8i7d2FCb
	wOSN7+xgo3K3b4jBYIgrUyRQzNXOLskWxgGRXFIjNXuC83xAqG4YL6bdvUUR6yVO+RIVHvCu5Mb
	3p1gO08eOMDQbzZ/na/UsSPKsTu18sp3LhO9Q9tjJ7g7kOrAm/g2OEgNADchTQEg16N/EbBupqa
	7cYGa/ja1oKpRmA0NpIV4LmdF0LQaFXmY05v5nV8c4H6aA8ai3sr0j60FY8qrxtWuTCIv2aebL7
	rEXk2BohVTcA8xPbGWcvr+6lZexBCD/wNeLAIKGr+ws5GfgfSQzppIQMqm+jPz/Uh3stBIVX4s+
	K9LS7oAaPUrx1Yz11G3ir8RAVFiBIfD3/n9m6cbl009PJVR59Ef9x4NvIhsvkekAKldQWnis4Sq
	20DuMtubqPRPVHJvCtGGRb9vM5nA/2xj+7nc/+BNxo0DsdYc2rYqYmIUtJg==
X-Received: by 2002:a05:6820:60a:b0:6fb:b922:8d30 with SMTP id 006d021491bc7-73abd9e0fc3mr11400626eaf.2.1798254925374;
        Fri, 25 Dec 2026 19:15:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/17] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:15:03 +0000
Message-ID: <20261226031519.3145372-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 0d74e365d54a..1c8d9a4f3fcf 100644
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
@@ -122,8 +121,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -135,8 +132,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1417,12 +1412,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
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
@@ -1502,7 +1491,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1517,49 +1505,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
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
@@ -1626,16 +1571,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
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

