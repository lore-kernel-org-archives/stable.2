Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350506;
	b=yZqg51n9/pq3QCeB2cCk0EOf/2egjRUCtTkySjLgHgNDkeOZQmMLvMhGKNdsmAmtzJDz
	 aNBaDTFHjnKyNi67MCZfKtxOGGGM3Dc5N8wNUwrL9YP6JkHDJUuC/V1kx1bPqz6Q09R5m
	 KWSJfjmnGaUcE7RD5IZL3FEKu+0K6fWzic+38vAAdZFW+VXasgW/4eIIZDjk/Xh4nW/DP
	 mcVleuP+N6UbCHMazdfkNPLzGI7DkD4UpB6EdE72OWi/zq600AtpX0il5b/0EcV07orNf
	 sv+L2puL1zKXizraVM+SB8MeKMAm9pRea9j8jRbKHsr2DrTEnpvRjosvh50/nM/pOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350506;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bUH6gXBxuPh1cuvqG4cxLJpLd+m7Ba0ZG98Dy+J55/Q=;
	b=P3MZb5zcHBFwx7B8nFQkR92qm2rLaW/o7gmLTe+1SdUReNinJtqNG+/4grw83d7JxTUY
	 dAEYxpnkT0aj9U6p9qE967DCFJb4pCyLngZ6oeua0a2jdOq5EBwTwChRtxmvIS8fSQ5BS
	 K75fYSxwxylKn+Cc5mOR9OC1WZEwBpP3GCO/6SVFg94S6ck5JI/l+YIvokHuHldYfRWsV
	 6cHgBsC652WcN3G3dkYrO7Bq7SWhEns+vGUyOc3RD45MQLmprYQaNCW9l9+UPE2tB+FgX
	 ovCozrRsOw+zu6MzLgOjuHT0zk/4i5+Evkj1NNx0EuRWzOvvXwXwbDutYcqA7bfrQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qp7Z++kL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5423606A6A6
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qp7Z++kL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BE51F01565;
	Tue, 15 Dec 2026 16:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350506;
	bh=bUH6gXBxuPh1cuvqG4cxLJpLd+m7Ba0ZG98Dy+J55/Q=;
	h=Subject:To:Cc:From:Date;
	b=qp7Z++kL5zC+grdlH/WCe8BfTHXqY6tCxddu19NQrSYReY6q0AmY+JHvJBxnsIWvm
	 UMqr+nT0hQqF7GO0USw5uIWzwZo8Ul1mC5m67xZsxRxNrt0TsRkV4fuUalsr13FcDI
	 JIgKhd6doYbQOeyrRsR3zjOXLWldaN8Q8a92c+xw=
Subject: FAILED: patch "[PATCH] spi: virtio: fix mode bits propagation from device to driver" failed to apply to 7.3-stable tree
To: francesco@valla.it,broonie@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:45:38 +0100
Message-ID: <2026121538-conjure-abstain-8edf@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 4a55c15e6024d245281efe1f36590c477c83330e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121538-conjure-abstain-8edf@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4a55c15e6024d245281efe1f36590c477c83330e Mon Sep 17 00:00:00 2001
From: Francesco Valla <francesco@valla.it>
Date: Sun, 29 Nov 2026 21:32:16 +0100
Subject: [PATCH] spi: virtio: fix mode bits propagation from device to driver

The initial value of the device's mode_bits is set with an incorrect
mask, because VIRTIO_SPI_CS_HIGH and VIRTIO_SPI_MODE_LSB_FIRST are not
meant for the propagation of device capabilities but for transfers.
This has the effect of:

  - setting SPI_CS_HIGH when the device advertises support for CPOL=0;
  - setting SPI_LSB_FIRST when the device advertises support for CPOL=1;
  - completely ignoring the CS_HIGH support advertised by the device.

Use the correct VIRTIO_SPI_MF_ macros instead.

While at it, use the correct macros also for the mode_bits assignments
that follow, selecting the ones from the spi namespace (no functional
change there, since their value is the same as the corresponding ones
from the virtio namespace).

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
Link: https://patch.msgid.link/20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it
Signed-off-by: Mark Brown <broonie@kernel.org>

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 2eeb79ff5aa2..66edc4dae02a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -265,12 +265,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = mode_func_supported &
-			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
+	ctrl->mode_bits = 0;
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
+		ctrl->mode_bits |= SPI_CS_HIGH;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
+		ctrl->mode_bits |= SPI_CPHA;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
+		ctrl->mode_bits |= SPI_CPOL;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)

