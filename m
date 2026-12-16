Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384638;
	b=sja1K+pPXgO5TPHVjhP94RIjaQh57tidTTZjernolCm9DX9uo4Cpad4t3WZkhyjyT9CI
	 ZMbt8NhZrbD5UraKHcdLDtdSd2a4uXRNtlaFudaf+nj5N1G3Bt9bYcA49orHdkJuP3Pdu
	 K70LUR53uML1z7FRtQ1mcDCH2IJWZUspWVeza1pWXgivcw/slfkUKGrjgk9hhulYcA2F4
	 m0SB5nnZHgtkSFQshF+qfdkstO5OgkzoFkHi6PgxIT+grDjXnsiW/RNtfhkHTtI8N7eSy
	 JPNXhnhWOc4p4AkT2uoYCOJbxv56P0v1mw00sbFMgtt60XYPDG+qsQe3oh+U8kbd62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qvfdq20mzyL1hX4PklINN94C8Oreyh6ReyeWHQrDJ7A=;
	b=RgIbkOruoBnZtCptGfobeuBVuKICKGPL6IAG4ZtJpnmvvrHevaXjMmwPWZb3jdacLrXW
	 sAOMCmf2GvW6vBw58Tx7KREeDOj7/Um+we6GxG+gShg8/knEzrd7eU8PQxtgTqFXgJm4T
	 hylBGv/WDbwMqeqzZHPmBA2zpCqr7gYimlSKoDVyibxObxhUg6JDXBbE2r3aJONJBQIc7
	 JaKBPMnJB58XBdiM6mVwNFJ/qVJ5AR+wM6s9V4tLEoSBTkhm5y/NESSgNouq3iJ1GRFCx
	 AQCVyjt1MIGlJn9PmdiZjaPw3oNcWSFOf7mitYnVGd8ufl8T+JvujbOstn1sL8Cc/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5VPhbj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F49606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5VPhbj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F4A1F01562;
	Wed, 16 Dec 2026 01:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384637;
	bh=qvfdq20mzyL1hX4PklINN94C8Oreyh6ReyeWHQrDJ7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C5VPhbj1N58L0N/jcDDyXKoqbXaUqdWuf6aZcpqZeZJg75UNTOQNM6lRxRez30Q/l
	 zn7SLIi7mqfhsIWYCGG7yVuY0DH4AnQ6087ouEitV6pw/WVk8cR+39sfLcVxxQ6YTL
	 78nYCMpBKWERJP1NZ/iIfullDcxwj//2Jn1maBFO4yPn8X/PX/VYvZptLxpt5OkJIJ
	 rJprA8s/9wy8TZqO3UhaiiotEBZVl4wJhFfoNeK0gLZ2ZNu1E/mTKfWv25Ssd68FdY
	 brCwx3WtuXDoroG95rFDyuDVWBFh7SPPXqtO/lFro7YwhcXHZ5WjIxDnrMNwsfZAgK
	 TZQTKGdheTC4Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] spi: virtio: fix mode bits propagation from device to driver
Date: Tue, 15 Dec 2026 20:30:35 -0500
Message-ID: <20261216013029.1381795-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216013029.1381795-1-sashal@kernel.org>
References: <2026121538-conjure-abstain-8edf@gregkh>
 <20261216013029.1381795-1-sashal@kernel.org>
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
index e682f95c54c67..b673972b62494 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -271,12 +271,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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

