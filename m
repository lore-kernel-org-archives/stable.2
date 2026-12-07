Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650822;
	b=Zkk+Sda4bbd7R7RloaIKVedji5oVyugog3Oyb4+K4R1Q/fFrQ0nPxR9Gm1jMQdE9uuXb
	 0SsRAMDIy80aLkhav3mo334lI8IaBgVjfwwD7P73OXBp6qs0zTtfu5NCU2DBySo0my1e8
	 tCeS9pItmfSha4AGVmbVH2sYlNXam+e0z7M5VZEbw4mg+vocco6/23u7ihsUPHfW2TDCo
	 H/7GYwA1cBlWhx2qiccV2SK6YuJVS4ptX6cEe3l5aImKxnql2Id7u7kRbHG7qNcoIJWDx
	 OstdtzmubzxWOsN+CMLAqhbSqIohRspNeDySU+hlDRXkXbP6tiSXA9d4y2pC8PnJKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8xQiAaIXWc5qbViBt2lnV4u4gXRwus5TRPtsz/UqnMs=;
	b=md0ItN8i/iR3HAWm3TekBqLRwx28HV6I7HJwqg5t/p9lIAj5jZBQd3szxOtcb1r5gF+u
	 W7k16p9dae9O82XOgGvVC7/iHRDRjzh0rSaKKQiv9hQQ/e2MOVy40G8WGf8rYhc7onIuG
	 yOhuXvEq7M4wfPFCVygESc1u3GWhMAANaikoh2f0/QTgxftqGV9wnbGQiHieJMA19aaMP
	 XJkpWl/68KefvESeRuCr1HBTl+OMxEJzK5HCtSvVW4j217x8xhXe7PENLhHKiRej5RrBE
	 wVh3x7Cowo1tDp4QfyTeF4XCKpAKHFOp7AOet0oZ5m6y6PgPvPxheP0LzEQz02FRIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBAqHfgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48276606A33A;
	Mon,  7 Dec 2026 13:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBAqHfgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0492C1F00936;
	Mon,  7 Dec 2026 13:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650821;
	bh=8xQiAaIXWc5qbViBt2lnV4u4gXRwus5TRPtsz/UqnMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fBAqHfgYA+7MlbeQgRCr+aofFJwxVG4gVlB9TOa07WaNFMNfmZxKXtzvwFwRwRfvo
	 fM5r455y1jUtBcENpEEOVBqzzuUxxFhzTTeo4P7zUuyQ9JZONJSpdtMsxcTBhnAKyD
	 XnPnI13WHWlO5w5hvHmMIPfi4GSsvK4j2sAVvypECAY3XS4cX7bRfEHsQSXW6ZdkJW
	 XYF5b5F+5eW8Bc7E3nb21tO2baX47k/o+xv1O6cfs6uQZiKSE9piIvCGXugLOVncz+
	 axwH+9UZkvR+kACtBd7MuZQeDStOJNgHHcpFuZJeg2+cyr/rysexObHX8PYXnqbFVM
	 sk856MbyT8IGA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Archit Taneja <architt@codeaurora.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
Date: Mon,  7 Dec 2026 13:38:57 +0000
Message-ID: <20261207133948.3527519-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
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

On QPIC v2 controllers, qcom_nandc_read_cw_raw() overrides raw_cw to
ecc->steps - 1 and passes raw_cw to update_rw_regs() and
config_nand_cw_read() so the BAM DMA engine reads from
NAND_READ_LOCATION_LAST_CW_0..3.  However, nandc_set_read_loc() is still
called with cw, populating read_location0..3 instead of
read_location_last0..3 for non-last codewords and leaving stale last-CW
location registers programmed for BAM DMA.

Pass raw_cw to all four nandc_set_read_loc() calls in
qcom_nandc_read_cw_raw().

Fixes: f60f5741002b ("mtd: rawnand: qcom: Update code word value for raw read")
Closes: https://sashiko.dev/#/bug/linux-1421b1a7-4ab3-4baa-b487-1c580db141ae
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/qcom_nandc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/qcom_nandc.c b/drivers/mtd/nand/raw/qcom_nandc.c
index abca02f54d74..e3e5fcec8166 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -373,16 +373,16 @@ qcom_nandc_read_cw_raw(struct mtd_info *mtd, struct nand_chip *chip,
 	}
 
 	if (nandc->props->supports_bam) {
-		nandc_set_read_loc(chip, cw, 0, read_loc, data_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 0, read_loc, data_size1, 0);
 		read_loc += data_size1;
 
-		nandc_set_read_loc(chip, cw, 1, read_loc, oob_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 1, read_loc, oob_size1, 0);
 		read_loc += oob_size1;
 
-		nandc_set_read_loc(chip, cw, 2, read_loc, data_size2, 0);
+		nandc_set_read_loc(chip, raw_cw, 2, read_loc, data_size2, 0);
 		read_loc += data_size2;
 
-		nandc_set_read_loc(chip, cw, 3, read_loc, oob_size2, 1);
+		nandc_set_read_loc(chip, raw_cw, 3, read_loc, oob_size2, 1);
 	}
 
 	config_nand_cw_read(chip, false, raw_cw);
-- 
2.56.1.915.g69d5ec7298-goog

