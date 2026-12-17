Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537275;
	b=B8TkTS+Dh+V6tns4QN6gerxgmf6fYiv31JQwbOWhhbg7r2cB3mmolFL/LPK2b4CDUjRd
	 7vTulDDzrvsTDykGWGZ4/+13If2suden9w14i072IfCXdqMUT5hApMDKwEO453EvqPxrl
	 GJluU10mgtffu2DZt9iPpojZK5tqVbEY1eor0fwhhglFvD6kTwO+hg1ku9BtkU6CJ3OKw
	 bAKcdcpVjuKzPAIGMed1Ha4d+tXena65qh1P3I125Al26kglCL7G6XDYosDSV6pI6j9ji
	 HwqAQk3BeHHNko7Fu9fi1I6AM1Ga8T2QUk75g/mFvWYpzgvCp+bvuROAOjXpowUFYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=apxIrjjLAke1Cgx6Ts/7ZeBEiKoHoS9HJqwz+4hyE4Y=;
	b=hF+M9NosBb6VYjPyjZPkbXmZzCUGAokirQF38tzaE9WWkjeHdw3YaQIjpkS5Qw6sBfki
	 yLEcRtXq0cm37Jq2axE2CJm2eQnck0C2Vi1f7OE3LNa2huhmjRsi5g1rtcaPv791NS/3N
	 OfE+Sh6yUbMtB3gXf8y5yXdMYiqrmhcHfcBV7JkguYw8YRlqElLpAaYNvXs+zw1Sij9/K
	 I9ZLrHC/WezTODrOA14eqvUcEcLw5bOy+6Zvxb3C7LSLaFxwU/LtZS8pLgq5R8I1rp2o1
	 DGMceFx/cAu3n1cli+1gFzJ8NbxobmY1p+aw5Ewa2ePbShjdCIfWIMRXv2O/PKwh8lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3+lyG4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C383606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3+lyG4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CBAA1F000D9;
	Thu, 17 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537275;
	bh=apxIrjjLAke1Cgx6Ts/7ZeBEiKoHoS9HJqwz+4hyE4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a3+lyG4XP7Oc91yoRvpi/u/7NXl3Lx8HB0OBTO39STC/PJPkHeV9Znp9vuG3SymGS
	 YUh35yhkZ3m11a8X0PiiN2ehPtk0Ziw8B79jruBRWA6iFpPjZANBAuzBU7mZ5prsDj
	 8K7qvorjYku65QeeQOQ1tvPdBsIkfIJQUczMtpVtmW7YOtKsFDxBTpjJiIWOLbrFVr
	 HVoBl8ZPA5aACyTCPLVLLCClYvWjI4vdqyyyLrdVDHaiDAG3UIkc+Vbh6iqUIJTPUn
	 xiU+L+Jfpb0uWWzAJRnPJnjd3ZoUwIa0mX/jHff6U96OQp0hn+qAUFe2NDmzwXEep8
	 kzWuLnBAZ64rA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Yiming Qian <yimingqian591@gmail.com>,
	Geliang Tang <geliang@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
Date: Thu, 17 Dec 2026 14:54:32 -0500
Message-ID: <20261217195323.3984034-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-ember-statue-79b9@gregkh>
References: <2026121618-ember-statue-79b9@gregkh>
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
[ sashal: Adapted the change to fill_local_addresses_vec(), which uses local.addr instead of local->addr. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/pm_netlink.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm_netlink.c b/net/mptcp/pm_netlink.c
index a618ebbc42b09..f16f7b65618ec 100644
--- a/net/mptcp/pm_netlink.c
+++ b/net/mptcp/pm_netlink.c
@@ -794,17 +794,19 @@ static unsigned int fill_local_addresses_vec(struct mptcp_sock *msk,
 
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

