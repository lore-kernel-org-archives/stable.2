Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648236;
	b=JRajAYP9KYVuQhsbZDJ8g+j23YBJgjO8CbOJc2YYDzAEQo2hv7XpNUZGlZpxsczYZrSc
	 qHOO4AzRCf8iaRVo1/lHB+gcxYZDGFTvNcQWoLUZRDjsp24XmpAAd4XyTExvJuQ0/97Sv
	 yjzskmTkZxCHQcH7sboY9Z47w0VK5H8VugYrnXvu9Wzpq8Fj0m94lzttOToOHx/k6saM2
	 y5aSHMRnGJO2JMSjSd6pj367hZXG6NpukOwbvlyiiPVxJmIk66te32pampYP84rEQ7Wzo
	 SuiFugWY/VRgTTC+pAKi0BU6ljCkiJjwRZ9WybWzIblY5vpyBE3s7Hl2RDWH12ihWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
	b=FIjPwa93CYPCMlYofIC2eX06lUrEHSNUlG9r21qJw++0V+WPPsR5p2cFrjfd4s4JIPE3
	 M9boXrRLNp1fZdqf2Gk8gtuZ7WpfmgCPzD9MBTdmuQEX0WyC9peEzpolyLRASgi4PXKGr
	 j1OrZE2OZp5tz/34Is7xKfdn1H1MqdoF1kVegtgvBiPvKCZ3Lx/Pkwv35un5I0SZ+vDKD
	 chxhrS1icJ+CNnNGnta6Etw6BBqvibWP79GuePgGil2ZOYWNcVNT+ozyOKQlmj71ML0y1
	 AgTBcK0FZiAJIuI9556VMgk7vC+aeubpYzl/GZdV/Mt0UQZ3AMZ8RJ72fP3j1RtiLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CFF606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1150018a91.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648234; x=1798253034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=mvgFW+0dbEvGDlwMtKMFdInVvFptj+Vy5Ev0+7+svN2JurnaGu9Uw6VsZApMLMKzK3
         sQb9qpcbJGHBLFYmFTaN13DusBIstzEj5IhVKYS7lg7JB4rQNRKshPbbcQ29fjRfQsm0
         F9hXCh5CbId7+XOcg7PF48W6QXusLbU2/9fnIK17213Hx9RmmFiFC+0SjZxy9Ll0KRUb
         rPuwJZDjVLvCYeNB+4Bju9ikdiI+PtBZ5FSgCGtwx0R9/vwFOdBJK/n3KwfAcv5orWui
         fCr9vfG/qHg8kfVGBEN/Cap4lL/8RzJwMPe+Zq7jOFZZnQf7ejLtQa+B8hreoQfhmxJu
         VFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648234; x=1798253034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=NP+3P0WDEiPTtBKf8p+otvQeJSkK75U4qsV+qArRezZxtWjPjkjnls7tcfCzI7yCg6
         os3ipHZdn/mtJ8JEJBQ/TWPkdpqaL7sjSpwt+lW9SxBYNLA53VArZ3ANYcByBpKBdMIU
         RITIrBizuL+uvh4Ftnb9cdIq6CZhf0YPOSfe5vW0iVCn/hcUtwULx74PdbhwVKH6IuY1
         Ofq5jqD/Mvr504w55b5UYuCjwg2HfBG5cI/u9K+4PtiUnEzr8Sd4pHlE4tMnYF7Sa1Is
         UWF/zuGhkOoj4SgbP9p2fVCEWyMLtx6bB3kw4Q3fAxshOUGXuWLOLMVfGDNiiPptb5oD
         Qifg==
X-Forwarded-Encrypted: i=1; AL+hErGYL279WADyE+E3s5G1DOgSp1RSrcvtspxLa5bo7MHR+ZLpynkG28yahkZew3tNYqI4ottJ1Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2fC6rXkM9y5Y6nlOp3Vo6wXNhi6wR0715nD7Au+mqRby+XfIE
	FViJGJXyj3vrtZNsfrYwOXvWlACe+ZHntZcVUVtE60Ir3g3vdWuWdaTh
X-Gm-Gg: AZFdTZdfLnnugF5hOQy47dFG7sP4+yXLiOHcgWyvfB0ePpxXJg4di2bssBu958aT66e
	s2SHhj6KrYG+t4P9KaVAmOkeVH5GFl3xRjP0gP1rUTa2RepaZDRmejOoqibYl40GtepzlQqb8Bh
	rk7eGGymAM+LDfUPFSPMKxn95jzq7y2AbLG35HjzHv2mRtedu0Ofi1VKjjaasbxdxvFFl+ICD5i
	Bz+4avdVqoe479/ZYPwr1n4jJy5fMo5O32eU6AeDoF3WmjycpmTzplPn3Ob7d76UggE1ojvSnY6
	Fh/qomh4MN/YD9/h1dkm5/PNVApJoKlg3yAhanGKrfGUUh8dOWqu2mqj8HWgLfu2yol4d5lSLSo
	aqhKJeNnztGXDoF92vO+2cDnG8XON6gJKGs8/m7TE/ZEDbCTZL3PB2Y8z8JfoGaDEuNgdQbBgsB
	eHY8CB6q3qMkFtfxvO4ZhwYXUD7nHm3Zktd8OjkFthxKkyMMCcBRT1u6pjzl1OBo9gAA8bLlqoR
	w7wjPM3y+r1jePsDieuf5y6qEY602VXhB/+QWQ+5pqH0hyOGvKP68MnOqf3bbvgfSwG/NIxRKDR
	JL0JeLH6A/sJvpu7usdAVNUouQ24NATlQOE1TFhscSBtnXZDnfcnBK/bWg2kTZXkxpU0V6UHEbR
	R/9ellKtMBsqdJQ==
X-Received: by 2002:a17:90b:3c88:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9b696208amr277263a91.42.1797648234030;
        Fri, 18 Dec 2026 18:43:54 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:53 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] media: bcm2835-unicam: Clear dummy_buf_cpu_addr after dma_free_coherent()
Date: Sat, 19 Dec 2026 10:43:40 +0800
Message-ID: <20261219024340.2243100-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024340.2243100-1-0xbeac@gmail.com>
References: <20261219024340.2243100-1-0xbeac@gmail.com>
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

On the err_dma_free path in unicam_register_node(), dma_free_coherent()
frees node->dummy_buf_cpu_addr without clearing it to NULL. When
unicam_unregister_nodes() subsequently runs during unwind or
unicam_remove(), it sees a non-NULL dummy_buf_cpu_addr and calls
dma_free_coherent() a second time on the same buffer:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Cc: Dawei Feng <dawei.feng@seu.edu.cn>
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split out into a separate patch, drop the redundant change summary, and
  move the note about the earlier unmerged patch below ---, per Dave
  Stevenson's review.
- Note: an earlier unmerged patch addressing this same dummy_buf_cpu_addr
  double-free was posted at
  https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
  (Dawei Feng is CC'd).
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index 6cb284b..2832fce 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ err_dma_free:
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
-- 
2.53.0

