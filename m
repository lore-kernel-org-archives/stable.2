Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683018;
	b=FOoO4tZ4xgwCI9m3XdGM2BBhF2Z1sGISupfWtI4ervPfLSwQ71lGHVXitxjMIsqviCaH
	 Ll5w3CVvLd8z7SZeMnAKhy1Dqbq4x4afwSj6dzfD2zkJDKWHSNp95f9vVk5h/e6Gw9L0+
	 maKIeU5Ya0B26vpCj46FZljBj0hteWbsMUG1uUzvblsOoUrhq3WhM1yKDjw1YpOugKU+O
	 4V3g25t4LUYkvCBBuDigvEnbdjETN8IxMbIWp5hzl0KP/xPWK7Or+YbxWBzzqhV189FyP
	 TTHBBbtygcucl3S6rE8ixd5oTIg4HPKK137NUACfm3+pBHcSySCh+ETheWB6u8FvS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
	b=mka1XGzM+0IcZsYW8qfsjjduj2t4jWxeR1MQlGniCIZqXVZFq6VFDOA9mdzpYN2m7wDz
	 aLWUGI4zZ4ZbkqmI39lPBsBkvQuCI+7NN1jn/Oh7VF3DjspPuY0xi7CBEqxxS9BdvjtQK
	 BxqJIMlV+daufSWoYe04dMMaQM/9goXlpOmA+E2lVUg+waXYPzyjGUfyaZTSv2qfgtp31
	 gDQ6f6FOY5mSnlpYVDUP4R3QVU+yraWXIzzwsASA7TrP7Dg9N7zfDR0tGMD8DaDasx8qP
	 Z2kqzudVl0fBS1cnqCksIXD3US0KkQ/Joy3GonothBRo7RFt98f+ErOtfVHO8AwerCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dhavale.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjMzNeZl;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F16D606A697
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F16D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dhavale.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjMzNeZl
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so3517913c88.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 14:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796683017; x=1797287817; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
        b=KjMzNeZlEoFKBEHml4J3QCZIL+U4HIHo6dOvbBLI6VoRCAYz8ZViS+UocCO91AvkKD
         b9S6krC7ab8vUD750eOf4p7qKi0SczTimIPoQZzGXobjOYhYIshMVTOPVCpYRP43Hvk0
         fbmNPdiC5QDpcSowOwCH0/4jdacyfs1DJfC9fPIm5tdFV3v8BvpQ/uwny9O9sOcir0TW
         bPd+OKOvF/46sbewmQt/bsfFBpEdwO6fhAb4ivktbgH8XhS30HsoASv6CU40jzgbotFK
         3e1IAmYizxtOxm3DuVr5l9Gbs3X6Xi8pYMfhbFp9QGeWW7eEKr888hqpcmaNBd0f+4xh
         NfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683017; x=1797287817;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxYg/gdIxp3vJD95lH9anKgAoUzRJHR50HPyH74Jqlk=;
        b=1WH3fmo1fIFi+2+0fvl4MqSCojVjrRPMPGfbGiAIOA1EIHK3nFgJP/VZXBSMLzOvby
         VOjfXxDor5ZF1u3VbnLty1olat7H6sfwhE7UnoPZYtL/ASwMSMP1stcuB+YgkE5CbNQc
         neGtew8skFr77dH9uP8CR/Aqr8kB2MWb/H5NNJcdLDA62F9AGNefB+8HRaC7IoKMQdQj
         LSiMoPGjmhpuHi+B52tjo771iFQZGrmrLau6E80bROwO9rVzcUrCM2unUFrdf1mixhO7
         XcAcwGVe2iZLavDFyQoPnF5th+/EzI1XwJf9ikHB5annSLcuzrCWZJTSlDBEVHcMntjf
         dW0Q==
X-Forwarded-Encrypted: i=1; AL+hErFyv22lteVg1+BnUgqmv/DsnXgoHibulZmJAXdqTAhzi5sB7YizVSzmumn2VoYnu/pbct7tv98=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UX2ER1ZbL/6edobZtK1pE4MA2O8bIeKUcYcxOMo60zxUzn5kb
	/+SAZFEv5oJhsu2k1rbkG9lL4lWKS6Wh4g4YkBNXlWilJKP4wLKV+Z4KgwDve50aSSky8OCRRsf
	CVjTpRa44uA==
X-Received: from dled5-n1.prod.google.com ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=dhavale job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ccd8:20b0:1a3:8d5f:6f93
 with SMTP id a92af1059eb24-1b5d70def34mr11908759c88.17.1796683016392; Mon, 07
 Dec 2026 14:36:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:36:46 -0800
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
Message-ID: <20261207223647.472703-1-dhavale@google.com>
Subject: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
From: Sandeep Dhavale <dhavale@google.com>
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: kernel-team@android.com, Sandeep Dhavale <dhavale@google.com>, stable@vger.kernel.org, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
When the last online CPU mapped to a hctx goes offline while requests
are still in flight on that hctx, blk-mq waits for all in-flight
requests to complete before allowing the CPU to go offline.

Because ublk requests are completed by a userspace daemon rather than
hardware interrupts, the daemon may be unable to make progress while a
CPU is being taken offline. For example, on Android systems where
snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
system suspend freezes userspace (including snapuserd) before
freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
read (such as readahead) remains in flight on a non-boot hctx when
userspace is frozen, taking the last CPU of that hctx offline stalls
waiting for the frozen daemon to complete the request until a wakeup
event occurs or a hardware watchdog resets the device.

Like loop and dm-rq, ublk is a virtual driver whose userspace server
commonly stacks I/O on top of underlying blk-mq storage devices, has no
managed IRQs or per-CPU hardware resources that must be quiesced before
CPU hotplug, and can complete in-flight I/O from any online CPU once
thawed or rescheduled. Set BLK_MQ_F_STACKING on ub->tag_set.flags so
blk-mq skips the CPUHP_AP_BLK_MQ_ONLINE drain callback and lets CPU
offline proceed without deadlocking.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sandeep Dhavale <dhavale@google.com>
---
Note: Gemini was used to assist with root-cause analysis, test
reproduction; all analysis, code changes, and tests were reviewed
and verified by the author.

Tested on an 8-CPU VM running a 4-queue ublk server (Android snapuserd
via snapshot_bench) with an in-flight async read pinned to hctx2
(CPUs 4-5): before the patch, offlining CPU 4 hung in
blk_mq_hctx_notify_offline() and pm_test=processors suspend stalled on
CPU 4; with the patch, CPU 4 offlines cleanly and I/O completes with
verified data after resume/thaw.

 drivers/block/ublk_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 642b2d14b599..89e9d2d146e5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -4505,7 +4505,7 @@ static int ublk_add_tag_set(struct ublk_device *ub)
 	ub->tag_set.nr_hw_queues = ub->dev_info.nr_hw_queues;
 	ub->tag_set.queue_depth = ub->dev_info.queue_depth;
 	ub->tag_set.numa_node = NUMA_NO_NODE;
-	ub->tag_set.flags = BLK_MQ_F_NO_SCHED_BY_DEFAULT;
+	ub->tag_set.flags = BLK_MQ_F_STACKING | BLK_MQ_F_NO_SCHED_BY_DEFAULT;
 	ub->tag_set.driver_data = ub;
 	return blk_mq_alloc_tag_set(&ub->tag_set);
 }

base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
-- 
2.56.1.987.g2ec0ab4260-goog

