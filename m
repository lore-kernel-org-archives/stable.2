Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649530;
	b=sRyLjMV0qwhNH1trYdkTKRDC6cPBfJziAr87xF5gnBhTDLA8HMa4EYXcsNlxi/pOcEip
	 v3Rhyvs8jx5L2oR61t+zudWPyX/RcSFy8oUQghqZSvGdm8AyOx3aBn6cpbHE+xxWIfGTB
	 RgnNMW7bwCB2DaH8DLHw02Gpc35Ey5PyymkbaX35kns4xSMoMhdCWh3SF7cXsjjgClOx1
	 m/l9A7hj9cWPwoGTll7gGkwY5C7/4M4LmBI0cWoaurvlRnNHanFrxS3YoDqdsErMBGkza
	 rF9Oz60Dk28P9kA1vQVYLLlaZ/GAAd2DBdJnAYc51+HhJo3snWCiLfZJa/pKtaPfflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649530;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pkCM0SOkUycIPDswi4jZ+HfgkxpWj+ChN0++53rDms4=;
	b=N2zbeFn/jwFL6H7a2bzEk9xnmW7PLhhc/w+AcZBaBVZYMwqetC7MsZvzTVvsllGXHd3O
	 NaC/8892NeXMYl91455Rzc0lxWlkS3yvplg/qYO1pJXYgMavLCvfxBUuyC7AtQRXLkQ7A
	 diXxtkdbVsZyc+e+WmTs6l1CsixbT3TPK4IZWHbFn289vx7WnTQLX36TtrSm7TPOq+1uC
	 WlgZAd4R7KUUo5IM/AV/kq+kT4Y9BI3+r/a8B3zMM6pvGsFCaMJM0hDVwUx1bt6iUn7YT
	 mFDPqM1mwfTJmjOtd1Wg/g2Q9qlEuHMU0wq5HfFvHmkkSopOtFPiOdmAVKlEWb9Y8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsatcRCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BA7606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsatcRCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE281F00936;
	Mon,  7 Dec 2026 13:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649529;
	bh=pkCM0SOkUycIPDswi4jZ+HfgkxpWj+ChN0++53rDms4=;
	h=Subject:To:Cc:From:Date;
	b=zsatcRCRs8EFDN1ozNpbqMP/Gxz7q/vfwH3xJKdOpcBZ/eUoo5AXPf+zZLG4R3nyK
	 5xEYAYkGPLjDK5BYGm1kV1e59BAjwu/smbBdZwfKIya+DS9bTMfCi+BgLd9LFPSG6c
	 P5+I0YAlBFousLj2FlZHixikU0ccLAzY5aOjZxz4=
Subject: FAILED: patch "[PATCH] memcg: flush nr_charged_bytes when the obj stock trylock" failed to apply to 6.18-stable tree
To: shakeel.butt@linux.dev,akpm@linux-foundation.org,david@kernel.org,hannes@cmpxchg.org,harry@kernel.org,mason@kernel.org,mhocko@kernel.org,muchun.song@linux.dev,roman.gushchin@linux.dev,stable@vger.kernel.org,vbabka@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:18:47 +0900
Message-ID: <2026120747-issuing-theme-d08d@gregkh>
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
git cherry-pick -x 391f7207cb876b1f68368f2f7aed5abfb242a5ea
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120747-issuing-theme-d08d@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 391f7207cb876b1f68368f2f7aed5abfb242a5ea Mon Sep 17 00:00:00 2001
From: Shakeel Butt <shakeel.butt@linux.dev>
Date: Wed, 11 Nov 2026 17:32:20 -0800
Subject: [PATCH] memcg: flush nr_charged_bytes when the obj stock trylock
 fails

When interrupt code, such as an RCU callback in softirq, runs on top of a
task that holds the obj stock lock, its trylock fails and the bytes go to
objcg->nr_charged_bytes.  Nothing empties that counter while every CPU
using the objcg keeps it in its stock, so it can grow without limit.

Users see memory.current and the "kernel" field of memory.stat keep
growing while the cgroup's real usage does not.  With memory.high or
memory.max set, the cgroup is reclaimed, throttled or even OOM-killed for
memory it does not use.  The counter is 32-bit, so after 4 GiB it wraps,
and those 4 GiB stay charged to the cgroup and its ancestors until reboot,
even after the cgroup is removed.

Fix it by uncharging the whole pages in nr_charged_bytes whenever the
trylock fails.

Link: https://patch.msgid.link/20261112013220.4064478-1-shakeel.butt@linux.dev
Fixes: 200577f69f29 ("memcg: objcg stock trylock without irq disabling")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index cb7cfae9ce5a..afbb638e7e1c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3532,6 +3532,8 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 	int i, slot = -1, empty_slot = -1;
 
 	if (!stock) {
+		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		nr_pages = nr_bytes >> PAGE_SHIFT;
 		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
 		atomic_add(nr_bytes, &objcg->nr_charged_bytes);

