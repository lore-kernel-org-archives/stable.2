Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061815;
	b=BYJdb68iPgVr90qeKmCZZUlT2mAh/mZmIjRv+XdXDbXh/YNsedFoFfFTKwH3PmEA7djf
	 3D9Nz+0h/1CIW1SxX6Pj4WtCf+jNvhxkA6y4p/Zd56aLoJhC9ZiN2UKv/1kSP8VUGf+j/
	 zELXwi6YmWBl4owswIqL87yPPLm+PHYGnufV0bAJWB7x3pLS6VN+lxP+CZLshN52Pmdwv
	 4vcJw0UDaqXGaDZCE//aaRnFLcm/tHf2nRDunZF8uSX6jvEx5GjRnmwmyaN12/HcXdNl8
	 wvarrBDdIAbR8b3nJ0ME74w77G7LYJSUpJBxISl0joybWpF4znO+zHX2ovnPISpfrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061815;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=dAgl4FR6NenAGFQyGJAhgtVAxgP9FUjrJ6lO2719xZ4=;
	b=YsEY4snWLPBGIYuIT1Gg2lqzRA6dAkbH7aLqi6wh0/GHR3o3MdsEOQY7u/Ijb4veTSqo
	 aKIm0+K+Fylmcf2/Hk8Gc0N2yIgRMLe/le0aajJs6grDhdLe55yUpKXB/zPG3P8NfETYR
	 VPum2+ciumf/MI6GAtvwXmJax9Hz8wvf/ni5iQJ1OduHYCHs9UEogRoumE0/7+mbPKZsQ
	 M9fTjnrmD/pCcuV6dTlq397gzTvOqy9dhdNMh0MfHAOnpmjjENbSKxrxz6P/ytFibf/9l
	 uMtAWrl05a7B0IRZ4L0sk/DxUVeD+KdMzxRFzcT943tHxylkBLlAph7pZS61DMRggEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YapBzy7q;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC24606A31A;
	Sat, 12 Dec 2026 07:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YapBzy7q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dA
	gl4FR6NenAGFQyGJAhgtVAxgP9FUjrJ6lO2719xZ4=; b=YapBzy7q7Ta1IQ+Yn9
	mLra6iyomMjkNA4syn1WzXxDnPA/rM7jNHRTKjOw0fnoGQyqc9Cej2U4LVCzkDlb
	v6PZTpN2hI1TDoVF+pIISotabFEgZJKjgalmpO0J7eUKtcdIReda/4BL4bVQoYMw
	JACW60Amz0uzZHFp/HUbW/c8Q=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3RKSQ_BxrGDRTLQ--.50093S2;
	Sat, 12 Dec 2026 15:49:50 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] accel/amdxdna: Hold carveout->lock in amdxdna_get_cbuf() error path
Date: Sat, 12 Dec 2026 15:49:34 +0800
Message-ID: <20261212074934.176774-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212074548.176094-1-yyymoon3@163.com>
References: <20261212074548.176094-1-yyymoon3@163.com>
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
X-CM-TRANSID:QCgvCgD3RKSQ_BxrGDRTLQ--.50093S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw1fur1kWw4xXrWrGr1rWFg_yoW8Cw4kpF
	43Kry5Crs8Gr18u3y8tw1Uu3y8ua1Ska1rKayfWa1fAF98AFnrX3y3CFyfKr4kKa4xGr43
	ur9xtry8ZF1qyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-AwrUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9h9Iamsc-J84YwAA3E

From: Ziyue Luo <yyymoon3@163.com>

All operations on carveout->mm are protected by carveout->lock, as done
around drm_mm_insert_node_generic() in amdxdna_get_cbuf() and around
drm_mm_remove_node() in amdxdna_cbuf_release().

However, if dma_buf_export() fails in amdxdna_get_cbuf(), the
remove_node error path calls drm_mm_remove_node(&cbuf->node) without
holding carveout->lock. Because amdxdna_drm_create_bo_ioctl() calls
amdxdna_get_cbuf() without external serialization, this can race with
concurrent carveout allocations or releases and corrupt carveout->mm.

Acquire and release carveout->lock around drm_mm_remove_node() in the
remove_node error path.

Fixes: 3cc5d7a59519 ("accel/amdxdna: Add carveout memory support for non-IOMMU systems")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including amdxdna_drm_create_bo_ioctl()
calling amdxdna_get_cbuf() without external serialization on carveout->mm)
were manually traced and verified against drm-misc-fixes and torvalds/linux.
Compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

 drivers/accel/amdxdna/amdxdna_cbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_cbuf.c b/drivers/accel/amdxdna/amdxdna_cbuf.c
index b82646594..c2a123e57 100644
--- a/drivers/accel/amdxdna/amdxdna_cbuf.c
+++ b/drivers/accel/amdxdna/amdxdna_cbuf.c
@@ -272,7 +272,9 @@ struct dma_buf *amdxdna_get_cbuf(struct drm_device *dev, size_t size, u64 alignm
 	return dbuf;
 
 remove_node:
+	mutex_lock(&carveout->lock);
 	drm_mm_remove_node(&cbuf->node);
+	mutex_unlock(&carveout->lock);
 free_cbuf:
 	kfree(cbuf);
 out:
-- 
2.53.0

