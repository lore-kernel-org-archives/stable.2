Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808313;
	b=K0nRBRMAxDlBivPpuzYePv8cL3pJttYow/e2WMc0Fd0QsPlFEpOw3eqHQ2quehh9/64d
	 ipVQr2MIfqCTVD/k4iP75mu31LDyeVuCKANqaqHj0tM70X6oZWt4MeUOuYuKorhnWfUoZ
	 D00n+v6mm/E2UlLsZlzxshCzSvtLltOhOBFDNzx+JzmOEw2Yjth1vQg01G6CkgFk6eCQw
	 oqRAvxwQGrMxHkqwA4qjlYqexw1p8SpRXW6KrLfagmI+DVrmMtFDhOPWxNrOLDN9grJKM
	 DeFiAlOlPZTsHjFNhqeceFjQpgaM1IK8EzkI97aPZFzatl9JpKvGVJwmF0nOSIqyGlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pE1pN1Ddy1H0t8wEYOjEX+8nqaSENkg5OPUduV2Cpao=;
	b=41HQrhGkW+HcktADK6IupCZE72p1WaXgnR2/YQOlsvcNnFcgFzMD9+Dbd5f1OZ7qZHVk
	 1vMFplO89gTAPQFN25gwR0HFvyhdCUVO92Rf/ITZWWCbyACYkY0SLkjOLPMFgVRuycVh4
	 KipG2cRRvJfKxdwIDt9nhFIhOnDUiSYAzwWovQIaCczi6g/haRB+WpqsvzMG8awjOqMBO
	 1L1fZjlfQ4k6Tf5bRiovVeJc5KTBOuoUlw3RHaPyaI/tFcPOVQxvutwqBCL5gkVcB20Dl
	 E96izW8YUsXVwCuegH7tO8eW+hbyyZIS0pNSSgQUJ736byKeI9J0AjWCVoCNVesGTsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BobsskqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1193F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BobsskqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD301F000D9;
	Sun, 20 Dec 2026 23:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808312;
	bh=pE1pN1Ddy1H0t8wEYOjEX+8nqaSENkg5OPUduV2Cpao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BobsskqBRnjyU8dP/EWdI8ZldhA0P8elhL/FmqjrsoQAC278dQYjSudPdXcsqBR0V
	 S3ZNZi8+v8oiyxxCP+tvW5Mr97KhXiyAVOixZxjMAK0QJcs1zEi264UrQ6gbO1fiWY
	 6Pi38nE6WYMCq/82+b+AIVezQdZm2yf9ohI4HLFpSK8T5dWnIAowQbcEqTO6ULEIBY
	 2vT2TNPrAdzjhwlCp5vhg4ksNhMgePnh9Z2kkM/ajGF/wYWvp8N+4cNZPnUQ3hxHRv
	 PYP0g6Zeghm2rfz3EhECXNubSxIVj71mXrAh5kQ+LVHJ8hwVFmNQv+YfdypjAPkcx9
	 Iq5U/Trm3YugQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] mptcp: remove MPC && MPJ check
Date: Sun, 20 Dec 2026 18:11:50 -0500
Message-ID: <20261220231143.3316776-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122040-chaos-hurried-4090@gregkh>
References: <2026122040-chaos-hurried-4090@gregkh>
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
index 13e581a176de8..07f456b7da553 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -213,8 +213,6 @@ static int subflow_check_req(struct request_sock *req,
 
 		if (unlikely(listener->pm_listener))
 			return subflow_reset_req_endp(req, skb);
-		if (opt_mp_join)
-			return 0;
 	} else if (opt_mp_join) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINSYNRX);
 
@@ -312,9 +310,6 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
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

