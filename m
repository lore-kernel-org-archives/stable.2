Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419908;
	b=Tlwj6ozyKxHrX2RLKT/grI3icAsIGHOiJEPKbbm0GPExTfwE7laIHPWyxgWFevKFlvOB
	 I3FjFb85weOxaF7Qa4w/hZ7Fas0T1Por6JcV8WOwRoQ2PSyl08z4Bb4d+JDvVKl2twfFo
	 9uk4oa/EuOqIPxYML9Lr1odTvhDAuAq8PgxWC9T9YJbSkwRUGpXG9+1CsRmdz/gtdvgBj
	 8p+u6fzzIxaerYxSVckwiHQDqRvYgZuHtPsx+UgYd4lHaoeYGZVi5GGNx/4KxfljFaJ5h
	 C8vDnrZKiKxz7PJzOZ9C1F93YqW/pMWmRm5G15dE7ZfgCzgefAmnf7xsbt1qc3yyQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419908;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jW4CO8qMvh6AsMg23Bx8DG9RVylvyHhauQ7VORZt9mE=;
	b=Mbv8+zUOqd6cVaUuLslesHvCo68vTlYZa199jmvKgyPNzxHAytXdabwj+HpiBpBzp1cP
	 UfBPArg+Q9d7YV8lHi7RmnctIdCvWAnw9iEtQAnh54sNXl0UX1tt6HkQ6OOuYG4RZ3ubT
	 5zj/RH+MPu4Z7aypp6i+5u8RHj2viVMJtwf4e3QZwRIh0hytjIAapKOlcwD4UmYuP9QUU
	 MDIOJRQB24vpeTpePcgcyRJ7VKfb8ZBVJGPs8PE0Ef9TIDS4FOOCEd6w0azBLYs2U+qil
	 /TQibeaIOOUfXU3lj/fv3PUzQYglE0/8m8iG4SthUi2CMc+5av8rhoPPMwb1habjecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxv8E2OZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93B4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxv8E2OZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB27A1F00936;
	Wed, 16 Dec 2026 11:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419908;
	bh=jW4CO8qMvh6AsMg23Bx8DG9RVylvyHhauQ7VORZt9mE=;
	h=Subject:To:Cc:From:Date;
	b=vxv8E2OZwz6f4sU+zZvOLOSuqg2Zc1/YKqy5CARtmhU8+ZMcWZXpEqR1jIlm8RCHi
	 1F84mtwQkw01WkGfqX59Ab6P/+8dCcpYHSFIDpDOix7nrA//GnNhlv/bNFxoFi9XEw
	 IoOgUSlmDos1GC5RYffWkpwElWYXG0/zxeSgh4m4=
Subject: FAILED: patch "[PATCH] mm/damon/core: do not update stat for core filter rejecting" failed to apply to 6.18-stable tree
To: sj@kernel.org,akpm@linux-foundation.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:40:10 +0100
Message-ID: <2026121610-untoasted-duh-f658@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 3bf51e1c8407258d5560bd0be4d480f26697a6d9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121610-untoasted-duh-f658@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3bf51e1c8407258d5560bd0be4d480f26697a6d9 Mon Sep 17 00:00:00 2001
From: SJ Park <sj@kernel.org>
Date: Sun, 29 Nov 2026 10:56:29 -0800
Subject: [PATCH] mm/damon/core: do not update stat for core filter rejecting
 region

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
Cc: <stable@vger.kernel.org> # 6.6.x

 mm/damon/core.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 653b25ddea74..a1ac9cd65c33 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2790,6 +2790,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2799,8 +2802,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,

