Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613896;
	b=ntDmWMx61/I95+JhsYrEZfmAhF1xyvQArvrCfE7KHAEoh6sDGfOQvrPBZB1OLpm+ilpU
	 Qhqdrx5kuArR6KMP03Fe72QPwrsx79iqic8pzot1qSktFzoeUV5e6rWbmWtmn+Eaw4GCf
	 NuhWBwAEPkgGVIpz1J2Z7GFTV3bIfuvnTtyr1dnnDRiThxqINLJpxKTJuIjq3HT29paXt
	 5zbwj2OuwS/rw+EtteKrnHla1OG4Zym0sHLHq19GbkF9EJPkpGxbsPUW0ImafpEuFAjPY
	 Snm2mvx51NE7q+M9X3pjxqKD309aeztvsT0fr/6xHFNyFXi3rrS4iQDbFYhTX0pyi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613896;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=a2sndE1gJc0czW44GvJpGpGFaLpvRU+v3kAAlurHVfs=;
	b=UDvWOLtApAvecZJ/BwVfwpylnYlV5hfcc033yCYW17elyIXkMxjs/mrmKdp/4hNsftd4
	 /z/2tQsIqTEI1Y4pGSN2KB5oNwEjfHRCX7rKdDErhge3LZucOf9u56tapTsmQY4DBLGMU
	 wz1RDcPqZzX206/Q76ZavaV3ZP7V7uKOV9D1IViHoXX0lgQU6MKUY4xAs0X0DA37IQy+V
	 fTh3OrMqqP0N2vYMgmMI2ca+vSDJqxg+GHQus0joJbNg/hdvoMUvi/McTzLBR06F/vDni
	 QM+1PsEW7m6KWfM+n42ayIjAjVolhfW9y4R3N0AXfLGrz5IZLsiFq9Kq5+4ypH8t/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V6OsYWs2;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8FD606A31F;
	Wed, 30 Dec 2026 06:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V6OsYWs2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=a2
	sndE1gJc0czW44GvJpGpGFaLpvRU+v3kAAlurHVfs=; b=V6OsYWs2CsPbW1/jA7
	a+OLxX5XFWqRlVNCC/pelk3jlSTN9R3sqDWG+Kr7Ux1RXOmu8l8z/B8hYq6uX5lA
	mdKPi+QPrZUXyRM29fPJPaipPCURObpQxpLtPlQc72XPECSDcyJGuyCwXlTYFYrg
	vbukG0w7FRmlFf2MeS1fy2pPk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3XyN7qzRrwZA_SA--.4578S2;
	Wed, 30 Dec 2026 14:58:04 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Zhipeng Lu <alexious@zju.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: cx231xx: Clear stale pointers and num_bufs on init OOM
Date: Wed, 30 Dec 2026 14:58:03 +0800
Message-ID: <20261230065803.2569726-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3XyN7qzRrwZA_SA--.4578S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kCF15JFyrGF4rAF47Jwb_yoWruF4kpa
	yUXFyUJayUJryDurnrG343WF1jy3WDWFZ5GFy7J3WDWr1UGrn5Ja1Fvw129Fy5uan2vasY
	vw18XrWUta1vya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jn-B_UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hzxQms0q3ymeAAA3X

cx231xx_init_isoc(), cx231xx_init_bulk(), and cx231xx_init_vbi_isoc()
set num_bufs before allocating the urb and transfer_buffer arrays. On
early OOM, cx231xx_init_isoc() frees dma_q->p_left_data or urb without
clearing them. cx231xx_init_bulk() and cx231xx_init_vbi_isoc() free
urb without clearing it either.

cx231xx_close() and cx231xx_usb_disconnect() call the matching uninit
helpers unconditionally. Non-zero num_bufs sends teardown into loops
over NULL or freed arrays. That causes a NULL dereference or
use-after-free, followed by double-freeing urb (and p_left_data on the
isoc path).

Set num_bufs only after both urb and transfer_buffer allocations
succeed. Clear freed dma_q->p_left_data and urb pointers on error.

Found by LLM-assisted static analysis. Tested in x86_64 QEMU (KASAN and
lockdep) with a synthetic direct-call harness invoking
cx231xx_init_isoc()/uninit_isoc() under failslab fault injection. Not
tested on real USB cx231xx hardware.

Fixes: e0d3bafd0258 ("V4L/DVB (10954): Add cx231xx USB driver")
Fixes: 64fbf4445526 ("[media] cx231xx: Added support for Carraera, Shelby, RDx_253S and VIDEO_GRABBER")
Fixes: 5d3c8990e2bb ("media: cx231xx: fix a memleak in cx231xx_init_isoc")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/usb/cx231xx/cx231xx-core.c | 8 ++++++--
 drivers/media/usb/cx231xx/cx231xx-vbi.c  | 3 ++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-core.c b/drivers/media/usb/cx231xx/cx231xx-core.c
