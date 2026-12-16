Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384832;
	b=w+ZWflF2r/kV+q0ip5dA5V79pm6Iwtb57VdpC7nxHJ+BxFnwSyP1bHuDup5s7Ev5GPOg
	 7hPLuxdDbBnBXNMvN3H9/tbk14et8DSSdt/Q7tAAXihhgiv/O6dlFr3JFQEkA3vdu4G0l
	 CkjYMuD09fYvIuS7f3YC91CQCFqfS95OtF1NGIPAhbYJ9F8TnGEBtJjIoLEQmg2/Ye4Eh
	 mpm3tpi16nib7GEv5z2t2h6h48UMOoafGjoMv+IyTtqorUgorFhx84BS/28s7nR1wxkJI
	 dvd5q4/CJa5dGODv6ANadDcqaxU4WkYIN4pGKQz4mQ29kIS8jwiVEnd4lZ5VUA5+fxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XcL/YWRbYVky3B7ogjnYs4VXB8TKWE328ZaTrhvdY4g=;
	b=ps+jdTriTwE9n+gx6sQFoBkqUwHxRUPyWSqKnGDYfqs8MfiEyuH1Py+j9NTPQN889AkK
	 62zphzrfcN1pUcwxoQAH3ODbHZmgmUFXbguqUt7Y1R2K6qZn4lHG5eqjVGTRAfCPDwn9a
	 KwlBHl9VxSL+tXy954AxqY9Ti1D3YjZqCBiW1DXEcKslBCk8C1HPfutndZCwEqxzRTB3I
	 h05oAxbHFeCfeF2a7ipJ3fo3hir5Qu5vz10V/sH3MHuEQZQrJ0/cdU6IXKtvpbC32DTSC
	 f6ExrTlrUO+Rn5bZ0kf2meZsHMKCDdt68NoAwUQO/XPTB5GCJOJaF+Ujj3rwdgMr14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqPuct95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA85606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqPuct95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E11E1F01565;
	Wed, 16 Dec 2026 01:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384831;
	bh=XcL/YWRbYVky3B7ogjnYs4VXB8TKWE328ZaTrhvdY4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GqPuct95AyoIjDwN8MTTmbHRYFx9nKl2w/2a+k6Wm1jMHWhC7Vc4AGNizNHXpoh/W
	 ccx1IuvlAj8+eTSGMgXTXACG9iHVjqbOx1Ki5AL82OhyasUROg4E56AXePMG5UEu8J
	 9sss1h/dmqg5HTbbl5t/gana2gxsE6QnsZ88fZTj8acHIK2AYoFNR+8pybMm6hw2hq
	 cO2tmtO5gwmbQu6hnX7GPR6RVt1qyFrTObS2oxRF+hfAboHzhdYKcfEVSJAzqf+jeS
	 NpVUfAkFgiHB41bit6QOY0kaLKStzN3NG6EoYQcwx1a4dgN6YgkcmybEcQftAl3N+w
	 Yv4oO8m4wl+1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] spi: virtio: fix mode bits propagation from device to driver
Date: Tue, 15 Dec 2026 20:33:49 -0500
Message-ID: <20261216013343.1387015-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216013343.1387015-1-sashal@kernel.org>
References: <2026121538-reflector-dosage-37d5@gregkh>
 <20261216013343.1387015-1-sashal@kernel.org>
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

[ Upstream commit 4a55c15e6024d245281efe1f36590c477c83330e ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-virtio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 503f10a7a6645..e427d5bcb7b6a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -272,12 +272,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
-- 
2.53.0

