Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350504;
	b=Wf7YGYt2/fvcCUl2tJQ/GyNXZJJWKXVE5a312JEKoP5AvYOx1mfclncqTpcJ/+T19UDm
	 v97WIqYhZc2m7Sw3BTdhoTuC+aK7vbWJJPJOR4J1aYOIfkzELJdjDnL647gVrd0ESmQCd
	 PjfuAWAIl7zXYM8G5SlflOgiyPbMfF6VPDA5EpT7s35R701HCAEA/o/k+0jDSpub4ODDl
	 a66pqkqCQ1UZ8JRlrEHky1Hp3tuvyuWzO5l07p17OUM6BcUXPGBaKiLlSNerC+mGh3Dvo
	 PWu1huPzC3u0UBbKHjzmrdBzNQ7TCdHum2nXOoMpByDzMZZkqVHvT30B524U9QR2+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350504;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=96OsZUzMKdCNneyGQE3iL+G08EU/yD8RdnEEOxnTKzM=;
	b=j/OS5kFUcQGu0AvX3gB4RfCzqW+A0zo6GkHn4Ot4iNmPEvp1jn6MPKAlbuUvKbhM1VNh
	 kKTaX4SVmmVCP7K/PG2aUOjUQo5AZM7RBkM9uwdBELs10cAoLc/QxKZGcKef3kjtlHOOH
	 en2ayKzn2pFC8QBEq/U/XR3u41VPqxtbdouFbvsBPqZFJGqCM+F1ZnTgPz+j+p42w+SUz
	 4dIRvAC+ENaY0l8pzsN4B9Z6ESI/t64fCHec3EXChj71lF5rSUxokeqZmJvoNOgWkjSJe
	 us/miHzCyB7chVu4531nH1RUWowICUUQGxDWV7pxnbkauhbVPeNrlg3I4iQvfY79TAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="e/cuuH0i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171E1606A681
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e/cuuH0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F22F1F01564;
	Tue, 15 Dec 2026 16:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350503;
	bh=96OsZUzMKdCNneyGQE3iL+G08EU/yD8RdnEEOxnTKzM=;
	h=Subject:To:Cc:From:Date;
	b=e/cuuH0iS05e2s3QKlYaxvbbG5UtB7yUTFP/qm+iMnX3mxRDVShYrv2KpeC0oNgUP
	 Y7KQb2kIjDqg+JKR3oBKAGdWPlYXcF52oH+/QGf87FQDHHQIQzsi3+g8+FFLR44jrv
	 FsUXw3E7DyhG05ZZMlMKfH4jubtlMsnN0naNwXBU=
Subject: FAILED: patch "[PATCH] spi: virtio: fix mode bits propagation from device to driver" failed to apply to 6.18-stable tree
To: francesco@valla.it,broonie@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:45:38 +0100
Message-ID: <2026121538-reflector-dosage-37d5@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 4a55c15e6024d245281efe1f36590c477c83330e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121538-reflector-dosage-37d5@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

