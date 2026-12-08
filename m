Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736334;
	b=ZDb20a+svdHUUbrhZgKIi/v98zOWOgkvQipOU9unEVoSZ/geJLmKWwEAt2BWOUcLYsln
	 SZuevz71rce7b9ifPQQYmTebkfGhcEbzHnS7yniXTGnN8KMY9shmTIyh4XTYWnEz60yqW
	 3Zgepkk1cG4tF1RWJg35HYpmcYyPnahUGpIABYlhLfudbwuFkVgV5j3GUCbRz5u3rZAhj
	 prLb+amLWEn6LMNkbGEcDk0bpSsdqPWdbB11FmlvJ59CmhKwJax19hZcFOY9LoJFPtosh
	 Hxzu9uVucNw6AuKVIsNbaN+QlaTHnv4da0mVR0e5QFCfHIbEW3IhHV3FKYkhTe7BJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=;
	b=1F7YQ6q0IaoHFPvqy8yXVvljWoTyF3ZFiGdwbQa5KpQE1eecfFaD1oF5dFkHrKIkYZ/5
	 TGmO4CMfFuHkUp8YToSk5iMRTaRCmFVZ1Gy0u5jukWUEaAEqLEzPQYmDIL+jfKTndgWtz
	 sy05ZQzJwKilLcNtJrc84zgnWKH5YUEOMlI2aGkY+6dgndTxoM0jtOIP/lS+xCIz8N4tr
	 rX7KDm8ghrNfDR7qw74oaC9GcEdOxK3mr2PFvU70PPScwyUMrZm81CMBIwCUSNujJJrVW
	 4dH2Q7YkWpbPn42/yAu86IRLbgNULuhhFpRsbvTs0fRTnWwxFsT+xF3RiqEGXhsdDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcNeoAcG;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A2606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcNeoAcG
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso692501a91.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736334; x=1797341134; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=;
        b=YcNeoAcGnFwoVEOkg6qtniHPCaZK3WQlMBZm13yR7n0PTi2gxCy4+kGnNQOV0hsT6f
         H+QIy05D2mw/53gtSLBRtDPo4JYmJ1R2DrZQDCdTrE3PeohZ4mZJM5MbydZb7x3h3FvN
         CwDR3X0XHYN896ERCGC1idYi464F1+WtyxjgYUN1VgOV+mr0JiBfq0GgoJk3i/kZWUHT
         WRvPOzws36GnpDoMlo81CZxgUqVJsbqh+ZF30RyWngP9Avkd4NvJVUaZuv3MlkeOyFM9
         4ae4WfnOQDfEmn2mDWAUX/3bzaTdA99Mn5ZaG/wHHMyxAQc8mjgIodxR8sx2TsEjIv8V
         1Rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736334; x=1797341134;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=;
        b=E3ScirekXG1/BUdHPoAJL1myx7ynKW+2nEmomlXZgLyIzS6cFR5l9vSJ12hROG9Ojm
         P+d24YrzjJEQzNAHUL7Ddb+Z+WlYseq9Kk00U1jy4YEdc2dMHgTHkctpTOYhMVjGz4oo
         VyiIQV5HhOMzFj/xc7ChttqTo1i3suTnR33cY6WItz3hNh0ocr1V2klZx3YN4fo9TrJM
         ggDHXgjYSVlhuroxOoGfd2svOG/RT1g6piGwwDwaxweDIIajW+ZxyFhTDz1JDTW17neo
         g0rwtb6zj8E/Sn3WxqAC7SIkhgEagQkIteHElqnosBZhngqHCYdiBlWs5xQd7cQ64kWr
         S4cA==
X-Forwarded-Encrypted: i=1; AL+hErFhH4BkZ5GvGLTCGp6eq5wf2L/iQzTpRjOg2kTduybn4r5hDCR8bqcDu6i+1gp/WL9vuOPZsmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/I4xErgkXaiw9scGmn73zv3AD3Z24DyGQL8aabQCd6bItW1x
	ETunSz21d/nfgJSZcI4NrgK3VqeHD30t1AU0Fh8Qs5spFthUWv2DBKQ1
