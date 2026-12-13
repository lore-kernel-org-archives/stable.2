Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150090;
	b=kIMijzR26exRCpubYabVGui07JFghrQWm4mFWyVWmohFFaam+Fn753EKIqgYvOpuDSUG
	 f/dJvYLZ5Ugvuye92q6MaR2xIQFSPbSplIBIcpETgY00RfV6aZGyZNKC1kdRIVhZSTo5s
	 kSQgx+2mkIaiyYm29iXI8UgcbsCUksxZJp3xX7xDROBBqMwPWqObu8CfWn9AIJSiQYaHZ
	 QoJ3Z+BfMnPJlJtSxRBL2eBDcgenR8tgI/Zmeg1GkKIGnk87r3ZQeJSBAj/Rmw5SeML2/
	 p8egHMaQA5n8yDmjGJ7xhHb+jCBtQrX2TUcHbkeP8cjYKD9ug/XK/t7lid7rOYgS53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150090;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3vPLyZyhuXjXFu44j4P7n9DsPBri4L2cBSzrbfSZeC8=;
	b=3HCvr0r7oORT3ivEDGg52zVopiqgq5iCdOooOKHDuEIbQvGB+yEX7uRXHJt6eHmcxW0g
	 QC0DCIT3JiLAgDrCLIsOxThfs6PqlTtL7I3nUzFXF0Px88pow2O+HnP6opwxPcNL3FJ0d
	 IbuCI1ZGLHFUTBD/a1t4HAmOcPLwrtw9v8Oy4cq39DIPpfqfJ0ItB1IsUQu0bAfEobW4J
	 KrzSpA04DLGsGbkX95WmYn8Fxh+FAH1Y8fxisugoVzDr8zY4bUmHnij96dgYO3cYw0iFc
	 naSKTBybe8234CKA2ArgMTvpLn7UqshSzz+DLV0A2/J7D3qZUaim5gaExYWydSfbuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="H4MkI6/J";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158DB606A33C;
	Sun, 13 Dec 2026 08:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158DB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H4MkI6/J
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b842b57;
	Sun, 13 Dec 2026 16:21:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:25 +0800
Subject: [PATCH v2] i2c: cpm: request the IRQ after mapping the registers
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
Message-Id: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAIRVHmsC/z3MQQqDMBCF4avIrJvgTKTarnqP4iLVsQ6FKIkRR
 XL3pi66/B+P74DAXjjAvTjA8ypBJpeDLgV0o3VvVtLnBirpioSkXtiQWknxcOtrtIyGLOT37Hm
 Q7ZSebe5RwjL5/YRX/K1/ozRVTUZT01BtKoVqj9YNcRN+hCXq+RM191F3DtqU0hcT5DoZowAAA
 A==
To: Jochen Friedrich <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>, 
 linuxppc-dev@lists.ozlabs.org, linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e10b303a1kunm32395bba14afe6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ08fVkIdSENOGRhJSUwYT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H4MkI6/J34pgq7DKwQ+dwEL1LUvZ4svSDTKTg0wrIgRXm6jw2tqOC4xl9/5ifjYqnRjtjZk8vfl7V1d3vwa4f5b+mCiWH6dS9LAjOQaaPOyoyNprqEVfZoDBV9WGCofIkORlokFAYx7fNAgTTaIZ+ZLeggYZLjAzyECpZ2HiqGE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3vPLyZyhuXjXFu44j4P7n9DsPBri4L2cBSzrbfSZeC8=;
	h=date:mime-version:subject:message-id:from;

cpm_i2c_setup() enables the interrupt before cpm->i2c_reg is assigned,
and the handler dereferences that pointer.  Move request_irq() after
the register setup.

Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Request the I2C interrupt after the register mappings are initialized.
---
 drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
index 2cb6a233d313..4ccc5dd79ef2 100644
--- a/drivers/i2c/busses/i2c-cpm.c
+++ b/drivers/i2c/busses/i2c-cpm.c
@@ -438,18 +438,10 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	if (!cpm->irq)
 		return -EINVAL;
 
-	/* Install interrupt handler. */
-	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
-			  &cpm->adap);
-	if (ret)
-		return ret;
-
 	/* I2C parameter RAM */
 	i2c_base = of_iomap(ofdev->dev.of_node, 1);
-	if (i2c_base == NULL) {
-		ret = -EINVAL;
-		goto out_irq;
-	}
+	if (!i2c_base)
+		return -EINVAL;
 
 	if (of_device_is_compatible(ofdev->dev.of_node, "fsl,cpm1-i2c")) {
 
@@ -478,8 +470,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 
 	} else {
 		iounmap(i2c_base);
-		ret = -EINVAL;
-		goto out_irq;
+		return -EINVAL;
 	}
 
 	/* I2C control/status registers */
@@ -576,6 +567,12 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	out_8(&cpm->i2c_reg->i2cmr, 0);
 	out_8(&cpm->i2c_reg->i2cer, 0xff);
 
+	/* Install interrupt handler. */
+	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
+			  &cpm->adap);
+	if (ret)
+		goto out_muram;
+
 	return 0;
 
 out_muram:
@@ -595,8 +592,6 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 		iounmap(cpm->i2c_ram);
 	if (cpm->version == 2)
 		cpm_muram_free(cpm->i2c_addr);
-out_irq:
-	free_irq(cpm->irq, &cpm->adap);
 	return ret;
 }
 

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b182-v2-ef9d71ae132a

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

