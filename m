Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027302;
	b=nbNUVOIDtvqNvw2vYYQko61PKoNw7/eDzNra4ezcJE8gwwt/98pWnwUG6kZsFYwdUDzx
	 mYx19y94bKKZpFQeqGYwPFKGZUiH2vavUHOaahyfIPBhOBpuOD7XKQpzEnCX8DO56Irzg
	 wXtyf65w9EFViaDLKCKEQclcai9th+8U3v1I7fSwrH6Pqa6Ovupgx+ec/vR7LqAYvQm6+
	 ksaqZNAH320ERTA1/TEj1P7Q2UkJoEf33dOQDlktt5XDTWljKAkDqfSEVNJBAG5/n5ygB
	 cZLatF7Dsqk9mdJzSaMHvGDW3212uvwcOxWqw0PEZECbK4DIJsUbQJ/M/sRQT5vq9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
	b=tGwKDeJmOsNOfLhEW4EkF0U7F3Bvh0Nda8z6PpKB1KieLN8yW7yTBzwi9f2hYomBSfGE
	 5tH6GpNQmnRYjqlkQg65vMyLWFF6cu4rTF2yBLfm5jTE88LTgm0SvdQpjdP2+2YejzNZz
	 +yKv6UIOUgCwD0Fiij4SHMNlz7DTFteXfQOdbRWFvcsp3+oNJBr4oH8dF8uVuPzMLuJ7y
	 lYrkA4C2dLvI5numxmK041F2wWPxf/V9dqNd1xq2CR/ElusFKn38NWkbQPZIO+aLZA2kl
	 6P+7P4F6HINxBw4wezmxpvFTyydYbmNPdyxO2FOYHWehb4DboyRDVJhTDAonOq84VSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oanVz6xx;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A42606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oanVz6xx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f717c96531so11705415ad.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 04:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027301; x=1798632101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=oanVz6xxzgn3lHuGvSn21261mlOnBMbLhjYYlxdf8P/xNRjz7SIJxbZA286q87LwJT
         3VSy+YQVrK5m6ebPrqjaND6Vqb82VlrB8NxpJuKFto8ghTGHXjqP3h5ywW2NzrW1ZHzv
         qjolaKef995Dx0o+lHdMH+zHvpXVAoVm1zSaAGho4qDT0FCC3zyNj/v9D/HTAs3cjri4
         I/qyFOCX33TYGptHU7OdmynNFkEpS2ZLu4NKNuOirzqgHhmq01rJcldyqdilZjjWbW3Q
         EkpkOlUakHgZgn8JamYREwz9YLbDP3K42NfwyaHNiOVLSJE5tmD91HDODJpbZLwpPjED
         3paw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027301; x=1798632101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=iAPxhXjrEzzlAnDH9ePNaWgk/16t04NMKxiQqYKBhxrKtX3Ff5NlkUejDnsPTFBXaO
         4rHnJeDTW9BOuLvRLfZFTxiPIIdT2PQvEOuyOTmjL0LcYE0RdxSb8+S0PbfCgKdeVHJB
         ty4UIOIkZVXhHzkz8vEErlqxRSSzD0/bEEKSD2MFB2HbLAialxljktH8yMSX4K6Gp5iG
         HNgFnsUWM71rFZvFx8YmaWjBYL8bkRL5xaRn7psqo3ae21Frd+TiDICLwfFb85Ldot6+
         23XTePvI0ZTOSBq3Ma9yiKRvKPqOS1pbDqFS3BburYiVjei4vrzlaJLJsz1wne/2CbBJ
         /ZSQ==
X-Forwarded-Encrypted: i=1; AL+hErGkiVF9oY2v1HV14e7Hz3Yzsx+td0ZEpWtshfP9QP2oG3f8QUoWGZhuF6Bolxk5WqYuGBa3Kqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaoOEH1MI2+TUl8gMRQsdRp1PNHhIugmfNICk/urlG/PenGuVu
	M9QFHsPGpIdtI5O4H4ij1SdSs7NCfMLGwcN86UWl1z8klAwlhxG5fSdhMFW8NkjA
X-Gm-Gg: AZFdTZcC/zLms/Ojq6gZLWm0kxOAVA/LDTT0OGW7ZfmgZzqc3feOWVc6NL/unEdR2Nf
	jzJOPF8wnELgZUXpmznO08zhh5ThfNZw6Pbisp8olGoC6P6HsHURkEg5NsVbmoy8atnYeGl8hE1
	51FhasfgtxSMofLE02bbETQUbPqYnQ/e4UkR3074wTdAozhC7Yueq1ImlbV9EucL/Xi+B3T6E4t
	6Bv5DQ8mjBFI7fHDZYpyJ1BOYQBIdeSdsDlUb//RBWgEEmKwO9i9YVEfns1bSGboLL9hjoK8byW
	qOLVjLVAyX+efO+HRDFrT24ejb1ELjXEZC+r0wG4lxGg4VTKyWdSLkn8vm2dr970uUEM+w5srHm
	A5drQW+VwNhgP/PxjWE5pviWX16x3MrOIDukOkpvvYZwa3IT+IvHegv78ylY8GZhl7niObqJVYe
	aegumxvTrtGXYVAwJ4Bv7WI/YJx3KZSdtIWyhQ+pyr+bm1hK+pEsaPW2nC1o4Us9aT+BGOHmPfV
	HMccAYliE8WZ3LaUOtH1ddBydyorjjW4REK79qN925GV8eNQeDeygG5Yu7/DY7lT+BnSxCF7l1y
	1OkfzRHBV2MNDfbu63m4xBZiE6D1pOrZRNpd5EekQWYmoLeajhCTNUtC56V+IDD2AX+UxY9zBob
	9wB/raVZJ5xxY
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42983215ad.24.1798027301268;
        Wed, 23 Dec 2026 04:01:41 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:40 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
