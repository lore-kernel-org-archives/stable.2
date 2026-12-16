Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448286;
	b=QgB5SkzZDPQIoNG4y9r02MkUD54MmPjsmKBB58c0tfm66It1LIChvBlLHVeukd5sVSAN
	 KptvlZzKbb+ZU/Ue/6w/Raim5EuX7xpPG6NVuUPIsDD87ohFICRrnrVrNFdOCiYji+lZI
	 g+2D5LAo55F+ECzaEJ8Fabxhv441EKE1rxgNvi/pVvVofK5voB1FUsljnmkaM/SFA64TI
	 Hj3MMI09am5BqvqsxnD+uuQvSPn4zGPVW3TAWUIP+Mgt4htAMnz02gJ8SkKtWY+FPK7Z4
	 VF3opc3Jv8IZCuwRXb14F9j/sD80bG96a3PQ8GRokZEaAoiI0QoGRLZKd7ZnZrtOq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
	b=Y592nG/1lqR7lkNLEiM93Rpw8moEDB1pYHJPUEliuuKSjG9CjabpZudemGbrC7Wvf5dK
	 Wurt3tliYu50LnRz8L0jW9ubPa2LdXlAA5Utr3uAoBOD5aiyssScbaKhM/hARSF8Pwp8s
	 94k7hQ5uJgaDclocC1lVt3HLz+j5HnGfDswuTSmek2f444JPLznsU+S3jVeOCaR0GUVQZ
	 lP31rDwzz9u9Lct1iFg3/Asyb+BnOzrB9PBlvEyD/18DP7/EPp7oIpgX/NklST96OuvLP
	 wxr6CISOYKp4LRKJNUtsQ09Qv4QVqfXXP7xx7nF17IrdiZWunbunLBc/rn8dgfcG+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E403C606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E403C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso17309685ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448285; x=1798053085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=KaMuz2qV2tGLiZz8eHcH4v4uwmE0b2/KmHtnsc5cvQC8MdLOTHZuL6Iqx8X+Xp3K4E
         vx1mTilrgqJ/kopvhx+qNPhhEtEZodjAbrA5xEV3FeWgrGbgDY50j3xzLsGqQUfe8/+b
         eFJUx2axHP0Ju9M92JjD4M3jJdDoqdYHo2bE4Us/68J5BW0FSfc60VtLEXPRuwiWjYEd
         GothAYa4vjokJQtFqLv9Y6QyoSgDAQmn7LFaSNvMHChE9wUINriPA6stareQqPi54B/l
         e6OeUbBfg49j2QI878qGM/DqozXeH3h1PADj1KQtJ2P/RXLi+7Gc8F9zROwDAdzNOc1Y
         8pEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448285; x=1798053085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=JzEzKw+XAGWCreTaY2vnh19I2EgMr+8TcyYomzex5JRUIb+xcR+1RAU18v/p+DyXwV
         q/VbQl9+KIjjLxvjoZMBDhbhkaL0Fe/apq4f2nC0XhbgQu3BkUJ7V+Esj4e62kxYSufO
         4slKmCQykIevETOWErQ1YUEvOlagGK97r078endS+nxW7b1t6j+04Bm90cIPrAF/6SVD
         yxJyEdICuYBqTN9cM+nVwVkP0ArvP3yI9qpDGoYSft2d8lAHI9qrO9X0vj4ijq+RtiBz
         p0E/8cchCFE+Yl6G1s9yV4pYZZIlTsVsc44laM+Krpf+bZfrxcH/z2RoBtz5cwJ/HNL0
         qzEw==
X-Forwarded-Encrypted: i=1; AL+hErFbCBJPf/HfIQSsRAf+76HUbFDTypG8IpRtVL0YidXHC+Y2iz7tmz9c13izsx0BfluXvBb58NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNjvGIuHZzFUc4bXcX6+FtKMr9gTy0m9pIuAMrJeTIoY4X/1oI
	GGVAcXIsH53iv7N+rEFedCOhQyPxjCLmmbv/XZKjzPnbvwxpo+H2Xe8=
