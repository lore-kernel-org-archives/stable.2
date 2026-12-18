Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557318;
	b=MXAwCgwfr0Jp5fVbB2mNHFe3rIUajEeqOLK9b3S5WKqaoiRJYvt1Oh/nt4FNOsIlhCON
	 r/UzI+fCEfbPIwymH9ntUM/Sc8rgN7VnRzveWOIYx4sH/DpreurWs9W75hC2/1BjhFvlK
	 Gd9gMhIjw6OtQ0D9OYSMUZBRkWRUrJGLfnxFOlTR71/m8BHWp7qIxegaIB66ls/0jfiLM
	 eDdxjmjXH1eX2bTuQ5pc+yPo1izKf/OUKrPW3COrroDBi78egDqEt3gKqIXaUxAR8CCJk
	 kPN2wkVVZb3/LKne053QIR32KHT5fFykjZej9PYWNJZQnjLwqbFPGAQy+P13uSz94tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QoVhk5m9qymJOwIkZmTGlfQZdK47HKR5Yt6J2/j6AAQ=;
	b=1frtUGPuZLPPSAVfrm0r66BjHHKT4yvZogro8EFejPWPJlbU3NI78rD5+JlgxpJL1jsK
	 mzTLsr0Uxk+OovuJdXK6Zt/7SZLu3xckdtn/pH+R0dvfT+hr5wfT/LBVZyT+QV0w7f2Ow
	 YHeh2Kcp9MW1XYhwmUWAQJlHx8j+aOJUFbsRF+KhRLynwIv+5r1+YKEZR/RjiFhZAFI8K
	 P+zCnPpkKtUdSm0ubluJ/twVvqB33tzsnq4ryV47c43eew5nxSbmBMQJS363PCGt6Ms51
	 Q4RIqOYtURsxgkC6MA6IPl5mMDcZgoYWN1o0BrU2QyVN0eU4EoHLVripYYGsiyu2+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTY5dl0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC2E606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTY5dl0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43A11F000DC;
	Fri, 18 Dec 2026 01:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557318;
	bh=QoVhk5m9qymJOwIkZmTGlfQZdK47HKR5Yt6J2/j6AAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CTY5dl0i569Xz3WMRfUYgWTAUNybYkkDm63YWyallVlN3hWEPHcam4PFKXfk5hoSn
	 0HdW+RosLplVPT1m2et8inaOEYPeZf+zSs+zGiCoHlNYtnSqQqeTMKlthBHBeHUe+R
	 OxroVzi1pzRu4V+r3Y3BOV2Qm7NGEczgQF3PgyAEaEGCHsUzv10fdu4/mkxQ5/0YEc
	 Hv4UGW5atGvqoDhf0g4Qa/22EfjiYtED9244inYxAkvOUxIHyhiinEK3BVbNRMzgSW
	 qWxbNtnlbH524qekEqVQmbwz7ABpGMEvegjSEOqH+urhehhG/t9ROY1Wa6rjQqvgrz
	 0JYVgmoVbqGwQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Carolina Jubran <cjubran@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/8] net/mlx5e: Rename hwstamp functions to hwtstamp
Date: Thu, 17 Dec 2026 20:28:29 -0500
Message-ID: <20261218012815.1680477-3-sashal@kernel.org>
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

[ Upstream commit fee182371a59414d43633a5ea6f1cda160418a16 ]

Rename mlx5e_hwstamp_set/get() functions to mlx5e_hwtstamp_set/get()
to better reflect that these functions handle hardware timestamping,
not just hardware stamping.

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/1761819910-1011051-4-git-send-email-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0da1dba72616 ("net/mlx5e: XSK, Fix unintended ICOSQ change")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en.h          | 4 ++--
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c     | 8 ++++----
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.c | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
index a00d169364895..7b9041a4ee551 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -1061,8 +1061,8 @@ void mlx5e_self_test(struct net_device *ndev, struct ethtool_test *etest,
 		     u64 *buf);
 void mlx5e_set_rx_mode_work(struct work_struct *work);
 
-int mlx5e_hwstamp_set(struct mlx5e_priv *priv, struct ifreq *ifr);
-int mlx5e_hwstamp_get(struct mlx5e_priv *priv, struct ifreq *ifr);
+int mlx5e_hwtstamp_set(struct mlx5e_priv *priv, struct ifreq *ifr);
+int mlx5e_hwtstamp_get(struct mlx5e_priv *priv, struct ifreq *ifr);
 int mlx5e_modify_rx_cqe_compression_locked(struct mlx5e_priv *priv, bool val, bool rx_filter);
 
 int mlx5e_vlan_rx_add_vid(struct net_device *dev, __always_unused __be16 proto,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 40f9f47253582..199c896d1c4d1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -4739,7 +4739,7 @@ static int mlx5e_hwstamp_config_ptp_rx(struct mlx5e_priv *priv, bool ptp_rx)
 					&new_params.ptp_rx, true);
 }
 
-int mlx5e_hwstamp_set(struct mlx5e_priv *priv, struct ifreq *ifr)
+int mlx5e_hwtstamp_set(struct mlx5e_priv *priv, struct ifreq *ifr)
 {
 	struct hwtstamp_config config;
 	bool rx_cqe_compress_def;
@@ -4817,7 +4817,7 @@ int mlx5e_hwstamp_set(struct mlx5e_priv *priv, struct ifreq *ifr)
 	return err;
 }
 
-int mlx5e_hwstamp_get(struct mlx5e_priv *priv, struct ifreq *ifr)
+int mlx5e_hwtstamp_get(struct mlx5e_priv *priv, struct ifreq *ifr)
 {
 	struct hwtstamp_config *cfg = &priv->tstamp;
 
@@ -4833,9 +4833,9 @@ static int mlx5e_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
 
 	switch (cmd) {
 	case SIOCSHWTSTAMP:
-		return mlx5e_hwstamp_set(priv, ifr);
+		return mlx5e_hwtstamp_set(priv, ifr);
 	case SIOCGHWTSTAMP:
-		return mlx5e_hwstamp_get(priv, ifr);
+		return mlx5e_hwtstamp_get(priv, ifr);
 	default:
 		return -EOPNOTSUPP;
 	}
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.c
index 58fd7a893b6b6..99ff692a95893 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.c
@@ -564,9 +564,9 @@ int mlx5i_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
 
 	switch (cmd) {
 	case SIOCSHWTSTAMP:
-		return mlx5e_hwstamp_set(priv, ifr);
+		return mlx5e_hwtstamp_set(priv, ifr);
 	case SIOCGHWTSTAMP:
-		return mlx5e_hwstamp_get(priv, ifr);
+		return mlx5e_hwtstamp_get(priv, ifr);
 	default:
 		return -EOPNOTSUPP;
 	}
-- 
2.53.0

