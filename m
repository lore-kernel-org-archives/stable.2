Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384831;
	b=Ew9kEJ2iyH5VagcszaQ+Zy/spn9YBvGrylM46RZUD69SJSYTbl724PUW6NhdKwdMiDr2
	 hebmxw1h6SmHDKjjm1R/eMOshAapSutNtA39Ia4t4EpvqEHA5OWUSyPtFqN5wIUayH1sO
	 q03cLF5turMotZRbGcM80Mrsc+tXFI0k/R9ajL1gjbPZ47LMGdk0pjeZfZHsRkhKBMc/N
	 IdUsBowYkC1EjjE4HfGriqqSuxCBzI22KSQW5OlRu3NydV/mePqgSnQRs1oNUZUlsBCk0
	 z+pvAYGil/++Px9Z00ngPqF0Kb77GM3TbxRzBM7CZX7U4FDQWgLScjK9EZNjxzVIpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BJbbCAtaQ8jTs9yn1WgB/2PT9ZG06+pXkSJ56IXmuPQ=;
	b=e77cLGFOig4L9Guy6YjHya9UwDFIYBKyBfpoISHJ5qBiGTFhhtA89YXFYuGsFFNWKXQ5
	 eOnP3vDciVw6OBFwJw3sDYgOmHUmogd5M+jGTTSEHdt8/Ob5dQTGGzDk+U4IaE7tYQ+2T
	 6xF7NDfSAx+wFpI3fkNzqC8Lbu2Q+L+kcwMy+K+u2viGURUOyfA3YK5kKS749lD++m3zj
	 qUQeal7WnKrV4lbTM+Qc27rVD/oESeEZF+LnGgHNrAzafQR3g9pVHULlVkeWKo+E8XpU7
	 jZHmLR3f7sk+FENU3qXtr8/dt2mtvcQ9xHeoBsXpXOpFuJSKS0YLl1VA50cFSx535UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNdTT28B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10398606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNdTT28B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4DF1F00936;
	Wed, 16 Dec 2026 01:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384830;
	bh=BJbbCAtaQ8jTs9yn1WgB/2PT9ZG06+pXkSJ56IXmuPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jNdTT28BGByQKsuVNL9a/bxqSc/uDbQWugai4vmaSH4crD9fEAjW0MKe9c1ktSKuw
	 sx74kYpeiD9pypl01VlrzfFttfoiO7hNWtoCWQHGcIt3Q0Q2AwszxjSl1jZUbqG8jb
	 iEwNanhmdlUuo7YpoQR6eOQDZspD4d9iOTCRu0C2WVpop0lcyAfPe+PW32r9WTcGM9
	 HnQTt7QB69JcCSe5c5TpStc/01j5yi6HQoO4RZHyfD2Wm8kRd12jO4hlzsPxGu5Spp
	 NOXYH/k63xcL4A+QPU94qo22sDrryzNj3nx49x46oIF4+vj23BJVMGxUefT0Bzax7K
	 GCIOwptXh7WAg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] spi: virtio: drop unused field from private data
Date: Tue, 15 Dec 2026 20:33:48 -0500
Message-ID: <20261216013343.1387015-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121538-reflector-dosage-37d5@gregkh>
References: <2026121538-reflector-dosage-37d5@gregkh>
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
index 6aca31c7c5aad..503f10a7a6645 100644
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
@@ -261,7 +259,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 static void virtio_spi_read_config(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
-	struct virtio_spi_priv *priv = vdev->priv;
+	u32 mode_func_supported;
 	u8 cs_max_number;
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
@@ -271,18 +269,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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

