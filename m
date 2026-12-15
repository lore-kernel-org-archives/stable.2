Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359861;
	b=e+1GEELLM705Nf7ouUKSY9SiUeVzvETeV1LLlq1YU6nQVyjtHBSZnAj3hfOMgt/XHU5Y
	 ZjEUR5pYdo39WaZSEhKMC/Ukveb6vBVwSaK6VaBS4BL9en0ghMUJxqEj9V+Bx9Y/sSYsy
	 ZY5jYfqXb4g1SMKvrooLDJcCMI+a7UNrmiGqwQYJ7IiwcVRkZOcLQXNzSAU+HbHI8G6pc
	 uMalIEgnpRcknY/ACn4G3tS7ZIPoPrvvA/H47f0AXbtlh4HOvN2xJKD2txLU+ML9z8PRj
	 a3sAuKFN/LpMIEwTWeKpkyUZA1M4X++c9JxFcItwYx5u3vuC8MEj8J1SwJkSUlVqrQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UElNdMMKZfLR0e8v0HSVTFska00Mou1XXOHn5GdGMjk=;
	b=FRSJ0zA7kKdl34dUat2ymM/69ljZ/qVgjzWw05OW06xfUrcheR5ojCuZDxkoYttFQ6+4
	 ic4CQ01o8jC8RyfxoDVN8i1fCkQWgKDWVw+0jCAREs7MXHdWrVdk9tBPXKFSohMDcf7Kz
	 o7CftPJusCArWstFA3vCc83vhDz4K6bzsDfbrMYDg1VaGasv92I6G8oaCmPuJ0UqNjxyL
	 gKMshozO6BcLi/bBOZyxHbI5VGsCAwhleKU/7BF5UcXz/ujXjfEhVMEo+F5bammmQwciq
	 vFfGX5LWw9ApIf1i5hqXqObvit9DCyYcqjU2cTuF5FVwm3mMEqrK61KNGavGwqaPznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS+jJ7+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE26606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS+jJ7+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849B41F00936;
	Tue, 15 Dec 2026 18:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359861;
	bh=UElNdMMKZfLR0e8v0HSVTFska00Mou1XXOHn5GdGMjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jS+jJ7+4qxw9YrtGJCMM6J/hw5iZSplKZ9ivL6rXPnrSoDOGZ4jcA18erff7HITRt
	 C7kkoRwVLIa6YhQ+WmfMte9dzLfhRCRYlMfGCrsNEpF9n5P97ta/bS+K2ja6uc8YzQ
	 EpQjRpqwwQuhnHGoh+vk/MzmU5YnXmq3HhrkbUa/X2CAcZQ7B7wcpzyByZAh62GYtH
	 H1OoZzORC3yLc6nBEMlxuZuohLtN434rh+OxMgGFlF/nqB7SsE3qjP8QmXi0a8L4/8
	 7Y0rQYM/G47tiiYmWUSP5ZA7Tr4V3cWfI0/YeExSSeF7RDjXnyAOeEZRa0Gs/TkyUt
	 SnLE46o66hATA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Ling <zhuling0805@qq.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
Date: Tue, 15 Dec 2026 13:37:39 -0500
Message-ID: <20261215183720.1380962-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121528-populate-coexist-459c@gregkh>
References: <2026121528-populate-coexist-459c@gregkh>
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
[ sashal: adjusted can_get_size() context for inline data bitrate sizing instead of can_data_bittiming_get_size() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/dev/netlink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index 2b53989e3ceca..71715c7c26756 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -471,7 +471,7 @@ static size_t can_get_size(const struct net_device *dev)
 	if (priv->data_bitrate_const)				/* IFLA_CAN_DATA_BITRATE_CONST */
 		size += nla_total_size(sizeof(*priv->data_bitrate_const) *
 				       priv->data_bitrate_const_cnt);
-	size += sizeof(priv->bitrate_max);			/* IFLA_CAN_BITRATE_MAX */
+	size += nla_total_size(sizeof(priv->bitrate_max));	/* IFLA_CAN_BITRATE_MAX */
 	size += can_tdc_get_size(dev);				/* IFLA_CAN_TDC */
 	size += can_ctrlmode_ext_get_size();			/* IFLA_CAN_CTRLMODE_EXT */
 
-- 
2.53.0

