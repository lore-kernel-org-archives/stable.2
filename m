Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939949;
	b=NOEg6M0OMyT/2tUKWHqsDyb+g95hPleRZTR9gz5+JpYA4cpWymuYYPk3H8haSiJ92Zgp
	 u9qXxp4t8dJwy58RZV/b9jaemCataVfsXvcVR6+ET84i9Pe79ltaoO9LX3TjKTv1UFg/T
	 uHebfWpw2QxKtRxWUpZBm20YVo0+tGn0xLJEXIWv2yN8reGJ1VnTwNiChdmHcoJp8BMtH
	 /dC1ckYkCv9nhCBg3rm31XCgJ51iLScAK9Kig54zQqhXg0Z6uSe4NDRIkPMUPqP1gYL/W
	 lOoZLg3+F/WXIHKioR6x3CKItln5NxS/Zw17cgtabFJnlEa69zrons0H/wifY1v/LaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939949;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
	b=hMB8jjBbbqFhi7wnEk2f7t5exieZf2GOmEGhgeqUkuYUelkS9zEFvU0N+uLtkmaZ+2W0
	 fStiwLtMW41JYI1SqpY6Iscu7RRYAunuS+Dd+U2r1AszaErT4TR+FDqV6YIHZhKX4TtMr
	 8eFAmkDG/dam+4nOp6xMTiAAQK2SoACKYUcnWakf8cfcjLbD3Mt5FHuIXqRORdE0/mqY0
	 6wEd/TNy7+eVJLzingrG28fK2JZaNCSKuiaezEwpK/cXWmV9ovjQ/uXWOELtTgUNRx/WL
	 1uB5oc0suYr/rb0V5r0t+mH3xd55dTIomqlvC2DFI1ALz7G3G/7U6gz7QGmCH8dMNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPAkEsKe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nKJhcXef;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5DA606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPAkEsKe;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nKJhcXef
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796939947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
	b=KPAkEsKeEXfb7AhCVOjG1fbkzng4zIkW/8G/hspfB275g+m+npCkx6oxmj0KbFDtIhiAog
	UXdNB9hV2y8joGScEX1J3Uty0c8ltsipL5lS9KM3Naadbap4HvzJBLZDcAu6ZRrJQ50foh
	jo8Z6DAWbndBq7SYYcB+sUpkARqxZ4E=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-CMc8VKsYNkyH93l3zcRSFg-1; Thu, 10 Dec 2026 21:59:06 +0000
X-MC-Unique: CMc8VKsYNkyH93l3zcRSFg-1
X-Mimecast-MFC-AGG-ID: CMc8VKsYNkyH93l3zcRSFg_1796939945
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91c6c1e082bso209846d6.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796939945; x=1797544745; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
        b=nKJhcXefzkFry6Si3O/jd6Wk27lXebTHdyZyYR+6F+T4QfXAXuh+q0IU/V/eFnmdC4
         r5fYgNSnyhZcX/ydA1MfkCs5cR5ZBK6ovXsOnU8tIfZeMASjVee0RsyaUyuWxHJzWbfz
         lzY7NS7uFLU39m3cfi2htqvUR7vXuo0SjwwGdh15iEK9qR77B/B9C8JAmxALWRx1028P
         H/WMBtP9CKpep8bJwjQysSbrSTGMSNw1euNF/hignjAUXsj05UVRW62ECnwkjO6OhCgK
         vj7TX6UZhs3WWCMGnW6j/hag3thLw9B8Ys9o0V/oLEg398DU7Q9IYxvQfE9bH9+fHjux
         fTKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939945; x=1797544745;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
        b=A3rl8zt2rLiSpOL21yO8LOPMKGeaVnlmeubF5KgQaUWWRNLNeVC2U0B78CUUD+vguv
         86ye/EvE3ly/DiT5TZ3w6NYzWJT0wjuTdCeShVUME2K3WQRal/xJ9u2cuBRb0uzwIbZY
         Mhb5TSWk/VLOwSwi77++7CbImCiiDP1UDbaGw1rQEa9UXdAfcvJ5GYN+EW89s2lrMEd+
         /AYNhrA/P4zZmCrO8qRS8RxYr9SYmTTOnpbVyk3Zidnjqvji/79uQwL+XPQSk6upvKB/
         eclEDwgmbEW6hUxjQOt66GIobaXWdmnvmntglufFbNi8E3UCLnm5Ueade5Ulida9J3r0
         WQ/Q==
