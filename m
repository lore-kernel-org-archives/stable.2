Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817068;
	b=yvQgOSq1O2qjbSoG0N2bQZehlzvcJjmtfJsQyG0g3X2BEeRsDnMV0WjfWyvcQlNTBQPg
	 fMbRND6I1eex8WLvjmwKT2F6ccE8cx20IFQ3eiIMp2cjDL81HQnnPpYtnrx9qLJxMdHRd
	 Ii4f07tVkcLHIy9xDSR8jYSO/V/Q0i2zQRC2BPLTCN+H200nHiQwexVnWfEYq13tlyEiz
	 nRmXpG92+QR2AFF2isDK26OpJWM3/Jdr2APRlYYxBBdUnpg1YMSDO22LSFaZsP2zvCFsw
	 CX4l4/z6AhgAtTNZHRjeY+LfO5NRRu8/mEMd0M1RrTuQBoToG2hhdb4kc9/cKmjxgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817068;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Transfer-Encoding:
	 X-Original-From:X-Mailer:From:Message-Id:Mime-Version:
	 X-Lms-Return-Path:Cc:Date:Content-Type:To;
	bh=Coj0ftOuXMhpB/ncFbYoSxaQGWg6INfK9n2eq3NCuYU=;
	b=zmtCptftMS+VB8WWncMhE/oxS8F+2tU3GZPYueS6bFqD/YJLgZkJjC3GwGZ6E+0SYwRx
	 qbRraxn1lHCgF6zgS5erPyQy+KR1Re/SeAJIpKSD8zZFyPGqs4HAloQ08sPNWOKf16Nt0
	 Z3uFcMAeuF0wDFfvPd0IzeTRGwlXz8rEB1B+n/6woFI5F/7ewJi/EbAvHknBHP0y9v79I
	 zhHSmm4wq0/6Ige+yyi2Fyn1KV9RutuM1A6QdlsYBYFvkcfhDEEBSs/ESoD5X2W1D50Ul
	 p0vfQA51lrEwk+y69zPpsX/9rAgZgziYUwBy7+cO85G4q+NllrUTZd0ZOw+6OTu5/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=avWEKnr6;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CBE606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=avWEKnr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796817062; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Coj0ftOuXMhpB/ncFbYoSxaQGWg6INfK9n2eq3NCuYU=;
 b=avWEKnr6pjwTc2Iuf5oWJKDmjxyzv29KP6yR/WzQCnKZb6o1D1qT32kbzvG4f+Y2njG/2W
 nSpM1YV7DHTr92yagVvUSg84ZNZbXPrzFhILsF/s3Qz3c6zRUk9hfF89KTbUy7E4i+dATF
 8L9pDr7podbaYAa6vu/pYC0bLBmPBmMHfu0TEEC90Q7mTnKlHe4FJ25ynY4hzdkqsKI78x
 D2KkavWqxLBaeSWvtrp3EnI0EL8tmUbZZAokDxqLcfbHd0xazQUP01rcA9OCgqHpOHvV76
 IbrbZ+ucB+HJKsz73kQaNYiUyLu9nf0Qbl9NqRpHDtljyllOZeLejqCB5wu01A==
Subject: [PATCH] Partially revert "hung_task: dump blocker task if it is not hung"
Content-Transfer-Encoding: 7bit
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261209115056.58598-1-zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1940a4+58e14c+vger.kernel.org+zhujia.zj@bytedance.com>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Wed,  9 Dec 2026 19:50:56 +0800
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>

This partially reverts commit 1440648c0fee ("hung_task: dump blocker
task if it is not hung").

Skipping the blocker dump in debug_show_blocker() when the blocker is
also hung assumes the outer scan will report it later. However, if
earlier tasks exhaust hung_task_warnings_budget first, the hung
blocker's stack trace is never printed (~21%-60% of hung-owner scans in
our production logs).

Since hung_task_warnings already bounds total output per stall, always
dump the blocker in debug_show_blocker() again, while keeping the
task_is_hung() helper now used by check_hung_uninterruptible_tasks().

Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Link: https://lore.kernel.org/r/20261207051706.25100-1-zhujia.zj@bytedance.com

 kernel/hung_task.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index b8554aedc589b..04376028e7968 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -146,7 +146,7 @@ static bool task_is_hung(struct task_struct *t, unsigned long timeout)
 }
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
-static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+static void debug_show_blocker(struct task_struct *task)
 {
 	struct task_struct *g, *t;
 	unsigned long owner, blocker, blocker_type;
@@ -223,14 +223,12 @@ static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
 			       t->pid, rwsem_blocked_by);
 			break;
 		}
-		/* Avoid duplicated task dump, skip if the task is also hung. */
-		if (!task_is_hung(t, timeout))
-			sched_show_task(t);
+		sched_show_task(t);
 		return;
 	}
 }
 #else
-static inline void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+static inline void debug_show_blocker(struct task_struct *task)
 {
 }
 #endif
@@ -238,13 +236,12 @@ static inline void debug_show_blocker(struct task_struct *task, unsigned long ti
 /**
  * hung_task_info - Print diagnostic details for a hung task
  * @t: Pointer to the detected hung task.
- * @timeout: Timeout threshold for detecting hung tasks
  * @this_round_count: Count of hung tasks detected in the current iteration
  *
  * Print structured information about the specified hung task, if warnings
  * are enabled or if the panic batch threshold is exceeded.
  */
-static void hung_task_info(struct task_struct *t, unsigned long timeout,
+static void hung_task_info(struct task_struct *t,
 			   unsigned long this_round_count)
 {
 	trace_sched_process_hang(t);
@@ -274,7 +271,7 @@ static void hung_task_info(struct task_struct *t, unsigned long timeout,
 		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""
 			" disables this message.\n");
 		sched_show_task(t);
-		debug_show_blocker(t, timeout);
+		debug_show_blocker(t);
 
 		if (!hung_task_warnings_budget && !hung_task_call_panic)
 			pr_info("hung_task: further per-task details suppressed until warning budget is reset (see sysctl kernel.hung_task_warnings)\n");
@@ -351,7 +348,7 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 			 */
 			atomic_long_inc(&sysctl_hung_task_detect_count);
 			this_round_count++;
-			hung_task_info(t, timeout, this_round_count);
+			hung_task_info(t, this_round_count);
 		}
 	}
  unlock:
-- 
2.39.5 (Apple Git-154)
