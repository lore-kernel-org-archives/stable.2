Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419905;
	b=uquhLD6En0fBKNLxWKg2o3VI+phJ83NGJvJSDkQeWZKrjFj9QaTfeRI3rQlVcyS1DVwv
	 /jz2YUWyqZekF7lP1IVu7rsSkIAWI46PUtegwnhm6qLI3TMkfwsUPZilcVg36Mdbv7Lmy
	 G04+OZCU38FdFAKGrjegwMb40ONG6WIw08U21Z/8SfHELwuv7YJuXWRfdIMHqyDVEb2UR
	 5PWMUVJWFBA+rraQY+4QJXwKgVMqs9C26ZQXauj+s4kJTSr97barwUIzd58h717lr+wL9
	 8VHym+elMu4iYX9UpoEMwLmtCeqs+WtLuW/mej4r8kfV6N88sxrJrz0csxux5zdLkzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419905;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9g3M+S5PghQ/xDbFvkEGvI+v8QtQYNCJL/FuCjcqE3I=;
	b=ZTXEujUDUuEJfV4tLoP4EI0o/zKrSfv9lT+QPirDWeiQA4Vn37Tt0hNFJVpO7hwchc2H
	 yAd45UJS8thpxZo0eCX68aXG2Fv2HrITdeULnJT/p3C6WMmIJbtw14KIoAEzfXlmlt59t
	 Qo+typ9wUtylVMisxc0QUUe5hzKjzFsNs99aLy3Glhzh3/8QKb3rKrgzfStZlh2xAwP3d
	 JemjAux39EiIdWPWers5j0pF+kNzWllU/J44yqGcc3OT00IaCFaeBNZn+e7ulCcwp96ZD
	 PUMt3g3oiL0JIByIE/jobxCZhpM0o5Wb058PXgMEkDwYbV65LAlMyrn/jB4wJAHv35w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYBu6UNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572B3606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vYBu6UNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62EF91F00936;
	Wed, 16 Dec 2026 11:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419905;
	bh=9g3M+S5PghQ/xDbFvkEGvI+v8QtQYNCJL/FuCjcqE3I=;
	h=Subject:To:Cc:From:Date;
	b=vYBu6UNmzF8P5KvWB7+4gSmgNrss+I53uIvR9+nwT4Ar8ngFeeHC2GLCLdz0DvZK7
	 BaSLMekmz8D9BcbJ6mjNTZlOf9/nvXvx7aArcCi1yGMmVppeNoc0VsGGbS7M747kGl
	 x4zUsYfJAA/KaZR9jLrabdePLXWvlcOJlrOQE2Zg=
Subject: FAILED: patch "[PATCH] mm/damon/core: do not update stat for core filter rejecting" failed to apply to 6.12-stable tree
To: sj@kernel.org,akpm@linux-foundation.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:40:10 +0100
Message-ID: <2026121610-chance-fifth-37e6@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 3bf51e1c8407258d5560bd0be4d480f26697a6d9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121610-chance-fifth-37e6@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