X-Forwarded-Encrypted: i=1; AL+hErFofX3h/F2rigd/934KZr2LmRLaBQcM4HzDSswKoXOxtu6x7amFH/t57va0jy0UV51hBQMaBO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErK9V+vguF0MNxBVRS6vZenP/dRsrtG4XYrTPrk0AIt+2COF4A
	XfYLp7xXIlMzYdLlypu29OYAkOK7yHt714fO1iJXH3A9IuOiv65vRNzARtYN4JukH1IZUpKEeBb
	Lt0DPUkJ0NnOXERzi3szW7qnY7wDsp9pVVFdFR461UbF97w3NjIeQYS3CWQ==
X-Gm-Gg: AZFdTZcUosuyby1wKaqPQeSqp/DMwuMlUQYbyGGCtUWl/ptb5PMzHaT7FwsPClHdNAO
	aeiuYFXnBhnBsNR4QMRN4ZL4nG4BJNmaufIjzrI1gLP48s9GEU8zm1d9+ax7g3EteodLjjGc5zn
	KLxSxTXvXtQm6+yJsLKRbPuRvqvTvf6mESZdiuJXYfIhdJI+DYvumLNG7kS7NJlDNa0R+fA99hT
	Keg4jsHucCgOsehH2vNNx8gN49XjUROz3PfjHGdoOEoU7yDw17JaSV18/5tF3G6uKhPRkQVABnq
	GEEYW1sZ+ISPXbIeh9k+QMGzrBW0T6noN0bDDxpDIUytTLtS9K4Z12yR/DZiZiOZ2kQSXuVzz74
	gIbLUjSQMGeeQWAyDy5w94UdYSwuLrmRfCgjbqcZM0jup3n2Oo+Qi6Tsi4mT67KsdWukGLVp+bo
	E=
X-Received: by 2002:a05:6214:43ca:b0:923:b450:ea53 with SMTP id 6a1803df08f44-923e79f5ed8mr658536d6.13.1796939945155;
        Thu, 10 Dec 2026 13:59:05 -0800 (PST)
X-Received: by 2002:a05:6214:43ca:b0:923:b450:ea53 with SMTP id 6a1803df08f44-923e79f5ed8mr658166d6.13.1796939944619;
        Thu, 10 Dec 2026 13:59:04 -0800 (PST)
Received: from jkangas-thinkpadp1gen3.rmtuswa.csb ([24.20.139.33])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f19e72sm4910566d6.43.2026.12.10.13.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:59:04 -0800 (PST)
From: Jared Kangas <jkangas@redhat.com>
Date: Thu, 10 Dec 2026 13:58:46 -0800
Subject: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBuwnYj0KsOPYFMN0k4aLQPx7
 oO9A7wbTaqKYYAbqzQ1/RQM4DrAZeOyCmnEAOh7PzrfT3QddlbhTHIWbtooZqbMtlPyQ1zcML1
 SdNgBHlWSfv/3e36eH6qE2itrAAAA
X-Change-ID: 20261208-upstream-etnaviv-dma-mask-f24dc1483fd1
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michael Walle <michael@walle.cc>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Icenowy Zheng <uwu@icenowy.me>, stable@vger.kernel.org, 
 Jared Kangas <jkangas@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3938; i=jkangas@redhat.com;
 s=20261116; h=from:subject:message-id;
 bh=5GKWTupLC3LLoJcOFVooJLcayFrqrZdvvM1qz/ZYaCA=;
 b=owGbwMvMwCVWuOLFbN+O31GMp9WSGLKlFZbVFqX9YQyw0W34eKW/z+pNj45+z78nB/0zp+1U3
 d6VbtTYUcrCIMbFICumyPJVNnhZr2+1SF/YvlCYOaxMIEMYuDgFYCIztBj+ChtLzJh2e3Ndh2pl
 6JPQiNmLtE52/gxz2LXIYt66LBP+vwz/a4+/naf1VaFq4XIT5sraF3X/BY7mGhbkdKaLuvFUflH
 hAwA=
