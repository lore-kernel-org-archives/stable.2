Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731993;
	b=b76wRNZ8eDGxyDTmiOUv0m3a0rKoXvVy1bKrm+ZwgvEbeMf6j7HVFYRH2lT4HhiJ0Yli
	 Yq6QemWBc3j2KhM6Sv6hAwNWOtiNwkg5SdeUGhKLQMRu5p1Pib986VkId795hogHDkTMG
	 aXLq99vcv6MoCeIaaTed5g1sv7rwx1yqInsogBmcjgnftNBrTnIdqv4AhhBi6B2KWlQl7
	 uWtkwcd+BwL4+89X+A6ogwIF2WaBZZkL3KuKkz6lxEJ4DFH0fVhnO10KFHb/o2J6ve761
	 SN46jKZnY9g5wpQ89rKMugpr8sxWjKVLcAIm3LoZSm8XSW1KY51n2RXPY60t+FgmGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ARpuMmIdETA53oqFoNVSUUQWEYW1Llz6SP3IyeonQHA=;
	b=zn7cUBAiiiXGoRy4qAFQ955a9BKpznNj09cE05FA9vKEyJ45mGMmGl6tSE44kmxyDnjO
	 2ydI1o3/u0MrixquyfGIpxrm2vj7TLUa+ab2NyDxN7MVLiVBQlAjN1vA9FmK3phmTxroj
	 9UQRFbXFM1zTMnWdEDE6/YKrBig9UEg+hR6n5rvtti+VsupjoGO3NdDJSjfu5a23R3y2f
	 TSFtV0pphrS2IXkkA9Xph0eOAcz3zU52PcHc48W/eirLfAjxB88d10fng6CCo27f27rCo
	 8KOR1/jOSK+7uSj4IY+fhHxZJ0BfYnAp61ntMO46Jbs/8UMxYof8zaygQ3SRHaMp3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=erUnpBXS;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F310606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=erUnpBXS
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso5344215e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731992; x=1797336792; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARpuMmIdETA53oqFoNVSUUQWEYW1Llz6SP3IyeonQHA=;
        b=erUnpBXSXAnRRbRSBzfj/yT6f3OJH0qfI8tMh/kRJ/g0aoUPr7hXLz/UzXJFZtG915
         5bEtxCcKicORNqRdaI12BAqvEmgzHCSEFiCllizchmcB2tmStjUc8VoU2ZVsf/ZHoF0J
         1Lqbx+da07VGbNM588pttpP5NhnTA8vFIesERcICz/lnHA1YEk4x20fhsk910r7mJW2s
         0EqU0E5WSwvGNS6oO3ktx69tsafOTWGV0DSCfwu3GTY66YIoWRiZLFmfoKsyihKYCfRq
         fOYY3iQG2URj8d990edGX8Zfl08iMIEx8c4jBqddgiMhyL8dAKjNcrp0APmcR2qe4pZj
         e0rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731992; x=1797336792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARpuMmIdETA53oqFoNVSUUQWEYW1Llz6SP3IyeonQHA=;
        b=XuM7+w2xZQtLfjt9Z1+fCsDmrmuwBpR6RyCzMwUUeQ39GA4BADHBHeKBl9RjN96xHp
         vFyGjDCML+mITkK//fqwBsfNcUnMmYSOxXwq6JviEBwQ47k4iCkA0zqCtO75N86DIMU6
         vv7kDlhtLaAR9IALL67UCC8s3K37jC05FefSw7hdIPE+JWMTeOLDRnxtMTLVz1ekokcO
         Tzp/twgHL93j8K+76Jb8nS+FFelsqGs0QEaXg9l6KsLaYRsrOBfYh2JLtUAodiVQnNYH
         8SJ11+Fli9WMqDUgW7IGhnGf2xk8u9XPFeF1lz6r30KxyADZweego3NNgI51fvruCn0y
         pLbg==
X-Gm-Message-State: APuU4Z8pwdTlF0rZk21JFhGj7Vh20cgAqi1LxtHqiOYcXxJN/IT0HqqP
	I4YL5KoHztoLTifMzxT8KAUscXcNO222IRyAGdkgDyjtxqgF/Hs0mXQjcJU2R2xamZWlTqvbX/X
	HrhWTOiDZNfeXUrDX1i1qHZIuNdQW6eJN1ekwdgmeBM9E/fF7S+46qtBhwHBycd789M3adN9cAy
	Ix7lyfr0suVdao/2f8gcXlzT352yYfz82n6HJpv+jcL9xr+ZU=
X-Received: from wmbje17.prod.google.com ([2002:a05:600c:1f91:b0:4a5:9877:cd58])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:620f:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bbeb6ec2f5mr265693175e9.2.1796731991383;
 Tue, 08 Dec 2026 04:13:11 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:07 +0000
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208120928.224840-2-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 1/3] sched_ext: Save and restore scx_locked_rq
 across SCX_CALL_OP
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Chris Mason <clm@meta.com>, Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 7fb39e4eb4c3db52e4707a6a1cd45362f7e803f5 ]

SCX_CALL_OP{,_RET}() unconditionally clears scx_locked_rq_state to NULL on
exit. Correct at the top level, but ops can recurse via
scx_bpf_sub_dispatch(): a parent's ops.dispatch calls the helper, which
invokes the child's ops.dispatch under another SCX_CALL_OP. When the inner
call returns, the NULL clobbers the outer's state. The parent's BPF then
calls kfuncs like scx_bpf_cpuperf_set() which read scx_locked_rq()==NULL and
re-acquire the already-held rq.

