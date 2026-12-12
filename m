Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061601;
	b=kH4Q8R3rnKvxckhvcDRbklkl1wk7Hr3yHoAuWoqjCKhUPBomcd7ThzH99s7VJkh+S5G5
	 oAz7zv5lrnrAaowdnFm2vPrBH9ZW2369In6e1zZAMOxchl8yV9PSGdG3d6miaWg1iqVsr
	 SqW0bETgBA/+VcQiiYBj0XkTz/Y60uZBt0o4PUlFkMCcPKlkkTXxdcw0TRj9qUpxmiGjY
	 jhtndw8Q0u79TtO4THv8MwprKCngsiI7VtS3kB5JOcYUgbPpFJna+YvpORkxXpWDRvUqF
	 PkDrxriwiFFWB2U9Zs0j9ayeIve3Bs3Q0TWPrn61tcMeVJMmAjoEN6FrKrTsObsQtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061601;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=thM9L8iKHhwvYytn4WsJIdBidWpd+FQij8DzfN1PhE4=;
	b=D9PJZeyawjs4twNmwQr0TX5ZAy1J3CJgkewqsueEwbUw/oXDBDTaGDpcOlNVLcu2F9Vr
	 p2XZlHDqWyfBq2xrM4k2RsbbILOlUNn4eOESzvyOOvzB3QXhBaHChOm3d0dwcPJAQqriK
	 3c3o7lWT72br381CA8iV5D2RKJtepsrLP8QZCnPiumnhL9bSpuMkj1GpYT2NKxoAIcCO1
	 HZBz6efeRsshscfoEHG/8UmpHEDMrMe66fDZn8f4j+Gv+49sSAzi3FXGc63KGo9iSJT7I
	 Y7KNCEDuWsnb/MqrDiWCHIMPrnUtkjQBXRWTBWTXDLvSuDXTFqJryUtWwDx6DIlcX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OZwCZ48v;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314E4606A31D;
	Sat, 12 Dec 2026 07:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OZwCZ48v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=th
	M9L8iKHhwvYytn4WsJIdBidWpd+FQij8DzfN1PhE4=; b=OZwCZ48vz3ypcF7Wwf
	nxBkm/b97jV30yyPp9t2f6Z0WS9sowOuT/js+TQ6fVmrSIj6VG+gfKnVIbJTBRhB
	ardDRiFKA0AaEPGdhC0cXtCQ+CaGqsf8Rxxye7AMbkOJv4BIO5EXWjkde1N6t4g9
	2cuC1kM4XHzBKBr2KxWedPRhw=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnj9Gw+xxr0i0KPQ--.12254S3;
	Sat, 12 Dec 2026 15:46:16 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] accel/amdxdna: Use unlocked dma-buf vmap in amdxdna_cbuf_clear()
Date: Sat, 12 Dec 2026 15:45:47 +0800
Message-ID: <20261212074548.176094-2-yyymoon3@163.com>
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
X-CM-TRANSID:_____wDnj9Gw+xxr0i0KPQ--.12254S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1DWF1xGr4rCrWDGFW3Jrb_yoW8Zry3pF
	ZI9rZxCr45tw18uayqkF4q9rZ0ya93G3y8Kr4Dt3y3AFn8ZFnrXFy3AF9a9rWDKw4xCr4S
	vrW7t3Z8Xr12yF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pt2Nu_UUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC1AgTNWsc+8it8QAA3i

From: Ziyue Luo <yyymoon3@163.com>

amdxdna_get_cbuf() exports a carveout dma-buf via dma_buf_export() and
immediately calls amdxdna_cbuf_clear(dbuf) without locking dbuf->resv.
Inside amdxdna_cbuf_clear(), dma_buf_vmap() and dma_buf_vunmap() are
called directly, both of which require the caller to hold dbuf->resv and
enforce it via dma_resv_assert_held().

This triggers lockdep assertion warnings whenever a carveout buffer is
allocated with lockdep enabled.

Use dma_buf_vmap_unlocked() and dma_buf_vunmap_unlocked() instead so
dbuf->resv is properly acquired and released around the vmap/vunmap
operations.

Fixes: 3cc5d7a59519 ("accel/amdxdna: Add carveout memory support for non-IOMMU systems")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including dma_buf_vmap() and
dma_buf_vunmap() asserting dma_resv_assert_held(dmabuf->resv)) were
manually traced and verified against drm-misc-fixes and torvalds/linux.
Compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

 drivers/accel/amdxdna/amdxdna_cbuf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_cbuf.c b/drivers/accel/amdxdna/amdxdna_cbuf.c
index a504560aa..b82646594 100644
--- a/drivers/accel/amdxdna/amdxdna_cbuf.c
+++ b/drivers/accel/amdxdna/amdxdna_cbuf.c
@@ -222,12 +222,12 @@ static int amdxdna_cbuf_clear(struct dma_buf *dbuf)
 {
 	struct iosys_map vmap = IOSYS_MAP_INIT_VADDR(NULL);
 
-	dma_buf_vmap(dbuf, &vmap);
+	dma_buf_vmap_unlocked(dbuf, &vmap);
 	if (!vmap.vaddr)
 		return -EFAULT;
 
 	memset(vmap.vaddr, 0, dbuf->size);
-	dma_buf_vunmap(dbuf, &vmap);
+	dma_buf_vunmap_unlocked(dbuf, &vmap);
 
 	return 0;
 }
-- 
2.53.0

