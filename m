Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629866;
	b=XU3Esu0nitltIusBZABJIHUsEV5gV3T9b7ta1O2upqlp8pDqiGkg8sbNnSa+L23WWtBw
	 OmYOw+/+z5Zam2ZLLIWf4CQpCp70rjpPAdkqppFWSJBBHTOabyuBuoz3v+DYO+hXkkWtj
	 bCnuH9zFCT4i1vFNGrhzO5O1NxmRPSip7DSjx8ho3o4c907wSYwLiMo6xvyJQxj29rTD+
	 jnzTpU7ws62/N1xthwJhT8tJwUn+8PBUIfjgOnDi9OrDD6IYMjPryP4GIUO+tc0J+4kpY
	 nsQO+7U+X7VDOODDP8Ew0nMluZWY1b9QG0B06dQjO+EKCTqqEnejX/TglT99rA9cgNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629866;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4iB1FbKUdQ+5PTz7ZF6N/ZAC79l7YrcvumRj8cMnq78=;
	b=KfHyjFav0A7IcgQ2Og0GmAqiWnZbJxNOq5NQUcoWUS4cOxhUgtBEVyIIYZnPgo1TIffC
	 4trjojXesNTTDIccdCNoJgLw50DzA4PDkueiRKPMf0v7J2BjQ16tuNOx0Raz/SKvq8Xmx
	 zvj8zXQ7/EAf43kW9vwZfhq7pHOkf/30n0Y0i4oiJu+NFskmnVDPwYPz+17HG/uYhJoMZ
	 Pw/m9wp0RCVBKRMlj9Hx9HZVesdBVNVN6ScicsIgDPnc6uvd+IkTZWGuem0fzM5tHK0RL
	 fyWb08Z6TKPNtnCPMDRYVrpFaoa74TW+2pCBgvY2y2BhWkFJ6C/LcMUatjmLTKzubrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdbGXJ1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E940606A68B;
	Wed, 30 Dec 2026 11:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdbGXJ1C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798629865;
	b=RTFnb0K33aoJhyhgACMFI9pe86d6Uev2xo3TcDODuZJWrTOe5D8Gdrh/eKFWl1gxqgR2
	 GW9p2zkLIzdNBPI1ZESpN8rLPk9myo/bRZJ/29K3BBO16v1pkThS1FPLdlLi2+MBWV9VB
	 ZMkvjeRuFn32le8LBzxubnexaI0ceyPCd72gwcB1+vWnWpxOcwH6Kb/m3XOjibhlImxIu
	 OW1Z9mds8h0LrdVF7ytZGbLKTGWAKCX85i55d6hiBd6FP6SIxn9kFENypFVldDP9Fr0Nx
	 569ZwNp6iYWmZadZ6EEwAW7UAaQ9x4pG75p7cSP0CgwFyueoB9dZnGIDkC92Y2bbsTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629865;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4iB1FbKUdQ+5PTz7ZF6N/ZAC79l7YrcvumRj8cMnq78=;
	b=JdEpmP3qF+vQ4GGDIAV29Fg61W/amECrEV0ZdyNqAv9v2l4FuC4fDQjYiG9WrAi1y6+/
	 wQ1ZAUBxZqnocuxlV17uM2BHzVOOqpjKWmP+KNQa31Xnq8LBzqKuG/VWkJi5c3y+aarIH
	 WhHmByXlgA/UiG7QMGJJ4ZaLj2Ib2Eas7Jl+Use9AZolrMageODpXjA/FofcmueeXewkM
	 QyGhc/St8cAZQ9NXOvU3vQhTZGRhtWz1tYJgTUC8QmnQz4vLeM2NxSXJ2+Vc7T9pM7Mj4
	 ZMfVdnimcvBDUX1DQI1R7QAGksQHCNY53XLsg4clgo2Z8+fBRvoHu9qeDJFQwJpkmLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7AB41F000D9;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629865;
	bh=4iB1FbKUdQ+5PTz7ZF6N/ZAC79l7YrcvumRj8cMnq78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PdbGXJ1CiKU3FwhMtGWdfqA+fkY9JdZcszF2vnW8tIS5ut/Bu1RY24JavNaYj8R/t
	 +UXZnUSiJ9TN+QSaqiPEisjpLiHiQ7z0aD//mEIXjBrM7P1/HpUlyPvLDuK01asSfT
	 5cxN7pmj+gJyfZkm6ZgFO2Rw11fV376UxaDI4J9fViWITu9h8hnNYIJg2A72sBQKP7
	 c/JsCXokKGsG0AfdBjB+migwvN8sZeqWcHdNQ+tAhTPNO32giNYVu4RcOinNwdgh/O
	 8n7pHvyGVkQ4RPrty4HW85dX4FQQYe+WwoSbaGZKVU45qc2W6YrywXhs8ycp/ZJcUY
	 UCZtF0NolX3lA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3081B58AD3;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Wed, 30 Dec 2026 12:24:25 +0100
Subject: [PATCH v3 4/5] media: iris: refuse decoder and encoder commands
 after a session error
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-iris-gen1-seq-unchanged-v3-4-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Alexandre Rapaille <alexandre@rapaille.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798629862; l=1475;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=WvS2SIleRcTNTXxJnv8c+itgv+dsLruGSYZua3U9N54=;
 b=iFbBzbN53UVE4iZ9BwQs9yrpEWg7h0UxIeEqGoIcz1RNAcvZfA1VugPs2P+Aas0C5fXJW1VPj
 dx+FrtQTxrQBI0hiJdIcFCknFuQ8r83g8XIFxemCXQn6FBTMLRJqvTD
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

After a session error, V4L2_DEC_CMD_STOP returned 0 but the LAST buffer
never came, so the client waited forever. V4L2_DEC_CMD_START can't resume
a broken session either.

Refuse the commands in the error state.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>

---
Dmitry Baryshkov's series has the same change and was posted first
(13/26). It is here so that this series works without his. If his goes in
first, I'll rebase and drop it.

Link: https://lore.kernel.org/r/20261218-iris-gen1-fixes-v2-13-5eaaf1d8b652@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index dbf17faff29d..ee62947c2b36 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -267,6 +267,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->state == IRIS_INST_ERROR)
+		return false;
+
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
 		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
 			if (iris_drc_pending(inst) || iris_drain_pending(inst))

-- 
2.43.0