X-Gm-Gg: AZFdTZcKHV7ttVYH/lvD2ggzKa/FuixDS4pNCkUHvH3rBRHu1ih95LrpvQ+1zcuoGlD
	s7z97NoURxQzww44/C1cRClhH7BFfdNwsGuVbs2NyPsXRjIgln+fBiw4R+MnvEwhpNwxDbOMDHZ
	NAvq0vhon2AVJ5jZ5JI6b/Mp7KNS/FZ8NhDkJnX8ubHF07GSJ9zGnTgEO8MowiR9DTGIUw7WIoI
	AuEbsygsOIjcCnum8Mio2cpjhUK7Aaq6cgH0K8zWAmO0Ub45fyF/+kFNMFdgfbXq+dn1QBhyEka
	mFCM0klJl5kGQEm6vwO2clU4FKXW71XSXHAR2cIplIm8n1Hpi9VoQ1AONezYbkEmtIl5v75Z5qn
	F16f8AWKTS64rKQgyNQQA4miiUTPVeASC23SOO4bD3XsnPVxKAF6F6ia+b2prdUdSvSzDyjg4/c
	0YI+MJfLuwTQvbPo3Q14eq+60hs1ISjh4IPJoJJyn8pOcRfC1MR+V2SuVtIcg93yLbAVzjscoTh
	P4nk3RYpjwOIdLOXgOX8n8VfXHZQnF5xqKZJ8Fw7rShUyqBLmdD0qnwvxDQTl/ZoHtOSOqbWNZy
	JHZlxAhvYSQCCOSjEZVuR7JGmiyTNqF1nrJ7VLD5/jXSYWqU4ID//KIAzGyQ7T5X1g==
X-Received: by 2002:a17:90b:2b8b:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b84bd48f5bmr1680573a91.18.1796736333715;
        Tue, 08 Dec 2026 05:25:33 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm4360349a91.6.2026.12.08.05.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:25:33 -0800 (PST)
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 08 Dec 2026 21:25:21 +0800
Subject: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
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
Message-Id: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPyw7CIBBFf6VhLQaGPqIr/8O4oDC0GFsMtETT9
 N8t6KJbl3cy58ydhQT0FgM5FwvxGG2wbtyCOBRE9XLskFq9ZQIMas55RbWb2wcaj0hVKWSNTDF
 ensgGPD0a+8qyKxlxIrfvMMztHdWUNGnNeDfQqfcod2ZW/sw0qyOnnKKRFQioGwbm0g3SPo7KD
 UnR2zA5/86tI8/3/takchF2LDT75yJsqGKq1kJL0VawR9d1/QCU8xsnOgEAAA==
X-Change-ID: 20261115-doublefree-c43a6e0c0149
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sujuan Chen <sujuan.chen@mediatek.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Zhi-Jun You <hujy652@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796736332; l=3071;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=ouoP6ToQhjrpzUUo8p6yeolkwf5YRwDNO0kzN6u6+hg=;
 b=rg5OmfLXdkGB2ZbXPKOOLE9CdNT/I60ptt7iERY5K3g4vZprXiMVKuMFkNsSeIksvRw88BL7U
 ZIAd3oZMwcGBNvGUVWg7sRIkJb1tDA7eXOfSkMXGC0vj3/lQYirOQM1
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=

mtk_wed_free_rx_buffer and mtk_wed_hwrro_free_buffer leave
rx_buf_ring.desc, hw_rro.desc and hw_rro.pages set.

On v3 hardware, this would lead to double free because
mtk_wed_hwrro_free_buffer is called twice and the NULL checks are
bypassed.

On v2 hardware, a failed mt7915_dma_start follow by unbind would also
lead to double free.

Fix this by cleaning up dangling pointer of rx_buf_ring.desc, hw_rro.pages
and hw_rro.desc.
Also remove the duplicated mtk_wed_hwrro_free_buffer call.

Fixes: b08134c6e109 ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routine")
Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/map/216156
Cc: stable@vger.kernel.org
Signed-off-by: Zhi-Jun You <hujy652@gmail.com>
---
Changes in v3:
- Update commit message
- Add anoter fix tag
- Link to v2: https://patch.msgid.link/20261127-doublefree-v2-1-c0c6d3da3b52@gmail.com
---
Changes in v2:
- set dev->rx_buf_ring.desc, dev->hw_rro.pages and dev->hw_rro.desc
  to NULL after freeing
- update commit message
- link to v1: https://patch.msgid.link/20261104-double-free-v1-1-efa52326702f@gmail.com

To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Sujuan Chen <sujuan.chen@mediatek.com>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
---
 drivers/net/ethernet/mediatek/mtk_wed.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 0bae25247798..0f215dd3d2d4 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -880,9 +880,11 @@ mtk_wed_hwrro_free_buffer(struct mtk_wed_device *dev)
 
 	dma_free_coherent(dev->hw->dev, dev->hw_rro.size * sizeof(*desc),
 			  desc, dev->hw_rro.desc_phys);
+	dev->hw_rro.desc = NULL;
 
 free_pagelist:
 	kfree(page_list);
+	dev->hw_rro.pages = NULL;
 }
 
 static void
@@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
 	dev->wlan.release_rx_buf(dev);
 	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
 			  desc, dev->rx_buf_ring.desc_phys);
+	dev->rx_buf_ring.desc = NULL;
 
 	mtk_wed_hwrro_free_buffer(dev);
 }
@@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
 				   false);
 	}
 	mtk_wed_free_rx_buffer(dev);
-	mtk_wed_hwrro_free_buffer(dev);
 
 	return 0;
 }

---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261115-doublefree-c43a6e0c0149

Best regards,
--  
Zhi-Jun You <hujy652@gmail.com>

