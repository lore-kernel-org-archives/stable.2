Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254894;
	b=26wwVdADCqf3ypWjLtLLQLbtd/DBoFxSMbI+5Fczqm1v18pIJ7SXW5ov61fG92fAHpOP
	 F43jGzHeY0BTWVR58xV4/g3vbWSaXf8vLUv7jO8BD7OBXi7AN3psh8ezRBes0Q27+CYia
	 0It2CvWJtM2Of0EmdhcNDHBo3IZCyqd+KRJD2AD82HWYDXfhO/j1ZL8zCFPJSQoMv8xxD
	 4X02RJr7goc3LGxvC23wogoK0KqwrN4/XHeq3zy0eJRC7wnGFNTJisuPTROmsXf2Sf7lN
	 PHttEkf8GtXJmPdavySukkFcAvL6ZbEByyLoS8mRSLjj6g7BVgJ1wXqTEH/r5+AXuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
	b=SNXm23MqiR9+YkaNPzOHObbXyljKiMXW3gedwmmA4WuikTF8gF8i0mpgd1mRGu7GJDub
	 6dlqIqscOg6thPLgDLxeBwusB7XGWn9akFabGSSCOl/yjVqH4jRRBUysviYwtjZi5Oebz
	 YalvIKMI3xbyKamd9pZmF2bcBa/m77iq8VPcs7O1mKMKNK9EghmVUKQqNRVpWMLR9mQyZ
	 ipRsyMtwvnnf69Fxu1kWTxwGBDF1Dp5G1NPL44D2NQY6uxBYMIgc8LRixjdmHzneBscnw
	 yU+fmkzzCAWAn53R9Re0KtVPg9435/DLlW6CMZjNffzMcKLtImgsg4qj4n0D7ecE5MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XEc5UUi7;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E51606A322
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XEc5UUi7
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-702fd86d674so4275793eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254892; x=1798859692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
        b=XEc5UUi798Q3iem28rdVb1++thko/mo0pB/MRtYD+6aYy2om3gYrMx5sqaqOo1PiJn
         rQRsePFAoRxgYx1JYo5Li+0QerhTjir9niJttsVnfctAjxj9qGf5l2s8vWVYrw38I3Dk
         mApcO40T7K2/k2+1L1/Lwq+WCIt7wfh95DaZ0YyjX4z8N7QJkCfxe3MitQo+rBpK3lJ8
         y19uXn+/1GgMBIGaqtFYurGbQjkNpiWiMbWDMAM09mFTqjB4o4imLFX2AN74iPNOaf4V
         SWM2eFm1NGKoZQeqkBwgFQ108JGH+g4R4MR9JU0QW42h5baUevTfMrPh5SLOt5XFkaKR
         LSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254892; x=1798859692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
        b=QeNXJ6UIyQKa7TXVuoo/aYOMwrnpCtYRqPz6znXrFVSs1bHsQtn3NYzBxnPZMZdMql
         QE1UpLAD2K+SRRUzGBj+XqhCUMoMZwwyAT1K79T4a0LaOOW6aZvTFtoSgThETGZiT8PR
         0Y6bp3ROV0hxArepfIINXHxvyrrTc5aOWxzUfuS57Boe/FGpP9VjZ4frVmhQdFWkTU9b
         uO1MaRUhnQMFB+nUTi46PMxVHepRZWu8GGbL7FUm2H+LJUizTviNlTsM+SbizjdgI2KO
         2FDYH+pnNOLkqIxtvbHGV2ZoibCf9V0xqWfwBxi9+w/hsEV11SqV7iArdZtAlBpFV70z
         kzUw==
X-Gm-Message-State: AB4q+uEfDlWhRn2LzMW9FYpg9mk1UQPQE80cmkf8/vAH8cDrqWzLv+zM
	zPz1cPUeIcsvwL1l6yiLWj9AEH9kmlKNBI3jjQASFpVVH6MrUAbS1ZBMaUGBRGsn4CekAkKjrgU
	kkImYM8U=
X-Gm-Gg: AZFdTZf3XRWC+twESNKSqGRMKmxxr8Mw5PNV1SUZ/FNnj4RSyPOD6A8S+o5lFi1qagF
	AUJiwhrQ9Ay+UedietiGty660FfUMqMzwxBi0G2ToIEnZhdqY5wxFY4nR0BG761wuJUrbQ3fBLg
	OtSPzUntiIoKhBjND/qBN/EWy4tkeF0Y0J9AIqXMv+6kRkvRXsCrvPsDzpLynDgmwM+GitTbQHy
	rR07gKg6eMSBIOcMfotjRkWP0/Qw2rkRtUCxn3Ug6R7kdOaOKQ4hprzSUEtnTg1VtsE/HluW1aq
	u+dXhUuXStAxRp45zYKZqJ3eEU4yLUAxzmdmWN43O+kjEyBazQHwt+tJXIigtzLhrKXvpfUF7PF
	ZMHqGjMqu+Xxo7yA8PzmzWbvshcnTVMaPq9WobqE/vzlZ0nGWINWOR4t4W58rxANka7nR5IesZn
	1Q6kRxnkk2JSUFFvJuKhXz1LezY777ZRcY6CeCjusxomP7+1LForyknMbB0Mn6YNgxiOQUJSY+4
	TsNjQcfRnNafg0Hnj1yxBMe31bZuuyBvkqw+XwUczEZevVgI5e8Iil9ve5IaIcV41GClz1o+i+D
	7GWoG/86/xE3ANNH0WL5abt0rLbbdOLhMMQl7h9bDN3xDbH0BpmJ1PXtu7cFg6Sz2DfyiZxyzL4
	MwrzBzfHk3+G93DeSKnnaCY/Jnu/lGEZf3+QRwvEiEWbRGjEpG4VNoVumgQ==
X-Received: by 2002:a05:6820:160b:b0:71c:86cd:d830 with SMTP id 006d021491bc7-73ac3c21a16mr9970437eaf.27.1798254892509;
        Fri, 25 Dec 2026 19:14:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 08/21] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Sat, 26 Dec 2026 03:14:20 +0000
Message-ID: <20261226031434.3144574-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 84f45d800ab21560491377806de81f9b3a0abcdb upstream.

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207005157.2228682-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index a15d13d2a326..907494c8e02a 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 
-- 
2.55.0

