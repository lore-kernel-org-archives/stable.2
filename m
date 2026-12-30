Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634732;
	b=JESxsxghV1CEDEQrtfOa/cqKPqoVG8k/QvS7TJq6dpqlbbxhQW0zILPrwaUv9FThZR3L
	 byD/c75fO8opO8KZR9XC+Jz90v84mxNtD4FjybXi0rL7GtWDQFHMhDogtYP2h7+cPp/tQ
	 At/M+BHc6SahZCvInBmn3nAXpe43gyk7z9ABXCQ8b3Z/nN3WTybFMtK7ufeimaO/wmOmP
	 1pr5mrDjXzBcKtuTH0PUTd/isRKL3SbTp9aF984V6o0EFwiS/x4izxEu28eNEQXZ6APKd
	 zIkiPgRkXdHO24D9gEPCOBszhmneOH+9vReuhs84FZcnSn54YsbVYEbLzT8dl1cVhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634732;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=AGv/W1MzXddaAxe/eUEKabU03rwUurue0axkWefdy3E=;
	b=KS1Dqw6C2kfZQ8Yvsvp1L2eZ3871mrz06D5g8NgoJlzw2reZ1sgi7CQS+4p75J9b/ASH
	 bF864c2hJvDUhvnRj33gljfogHlfxrFib/0fbKT/n7KZnUzfA68nRjFnk8uh254+lB/bu
	 qWCnuB1lCsuJzBRv54PZATWO59LIqrFnsgtB8XDBYLD9Lr9DT08Aftuoyu1gxhXwgRuUG
	 7Gf6pbNg6WWqj3Iw3O/Pp6kNODntHmu3rLDyV/1pKP/4YaLrmlJGqmxWYy9P56BVPaV7A
	 i6ySDSY+7dHSpKTYqmlSioLMu4odqSVNN5yAE/jOZbOeSF6rM1OjadO2xs9vffjolwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87E33606A335;
	Wed, 30 Dec 2026 12:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E33606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.68.129])
	by gateway (Coremail) with SMTP id _____8AxdvDi_DRrk5EtAA--.55501S3;
	Wed, 30 Dec 2026 20:45:22 +0800 (CST)
Received: from kernelserver (unknown [223.64.68.129])
	by front1 (Coremail) with SMTP id qMiowJAxILPR_DRrRdEAAA--.4372S2;
	Wed, 30 Dec 2026 20:45:21 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: Binbin Zhou <zhoubinbin@loongson.cn>,
	loongarch@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	Huacai Chen <chenhuacai@loongson.cn>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: loongson-64bit: Normalize labels in loongson_gpio_chip_data
Date: Wed, 30 Dec 2026 20:43:46 +0800
Message-ID: <20261230124346.3230485-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJAxILPR_DRrRdEAAA--.4372S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxKFW3Xr1rCw43WF4kuF1xJFc_yoWxAFy8pF
	ZFvw15Kr1fXF4Y9FyDX34DAFWxC3sayrnFya12k3s3Gryqgw1UXFWxtF1FganIyrWUAr13
	XrWSgFW7X3WDCwcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=

LS2K0500 has two groups of GPIOs and LS2K2000 has three groups of GPIOs.
However, all groups of the same SOCs have the same labels, which may
confuse gpio_device_find_by_label(). So use different labels for them.
Until now there is no consumers use gpio_device_find_by_label() on top
of this driver, so we have the chance to change labels.

BTW, change "ls2k_gpio/ls7a_gpio" to "ls2k1000_gpio/ls7a1000_gpio" for
consistency.

Cc: <stable@vger.kernel.org>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
---
 drivers/gpio/gpio-loongson-64bit.c | 76 +++++++++++++++---------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/drivers/gpio/gpio-loongson-64bit.c b/drivers/gpio/gpio-loongson-64bit.c
index 197f821d5277..d2d0b2415477 100644
--- a/drivers/gpio/gpio-loongson-64bit.c
+++ b/drivers/gpio/gpio-loongson-64bit.c
@@ -353,15 +353,6 @@ static int loongson_gpio_probe(struct platform_device *pdev)
 	return loongson_gpio_init(pdev, lgpio, reg_base);
 }
 
