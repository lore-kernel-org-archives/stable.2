Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072916;
	b=cUcNJQu487MvZD1lWnj7QMDVG0GuJul2m2iqXaibQaLG8B10X7YxX2hf0+tuiwvZMpZm
	 G1haVA4wFPFIybY8u8FzqLd4/sLM1V+VR09MzB42NC7yifwD3iHyCEFQKUIe1nc73Uoc1
	 Z/TLHyvrmkJfLl1REjqZYOKBv0m/sXhuaQZmEAxFcf51LzPXAQuFhMb2wQUWPBUm81m4y
	 aRK5L15W3YjH4nccA5shaDHH9UvOYcgdmPegyuTmvCQ1PbAXmJUGEf71CUQe2ovzYkPlz
	 jD1i8XfZbDspWUWT/FhtlBbRSm6rGNEYpUKGLAJ8LZTYQZHp9VBvzWLr6joKSUq7HgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072916;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aoQhBoR9f85NUnv3DFTBCd/jhGbgfsuRuLgU7+kHCAI=;
	b=oRpB+7kYedERZ3fF/Zwg7GSQXQSAVOt9dk4h4jqoF6l+aAJYzk7iknWMeeVtG9MeXEOm
	 /cA94HeZm6dLkNvoucD3bw0BWy7m6txxu2HMOvkeRyZbA/jfP/fwmrCJlnvUzMojse6xa
	 OoPhbA4vGwkNJV+feidCU/iBKdTK9YUpANlIwgVx74/KsMDgHV3nR0V4FEOcHllG12aNF
	 E9n466O/c7UwQIEKNxg1idQhdZLfLExP+JZr1HA0l4KqPHera+x8ceJcdhFxXWLZDwT+j
	 x+pow4HkZU6vUPfh3r6wn6p1Ym8kCyIjGrNlEfB+Upa2z1odpJZWXxXBnHQd0NNIG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mPNPezsq;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37E3606A33A;
	Sat, 12 Dec 2026 10:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37E3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mPNPezsq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ao
	QhBoR9f85NUnv3DFTBCd/jhGbgfsuRuLgU7+kHCAI=; b=mPNPezsq4FKZAfPdAa
	PzftFZlXWxzZxJOTjJqeD2BxfZZqGP4VVqWW7ZALos1Yrmcuj1JSd6Gh4sIS3L5u
	vEwURA9gn2pD53i49ZFcmXpEJbnN7aTHimPdnsZctLs9ffC9GnIJIMsq9VlMST24
	+kbhjLmMkY20B6ja/2NyPSN1w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3XzMAKB1rQ7LmKg--.50894S2;
	Sat, 12 Dec 2026 18:54:57 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: microchip: mpfs-sys-controller: remove extra of_node_put() in mpfs_sys_controller_get()
Date: Sat, 12 Dec 2026 18:54:56 +0800
Message-ID: <20261212105456.82980-1-junlin_0118@163.com>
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
X-CM-TRANSID:PSgvCgD3XzMAKB1rQ7LmKg--.50894S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF47Zw4kXw4fuFWUXF1fZwb_yoW8Gr17pF
	WUGrWayFy8KF45CF1v9348CFWYv3ZFyF4q9a97JF1xC3WfW34DAryav3yrWFyDArWfWw13
	Zr4UAw1xG3ZrZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgcTPUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wEsv2sdKAHgcwAA3F

mpfs_sys_controller_get() calls of_node_put(dev->parent->of_node) after
of_match_node(). Neither dev->parent->of_node nor of_match_node() takes
a reference on the parent node, so this drops a reference owned by the
parent device and can lead to a refcount underflow and use-after-free.

Drop the extra of_node_put() call.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: d0054a470c33 ("soc: add microchip polarfire soc system controller")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/soc/microchip/mpfs-sys-controller.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/soc/microchip/mpfs-sys-controller.c b/drivers/soc/microchip/mpfs-sys-controller.c
index ef27e1083..eebb42929 100644
--- a/drivers/soc/microchip/mpfs-sys-controller.c
+++ b/drivers/soc/microchip/mpfs-sys-controller.c
@@ -241,7 +241,6 @@ struct mpfs_sys_controller *mpfs_sys_controller_get(struct device *dev)
 		goto err_no_device;
 
 	match = of_match_node(mpfs_sys_controller_of_match,  dev->parent->of_node);
-	of_node_put(dev->parent->of_node);
 	if (!match)
 		goto err_no_device;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

