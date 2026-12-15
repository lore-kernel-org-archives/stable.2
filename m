Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359695;
	b=JnPJTV5TbxUOzs2Awnw6ec2KvqAr+k3YXiuh363b+8muKv3mTWYV+MqOAI89kKR5dXSr
	 D+zmhSTSTQmixOBUmqlVR8cm4YAfSTa3NyZFwx5QdrjjYA/2lu9BgfwVFtWeKpCrqoyiF
	 ly9hS6KNyYl8KQYs7pFy6Q8nCsWZvCffVewXwlpkvEfV8FJ2y4RmLeCZCIjC3bAliaJ0d
	 vob5ZKDIdeDpZYgZaxPdoiarACoWHry1OhlGd9w9WigUJTcuBG9rh6s8So/PNrVOC4x3v
	 pyS0YTq5NRm2u71QZd7eY+G6JKLy2nOGZTnADoO6skW+1UomCUj6SnY1yG3oV2ihizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ndbTgAy3jxoGiK8ip1sZNgG3bC+qW/Kpt8rqSCN7e/4=;
	b=K8LDenGjTObmUA7I+5aVF1UBdUkSn8ygd+59qPwtw0YbD+stgXzC0rocQHP4Te6OQINp
	 KihpkbaCys8ZLFK7aDR5jJotL64sbm3aCkv8MttI3kRzYiLm9M4Sr5vV9ZtcqFMTOXWhE
	 HYHKerKaIjQLq9Enjjb/33IYyZWC+lFCSUSGQR+jcTVq6Fd0pD2uO6EWRmwIG68iee9KW
	 FQIw+HUHHDZQsSyBDkltRKMHINi50Fi2vhcOTSAfJStbHdesoJ0vU00OBNkhZKWDbicdI
	 Jd3P4JxeQv4Uwr7x1sQ36dUpyfgCT0ZgdTJgWb9oTh/e7D61FY0YZ/c5hwjYZ900hbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMIL8cel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D47606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMIL8cel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05BBD1F00936;
	Tue, 15 Dec 2026 18:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359694;
	bh=ndbTgAy3jxoGiK8ip1sZNgG3bC+qW/Kpt8rqSCN7e/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HMIL8celVXQpAWVBLmkCdL2soUVHDpvwyBFqJFVTdy43bPLdqHdJ5wuGyyiF1ghzb
	 etpVcZG2Uccov+Mrl8BiLizyazKcW7srxgS19MLz4I/WaE7xrk1ys+WPT6jyhp+sfp
	 k+vnfPmVjBeEWV7yKpV4yS4zGx+9NFK91K2ZZyYkfSGff2oJ6grMxlllK+impA0l3I
	 cMFYq4dBc8A3/u26p9OEJugJQGZxPjkUj891BPkgJZ2hkatJs6H4xXDTRqYcikxT+6
	 kKjpP1dc0N0ryUbgkEafJEkL95lAnsdT5eLdJumnMz/OESRBp8pHCfadt97DmXZkpd
	 rNNWicC34cqVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Ling <zhuling0805@qq.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
Date: Tue, 15 Dec 2026 13:34:52 -0500
Message-ID: <20261215183439.1357682-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121527-untangled-condense-9108@gregkh>
References: <2026121527-untangled-condense-9108@gregkh>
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
[ sashal: Adjusted context because can_get_size() still calculates data bitrate and TDC sizes inline. ]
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