X-Gm-Gg: AZFdTZcHhgiIAIQ+XP0e4xewsg+X5I4qSuu5cwT5EXxhnWaRT/8p4VUkyR6tyFhpowG
	YayP/LLeq5Qz0lekVN/gp+WWOcCKW8RGbpNNmD9NzP2YQe1Cv3uDeYQ63yJz25/xxtHSDmDVhkv
	dhW92kyuORlBkgeqQn9r6BmWnxYglUvpJjezT8LDfLzkely5CRuvvLbv4fA5HPc93zXFIFYzIRJ
	cnw+1trJH2+xg/WDfDkwWgAPpbVuhacdVs8YLYuvNZW0rGON4RhkiTJxcYlaVxmoJXIr805I3lJ
	pV2kMEQ0L8+SnPfNK2jSGppMKi+mZocAOlhhLYpEI0GSXDVoNNMF5loCUKLqhjVJ6USOjAo1MJ4
	hE/X4V64GOA2Jzm/7378bYCX+PDn8+pqLvsIEEI8/HOSL6MRML/o4jJlPcq30r0TgRrxVqtiuCf
	n9wb90YacA2/WvhYpU8oUa/9JC7cxgvkzeJFwlZ+v8RT6XsA1speF4SIkTwKFz0Gu8m1TbIDYKk
	DB2/1QHQmFzz/17ATRl/SGMD3buFJQZADSVVEvo+JCED/n4YTtaqOZJvs8tOJMdcZp74SlQBMUA
	L0U+2ZGJk+BYzPgKMcJCV3caS5zTiHcPN7Tfi3Sxk8f5954yv4c6r1znl+Y7iyWeeJ1gfwh3QdV
	cEkfeTwKBWrFjzGU3Yab0L8rgNPlXUwM5/r0=
X-Received: by 2002:a17:902:f645:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f51ff8d21fmr36677525ad.38.1797448285063;
        Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm55784375ad.9.2026.12.16.11.11.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: g2d: fix GEM object leak on repeated buffer register
Date: Thu, 17 Dec 2026 03:11:17 +0800
Message-ID: <rc-300c-20261202-vc-245-ee4c8ef8d715@gmail.com>
X-Mailer: git-send-email 2.50.1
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

g2d_check_reg_offset() lets a cmdlist set the same buffer register,
e.g. G2D_PAT_BASE_ADDR, more than once. g2d_map_cmdlist_gem() takes a
GEM reference for each entry but stores it in buf_info->obj[reg_type],
so each repeat overwrites the reference stored before it, and
g2d_unmap_cmdlist_gem() puts only the one stored last. The overwritten
objects keep their reference and are never freed, even after their
handles and the DRM file are closed. Any user who can open the render
node can repeat this with DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST and leak GEM
buffers without bound. The Sashiko AI review bot reported this leak in
July 2026, in reply to Pengpeng Hou's patch that bounds cmd_buf_nr by
MAX_REG_TYPE_NR; that bound alone still accepts repeated entries.

Reject a buffer register that is already set in the same cmdlist,
before any reference is taken. The kernel appends the only
G2D_BITBLT_START after all buffer entries, so a repeated buffer
register has no use. This also limits the buffer entries to
MAX_REG_TYPE_NR, which keeps buf_info->reg_types[] in bounds.

Fixes: 9963cb6ef9e6 ("drm/exynos: Deal with g2d buffer info more efficiently")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260722040832.80135-1-pengpeng@iscas.ac.cn/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM=y CONFIG_DRM_EXYNOS=y CONFIG_DRM_EXYNOS_G2D=y (object only, no new warnings).
Not runtime-tested.
Trigger: any process that can open the Exynos DRM render node (kernel built with CONFIG_DRM_EXYNOS_G2D=y, on a board whose G2D is bound, e.g. Exynos4412) calls DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST with the same buffer register twice, e.g. two G2D_PAT_BASE_ADDR entries.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..df7081597260 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1026,6 +1026,7 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 				int nr, bool for_addr)
 {
 	struct g2d_cmdlist *cmdlist = node->cmdlist;
+	unsigned long buf_mask = 0;
 	int reg_offset;
 	int index;
 	int i;
@@ -1056,6 +1057,11 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 
 			reg_type = g2d_get_reg_type(g2d, reg_offset);
 
+			/* each buffer register can be set only once */
+			if (buf_mask & BIT(reg_type))
+				goto err;
+			buf_mask |= BIT(reg_type);
+
 			/* check userptr buffer type. */
 			if ((cmdlist->data[index] & ~0x7fffffff) >> 31) {
 				buf_info->types[reg_type] = BUF_TYPE_USERPTR;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
