Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384637;
	b=ihmOgygjy3qJJP2gq621mnnIdu1xoLnvMM+k/t8KyEnQNqE4qGQe80oF1NyLPW1pM/9I
	 kkuirvi188nMaHkcayyYb4e0cAcH0S53tU9/WqrdtEqJoamzT33oxUWbY+FhZ+bfGPoI9
	 DmtVFGyFuQMn30iIcJI/19/gwDUir9ik7I665Y/afx9fZoV0CWEBVIDklZ6wow7Ovs0aJ
	 i/gK36IOL1618C2oA+7v4dOFGpt0eP/O8fShGHN9sOUaygneLg6BDvLUEiaxDF+rUK1a/
	 jL8Qx3mGY/Y7mET3/xAYr4ocJHZMolZW5rBbFlf3Zk7tzCsA2FA9LqNItBpMv6DbVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cvn0J7TNopt40QQJVIgJ+b8rDO1cHfIEly8kWJhFuBg=;
	b=33Tc8wrea5mf3n4G2wqSIH3350BSFcZqGXobDlyP5sjDG6x1+XPmSlN8x7ceOMyo33Is
	 wS0kcI6MpT7VaszZKKM9YjAJFxu8lEtQUClt4gpSL+ao1jpQXxhRUYVlf5Nyf02ap4elQ
	 Qf/IeTefAmYUHcCaH6h23394ok2VlKRfyqrmYp+TqisI8aQXuShaWUNQ1EoKYPx9z/uYf
	 +SelxU9Y2ng4v+0rjmlwiugzIL1WskgaQoyLMuhnuzP0RnpuURt1M22jNwArbjjs7iVxv
	 9fgFVy41QY/lUWz0FvOEEW0HVpmv+MwNMU8Nta7/vYEvchKpnAvxMF3D8D8c2BH7MFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F374Q8Hw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B305606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F374Q8Hw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44C51F00936;
	Wed, 16 Dec 2026 01:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384637;
	bh=Cvn0J7TNopt40QQJVIgJ+b8rDO1cHfIEly8kWJhFuBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F374Q8HwQk+EL2oL6QyGkcpz2D2YE9KzdO+Z1sZpqiCRszw0WYdOeDOvey0JCNSey
	 5SG8Hi4fvwksB7w3e6VY8pom4Lk7XAwccIGCNTujaLMDLEFNXrGEiYuVLFX2BPwP7I
	 8j8PuAkucx6MRtmqmcydgfo+bDlWFBiLgG+0pCPZNmaoKVFqemvoHXJpjB2rKi0xDD
	 fRPQ1OZl+t388HJvgcX0fmxALpomIZJnrbAxilurnoVUD+M+nSC5sHVxDG4oexbmqq
	 Lr5PZhpTaspNMfcJv5p5F8xytCNT/sVCzTkbIulEHrRSQsqUn1/CCtyq0oZr3kQfc9
	 e/j9epZvfUKyw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] spi: virtio: drop unused field from private data
Date: Tue, 15 Dec 2026 20:30:34 -0500
Message-ID: <20261216013029.1381795-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121538-conjure-abstain-8edf@gregkh>
References: <2026121538-conjure-abstain-8edf@gregkh>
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

From: Francesco Valla <francesco@valla.it>

[ Upstream commit 62b223cf4334c646bbb0b842ca0ff13c5cd0e875 ]

The mode_func_supported field is read from the config space into the
driver's private data, but then never used outside of the function it is
read in. Drop the variable from the private data and parse it from the
stack instead.

Signed-off-by: Francesco Valla <francesco@valla.it>
Link: https://patch.msgid.link/20260915-virtio-spi-fix2-v1-2-7a474cb1b13b@valla.it
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 4a55c15e6024 ("spi: virtio: fix mode bits propagation from device to driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-virtio.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index f596ab192e50d..e682f95c54c67 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -35,8 +35,6 @@ struct virtio_spi_priv {
 	struct virtio_device *vdev;
 	/* Pointer to the virtqueue */
 	struct virtqueue *vq;
-	/* Copy of config space mode_func_supported */
-	u32 mode_func_supported;
 };
 
 static void virtio_spi_msg_done(struct virtqueue *vq)
@@ -260,7 +258,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 static void virtio_spi_read_config(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
-	struct virtio_spi_priv *priv = vdev->priv;
+	u32 mode_func_supported;
 	u8 cs_max_number;
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
@@ -270,18 +268,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	ctrl->num_chipselect = cs_max_number;
 
 	/* Set the mode bits which are understood by this driver */
-	priv->mode_func_supported =
+	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = priv->mode_func_supported &
+	ctrl->mode_bits = mode_func_supported &
 			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
 		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
 		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
 		ctrl->mode_bits |= SPI_LOOP;
 	tx_nbits_supported =
 		virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-- 
2.53.0

