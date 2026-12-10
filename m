Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918803;
	b=A4EvKDHql/z/sI05Drx45r0EhHDu3gbJVvqJ1CwZO+uUDrqXwlDCVQBhhm6p48PDsxPn
	 0Tz0UcU4EJfUVwthCd/V7h69gDO4vn7FYU1eCMVtzmWjY5bUkgwuP0JxcrwHoRS2eH2yA
	 Caja8+Lq4S9p3WomCZOUm03q0SDpFdqi5DfYJ1vPfOvohtRgR3euHEu9ayOtuh6OC8Xta
	 AR+K3bwIIoNYanTElIJ1aOUHi+FqRso9C0KCWb/RPQ8JHcV0L1ZrFw7qic0isgJXXwqoP
	 dHermM0VgL7us+vUrNKXTJatbrmaEA6eOEyaqcl9spXiqByQTQ8XZdYVcByLWmOIdiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R9JDcD2JBwwH7iRSA1nuEy0/VqwZJANC9JMWOFUyDgg=;
	b=1u0BGpoa1RDH9FJJkJt7UAYTUiphiPAMrCIKIPskQaqndtCoUVYDIRMgtSIP7mhT229m
	 VXwd+0Ugd/53F/+ueS7jh3FmowyQ2v3VGXq9jTVDCVciBH/Q/ZyoKoC1TrukomUm56z/e
	 U9im7oSPZxUiHZYX/hToHoYfDSBrg/fl25oeapK4C5QxONPBxhH0RMakjkZ0tX7balyN1
	 NOxruwPSUGcI8UOmpko+GXdnwnSOufA7OnCFAv+E5XAGFzV3HUs83/EG1bYISMFmv2k09
	 O/6vfflyy26yf8wnRJBpGgoVukCBqf6KM9FXUoP2yB+vzT2D95IaFssgkS83TRKqmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an1M8q2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DED606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an1M8q2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B2C1F00A06;
	Thu, 10 Dec 2026 16:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918803;
	bh=R9JDcD2JBwwH7iRSA1nuEy0/VqwZJANC9JMWOFUyDgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=an1M8q2YKytTPuOmPUuTP4wOBxZLQ90GSRXf2Fo0igIeVYRTYh71R/PXKwokTKcT+
	 9p6z3JdxkDIw9Gv+Olkrqmiy5geK45wZMVvLd1YrjkgrN6lvskqifbDu7DmbfBUFJV
	 98iMIPKS71ubgd+j/O56jfaea3QL9rrNKFB49ITwRdcIq12f5FtY3pXBRj68VJhrsi
	 ne0nHNVaqTIkBbdUryjXZJ8gGILKzStbFF24Ohn98JvoZoG0ISk36FtuXXqQojTooy
	 /gCQEnX4AkwxNlYAG45NpiJyV7NCzHb3O2B8nwCIXxyxo7wzxRhG7iSFS0hVIRtKzf
	 xfbEbsYCKDYgg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	sashiko-bot <sashiko-bot@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] virtio: Release the OF node when unregistering the device
Date: Thu, 10 Dec 2026 11:06:41 -0500
Message-ID: <20261210160635.3592471-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121043-evidence-supper-2f6e@gregkh>
References: <2026121043-evidence-supper-2f6e@gregkh>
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

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit b31ad78b6fc87209556621f615020fc02390f005 ]

virtio_device_of_init() acquires the OF node reference once during device
registration. virtio_dev_remove() currently puts it on each driver unbind,
although rebinding the driver does not acquire a new reference. Repeated
unbinds can therefore consume references not owned by the virtio device.
Conversely, unregistering a device that never bound to a driver leaves
the reference held.

Move the put to unregister_virtio_device() so it is paired with device
registration. Save the node pointer before device_unregister(), which
can free the virtio device, and put it after unregister has completed the
driver removal.

Fixes: 694a1116b405 ("virtio: Bind virtio device to device-tree node")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-203883@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index 0856ea73e83a8..3a063b3a561a4 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -338,8 +338,6 @@ static void virtio_dev_remove(struct device *_d)
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 static void virtio_dev_shutdown(struct device *_d)
@@ -509,9 +507,11 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
 void unregister_virtio_device(struct virtio_device *dev)
 {
+	struct device_node *np = dev->dev.of_node;
 	int index = dev->index; /* save for after device release */
 
 	device_unregister(&dev->dev);
+	of_node_put(np);
 	ida_free(&virtio_index_ida, index);
 }
 EXPORT_SYMBOL_GPL(unregister_virtio_device);
-- 
2.53.0