-static const struct loongson_gpio_chip_data loongson_gpio_ls2k_data = {
-	.label = "ls2k_gpio",
-	.mode = BIT_CTRL_MODE,
-	.conf_offset = 0x0,
-	.in_offset = 0x20,
-	.out_offset = 0x10,
-	.inten_offset = 0x30,
-};
-
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k0300_data = {
 	.label = "ls2k0300_gpio",
 	.mode = BYTE_CTRL_MODE,
@@ -380,7 +371,7 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls2k0300_data = {
 };
 
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k0500_data0 = {
-	.label = "ls2k0500_gpio",
+	.label = "ls2k0500_gpio0",
 	.mode = BIT_CTRL_MODE,
 	.conf_offset = 0x0,
 	.in_offset = 0x8,
@@ -389,7 +380,7 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls2k0500_data0 = {
 };
 
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k0500_data1 = {
-	.label = "ls2k0500_gpio",
+	.label = "ls2k0500_gpio1",
 	.mode = BIT_CTRL_MODE,
 	.conf_offset = 0x0,
 	.in_offset = 0x8,
@@ -397,8 +388,17 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls2k0500_data1 = {
 	.inten_offset = 0x98,
 };
 
+static const struct loongson_gpio_chip_data loongson_gpio_ls2k1000_data = {
+	.label = "ls2k1000_gpio",
+	.mode = BIT_CTRL_MODE,
+	.conf_offset = 0x0,
+	.in_offset = 0x20,
+	.out_offset = 0x10,
+	.inten_offset = 0x30,
+};
+
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k2000_data0 = {
-	.label = "ls2k2000_gpio",
+	.label = "ls2k2000_gpio0",
 	.mode = BIT_CTRL_MODE,
 	.conf_offset = 0x0,
 	.in_offset = 0xc,
@@ -407,7 +407,7 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls2k2000_data0 = {
 };
 
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k2000_data1 = {
-	.label = "ls2k2000_gpio",
+	.label = "ls2k2000_gpio1",
 	.mode = BYTE_CTRL_MODE,
 	.conf_offset = 0x800,
 	.in_offset = 0xa00,
@@ -416,7 +416,7 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls2k2000_data1 = {
 };
 
 static const struct loongson_gpio_chip_data loongson_gpio_ls2k2000_data2 = {
-	.label = "ls2k2000_gpio",
+	.label = "ls2k2000_gpio2",
 	.mode = BIT_CTRL_MODE,
 	.conf_offset = 0x4,
 	.in_offset = 0x8,
@@ -432,8 +432,18 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls3a5000_data = {
 	.inten_offset = 0x14,
 };
 
-static const struct loongson_gpio_chip_data loongson_gpio_ls7a_data = {
-	.label = "ls7a_gpio",
+/* Loongson-3A6000 node GPIO */
+static const struct loongson_gpio_chip_data loongson_gpio_ls3a6000_data = {
+	.label = "ls3a6000_gpio",
+	.mode = BIT_CTRL_MODE,
+	.conf_offset = 0x0,
+	.in_offset = 0xc,
+	.out_offset = 0x8,
+	.inten_offset = 0x14,
+};
+
+static const struct loongson_gpio_chip_data loongson_gpio_ls7a1000_data = {
+	.label = "ls7a1000_gpio",
 	.mode = BYTE_CTRL_MODE,
 	.conf_offset = 0x800,
 	.in_offset = 0xa00,
@@ -443,7 +453,7 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls7a_data = {
 
 /* LS7A2000 chipset GPIO */
 static const struct loongson_gpio_chip_data loongson_gpio_ls7a2000_data0 = {
-	.label = "ls7a2000_gpio",
+	.label = "ls7a2000_gpio0",
 	.mode = BYTE_CTRL_MODE,
 	.conf_offset = 0x800,
 	.in_offset = 0xa00,
@@ -453,28 +463,14 @@ static const struct loongson_gpio_chip_data loongson_gpio_ls7a2000_data0 = {
 
 /* LS7A2000 ACPI GPIO */
 static const struct loongson_gpio_chip_data loongson_gpio_ls7a2000_data1 = {
-	.label = "ls7a2000_gpio",
+	.label = "ls7a2000_gpio1",
 	.mode = BIT_CTRL_MODE,
 	.conf_offset = 0x4,
 	.in_offset = 0x8,
 	.out_offset = 0x0,
 };
 
-/* Loongson-3A6000 node GPIO */
-static const struct loongson_gpio_chip_data loongson_gpio_ls3a6000_data = {
-	.label = "ls3a6000_gpio",
-	.mode = BIT_CTRL_MODE,
-	.conf_offset = 0x0,
-	.in_offset = 0xc,
-	.out_offset = 0x8,
-	.inten_offset = 0x14,
-};
-
 static const struct of_device_id loongson_gpio_of_match[] = {
-	{
-		.compatible = "loongson,ls2k-gpio",
-		.data = &loongson_gpio_ls2k_data,
-	},
 	{
 		.compatible = "loongson,ls2k0300-gpio",
 		.data = &loongson_gpio_ls2k0300_data,
@@ -487,6 +483,10 @@ static const struct of_device_id loongson_gpio_of_match[] = {
 		.compatible = "loongson,ls2k0500-gpio1",
 		.data = &loongson_gpio_ls2k0500_data1,
 	},
+	{
+		.compatible = "loongson,ls2k-gpio",
+		.data = &loongson_gpio_ls2k1000_data,
+	},
 	{
 		.compatible = "loongson,ls2k2000-gpio0",
 		.data = &loongson_gpio_ls2k2000_data0,
@@ -503,9 +503,13 @@ static const struct of_device_id loongson_gpio_of_match[] = {
 		.compatible = "loongson,ls3a5000-gpio",
 		.data = &loongson_gpio_ls3a5000_data,
 	},
+	{
+		.compatible = "loongson,ls3a6000-gpio",
+		.data = &loongson_gpio_ls3a6000_data,
+	},
 	{
 		.compatible = "loongson,ls7a-gpio",
-		.data = &loongson_gpio_ls7a_data,
+		.data = &loongson_gpio_ls7a1000_data,
 	},
 	{
 		.compatible = "loongson,ls7a2000-gpio1",
@@ -515,10 +519,6 @@ static const struct of_device_id loongson_gpio_of_match[] = {
 		.compatible = "loongson,ls7a2000-gpio2",
 		.data = &loongson_gpio_ls7a2000_data1,
 	},
-	{
-		.compatible = "loongson,ls3a6000-gpio",
-		.data = &loongson_gpio_ls3a6000_data,
-	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, loongson_gpio_of_match);
@@ -526,7 +526,7 @@ MODULE_DEVICE_TABLE(of, loongson_gpio_of_match);
 static const struct acpi_device_id loongson_gpio_acpi_match[] = {
 	{
 		.id = "LOON0002",
-		.driver_data = (kernel_ulong_t)&loongson_gpio_ls7a_data,
+		.driver_data = (kernel_ulong_t)&loongson_gpio_ls7a1000_data,
 	},
 	{
 		.id = "LOON0007",
-- 
2.52.0

