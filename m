Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360029;
	b=agciyTwH+XVX2iwVafojKB2lZ4bw7j+Zb14GqrYqWAPIakgOHpRrVepC2yxRZxfZkcq3
	 Fn9VXeHpCGr60ASihet47TdulPzi0dIJBOpCOFbd1TBIxb7sTwOZsPPEDKZKfvmdHEEfO
	 wjL+rpojKNR0xLb0BG8j1tbJ8kWG/i0RptdyYPgeTKH6khF9sN24YDeSnI4fU4IyUaKJq
	 HRRVRtjrclU12EzjVG9EHdiCj9jGNlRg8AEoSGze8RHCbtOlyoKb4/JzHuKHWVdWihmJE
	 nNjDyJR2oZLzl+kSRm0/eZCwysaFXDR4lcGWGHP4SWNNeyTMUOoiz5ntpehdQ2Lb2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QgSvIhHAeEDRPDmYsUtUc9s1cc3HDta1D/Y4VbUKZzg=;
	b=FF0j54atpXa6a2abY+rkc2ClR6KKSIP3nCgPgY9SOoDyZUmCY7dFlaVfHi9ym6VxD9hV
	 7hfDs1mRkcIMd/jNp67KoZsX59+j5h6fZKEXyKHovZkZ3j019xMLqdNIfsm0kQtiyJsSB
	 mpgdzOUYHPeNpomv+reHx1Rw2gi1iYVNtEt45k9jywQvS2LQa7+xUcB/+KF0O/YDdwgMP
	 rqM4RYt5xl4qwK12Ki4oZFBFAp8qlDcss3jWHa2uSJ9zMbshNquPCDDWJ94HGqf3GeJPe
	 kN9PK/GepGuY29WNF/4hQhwDPViJ7sjYMFF6YqDDFq/qhkEEnkfQpwt/ml7T2EIIuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcKqFFoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC2D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcKqFFoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A149D1F00936;
	Tue, 15 Dec 2026 18:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360029;
	bh=QgSvIhHAeEDRPDmYsUtUc9s1cc3HDta1D/Y4VbUKZzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jcKqFFoVhHIB15nn34gCrvgCsGkuT3tXRTz7BNalTqnAbNhTW6X+XCiTFrbB9WvWz
	 FTV5zlFZyynKxzR7uDdzDPgpFueHFpHyDbu3zZ6F+33MAEyr9enMNFWcYGqiIXAJCF
	 Jv4EldywCstsb75xVa9ADUmhKOqunvfZ1SIz+rsPMIMklj2jOsGG0tK1kZ08xaGKKR
	 ZZhoxJQbtPugPNEslzSrHEU5JexXEPtLgohK3ep6CrGrDdO55jtxNG4Pz40PaNoRrT
	 ueof/sr8DcDL8I+US/DzszifBp74TIlgw0/IGAVMfhIQO9wiRBXM9cJ1blZL3Hqyu+
	 eONUOGF2FFR+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Ling <zhuling0805@qq.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
Date: Tue, 15 Dec 2026 13:40:27 -0500
Message-ID: <20261215184006.1401670-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121529-reflex-parking-fe09@gregkh>
References: <2026121529-reflex-parking-fe09@gregkh>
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

From: Zhu Ling <zhuling0805@qq.com>

[ Upstream commit 0bfb76b7c9274566cbcfe264e376dc18ad405059 ]

can_fill_info() emits IFLA_CAN_BITRATE_MAX with nla_put(), which consumes
space for both the attribute header and its aligned payload. However,
can_get_size() accounts for the payload only. The resulting underestimate
can make filling the netlink response fail with -EMSGSIZE when the skb has
no remaining slack.

Use nla_total_size() to account for the complete attribute.

Fixes: 2290aefa2e90 ("can: dev: Add support for limiting configured bitrate")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/tencent_D1C873B86B0E92011A264B0E196B911D5308@qq.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3924d490-baed-49dc-880a-6fd1163cf08d
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Adjusted context in can_get_size() to match the surrounding data_bitrate_const and can_tdc_get_size() code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/dev/netlink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index efc4d38092560..6590fa2f32d1c 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -436,7 +436,7 @@ static size_t can_get_size(const struct net_device *dev)
 	if (priv->data_bitrate_const)				/* IFLA_CAN_DATA_BITRATE_CONST */
 		size += nla_total_size(sizeof(*priv->data_bitrate_const) *
 				       priv->data_bitrate_const_cnt);
-	size += sizeof(priv->bitrate_max);			/* IFLA_CAN_BITRATE_MAX */
+	size += nla_total_size(sizeof(priv->bitrate_max));	/* IFLA_CAN_BITRATE_MAX */
 	size += can_tdc_get_size(dev);				/* IFLA_CAN_TDC */
 	size += can_ctrlmode_ext_get_size();			/* IFLA_CAN_CTRLMODE_EXT */
 
-- 
2.53.0

