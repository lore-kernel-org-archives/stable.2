Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258902;
	b=0estVFX9WwklQbvlAMqXUfStqg9SL3CzMzJVuocnqAEtwnMjy/JNO3apQqzEW/xz2h2b
	 zaP2qLgCdK2rvTV13YmoFAnFs3TBWYH7Pgmtj8dmlrnwISYnQKNP8ZkSTXTvh4X/EqLjN
	 BxLyS5AvAs8O/xRGp/yX4h5Nhhnd0t/WojDWcVMDV+xieLno+xm9kjaWavgf32K9jWv/D
	 0of1E5XCbzxZ3LyJcuIJsXrt83McsASkn86Kss+CmyA/S1FlYadxMiNkza2eaPx9FwM+7
	 fS4o3uDIxkO4oOYfJzF2Nn8sEngweTsQWhosxt5yCXTeZMshiEEVOOnYgvY0t/TlhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
	b=f02KR2Wa0Fddv/H60L+Pt9t9obMYEYp96n4I722kYG9B7mT/PbV4JvJUXUa6XiC6rkFp
	 c3SDSIFw3Q73Nlll90lXzYUp0OOGwGw309V0TanhSII7H2RG4N33a/yNpKZ5Vbdpum79h
	 r9BSpOdxnQ5KTsbWcptpPLpJoAbL4fUWy+lm21RO1Y/Xgw3ESs0PcRZWbWgpqBA+XlbuY
	 FiXjvGe+BSrvvX5x1+JIlFVjyQmtS8uasekRTVOLTLeAs55rxRAa4Xe+7M8EMQQ/GSCB5
	 +MrrNqA0Au5QB38rtIXv6O+pl9mQECrpnjFLVlFCCHXi5MaSZQITEjrJNoqDbXw/RGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oeTJ9G1y;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0555606A336
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0555606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oeTJ9G1y
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4239402eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258896; x=1797863696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
        b=oeTJ9G1y7NoavZO9vl3jQ97Ul6Z9a4njNGi+bkV7FNfhv5myZaeSAE45CBg7zajAr9
         n4bc6DEtIJ+iV6oUrScuV/5fQbZ6mpBTtWRzfS9eSmHUnWDwO+858SaT2xCm7SGV8+4B
         vigp6zpGHeiZKrYQeUlNByreMRhg8zR25SBB8OuyXhMPRR2Rzy8o+iqnHcj3KebeL4oG
         5GdTV8f1RtY278diViSyDMTR3/3JezdrYlPYG60XIoEAjzatgsCepc/NG1DkgrJiqFyx
         7nwbhD2pCQkvvCC1OYQ5rJKDbsvDpWXYNIdBuOQZkKN+WJ1hU9UGYP41YNfwTKw5whbs
         u9Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258896; x=1797863696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
        b=coNqPffUZQv0lf00hQs3BmFgeY5zewY51bwYISlED+7QUDR7ZBtWEhXECuzzXKqOfi
         NVHDTwNtiBP0C7Hx2KEAembvubcBsXK255d7hLS2p8kgDVTgtGzgw4d3/6TSQTQWSHq1
         EbffIqwffs3N6mVyhCnx38cf5/iMEUv9GjefXIgvt7WVCGK07iE+o0HdZZ9C1KSDPAQT
         iRz8P4SItrn3KWsEjbDQMililxH8vgF2i/VVqHXBsen5thA3Ofii3cYBTLNIcGqph27z
         IyYUzQq+0ShvWCnQVWWf60Hl7NsbNk7y3VdCv8Zcty5C5GPl2Qzc88zo4EakCIlk02of
         xqGw==
X-Forwarded-Encrypted: i=1; AL+hErESnfMB5qA6lopkrv0sbtX1hBSrarfhOKXZiAD8k91ZsWYup/TT4F0VVrvKYXVKB81FlqpIUn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bBNmKsvvsTFBLx+F788qqgnHuqR6OsDEGaRuBriXdJUtWzZve
	pCnBtUThS+Qre70RnkeAuD2hD6VbwCGJrJUNN57thidrhKuoSVyWohVruyByEV1Qj4t++JTZ1Y2
	d13wYH1jXgQ==
X-Received: from dycmc21-n1.prod.google.com ([2002:a05:693c:2215:10b0:383:7f56:6996])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d94:b0:387:6822:49c
 with SMTP id 5a478bee46e88-389fc97ad67mr8383907eec.31.1797258895630; Mon, 14
 Dec 2026 06:34:55 -0800 (PST)
Date: Mon, 14 Dec 2026 06:34:51 -0800
In-Reply-To: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214143451.3517877-1-irogers@google.com>
Subject: [PATCH v2] perf/core: Fix stuck rotate_disable on fork() inheritance error
From: Ian Rogers <irogers@google.com>
To: peterz@infradead.org
Cc: acme@kernel.org, adrian.hunter@intel.com, irogers@google.com, 
	james.clark@linaro.org, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, namhyung@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Before iterating parent_ctx->flexible_groups in
perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
rotate_ctx() will not modify the flexible_groups tree from interrupt
context while sleeping allocations run in inherit_task_group().

If inherit_task_group() returns an error while iterating
flexible_groups, jumping directly to out_unlock skips resetting
parent_ctx->rotate_disable to 0. Because the parent task survives the
failed fork(), rotate_ctx() permanently returns early for parent_ctx
until a subsequent fork() succeeds, starving overcommitted flexible
events on the parent while perf_rotate_context() continues to trigger
on every multiplexing tick.

Break out of the flexible_groups loop on error instead of jumping to
out_unlock so parent_ctx->rotate_disable is always cleared under
parent_ctx->lock. On error, inherit_task_group() either leaves
child->perf_event_ctxp NULL or clears inherited_all, so the child_ctx
cloning block is still skipped.

Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---

Changes in v2:
- Drop the redundant !ret check in if (child_ctx && inherited_all) per
  Peter Zijlstra's review, keeping only the one-line break fix.

Fuller explanation of the error paths and verification:
When inherit_task_group() fails in the flexible_groups loop:
1. If alloc_perf_context(child) fails, it returns -ENOMEM without
   clearing *inherited_all, but child->perf_event_ctxp remains NULL so
   if (child_ctx && inherited_all) evaluates false.
2. If inherit_group() fails, inherit_task_group() explicitly sets
   *inherited_all = 0 before returning the error, so
   if (child_ctx && inherited_all) again evaluates false.

Verified in QEMU with an out-of-tree 1-slot mock task PMU opening 3
inherited flexible events (all rotating ~1/3 time each before fork()):
after forcing an -ENOMEM failure in inherit_task_group() during fork(),
2 of the 3 events got 0 ns running time over a 120 ms spin on the
unpatched kernel, whereas with this fix all 3 events continued rotating
evenly (~40 ms each over 120 ms) with zero lockdep/atomic-sleep warnings.

v1: https://lore.kernel.org/all/20261214012919.263101-1-irogers@google.com/

 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..e8eb9f18e311 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15311,7 +15311,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
-- 
2.56.1.987.g2ec0ab4260-goog

