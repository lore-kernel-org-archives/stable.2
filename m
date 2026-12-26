Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255674;
	b=iRoV/C6F6R/eiNTfEbvJploNFVH751F7wyfT/wh7Ct85bRvbr12lLzhlwSRZCGPHc3mV
	 Eg0Av8DtklTS0Ie0kAQN4eSAoTcci8aKd5dsEOYiX0sq1wDFV4f/wdNgRsvpfoWEyzOOl
	 SnIrFqYHAyP5pZVSm1t24fRNMdRPQ+8WGVCz0BGdDuZH7xsJJ46wnrTQpEQk06S3TYTwr
	 1P2Lpo7hmlVPULvZx7gjwQEA1wGTR5arrMJwrJfgT8BHfV/EJBPdWwNuxpmbMpgswYamp
	 QihmHvWMExVWuv/0fQKQuUtFBr5o4g52SIStdsYApwby2qAOhwqi8IE89H1dEl73RaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255674;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sViaaXeGyRiEzbufAPQ6iSh4PPT79RzzsUuXSurPvqY=;
	b=AQNwwMFiats2VG78ZUk3z9e/9JkWqEbMpnN1B5LE7fNuw1Nx5EUBFREECTZ7J5WE/zFP
	 4N+KTwNgl2NMkUUJ1YfrTu1uAYOhW0H11fc2xId/gd1c8fc7PdhWiiHk1FJjd3emC9rqv
	 VEVBYoH8ci9L7uLK0+7zu3pNWLxY+ML4paOLpW/YDnNF+EFAE0Gevbe6bsZpW4RpEHbK/
	 Y/RatO2fsj+ls+o3R9QEuPe0ymmNQZlsHapWl36VQ1ynf69fuyTLinzqAWxNCYOiC+XhN
	 MUt2TA1T7cvP3bqKAALX5E7FwnhsGcltkyhtNn4W07F9XvSI3yce3bJgVlUIQQgCFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LxqiCWMQ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A621606A31A;
	Sat, 26 Dec 2026 03:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A621606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LxqiCWMQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sV
	iaaXeGyRiEzbufAPQ6iSh4PPT79RzzsUuXSurPvqY=; b=LxqiCWMQOjldBIOhQA
	+DJws8yFMJ4OrZ5dYKY8M5vwMoIQdPO874lG6q3jVPgEo1I2xpY3csjGhy/uSYsx
	xAjatD4X0JCaahjqOCakohgWpwWyZ3ynykmuK4SxzRErfgiISm6zMcX0541DYi/u
	9f0KP9QYOjTbkk99tG3ebs5D8=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD331cRNC9riK4aSg--.36506S2;
	Sat, 26 Dec 2026 11:27:23 +0800 (CST)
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
Subject: [PATCH net v3] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Sat, 26 Dec 2026 11:27:09 +0800
Message-Id: <20261226032709.7310-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>
References: <20261225031413.95196-1-17868388227@163.com>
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
X-CM-TRANSID:_____wD331cRNC9riK4aSg--.36506S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DCw1DKr1DCr47ZrW8Zwb_yoW8CF4xpa
	9FyFyUuryjgr4UGa1DJanruFy5uFsrtFZrC3yYqw1fuws8AF1UA34jqrWjga1qyFZrCFy3
	ZF1Fqas2va1DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWq2tUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6hy6omsvNBxxTwAA38

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
VIRTIO_NET_F_STATUS is negotiated. It does not check whether
VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.

A device may use this status bit for announcement only after
GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
means the device cannot use it for any other purpose.

Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
handling is unchanged.

The issue was found while testing virtio-net feature and config
combinations.

Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
---
v3:
  - target the net tree with [PATCH net]
  - add Acked-by from Michael S. Tsirkin
v2: https://lore.kernel.org/netdev/20261225031413.95196-1-17868388227@163.com/
  - rewrite the commit log
  - describe the status bit handling instead of the observed
    feature set and status value
v1: https://lore.kernel.org/netdev/20261224154417.75606-1-17868388227@163.com/

 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3..0e4e9f4 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
 				 struct virtio_net_config, status, &v) < 0)
 		return;
 
-	if (v & VIRTIO_NET_S_ANNOUNCE) {
+	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
+	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
 		netdev_notify_peers(vi->dev);
 		virtnet_ack_link_announce(vi);
 	}
-- 
2.34.1

