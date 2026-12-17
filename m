Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536516;
	b=1YOVxD+qssNR798NCYuYz7E1gwWx0CNW1NwGk+lbDMOkcJO5g6mrEKsMtr+mYg/ejaOr
	 0Qrwt6//3bduavtxt6NMxHYX7qIs3RRZ8iPAcCQEa97A59FWKkdh6sgTVgQtWrxvcoz1r
	 RU3IspXLrafmsfw9T0zPA8v9uu3Jeia9IQB36i6peXSYyLHk/ZKIYOYOHe08B1EKuuyK7
	 31DkZ1G3VpZ0uvTnfd5ySQTCKQRp4V7xzAw4reo0ZU/8dK1P/yH9e0+dDQD4ooluqqTbv
	 rGEcEXNH+ARfIggifnV/o7/g3tX2juYzN8Dul4WKdHEqkvWbgurEQMkIMH+PRU89VeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IUATz1dkewo7k8QuAexmnFOiWQz2dmRGvGbxklion2s=;
	b=meCrNnNJ7uGDP2kTueljYW9DbTN4Xi6BltPuErTuLIGtMpjZm4G3nO/MYTB/EzZ6I0xM
	 jfPcaRiTWO87RPvyWB1zBsRBvsduNUhN7pupe33XX9ad9fph1OdNMrvhW2bVz77BHWpua
	 KadoKzrTiK/l4UMGiKzM+XNrTqkRmNogeyQtJx6vaindGbw0MwJG26uJivBOon/Hyg/eD
	 DTwb+SxRJClNVmsyAS+eRw4WN0/mRmEhjHLJ9W/sLFA2poZ8K1WNVtSjaQhGrleEL8uXQ
	 xYENdiwJWIzWUfVwGr7Zdx1h/z0FMNXYU+KoUtfaFlcd5AqCbNZG3c6UFW+UmXgPjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euXcXzU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC623606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euXcXzU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1649B1F000D9;
	Thu, 17 Dec 2026 19:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536516;
	bh=IUATz1dkewo7k8QuAexmnFOiWQz2dmRGvGbxklion2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=euXcXzU477sRkIPLwq7M31+olDHzoEScbEx8EBa7hw6vZwxkfKlB73McQrn3lUTyN
	 ehlQpzBEdwPy3ZUuY275lm8QBC/1YgDw9sMyiaEVEIHhQuH6uawWsVhtcGyHVBipYQ
	 OFYDRg1hNBdCLTKT/hpmoOQVfAfrFnoVoLX8MB2iyimX0w73xJ8XjKAVy90Son2eki
	 c3ccbQrDHVAltTqDO38o41SlDDukaPsIlM/t6IycHuwKqkwEZzUUZVCt5L/WZORIk/
	 T5MWasVySG8C9QH5wp4h8j2Y40FYXD2ctpgMFuto/fGbtUkKZO44YNLR3W4rqO3P8t
	 ALLipdn/0ciRA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Yiming Qian <yimingqian591@gmail.com>,
	Geliang Tang <geliang@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
Date: Thu, 17 Dec 2026 14:41:54 -0500
Message-ID: <20261217194134.3919469-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121617-flammable-subzero-e529@gregkh>
References: <2026121617-flammable-subzero-e529@gregkh>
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
[ sashal: Applied the change directly in fill_local_addresses_vec() because fill_local_addresses_vec_c_flag() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/pm_kernel.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 6e51b16f10d97..cc32ac9f3e1e5 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -784,15 +784,17 @@ static unsigned int fill_local_addresses_vec(struct mptcp_sock *msk,
 
 			__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
 
-			if (!mptcp_pm_addr_families_match(sk, &local->addr,
-							  remote))
-				continue;
-
 			if (mptcp_addresses_equal(&local->addr, &mpc_addr,
 						  local->addr.port))
 				continue;
 
+			/* Increment before checking families, similar to non C-flag */
 			msk->pm.local_addr_used++;
+
+			if (!mptcp_pm_addr_families_match(sk, &local->addr,
+							  remote))
+				continue;
+
 			msk->pm.subflows++;
 			i++;
 		}
-- 
2.53.0

