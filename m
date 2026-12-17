Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536927;
	b=Yd+RHXT5xpokjVdEbj28hiUSjHFhoKSHmBypohp6Lj090Aw550CHUN8qL0qsBiyto/wN
	 ZOSOyAzivgXabuOCN2ikeCo4e4LJiNURN0IBzaRuSO6nmpIyz3CwTooFioq3xAYnG8doc
	 vXN6s0VUo5pap+77DriM7FL41EKHF9oqxpViXsJjZ6WjoG6y3jakFM9cq02jgz1Gr+vtb
	 jvgXKF1SUHlIhHiN48NjlQNmgf1tjGyPEricdOFOJy0JJcoRFbmOujuNb2TfBirnkcgd/
	 BqEbStnu+eu9j7o7NhxyUtf6izqLBejy9wj3jyivrx9FWUVqs2g6BOe+iP9M3VFJzcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VBWSndQxqnk0RJXZAk2lUEp6Nrk9vuUrmqyTmiUO+F4=;
	b=Q1iaViYhIClAoUuvWxj7K6y8GHipTAGg6Ll1C9OL0Nh9E3g5ZnrVlGSV55ir0b7JLZ+f
	 Zyr1TXjXJuyMytvIEam3DNuojJKh7R2GSPLOUnjBqtorEpKClTl6IU2GEJZZB1C9o1uhh
	 PAgjWB4nswZwV5wOHyEcxvHMuLrOCiQ63DCYFMrhXm0FdOtsHmtd01KJ8NGu2E0gOq7Gc
	 XhPI8Ezit16NON6WC87U/tOMUG0aUIpXhsk/+j3NPpdW5w3eYyv9u1dhWPKtfChc/Cr9C
	 UmfRmed5t0CF3FlLl8M8Rk9QzxQjVK34hstsq5PIXXBZ4obYyN2aeJSL9QAUIQnR3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKmMjNhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA8D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKmMjNhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB9D1F000DC;
	Thu, 17 Dec 2026 19:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536927;
	bh=VBWSndQxqnk0RJXZAk2lUEp6Nrk9vuUrmqyTmiUO+F4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKmMjNhu9Ks4m/2koSNfcy/QqX2A8cjjO0/1zh/f96LOC+VPp4frbJOKj3mcrQ1E1
	 zrMkPpkv3BNOocAiMOqsTslLPXkbOG2TOAKP4b4vlpy/GOOqFn7MF+UdHL51SaxZvl
	 Yx1W0ggErf8f9X/Z+rtmidP4IWsjpOIcTB2U2mR6FI/4t/kPfqRC+Jh3tN3a2+90H1
	 b/wE30+dGT5Qr6FpcCrGoOTrQHRM0TdWkVSonwc0LputIPUjit0fiepq7yh1VZ+Lr/
	 SbWCITPcf4dbne7otHJF5saOIMnhONGniI/FV1PTh+gVQFPD+Soy/YHFl3MxA+/5E4
	 WScVQ3ZCjpUCw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Yiming Qian <yimingqian591@gmail.com>,
	Geliang Tang <geliang@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
Date: Thu, 17 Dec 2026 14:48:45 -0500
Message-ID: <20261217194818.3948439-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-frostbite-bleep-b533@gregkh>
References: <2026121618-frostbite-bleep-b533@gregkh>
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

From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>

[ Upstream commit 0311dc00b4c1c69373b2051cdf952821e1e16af9 ]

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
[ sashal: Applied the change in fill_local_addresses_vec() because fill_local_addresses_vec_c_flag() had not yet been extracted. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/pm_netlink.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm_netlink.c b/net/mptcp/pm_netlink.c
index 81d78a5121fb1..8dc3d15031f88 100644
--- a/net/mptcp/pm_netlink.c
+++ b/net/mptcp/pm_netlink.c
@@ -783,17 +783,19 @@ static unsigned int fill_local_addresses_vec(struct mptcp_sock *msk,
 
 			__clear_bit(local.addr.id, msk->pm.id_avail_bitmap);
 
-			if (!mptcp_pm_addr_families_match(sk, &local.addr,
-							  remote))
-				continue;
-
 			if (mptcp_addresses_equal(&local.addr, &mpc_addr,
 						  local.addr.port))
 				continue;
 
+			/* Increment before checking families, similar to non C-flag */
+			msk->pm.local_addr_used++;
+
+			if (!mptcp_pm_addr_families_match(sk, &local.addr,
+							  remote))
+				continue;
+
 			addrs[i] = local.addr;
 
-			msk->pm.local_addr_used++;
 			msk->pm.subflows++;
 			i++;
 		}
-- 
2.53.0