Snapshot scx_locked_rq_state on entry and restore on exit. Rename the rq
parameter to locked_rq across all SCX_CALL_OP* macros so the snapshot local
can be typed as 'struct rq *' without colliding with the parameter token in
the expansion. SCX_CALL_OP_TASK{,_RET}() and SCX_CALL_OP_2TASKS_RET() funnel
through the two base macros and inherit the fix.

Fixes: 4f8b122848db ("sched_ext: Add basic building blocks for nested sub-scheduler dispatching")
Reported-by: Chris Mason <clm@meta.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
[ jpiecuch: Needed on 6.18.y as a prerequisite for commit 3dd52416e44a
  ("sched_ext: Fix this_rq() assumptions in dispatch kfuncs") because
  ops.core_sched_before() can nest inside ops.dispatch() via
  move_remote_task_to_local_dsq() -> activate_task() ->
  sched_core_enqueue() -> scx_prio_less(). Adapted SCX_CALL_OP*() macros in
  kernel/sched/ext.c while keeping the 6.18.y mask parameter and
  scx_kf_allow()/scx_kf_disallow() checks, and updated the comment to cite
  ops.core_sched_before() instead of scx_bpf_sub_dispatch(). ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext.c | 44 ++++++++++++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index c99979e5e090..116063a0a011 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -261,10 +261,19 @@ static inline void update_locked_rq(struct rq *rq)
 	__this_cpu_write(scx_locked_rq_state, rq);
 }
 
-#define SCX_CALL_OP(sch, mask, op, rq, args...)					\
+/*
+ * SCX ops can nest (e.g. ops.core_sched_before() via sched_core_enqueue()
+ * during ops.dispatch()) - the inner call must not clobber the outer's
+ * scx_locked_rq_state. Save it on entry, restore on exit.
+ */
+#define SCX_CALL_OP(sch, mask, op, locked_rq, args...)				\
 do {										\
-	if (rq)									\
-		update_locked_rq(rq);						\
+	struct rq *__prev_locked_rq;						\
+										\
+	if (locked_rq) {							\
+		__prev_locked_rq = scx_locked_rq();				\
+		update_locked_rq(locked_rq);					\
+	}									\
 	if (mask) {								\
 		scx_kf_allow(mask);						\
 		(sch)->ops.op(args);						\
@@ -272,16 +281,19 @@ do {										\
 	} else {								\
 		(sch)->ops.op(args);						\
 	}									\
-	if (rq)									\
-		update_locked_rq(NULL);						\
+	if (locked_rq)								\
+		update_locked_rq(__prev_locked_rq);				\
 } while (0)
 
-#define SCX_CALL_OP_RET(sch, mask, op, rq, args...)				\
+#define SCX_CALL_OP_RET(sch, mask, op, locked_rq, args...)			\
 ({										\
+	struct rq *__prev_locked_rq;						\
 	__typeof__((sch)->ops.op(args)) __ret;					\
 										\
-	if (rq)									\
-		update_locked_rq(rq);						\
+	if (locked_rq) {							\
+		__prev_locked_rq = scx_locked_rq();				\
+		update_locked_rq(locked_rq);					\
+	}									\
 	if (mask) {								\
 		scx_kf_allow(mask);						\
 		__ret = (sch)->ops.op(args);					\
@@ -289,8 +301,8 @@ do {										\
 	} else {								\
 		__ret = (sch)->ops.op(args);					\
 	}									\
-	if (rq)									\
-		update_locked_rq(NULL);						\
+	if (locked_rq)								\
+		update_locked_rq(__prev_locked_rq);				\
 	__ret;									\
 })
 
@@ -305,31 +317,31 @@ do {										\
  * scx_kf_allowed_on_arg_tasks() to test whether the invocation is allowed on
  * the specific task.
  */
-#define SCX_CALL_OP_TASK(sch, mask, op, rq, task, args...)			\
+#define SCX_CALL_OP_TASK(sch, mask, op, locked_rq, task, args...)		\
 do {										\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task;					\
-	SCX_CALL_OP((sch), mask, op, rq, task, ##args);				\
+	SCX_CALL_OP((sch), mask, op, locked_rq, task, ##args);			\
 	current->scx.kf_tasks[0] = NULL;					\
 } while (0)
 
-#define SCX_CALL_OP_TASK_RET(sch, mask, op, rq, task, args...)			\
+#define SCX_CALL_OP_TASK_RET(sch, mask, op, locked_rq, task, args...)		\
 ({										\
 	__typeof__((sch)->ops.op(task, ##args)) __ret;				\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task;					\
-	__ret = SCX_CALL_OP_RET((sch), mask, op, rq, task, ##args);		\
+	__ret = SCX_CALL_OP_RET((sch), mask, op, locked_rq, task, ##args);	\
 	current->scx.kf_tasks[0] = NULL;					\
 	__ret;									\
 })
 
-#define SCX_CALL_OP_2TASKS_RET(sch, mask, op, rq, task0, task1, args...)	\
+#define SCX_CALL_OP_2TASKS_RET(sch, mask, op, locked_rq, task0, task1, args...)	\
 ({										\
 	__typeof__((sch)->ops.op(task0, task1, ##args)) __ret;			\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task0;					\
 	current->scx.kf_tasks[1] = task1;					\
-	__ret = SCX_CALL_OP_RET((sch), mask, op, rq, task0, task1, ##args);	\
+	__ret = SCX_CALL_OP_RET((sch), mask, op, locked_rq, task0, task1, ##args); \
 	current->scx.kf_tasks[0] = NULL;					\
 	current->scx.kf_tasks[1] = NULL;					\
 	__ret;									\
-- 
2.56.1.987.g2ec0ab4260-goog

