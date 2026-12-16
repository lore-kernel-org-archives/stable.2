Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420763;
	b=kyNzFVgV6koAAMFR1Gb6V+g19zWDNsFrxDTxz0fLvUKg17KP/j3IcILiLTdDjJ7PT+FF
	 uMJWsICga4h6gn2bvoYxk73SJgQwgc837LwPzUcykGWB/8HdtKHiB21ZC4qE9hsNOPykh
	 esJ8BmQ4iki2ijeHeQdpnTmBYICvHPMDvD/RyMKcP35QphowrTJoAw4n8eXGfzlVRl6OF
	 aykg8SVf+lN3IB+E2ND+Uw0tuMpm8oc5zL7t/shpAxtDjAs4tKXVdpicAwkjpTjfarUKa
	 bYTZfPzVL/dqEovPEag4wUTS9JPAcNH6RjwZXfMkjKjz5/WWxnJkklj9o70HNhaHggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420763;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wXbS8jHYJHEq0Xv/cxu6eZNtj4OXBaSvaVgM2QNC9n4=;
	b=YPXcOk/3/5JjDcG+9RG01+bbAjGyurHf5/i2j8XoZ8Z/PyCsl+11lEx2uKKcxcQ6sGYf
	 3HVlPVddRT9UhL0+EFBfbW/a0vcFoHw2I7LKLp+s8vVnejx34pJNt+h2ZmLbdIJjs/RVZ
	 q2Qtfec+1oVo7jpdIJFCp3Myw2tSjIQ867Wqo97ewgivOHdqeMVvQrL+7lsI67itX6GTV
	 BWparzmUGyBXvT4zt5UTkojV9VoCdE0E9nEk//Pe6cxOT9he/4Pr8FkbvwawW5Z0GQ+BC
	 3cIL3NlQRflucK63RqgqSixA0TVLrZcFL3DB4vllATRkzMidM2XbgFVb2u3u5H1z8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWBPybv0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA1E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWBPybv0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702391F01562;
	Wed, 16 Dec 2026 11:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420763;
	bh=wXbS8jHYJHEq0Xv/cxu6eZNtj4OXBaSvaVgM2QNC9n4=;
	h=Subject:To:Cc:From:Date;
	b=jWBPybv0QO4AFBNefdxpcYcVE0urDCjC9hs2JUxcOyIwaIF6+QinPxGGlJrX81qsU
	 Vc1o6QEI5ZWrm4ZjQcSXsD+nSPOfcGX8t3K6llcSAJb2ZwhtjJ6NCVCNaLZL26yQB1
	 4NTHU9Ebl0k9N5e7d/WlpgdIgSjnPvJVqpQ49ZsU=
Subject: FAILED: patch "[PATCH] mptcp: pm: kernel: c-flag: keep local_addr_used in sync" failed to apply to 6.1-stable tree
To: matttbe@kernel.org,geliang@kernel.org,pabeni@redhat.com,yimingqian591@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:57:18 +0100
Message-ID: <2026121618-ember-statue-79b9@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 0311dc00b4c1c69373b2051cdf952821e1e16af9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121618-ember-statue-79b9@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0311dc00b4c1c69373b2051cdf952821e1e16af9 Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 2 Dec 2026 22:29:31 +0100
Subject: [PATCH] mptcp: pm: kernel: c-flag: keep local_addr_used in sync

The ID was marked as used before incrementing local_addr_used counter
when the families were not matching.

Marking endpoints as used while they are not can have an impact on the
local_addr_used counter when endpoints not linked to the initial subflow
are removed -- CAP_NET_ADMIN is required -- and active connections have
such badly marked endpoints. In this case, the local counter will be
decremented while it shouldn't. If the counter was already at 0, this
warning will be emitted:

  WARNING: net/mptcp/pm_kernel.c:1080 at __mark_subflow_endp_available+0x46/0x50, CPU#0: a.out/149
  RIP: 0010:__mark_subflow_endp_available (net/mptcp/pm_kernel.c:1080 (discriminator 2) net/mptcp/pm_kernel.c:1076 (discriminator 2))
  Call Trace:
   mptcp_pm_nl_del_addr_doit (net/mptcp/pm_kernel.c:1112 net/mptcp/pm_kernel.c:1227)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)

The fix is easy: increment local_addr_used similar to what is done in
mptcp_pm_create_subflow_or_signal_addr() for the non C-flag case.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Cc: stable@vger.kernel.org
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://lore.kernel.org/20261006114409.117190-1-yimingqian591@gmail.com
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-1-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index f7396628490e..d465524902f0 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -584,13 +584,15 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *msk,
 
 		__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
 
-		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
-			continue;
-
 		if (local->addr.id == msk->mpc_endpoint_id)
 			continue;
 
+		/* Increment before checking families, similar to non C-flag */
 		msk->pm.local_addr_used++;
+
+		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
+			continue;
+
 		msk->pm.extra_subflows++;
 		i++;
 