index d8312201694f..2703ea8162f6 100644
--- a/drivers/media/usb/cx231xx/cx231xx-core.c
+++ b/drivers/media/usb/cx231xx/cx231xx-core.c
@@ -998,7 +998,6 @@ int cx231xx_init_isoc(struct cx231xx *dev, int max_packets,
 		return -ENOMEM;
 
 	dev->video_mode.isoc_ctl.isoc_copy = isoc_copy;
-	dev->video_mode.isoc_ctl.num_bufs = num_bufs;
 	dma_q->pos = 0;
 	dma_q->is_partial_line = 0;
 	dma_q->last_sav = 0;
@@ -1024,6 +1023,7 @@ int cx231xx_init_isoc(struct cx231xx *dev, int max_packets,
 		dev_err(dev->dev,
 			"cannot alloc memory for usb buffers\n");
 		kfree(dma_q->p_left_data);
+		dma_q->p_left_data = NULL;
 		return -ENOMEM;
 	}
 
@@ -1033,10 +1033,13 @@ int cx231xx_init_isoc(struct cx231xx *dev, int max_packets,
 		dev_err(dev->dev,
 			"cannot allocate memory for usbtransfer\n");
 		kfree(dev->video_mode.isoc_ctl.urb);
+		dev->video_mode.isoc_ctl.urb = NULL;
 		kfree(dma_q->p_left_data);
+		dma_q->p_left_data = NULL;
 		return -ENOMEM;
 	}
 
+	dev->video_mode.isoc_ctl.num_bufs = num_bufs;
 	dev->video_mode.isoc_ctl.max_pkt_size = max_pkt_size;
 	dev->video_mode.isoc_ctl.buf = NULL;
 
@@ -1135,7 +1138,6 @@ int cx231xx_init_bulk(struct cx231xx *dev, int max_packets,
 	cx231xx_uninit_bulk(dev);
 
 	dev->video_mode.bulk_ctl.bulk_copy = bulk_copy;
-	dev->video_mode.bulk_ctl.num_bufs = num_bufs;
 	dma_q->pos = 0;
 	dma_q->is_partial_line = 0;
 	dma_q->last_sav = 0;
@@ -1168,9 +1170,11 @@ int cx231xx_init_bulk(struct cx231xx *dev, int max_packets,
 		dev_err(dev->dev,
 			"cannot allocate memory for usbtransfer\n");
 		kfree(dev->video_mode.bulk_ctl.urb);
+		dev->video_mode.bulk_ctl.urb = NULL;
 		return -ENOMEM;
 	}
 
+	dev->video_mode.bulk_ctl.num_bufs = num_bufs;
 	dev->video_mode.bulk_ctl.max_pkt_size = max_pkt_size;
 	dev->video_mode.bulk_ctl.buf = NULL;
 
diff --git a/drivers/media/usb/cx231xx/cx231xx-vbi.c b/drivers/media/usb/cx231xx/cx231xx-vbi.c
index 338e10148465..ca3dd5134f6e 100644
--- a/drivers/media/usb/cx231xx/cx231xx-vbi.c
+++ b/drivers/media/usb/cx231xx/cx231xx-vbi.c
@@ -357,7 +357,6 @@ int cx231xx_init_vbi_isoc(struct cx231xx *dev, int max_packets,
 				       dev->vbi_mode.end_point_addr));
 
 	dev->vbi_mode.bulk_ctl.bulk_copy = bulk_copy;
-	dev->vbi_mode.bulk_ctl.num_bufs = num_bufs;
 	dma_q->pos = 0;
 	dma_q->is_partial_line = 0;
 	dma_q->last_sav = 0;
@@ -383,9 +382,11 @@ int cx231xx_init_vbi_isoc(struct cx231xx *dev, int max_packets,
 		dev_err(dev->dev,
 			"cannot allocate memory for usbtransfer\n");
 		kfree(dev->vbi_mode.bulk_ctl.urb);
+		dev->vbi_mode.bulk_ctl.urb = NULL;
 		return -ENOMEM;
 	}
 
+	dev->vbi_mode.bulk_ctl.num_bufs = num_bufs;
 	dev->vbi_mode.bulk_ctl.max_pkt_size = max_pkt_size;
 	dev->vbi_mode.bulk_ctl.buf = NULL;
 
-- 
2.54.0 (Apple Git-157)

base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea

