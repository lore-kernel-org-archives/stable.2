Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808048;
	b=cZiHwTUeJTTMJJ1rC06BtNswJuHwQb6qrnRs9AaBae8uGhooBUdM3rfNd9xS/TcchaTH
	 WOIcKeI3zZ7Oekkte1NQ0NYYo/sh6BRDNIfsR7TEXTpu+/O0c+2v9Lh/XVC19qRNT3yq4
	 utAk0+qvEm+hlYCn2uYPzQOva3ln0oBNS5QEqshobAHuDUNWVvZIRZBh3MVYhlM1elKhr
	 RXtrMd8FAV7SG4i71CU6S0oGUy5eARpkUstT2nL8eJgHfpVsSmwWUA3W6BzcMdgHHgAWO
	 XS5dsBwR0S9+0Wu3/GXMXzYdedyPYQ5yqdceR4cYNQ+Z3b8lHE6HPNTNM7GV3LnNcLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d0aCsUDgQ8yWAzDCiSovwn903W5DQY/pgQCIIBTIubk=;
	b=OhGktviDrgGgdam5AGmXZjrRiZMyttvcOwc/mWtCucf6EWM/yf4H+nRz9sEVyJZGn+PY
	 Gm1ii7oiOk4v3NGkpg2LBM8fLg/kv0ECwOEfy5Hrn1aWc8sNIzboRYMDwYLXHDB9iKoZU
	 fsHixB93TNjsRv8S5/YhAZSx/KKlbjtrXxntk/cYAK85GyxtQXEqZOg7f986naagw1etI
	 dJJBGt2GGhucY4mEkcDXlePUdU9o59UobHkIsdfRm+EiDyEy+19+szeE2XtBeqWsZV64E
	 wTGJKNbU1LVIP5svAnZFQVTv8QwbCgEY6NgmaR574WOwJ+yMylwpalezORw+9zmDpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILXkUwTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723BE606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILXkUwTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C1A1F000D9;
	Sun, 20 Dec 2026 23:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808048;
	bh=d0aCsUDgQ8yWAzDCiSovwn903W5DQY/pgQCIIBTIubk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ILXkUwTNCaKVH2+pU5KKzavPcNyIdPF7NPTKim2O18ahSstyW1hU7uODHC+0U/XTQ
	 +1SzftcW46NhtBgeLI5JtFTpPgJoIIjfV6CYk9MO2iPTTwPNqGLJ24n3gGYNrZYmXY
	 J4tdJtYuMEZNPMBmV6XMj9mjATm59KR5yLF0uGK7fOOseQTtQiva2L6eMw7STVU1Yc
	 aOWYJ2KIVeLQPKQQfSb/Yj09IEsnDcdO1Sf1q4f137WxdGNxWIbn/FPZe7Ll25AR+j
	 bPbkgbxkTDLnvLhgGB3xOa54jZNmj6CtqS48kcmKx3wmG11zglmZYNtS/j385hpe2K
	 N4MTy/fQLIYfg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] mptcp: remove MPC && MPJ check
Date: Sun, 20 Dec 2026 18:07:25 -0500
Message-ID: <20261220230719.3231233-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122039-equivocal-handwork-84ad@gregkh>
References: <2026122039-equivocal-handwork-84ad@gregkh>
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
index adb20056addbc..5d73159744332 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -212,8 +212,6 @@ static int subflow_check_req(struct request_sock *req,
 
 		if (unlikely(listener->pm_listener))
 			return subflow_reset_req_endp(req, skb);
-		if (opt_mp_join)
-			return 0;
 	} else if (opt_mp_join) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINSYNRX);
 
@@ -314,9 +312,6 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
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

