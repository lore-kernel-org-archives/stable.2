Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734382;
	b=dzAOJHN8LXQMHCqE5GukNilhnebklG9/LMfgjC9tPaZNEp3fwac8hhsY2MgKHY0t7CrG
	 x4LI/lRCJclaf93twCzN+b2Z5VhdlnsOm+BvE7J0zzc76OzhQvYghGpHwFtBEJCJSWBTg
	 RuqvZj3m1YILvdTIHHOfxZBE7ZsDFpqPvmR7/OZo0CJrO1a7qEHrrXdsC/ufcMkbwyw2L
	 6zkQIXpHxHjsl2nwfNVgl7koZAZWP81Y90vEmIOMc51sLcOyTgynZYA7U2STfs55rF59H
	 6u4rbBCO84/wUhP8VrLaAiBO1TxquCyiwPJBPAA8guILRRvKfo/Uo6FevclFTDxnUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734382;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VjQTDvxFda3pT9wD7aFqBl8uO97Ci825bgbcbIdmLTM=;
	b=ZVgHA6Y1MK73imNFNUZxjMVqCezRq0xxoHfNS2Dq9NGkgI3rlg7BW4izgp5MLAmcNn9q
	 Ks5yeyyp9eSbs+3TrNSLvQOoqSPJnkXlfgEBGWXJqXDEPtgPyb4UQFFmSyYk4Z9OPsvOw
	 1lx9/QhkCgLgPiigTBvgNqNCrP9KAmpMhIIJJPTkN494HIfMQ7zlBFmfMk3hXTEIkTv1K
	 GRkko7KZytfLhMI2o+lHdcv9D5zczZ/aIsZrneGvi2SLQH0P8H5Woz0qiFspCvQ7PuRFX
	 xfRP72ipo419ZXcvs1RaWyB1MsQUkoJQVCcHQ8Y0gzcaHH1d4LfaCz9p3orNvt3VJ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTOfL2zj;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71828606A31F;
	Thu, 31 Dec 2026 16:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71828606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTOfL2zj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Vj
	QTDvxFda3pT9wD7aFqBl8uO97Ci825bgbcbIdmLTM=; b=nTOfL2zj7Q4PXytGJS
	vgWY5HTpKBl92Md2pBTIVQ4OQrUqyb4QQuCcjy9NjvdzJP7Wo5vu5HxWQLQcK1/5
	gksqfFdzPCzdM3Q59/PnshxMd76axLhvPQEx/r2EkmgpNKo36PThJ+AEgIZD1JzU
	vB3ljmYvrMIMwOhYMmLBkr1gA=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3f0f+gTZrqJKGTw--.47528S2;
	Fri, 01 Jan 2027 00:25:56 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Cc: xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn,
	Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: [PATCH net v2] virtio-net: disable DEVICE_STATS and CTRL_GUEST_OFFLOADS without CTRL_VQ
Date: Fri,  1 Jan 2027 00:25:29 +0800
Message-Id: <20261231162529.116793-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>
References: <20261228065653.506891-1-17868388227@163.com>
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
X-CM-TRANSID:_____wD3f0f+gTZrqJKGTw--.47528S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1kAr4xCF1fuF4xCr17ZFb_yoW8Ww4UpF
	WUCFyjgayUGw17uan5WFs7uFy5Z3Z3Za9rCFyYvwnruwn8JF1DtryFya98GFnrAFy8WF47
	WF1ktrWjgryUur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6pBhUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6hUO9Ws2ghV0bAAA3W

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_validate_features() requires CTRL_VQ for features that use
the control virtqueue. VIRTIO_NET_F_DEVICE_STATS and
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS are missing from that list, so
their control commands can hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).

These combinations are out of spec. Do not fail probe. Clear the
two features and keep the error print so the device can still
bind.

The issue was found while testing virtio-net feature combinations.

Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
Fixes: 941168f8b40e ("virtio_net: support device stats")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
v2: disable the two features instead of failing probe (Michael
    Tsirkin).

 drivers/net/virtio_net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6739,6 +6739,15 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
 		return false;
 	}
 
+	if (!virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_VQ)) {
+		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
+				    "VIRTIO_NET_F_CTRL_VQ"))
+			__virtio_clear_bit(vdev, VIRTIO_NET_F_DEVICE_STATS);
+		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
+				    "VIRTIO_NET_F_CTRL_VQ"))
+			__virtio_clear_bit(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS);
+	}
+
 	return true;
 }
 
-- 
2.34.1

