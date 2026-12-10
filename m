Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918666;
	b=h0Y4KqTpj/s6cttJEMfnXZvftxO3ycjPnHB5TjXh1h696Ew3gzGN5guV9+ixt8eYEmxX
	 LzjgWH0XZdVO3mMAJsu/hgVHp5fdYFzj8go275qPJszu1Ju8/V87168eE5Ck3XmRjAx9l
	 oG9LryqLcaYkUIriJF6P+UgGN39jo/PzYh4m2F72+DSgSDS1z4FijyKPaSnfEMIxED93O
	 DjWmYAmILQgu8Yiuvj6GTk+W+GVyd23C/G7FUcFiwf/egZqw0cG2jv41I4ljJI/gOaymZ
	 LlFRrjSrhsZDrMoCnVyZUgR21vH/hWyis75m9rRborK/6BgCxz8a57a6d5pVmfVlv+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GAmWE8io52Wp1UMHvp2RBRpxzwyVBWYq8oz72jiZvgE=;
	b=Jv0JA/3AGmuR5U0yl1PgNs8q3V31nhwG5ic6zO0Tn4T2cm1IaagBVk7uvkMQVlTg0Du8
	 z/uv/J9M3ggHCZy1sj9YhxMx4+jpHW0zuZe7VeNe2T3OHNcEYCYDhZ4Jkznzz3vAEGXyg
	 c+xv1+nPCFSavcvEjExzCUzYW1kdHtjaxqUx1PEcFTtXquf6Se5es4pAJCy7DAC43LqMq
	 aG+JXMdMJJuLr+Ngw5IT7fddXVl0GR4n7o3zgmTYw2wltQejCF3DrSWYXEyjjbH/M7KD2
	 ADS0vF6IlkDz8D4D7zWQgLOspx+0MumO6Wo129bu03d9Wl7dwMK7YpCN1FiaSbTcx9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ap/oTfEu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB60B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ap/oTfEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D071F00936;
	Thu, 10 Dec 2026 16:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918666;
	bh=GAmWE8io52Wp1UMHvp2RBRpxzwyVBWYq8oz72jiZvgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ap/oTfEu/Dhh//poONSYhQhIUiSwD6G/fxMI16yRWLTbJyXxxidV5Yai3c7NhgTAj
	 EV38866QOV3e7ARwKQ/IoUP58AHL/AAef/MDOwIZunpZ3v6PLC1D3RmsT+zehkkcLx
	 bih47yVtOdfjNF9HjYcxFkPSwkx/9gyNiQozOCGtNvQNjWw0XQpNCOyfKHvPG5lzu7
	 DRgn7GlzUOHnQuzGXZ4TCN9hGLQrryAoCTtBWjMgqPv2f/A+QQ0/vfkAUSJUURXAkH
	 V2XEXpW7qFvZVPhidPRlZQmbD2ww3Nq2zkabCCfmhyhxHiL0BZDEa2UBnZPsR3SPyY
	 4PBRvZ8qVk1+Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	sashiko-bot <sashiko-bot@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] virtio: Release the OF node when unregistering the device
Date: Thu, 10 Dec 2026 11:04:24 -0500
Message-ID: <20261210160415.3579996-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121043-shakily-colossal-9cf9@gregkh>
References: <2026121043-shakily-colossal-9cf9@gregkh>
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
index 630f3d1d453b1..e492d4cd2535a 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -338,8 +338,6 @@ static void virtio_dev_remove(struct device *_d)
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 /*
@@ -528,9 +526,11 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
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