Date: Wed, 23 Dec 2026 20:01:15 +0800
Message-ID: <20261223120116.607-2-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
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

Commit 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in
setup progress") presets CPOL/CPHA and native SPI_CS_HIGH (CR0_SOI) in
rockchip_spi_setup() so SCLK and CS reach their idle levels before the
first transfer, because rockchip_spi_config() runs from
rockchip_spi_transfer_one() after the SPI core has already asserted CS.

However, rockchip_spi_setup() only runs on device registration or
reconfiguration. When a shared bus switches between devices with
different clock polarity (e.g. CPOL=0 and CPOL=1 in either direction),
or on the first transfer after system suspend/resume if controller
register state is lost, ROCKCHIP_SPI_CTRLR0 still holds the stale
polarity when chip select is asserted. Updating CTRLR0 in
rockchip_spi_config() can then introduce an unintended SCLK edge or
change the polarity of a native CS while the device is selected.

Implement ->prepare_message() in host mode only (called by the SPI core
after auto_runtime_pm resumes the controller and before asserting chip
select) to program CPOL/CPHA and native SPI_CS_HIGH in
ROCKCHIP_SPI_CTRLR0 before CS is asserted. Skip the write when CTRLR0
is unchanged, and read it back after writel_relaxed() so the update
lands before asserting a GPIO CS.

On RK3562 with a 5.10.160 vendor kernel, bypassing ->prepare_message()
for a dummy mode 0 device left CTRLR0 set to mode 3 from the previous
touchscreen transfer even after SER selected the dummy device. With
the equivalent fix backported, CTRLR0 matched the requested mode
before SER selected either device on all ten mode changes.

Preserving other native CS channels' SOI bits inside
rockchip_spi_config() is left as a separate pre-existing issue.

Fixes: 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in setup progress")
Cc: stable@vger.kernel.org
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 40 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb..4719b8122 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -681,6 +681,43 @@ static int rockchip_spi_target_abort(struct spi_controller *ctlr)
 	return 0;
 }
 
+static void rockchip_spi_preset_mode(struct rockchip_spi *rs,
+				     struct spi_device *spi)
+{
+	u32 cr0, new_cr0;
+
+	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	new_cr0 = cr0 & ~(SPI_MODE_X_MASK << CR0_SCPH_OFFSET);
+	new_cr0 |= (spi->mode & SPI_MODE_X_MASK) << CR0_SCPH_OFFSET;
+
+	if (rs->cs_high_supported && !spi_get_csgpiod(spi, 0)) {
+		u8 cs = spi_get_chipselect(spi, 0);
+
+		if (cs < ROCKCHIP_SPI_MAX_NATIVE_CS_NUM) {
+			if (spi->mode & SPI_CS_HIGH)
+				new_cr0 |= BIT(cs) << CR0_SOI_OFFSET;
+			else
+				new_cr0 &= ~(BIT(cs) << CR0_SOI_OFFSET);
+		}
+	}
+
+	if (new_cr0 != cr0) {
+		writel_relaxed(new_cr0, rs->regs + ROCKCHIP_SPI_CTRLR0);
+		/* Ensure the CTRLR0 update lands before asserting a GPIO CS */
+		readl(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	}
+}
+
+static int rockchip_spi_prepare_message(struct spi_controller *ctlr,
+					struct spi_message *msg)
+{
+	struct rockchip_spi *rs = spi_controller_get_devdata(ctlr);
+
+	rockchip_spi_preset_mode(rs, msg->spi);
+
+	return 0;
+}
+
 static int rockchip_spi_transfer_one(
 		struct spi_controller *ctlr,
 		struct spi_device *spi,
@@ -954,8 +991,9 @@ static int rockchip_spi_probe(struct platform_device *pdev)
 	ctlr->max_transfer_size = rockchip_spi_max_transfer_size;
 	ctlr->handle_err = rockchip_spi_handle_err;
 
-	/* Only register atomic transfer in host-mode */
+	/* Only register atomic transfer and prepare_message in host-mode */
 	if (!target_mode) {
+		ctlr->prepare_message = rockchip_spi_prepare_message;
 		ctlr->transfer_atomic = rockchip_spi_transfer_atomic;
 
 		ret = devm_register_sys_off_handler(&pdev->dev,
-- 
2.17.1

