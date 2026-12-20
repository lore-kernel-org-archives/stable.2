Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808523;
	b=f0yqB+dWJqcwqmF7N+3feG/r2R+6TF8UALF/78XI6Ylk1bjSmE9Dpq/cuKyg+l+KGBXO
	 kK/XtjwLXlX4PHsV+ObHGvECkp3vFuIPbkt9ASPABkxHbEVlIQzik9TfNCHBvEz7QbLj6
	 LiopRzo5BaaM9JXTA0CYF383MgGNxR8ZSJjIsqmxB40QZ/PAIvw9+Hh83zuNYePOQrjCl
	 qbVpzVL1cxNQnomMT6DqwZeF0pgt0ApbB/U+APEUtyAhpOjGGeeTtbkfktMx5lziSepUQ
	 ldPeMdo9W5y4TMQoQn++g5UEoxgsJQG2MqqEaoEHcpLraE9Io5PgLNSuXZZ+2LvV1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IQjtdpaF6P9hfmJv88faFgheLX5ajpuzhCJBSYE5wwI=;
	b=0Q/ihJOcVBzxtfQIRkVR5dWxdW2c0qLfHmCB7quivnWb+vaXFNGkZ45w8L+XL4WmMplJ
	 TRInkspUsbAGRGU80KUVvi8T5imbwfSISLxDF2Xz4OCI6YOHmcYd1DhkqvAbeZylh2Bpn
	 Go8mfpt376uR1/r2UBoXWRGS2yHETffh1+R0BVthzWhYaQ+3Mp6DmWHAYBTtreBKGh4lR
	 Ih3qHSWBZDtturMZTqybjlOsT3sesNHMxwg4og6dkjxZ0NhcG/Tr6zu+LZ0ayVaAoMEni
	 K3UUG7HBgJlTtVOj1xROs9kbZekuWe9sLtygRqyN95O75uTyHnQQIFP1dL/Y0GE218g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwkyE68V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7576F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwkyE68V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6C941F000D9;
	Sun, 20 Dec 2026 23:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808523;
	bh=IQjtdpaF6P9hfmJv88faFgheLX5ajpuzhCJBSYE5wwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PwkyE68Veq1G3iQQo7ymLqwC3Zty5LsJWff+lMGxajCi5HfSW7Oj5wuMzszYBQnJM
	 CNyiVPQ4940zoEloMddMQCkvbsfE2qzBHa/Zj0AcdAfLz/ERrCTLoAwwqnHcvUpFvy
	 XEHuzKtrHarQ6M3WeZCJsklY+Q3ov/QAzgckpkAMTOeQZbRmLwOaSaToFj8BxB4S4L
	 9/iEa+3QZzluQ7xQah4kGyiqOGESdkbIFqjON0SNpbFT9IcbCq3oLdriAH1qnq2fRv
	 VHM4yKKpZqzXc6wUG+E6yv0rzofseSoGt7ixZIXITWHu0W11bzBOmcTeleczoptu+i
	 Ycv06FTbmSWSg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] mptcp: remove MPC && MPJ check
Date: Sun, 20 Dec 2026 18:15:20 -0500
Message-ID: <20261220231513.3350505-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122041-enlighten-garlic-e8ac@gregkh>
References: <2026122041-enlighten-garlic-e8ac@gregkh>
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
index 444766e62abca..f10c8704eb0b9 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -212,8 +212,6 @@ static int subflow_check_req(struct request_sock *req,
 
 		if (unlikely(listener->pm_listener))
 			return subflow_reset_req_endp(req, skb);
-		if (opt_mp_join)
-			return 0;
 	} else if (opt_mp_join) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINSYNRX);
 
@@ -311,9 +309,6 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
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

