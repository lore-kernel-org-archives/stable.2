Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557317;
	b=ozCfiX/vVerQrzIrp6GneqM4jKRI5o5dm5PzYsHWboXhZte4QDf5QrXHQJ7zCteCx3/I
	 pgWSJMZPjsBX9sPEjUmYkDBQQgPKHKlZPlFwzCE7R7qxkOU76JIlkT1s+FicA43j3Huqt
	 Dje1xg2365U10K2oIaJOOWDQrwTg/2u194YCFHbNEn80wk4yfinulDZv32Hr913k2N58G
	 N8l2vFHNkZ/9RgDIBsNl4xdMOBn5CZvEuIpVetF3o1Lpyh/n51tsNqJX7DdEO69nW1GlR
	 og0YxIBudtnh2zdVdQUOYa6Zh+kYXL6GE4INDEHYjBHv/+060LdqKWx5cN9gPIXEAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=INZDKkct+7uzU67VRQx5YO0oLZannQNJwfrJy79V0yk=;
	b=qateLigFV9R96ypjsYsQQsLyAnV4Camq2U2Nm2BPYY6tojUnIom7ubVB0pZ2AuXAOyas
	 T78osAUst71gVV2L5GoNTfDzB7vZGeC4g7PzsiE7Ef5ERwmMg4IaW+0BBe1p1Gn3BqvPv
	 WG49YhXJx1Wch22jhNTbb0L8siTKc+TsghqxvFnAFESG9nkyttbTacuw52TdpaEODJwEN
	 kZYY1mOuwPySUcmAXWY4sr7EFVDgsDCAz1GeQjkePOhqKJHNc+T85qrDyEyfGhGlOP/T+
	 H96HOCdv8nLBl+ADz9G3C0PiEWnNcNdouW1ozjANBVrN9SbUc6bOVgcnYM9za9q5q9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRwvkF03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7076606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRwvkF03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDCF1F000DB;
	Fri, 18 Dec 2026 01:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557317;
	bh=INZDKkct+7uzU67VRQx5YO0oLZannQNJwfrJy79V0yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HRwvkF03fdpG/udiTS1Q7y0HMrQbx8gp6KzsXtJMC+PoySDBd1KTDcU8jJS+g9P8w
	 Bij6c+Au7rK3Lul2uTO1ryF6nAf7tWw8DuOGN3fVLG4bzrpOKT40EwREH4jiBK2FnX
	 BaESt2FPvvLCWSVDcTcMhC2lnGaXmQ57XkBtbkgMVTmlSsORrMlgMK9KFctPrwCF3+
	 POgdRs+B3Tdbdrcv59wqtWsFAFN8rNRkqYCESrVqyYTbHNd2o+KlU82rPp6LKrFN/8
	 dpQ0sm8pkZbyk/yEOXzWKz0lHQUO+YFZqlzJsCdO5FyhUYHZsiKNlUuXUOCiMUPSDk
	 Ixy7MZp54eUzA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Carolina Jubran <cjubran@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/8] net/mlx5e: Remove unnecessary tstamp local variable in mlx5i_complete_rx_cqe
Date: Thu, 17 Dec 2026 20:28:28 -0500
Message-ID: <20261218012815.1680477-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218012815.1680477-1-sashal@kernel.org>
References: <2026121636-brittle-excusably-1ece@gregkh>
 <20261218012815.1680477-1-sashal@kernel.org>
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

From: Carolina Jubran <cjubran@nvidia.com>

[ Upstream commit bf791659743b1a8e20f5810b1ac893b7b24f650e ]

Remove the tstamp local variable in mlx5i_complete_rx_cqe() and directly
pass the tstamp field from priv to mlx5e_rx_hw_stamp(). The local variable
was only used once and provided no additional value.

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/1761819910-1011051-3-git-send-email-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0da1dba72616 ("net/mlx5e: XSK, Fix unintended ICOSQ change")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 5314d5f18569b..86c814719cc31 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2682,7 +2682,6 @@ static inline void mlx5i_complete_rx_cqe(struct mlx5e_rq *rq,
 					 u32 cqe_bcnt,
 					 struct sk_buff *skb)
 {
-	struct hwtstamp_config *tstamp;
 	struct mlx5e_rq_stats *stats;
 	struct net_device *netdev;
 	struct mlx5e_priv *priv;
@@ -2706,7 +2705,6 @@ static inline void mlx5i_complete_rx_cqe(struct mlx5e_rq *rq,
 	}
 
 	priv = mlx5i_epriv(netdev);
-	tstamp = &priv->tstamp;
 	stats = &priv->channel_stats[rq->ix]->rq;
 
 	flags_rqpn = be32_to_cpu(cqe->flags_rqpn);
@@ -2742,7 +2740,7 @@ static inline void mlx5i_complete_rx_cqe(struct mlx5e_rq *rq,
 		stats->csum_none++;
 	}
 
-	if (unlikely(mlx5e_rx_hw_stamp(tstamp)))
+	if (unlikely(mlx5e_rx_hw_stamp(&priv->tstamp)))
 		skb_hwtstamps(skb)->hwtstamp = mlx5e_cqe_ts_to_ns(rq->ptp_cyc2time,
 								  rq->clock, get_cqe_ts(cqe));
 	skb_record_rx_queue(skb, rq->ix);
-- 
2.53.0

