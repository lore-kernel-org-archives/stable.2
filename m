Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467773;
	b=rlBGRqyZ+viykpXs3JWsOHTXHpnoppYwSX6yoBOwwLykU0Du01bzJu5+N0crjDekpGLE
	 pV86tLdK4J9ziteEAwGzL4pSumttL6gpqk5mpyuFD8jaG4hNDU80s4G96t8pNnh+jy+3t
	 SPZUtPx0icQZx/UtlYC4A1BFJbrj96dC6YbLAqQkFzaNShOqKPKnB9mI8Xm8JxGBMAQ+d
	 ICNsgfJjCKooODLcKFVN2y4QFYXSVO3yP/aLMcHKvJFtqV5THjiY7UdIp0EEQeSn2C6ZZ
	 Tb3dpmJCmpTAcSoS8VamhmEpOvzPhSw9A5DFyhx+W5nBI4niadyta8iqAdQ0VA+P4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3j3IPyUa5Mu4f1f1hiaUwnHqKny6qARW0n7R6KVrWU=;
	b=4MDB6v0UQVZ+6nWHrlN+bCAqqUo02RbfBo6ixSU22WzH5VoqsZC6Uo3rNfw3jATouHXE
	 J3eSm/nILrnoYIdzQ7mwCGM1XGfByM8DfIxbZu4jIKEIuk4GelmtRIuwOfy86qqvKZyOe
	 CYLjlNP0+orF4uLGjpdfwV1T37h5S4cUmp6xZXEpTTBA+hCnPvt+78G/8MavW41uc1jpC
	 CtIi/5quqmvL6/T4sVFdVLrVT3qtlS6FymmYl0eRGPmKiop4JVAokk/LDAjbyY7T8nmTL
	 YLzplSHrx/yfNRfTtpc29tN1y6aIJClkawvJZlcM/wucn15C0VzLuAmyftlvAFB1okw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aC+ECuF/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F53606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 10:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aC+ECuF/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so2525886eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 02:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467772; x=1797072572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3j3IPyUa5Mu4f1f1hiaUwnHqKny6qARW0n7R6KVrWU=;
        b=aC+ECuF/jir1JHau5MPGADBTV4IuMWyzVX6tjWM//jzcwTVBbp6y61oWMR0EcdKpp6
         ZpIEprHVItYYW6L5IoJjU6E0UgQFi44YEyTQ3ULRRIvCQ5H+oqVcP1jt5Hh0kgGNfIO9
         unsbrgRahFcCIs5A/7LZ1RqKk7Xfe52q/I2yhq62Y3TrRhM094kDXM8Bp1WYbBfCiM4f
         DLa4KEz6XhtjmfnqN+BnZEVNE3mFoyP8RZwMiiHjBDkuwwc8FfyAEOrrjtUvZDr1AJnU
         63zNC+wmdNaawrvPno2YUHpySDwlpHkrM5Y5P6txOHgGbv2P1xr3LAMdHMW3Fk1nmpQB
         GJTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467772; x=1797072572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3j3IPyUa5Mu4f1f1hiaUwnHqKny6qARW0n7R6KVrWU=;
        b=hoY83RK0rXZZUQrrXyyJ4mCIktUKi/tzEiAgMugjSZF7Aihhdi/k5YlUkJJ6+x38wm
         2rm2DCUvXTr1fTjPf8VqGJ3vrz9YtTNvEP6plmb0qSghXDQRsJeAO/MjfhSB5te3zLok
         ZuWC8L/pBuzWAPawrc+ithSfUMIe5/9UawUJaNtfiwPixynkrZcaG8I779QZvjPsajBo
         5buqzxjfkSczwAYODd2TipPEHe4AXKlq8GJzhw7YXfkZG5j5ma2EISBDbz9yTkT9iwHz
         mnucheNDFGuS8h/7iM7pbA9eVfQ19FJIKBjyL3OFmokugiiiFjJI3T1lt4TjV0jiGBbU
         XqCQ==
X-Forwarded-Encrypted: i=1; AL+hErGIMQxEKGyA4duQrRtYtgwIPfa78iG2Oeunf5nV75NKgaldBHotJ8sAIch1KipCJbQlQxCiOG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC/O+B3IubctWo/HajNRXqooW86/Yz0964iDa4f+XJtT4oHD5S
	g36jCvy5IRrjsW+dO25WkWYFvOQnKl9ZyIIp9lY0rY6VYnl0/ZNIKmw0
X-Gm-Gg: AZFdTZfoVdPQpbGXfyJ07MBsX4NhbOupLsScnV2m0aTDOpTgoE4PZAzSJf6YRKoRprV
	xHK/PxciqMlQw6cUIPMwpsFIEDynhGU9cGsLQ1g2xuFe6ICIM/vLP9OsLrKS0IpC+SpGChBhIIv
	yJ8+TckS8orsYX4M/FVp16Jk9CHON6UmY7jq23Tjx1cAAx2WGwUoQyyJ3VnrAXt4MX/8JX26SMz
	EPR+6ASrZzoIXBb/3WfrQUPfhfvQqEoJN4uT+FjqrYZ+HJy7S/34tvbF0HWYaznEG65gKA91OOu
	neUDtkoKL+AZH+mCOPm0z4Ro6qew9wiAaH7onrmcCCSDAV3GgpCPIGPLInw4A41QUIjz4VaUM/y
	RlrdRkEgmW6G4RD/2x8eEMU5h4CNO6ygSlfDD2GQLkP6yhS5Fmafam9P1iwr2JZKd8rd7w2lNUs
	kq/QqmDcct8vkdvw8jpBRFAIcoGPfVHH9XWdwkc62GrarvXUTAzse/PFHFm7goJk0FtCsoqCRZZ
	jIrGsA2+BQX3bg8PrDHaclMdHhMJW+iYNYncDB5uB7YH5vKyKTFdCX6LC1Z2WeSZFjEXkVpd1KN
	ofPnSAlq/4t4b7kfgHXg1AW0OKoVYa09HA/aH6/tRrOJKgsa0+O7If+fiK0FSAQGnF6S
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr4518917eec.0.1796467771507;
        Sat, 05 Dec 2026 02:49:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18005203eec.26.2026.12.05.02.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:30 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Mikhail Malyshev <mike.malyshev@gmail.com>,
	Felix Moessbauer <felix.moessbauer@siemens.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat,  5 Dec 2026 10:49:26 +0000
Message-ID: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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
---
On 6.6.y, this needs 0659e44ce739 first, which is in 6.6.164-rc1.
6.12.120, 6.18.66 and 7.3.7 have it. 5.15 and 6.1 still have one mask
per node and need a different fix.

Tested on io_uring-7.4 in a 4-CPU KVM guest: both cases above happen
without the patch and not with it, and the liburing tests show no new
failures. The suspend case is from reading the code.

I used Claude Code to find the issue, write the patch and run the
tests. I reviewed the patch.

 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..044b20be2bab 100644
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
@@ -1426,12 +1421,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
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
@@ -1549,7 +1538,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1564,49 +1552,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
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
@@ -1673,16 +1618,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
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

base-commit: 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb
-- 
2.53.0

