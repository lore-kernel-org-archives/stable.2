Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892428;
	b=lcIzjTorhDmDRKTDTArwfHI1+cT0oliGHcXaNBPVOQJItgC8DAO++8htKHJcMpWlG2SF
	 VGmiFyHbFPYkJS6eshdSL5NiTpYE4G0rdkifYCeEvZlgVAbYj5zzcmmMjVhXjizroQJjX
	 f0gIYvoeokudFExezi0891GtDoX97GZDg0DzUckfQLsygMMrIWoIlzelkhlChebdLVkwb
	 qLXoD2QLkX7J14+0SkreT2rixErEsZ6IWfgCPisPmiBhXRAwx09MBZGeCrhO5v/Zqy68q
	 UrYC3W/qhe5PwqQDT7YJxbvEz0cKAE69mqf/e0jyL8P/G1XihZkcjFB77dbbxavO8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892428;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=btCOLh7pP0mJrKV4OaLAYmoOVe3n4srmKQ+CFXb4N+o=;
	b=ADeEPZs0iHrP3qebruFkxJlLE4eCzc89pk11G+dnBpl08xvA/b8Yl4OvdPIkrtnk3/P3
	 ETKDJ2KHiEM50DS7TdrtMRyjMjuj60qdCbb/Ufy+inIbSDt85SBMnPZIv7N7XSyLlKNal
	 91o7n9DkIvg/cZMjTKkABmf16AmATk0ZJl+MPD5dT5IlJ/5jpUlyQuAj1xkZoQ01qw7EL
	 oj1qjVXFi6m/w8CTh9gs1A8ZCzeZrL/ICphs9nwCABtU0c/+NKNOBRBG4jnBiXr2wMYh7
	 5EwHYll7FDpT7jGlGHVgqczctDD9g0SzhylM3CJ8Uuvsqpjs8VhlrOijr4i6hPZGJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgaKXjvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87242606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgaKXjvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4FE1F0092B;
	Thu, 10 Dec 2026 08:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796892428;
	bh=btCOLh7pP0mJrKV4OaLAYmoOVe3n4srmKQ+CFXb4N+o=;
	h=Subject:To:Cc:From:Date;
	b=wgaKXjvW5x23xK4GnwG4t86Se4y041uK61FhjOAVYXCBP4vk66WzffmM6Of0ytfrc
	 CRfFFGNTtouDT1EBslBOyB2FTlerQ0LvpqatCIOkwXCg+OwsqRtzGMy9sxP7+ScqpQ
	 rPxuJ9kNMjgu+9wG54z1t8DPBmPfsM1IZWi8861o=
Subject: FAILED: patch "[PATCH] mm/damon/core: fix damos_walk() hang with zero watermarks" failed to apply to 6.18-stable tree
To: evanfengff@gmail.com,akpm@linux-foundation.org,devnexen@gmail.com,sj@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 09:47:05 +0100
Message-ID: <2026121005-tint-possum-62ac@gregkh>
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
git cherry-pick -x c66912d6e0beb291786154849f4ab69901d1e607
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121005-tint-possum-62ac@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c66912d6e0beb291786154849f4ab69901d1e607 Mon Sep 17 00:00:00 2001
From: Yifan Feng <evanfengff@gmail.com>
Date: Mon, 23 Nov 2026 07:00:47 -0800
Subject: [PATCH] mm/damon/core: fix damos_walk() hang with zero watermarks
 interval

kdamond_wait_activation() cancels damos_walk() requests while all
schemes are deactivated by their watermarks.  But it returns without
waiting when the watermarks check interval of a deactivated scheme is
zero, which is the default of the DAMON sysfs interface.  The kdamond
main loop then runs with all schemes deactivated.

In that state, kdamond_apply_schemes() finds no scheme to apply and
returns before it calls damos_walk_complete().  The walk request is
neither completed nor cancelled, so damos_walk() waits until the
watermarks activate a scheme again, possibly forever.

For example, with a scheme that has the free_mem_rate metric, zero
interval_us and a high watermark below the current free memory rate,
writing update_schemes_tried_regions to the kdamond state file never
returns and cannot be killed.  The writer holds damon_sysfs_lock, so all
other DAMON sysfs writes including "off" fail with -EBUSY meanwhile.

Cancel the walk request in kdamond_apply_schemes() when no scheme is
activated, as kdamond_wait_activation() does for a non-zero interval.

Link: https://patch.msgid.link/20261123150049.81317-3-sj@kernel.org
Link: https://lore.kernel.org/20261121025626.75981-1-evanfengff@gmail.com
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.14.x

 mm/damon/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index b8678a53b0a9..2748f9199924 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3492,9 +3492,13 @@ static noinline_for_stack void kdamond_apply_schemes(struct damon_ctx *c)
 	struct damon_target *t;
 	struct damos *s;
 	bool has_schemes_to_apply = false;
+	bool has_activated_schemes = false;
 	unsigned long max_region_sz;
 
 	damon_for_each_scheme(s, c) {
+		if (s->wmarks.activated)
+			has_activated_schemes = true;
+
 		if (time_before(c->passed_sample_intervals, s->next_apply_sis))
 			continue;
 
@@ -3506,8 +3510,12 @@ static noinline_for_stack void kdamond_apply_schemes(struct damon_ctx *c)
 		damos_adjust_quota(c, s);
 	}
 
-	if (!has_schemes_to_apply)
+	if (!has_schemes_to_apply) {
+		/* The walk cannot be completed while no scheme is activated */
+		if (!has_activated_schemes)
+			damos_walk_cancel(c);
 		return;
+	}
 
 	max_region_sz = damon_region_sz_limit(c);
 	mutex_lock(&c->walk_control_lock);

