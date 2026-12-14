Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236616;
	b=wXWnbo2ZCfiFrpCIc9qtAmWssHQtaASbaMXtRc3JfnAn94Qp5vNx+u7F648TN8mIKCow
	 MITpc/N4lGKDFCHysk5Qk6g1W95mkL5PO07byCwxw/CiiqbLyT/6WthybwhcU03QkbMqE
	 NUVtgwUFaqUMK7xjE7+tG2XAhtkDvAGnNTQvuKpP+yutCAT44ZtRLlxpwwW+4emCp0/CT
	 51poOPLcC4KgH4nqzjf7PymYG90qLhEEqO0uUD6vUbprFNVXxq4rSYQicecZBc2V2U6zY
	 CEFfE2YN5pgrFjFrlc3uxremqaN3QJq5ndJBPfqu0LTP2lsgT2A1GcNak4/G9dTUE6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236616;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nex+MovKkLEIDZ6n9bBAv0Ey4y5PYVXYID9VZoOOYXU=;
	b=3q5XOPLGlXE/JARvMnQAdLVTJ5MKDiwmZNir2qCYIkEXbmWX49mKpGvGu5i0DNsl68Mq
	 cIUUJdgi+1Qkng270v4279J6ZtB+CG3KPDNL2PHseKhiw2JxOLh/ElAbH+rlhkzeu9Fnw
	 zEriEYE4SL+Wkrib+Ej6pmlt+tCFlIpyHG1bEl1CZUwEPhV+aYUpxQ4fu8LR01juoy/s/
	 IjucItGYzIummYH5oY2Ut4hEWMQDMcyf7GuIyYYF1aSnySoBjijgeHQjbaz1cwVQTLRRU
	 Eaj4o4PMNqaK9FZX1m9CTvdBt0+i+z/YbHxGBGJer2ubiyVzxxE1zsPFjPFpGImAnHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="R/jt7o6i";
	arc=none smtp.remote-ip=115.124.28.4
Received: from out28-4.mail.aliyun.com (out28-4.mail.aliyun.com [115.124.28.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FA3606A680;
	Mon, 14 Dec 2026 08:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FA3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=R/jt7o6i
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236604; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=nex+MovKkLEIDZ6n9bBAv0Ey4y5PYVXYID9VZoOOYXU=;
	b=R/jt7o6iMqckj1pTqo0UfBrd9vOECKwSKjG0xE5SZ65pqOdpdDVgaLVNiGsRMs0VionQrl183w8ikV4g5N4ciQtLR5xhR4U8aDt8T9GJUZqhD1DIuFH2/7oRMFItVcBGwtMbsn1nDuI9141oodKh1anu8xwmmaO/CEoLk5sYxno=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07745621|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00185626-0.000272758-0.997871;FP=17679284953759147194|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kNL.73z_1797236603;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kNL.73z_1797236603 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:23:24 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Liam Beguin <lvb@xiphos.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: lmk04832: check the result of the device id read
Date: Mon, 14 Dec 2026 16:23:23 +0800
Message-ID: <20261214082323.3538654-1-guozh23@xiaopeng.com>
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

lmk04832_probe() reads the product id and the mask revision from the
device, and checks them against the supported device:

	u8 tmp[3];
	...
	regmap_bulk_read(lmk->regmap, LMK04832_REG_ID_PROD_MSB, &tmp, 3);
	if ((tmp[0] << 8 | tmp[1]) != info->pid ||
	    tmp[2] != info->maskrev) {

The return value is not checked.  When the read fails, as an I2C or SPI
transfer does on a bus error, tmp[] is left uninitialized and the probe
compares three indeterminate bytes against the device table: it either
rejects a working device or accepts an unsupported one.

Report the failure and leave the probe.

A userspace copy of the probe with a read that returns -EIO compares
uninitialized bytes; with the local variables filled with a poison
pattern, the comparison sees pid 0xaaaa and maskrev 0xaa.

Fixes: 3bc61cfd6f4a ("clk: add support for the lmk04832")
Cc: stable@vger.kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/clk/clk-lmk04832.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
index f9a0684d2628..d368ccc9f65a 100644
--- a/drivers/clk/clk-lmk04832.c
+++ b/drivers/clk/clk-lmk04832.c
@@ -1491,7 +1491,12 @@ static int lmk04832_probe(struct spi_device *spi)
 			return ret;
 	}
 
-	regmap_bulk_read(lmk->regmap, LMK04832_REG_ID_PROD_MSB, &tmp, 3);
+	ret = regmap_bulk_read(lmk->regmap, LMK04832_REG_ID_PROD_MSB, &tmp, 3);
+	if (ret) {
+		dev_err(lmk->dev, "failed to read device id: %d\n", ret);
+		return ret;
+	}
+
 	if ((tmp[0] << 8 | tmp[1]) != info->pid || tmp[2] != info->maskrev) {
 		dev_err(lmk->dev, "unsupported device type: pid 0x%04x, maskrev 0x%02x\n",
 			tmp[0] << 8 | tmp[1], tmp[2]);
-- 
2.50.1

