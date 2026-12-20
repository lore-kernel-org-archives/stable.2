Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807453;
	b=E4a26fnqGIdCFHgDevkDBUNIqmVMGBMGWJF7x8fo0kVwE83y8ztDSaB3auJlfjDfD83k
	 eSh7xi/bEhfMNLg5Kod2xEyxQ7Q3B6szzLPl+psf04LJ4Jmq5tcClzyAh6gAsSwecBWZL
	 ZzgOuzdSJbAqmFPKbdI4GxkLxdZ/reB7Z7xXcPxRME48tYjW15mKFPjQt5nsTxpx76Ynt
	 +P3GFReaeis0o6b9d0TUyLE9hSbOwr7ryPG+3ErYhIftbbsPb7JcmXxPFAh3z2EdjF8vx
	 ThNrPXFd7TPk+gFXYuBBMChHckxDNiM6cWpe0GWuWa94V4MIc5zpujFqFtKv8R25l4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QA4S2P53SLsZDU9Kgre3nmjxHDwbiWzCfv6y8UuWB6w=;
	b=Hx9KukwvflxIZTCIUUSNMnA9V1YHVbHMNJhTNJbw3vOVlJPtSK0FDnAJ0HS1Czy6S1tj
	 rMv+7wRTAavxz+XBAQuduz9tKooCL6PZb0mEj8YYJl6NEYsb0xKoJg+81k/7G9VS1rRiV
	 Leazt0zTIvLM/4oOQkFhNu0PNLHWPrV8gochrLLHb0HXkMT2E0S0NwMVOY43YQM9ULYX8
	 v44JBs/YxmdKGh4uYSWFiANJkExqMw7TqXB9zb8FE3Kyi6csTN5hJ7pT5eQMOS/Dv3NnB
	 lnASMpYh6i+mUMSM2xLzWHABgJMDf2vbXxXKWBd1BSHxLpt7sPUHotoxjSzK806iUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3XcNa0V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17118606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3XcNa0V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B99F1F000D9;
	Sun, 20 Dec 2026 22:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807452;
	bh=QA4S2P53SLsZDU9Kgre3nmjxHDwbiWzCfv6y8UuWB6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b3XcNa0V0tmtNULBrQBXbi4UFh9POeXq9W3BHHHuNrkAGGpuqpHhjh7P8pbS2WLtI
	 8jgUWXC61qODJ73EXqyDU0KFZWw4JwJJCLJkNYpTEVnF5QdfnQJgU4XuPDb1RIkKN8
	 3wJ9W+B/eFH4LIcTg1N/E5ilb4fZ5/fPrYI9QLoayUU4G8HGwxtvB7DNJ+vEyCr2R2
	 YXNmgb25DAFNYVqKYpFzD2s/huoEhWHe/Xr08YF2oC8XDU6ufxPGBGb2Ef9bJ2cGao
	 Nx2hz3crXaTKKeljAVvNJtiLTUcss3gLfog+459Kd4kWKcKyfglpmcN+EiHPPOX8FT
	 K8YzFYiQXIMFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] mptcp: remove MPC && MPJ check
Date: Sun, 20 Dec 2026 17:57:30 -0500
Message-ID: <20261220225703.3008677-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122038-bundle-anointer-5ce0@gregkh>
References: <2026122038-bundle-anointer-5ce0@gregkh>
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

[ Upstream commit 900e6d80548e69be7ffd358122790fbaa458a9b4 ]

After the parent commit ("mptcp: avoid combining some incoming
suboptions"), the parsing step no longer allow to have both the
MP_CAPABLE and MP_JOIN suboptions set together.

These chunks are now unreachable, these checks can then be removed.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260803-net-mptcp-misc-fixes-7-2-rc6-v2-3-b8f496d71664@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 7655122a008a ("mptcp: drop non-MP_JOIN cookie ACKs on PM listeners")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index aa381ab38107d..a60af210345f6 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -212,8 +212,6 @@ static int subflow_check_req(struct request_sock *req,
 
 		if (unlikely(listener->pm_listener))
 			return subflow_reset_req_endp(req, skb);
-		if (opt_mp_join)
-			return 0;
 	} else if (opt_mp_join) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINSYNRX);
 
@@ -315,9 +313,6 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
-	if (opt_mp_capable && opt_mp_join)
-		return -EINVAL;
-
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;
-- 
2.53.0