X-Developer-Key: i=jkangas@redhat.com; a=openpgp;
 fpr=F51D53A68D4D7B148E56BE5571A8E89B4D88FB5A

From: Icenowy Zheng <uwu@icenowy.me>

The etnaviv driver wants to use 40-bit DMA mask and 32-bit coherent
allocation mask, to be able to access memory up to 40-bit, but still
limit page tables to lower 32-bit.

However, the call to of_dma_configure() next to setting the masks ruined
everything -- of_dma_configure will use the coherent allocation mask to
clip the DMA accessibility mask, leads to a setup with both masks as
32-bit.

In this situation PRIME imports stop to work because of SWIOTLB getting
activated.

Set a 40-bit coherent mask before of_dma_configure() and then the real
32-bit mask after it, to prevent main DMA mask being clipped.

Fixes: f5be833dc86f ("drm/etnaviv: use a 32 bit mask as coherent DMA mask")
Cc: stable@vger.kernel.org
Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
[jkangas: '&pdev->dev' -> 'dev' per 72dc70a062f9, add Fixes, Cc stable]
Signed-off-by: Jared Kangas <jkangas@redhat.com>
---
This was originally sent as an RFC patch by Icenowy Zheng in [1]. I
encountered the same masking issue recently, which manifested as a
compositor segfault caused by swiotlb bounce failures. I saw the failure
in the following environment:

- Toradex Verdin i.MX8MP board (freescale/imx8mp-verdin-nonwifi-ivy.dtb)
- CentOS Stream 10 kernel (forked from v6.12) with v6.19 DRM drivers
- LVDS panel bridged to MIPI-DSI via ti-sn65dsi83
- GPU acceleration via etnaviv
- Mesa v26.3.1 and Mutter v49.8 in userspace

Note that although the v6.19 driver was used, the relevant logic in
etnaviv_drv.c is unchanged in mainline. When running glmark2 with the
above setup, a segfault occurs in Mutter with the following logs from
etnaviv:

        etnaviv-gpu 38000000.gpu: intr 0x00000001
        etnaviv-gpu 38000000.gpu: event 0
        etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), total 32768 (slots), used 1542 (slots)
        etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), total 32768 (slots), used 1542 (slots)

The overwritten 32-bit DMA mask causes a swiotlb bounce, which fails due
to the allocation size. (Even if the swiotlb size were increased, the
failure would still occur because 4096000 >> IO_TLB_SHIFT would still be
greater than IO_TLB_SEGSIZE.)

With this patch applied, I no longer see the failure, so I'm dropping
the RFC from the original submission.

[1] https://lore.kernel.org/20250719064624.690606-1-uwu@icenowy.me
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index ec1352c1b09fa..fea1db0bfde1f 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -656,9 +656,11 @@ static int etnaviv_pdev_probe(struct platform_device *pdev)
 	 * To make things easy, we set the dma_coherent_mask to 32
 	 * bit to make sure we are allocating the command buffers and
 	 * TLBs in the lower 4 GiB address space.
+	 *
+	 * As coherent_mask may mislead of_dma_configure(), set it to
+	 * the same with main dma mask temporarily as a hack.
 	 */
-	if (dma_set_mask(dev, DMA_BIT_MASK(40)) ||
-	    dma_set_coherent_mask(dev, DMA_BIT_MASK(32))) {
+	if (dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40))) {
 		dev_dbg(dev, "No suitable DMA available\n");
 		return -ENODEV;
 	}
@@ -674,6 +676,13 @@ static int etnaviv_pdev_probe(struct platform_device *pdev)
 		of_node_put(first_node);
 	}
 
+	/*
+	 * Now as of_dma_configure() is done, we're now safe to set
+	 * coherent_dma_mask to the real value.
+	 */
+	if (dma_set_coherent_mask(dev, DMA_BIT_MASK(32)))
+		return -ENODEV;
+
 	return component_master_add_with_match(dev, &etnaviv_master_ops, match);
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-upstream-etnaviv-dma-mask-f24dc1483fd1

Best regards,
-- 
Jared Kangas <jkangas@redhat.com>

