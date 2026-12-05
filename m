Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489580;
	b=zRidAIynFhxqqzjPY8hZDecANLbXOCzzylK3Uy4B4lD8GlzXl3+lPbeM6fXbhAw7VZp/
	 THIoCJk0FkYsjNRvpvrSf0+L6pLFZP1BR/v0xPe2Poa7BoO/NpHSHC4oVTaYmqNp5gxmq
	 8KT+U1K77S2zTbxDyqAe4uoCqPtaGDU+QQwz0lpQLN0j/gX6pgtrgMbfMtjjQ88iwFLBy
	 Diyw7xC8hIlKFh0O7mOpWV17+iSYFZGwMgFLBcY8sB5Yk+5mrDm3NJIETHFcZcz/FucXX
	 7pTYYd/mIUmA5b0Oghh3KpZnqWFphrUKRP/q2V002j+9JLe84Rs7GCa70E6AoU1tHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=c1Iqv3MKee2I7anhQ0H3g2I4qVgGh17XAyDDU57Nsgc=;
	b=FOD4KUEeutp3biCb8gi5PPNDdlQGr3T+1mSsGQXXeVAZPcy2MwSDvsQ7Isf+vHkoanKA
	 CutiWs31PO4+Oo/8qAfAKnY11aIKb3eFgzxaDra1tbxJmoeORytZUz2QaZyAniQbuff+O
	 QQfE8AJb4nxaJ3Fb2d5GDpzRythipTohTGV2qsQ6nUmw3n63Xxq7blU+GNDF0Sia5fTRh
	 +zvX7Qo5cO01MgkZRAeRlmblfv4oRbdrOvw8C98U3ESjKfJNhS6FSnwP1RGq5XHmdpB/X
	 x9YUfAT1GS68rLDqMBDhwOs5WBHFbmJJQnXVDN7NsvvBJaeJbXupMZtVikMDZDb5n1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A3A3606A31F;
	Sat,  5 Dec 2026 16:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=c1Iqv3MKee
	2I7anhQ0H3g2I4qVgGh17XAyDDU57Nsgc=; b=CfV5xVAip+ApMKqhbve55WLV3W
	aeUYvDUN82FO4bOaYHtxP7Zc5YGs64xdZy8myQcdycw34JK/O8bQijGZrw2UgKnR
	Y2YnYnPASpZPd9XhzxK5vfWN+KrvspBOvYjGRLMXBhezhmIjbt57ZCpZJ471oXyc
	5IVHou9w3euhynAXg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGBfhmQRRrm3GUAg--.20527S2;
	Sun, 06 Dec 2026 00:52:55 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] gpio: viperboard: implement .get_direction()
Date: Sun,  6 Dec 2026 00:52:53 +0800
Message-Id: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkAGBfhmQRRrm3GUAg--.20527S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrW3trWUAF4UWFWrZFyftFb_yoW5uF1Upr
	43XryxGr15Aw47twnxA3ZxAry3Cw1jgFW5JF1Ikry8Aa1avrn7tFyqvr1rXry5Kr98Arn8
	XF48JF18GF48AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUV1CJUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUSD2sUKNsJSAAAsU

The GPIO core warns in gpiochip_get_direction() when a user reads the
direction of an exported line and the chip does not provide the
.get_direction() callback:

  WARNING: CPU: 0 PID: 3996 at drivers/gpio/gpiolib.c:431
  gpiochip_get_direction
  gpiod_get_direction
  direction_show
  dev_attr_show
  sysfs_kf_seq_show

Reading the direction of an exported line is a normal operation, so it
must not emit a warning.

The viperboard driver already tracks the direction of every line in the
gpioa_out and gpiob_out bitmaps and its get() callbacks use them to tell
input from output lines. Report the tracked direction through
.get_direction() for both chips.

Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/gpio/gpio-viperboard.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpio/gpio-viperboard.c b/drivers/gpio/gpio-viperboard.c
index b8d6dff5b663..432071a25383 100644
--- a/drivers/gpio/gpio-viperboard.c
+++ b/drivers/gpio/gpio-viperboard.c
@@ -252,6 +252,15 @@ static int vprbrd_gpioa_direction_output(struct gpio_chip *chip,
 	return 0;
 }
 
+static int vprbrd_gpioa_get_direction(struct gpio_chip *chip,
+				      unsigned int offset)
+{
+	struct vprbrd_gpio *gpio = gpiochip_get_data(chip);
+
+	return (gpio->gpioa_out & (1 << offset)) ? GPIO_LINE_DIRECTION_OUT :
+						 GPIO_LINE_DIRECTION_IN;
+}
+
 /* ----- end of gpio a chip ---------------------------------------------- */
 
 /* ----- begin of gipo b chip -------------------------------------------- */
@@ -388,6 +397,15 @@ static int vprbrd_gpiob_direction_output(struct gpio_chip *chip,
 	return vprbrd_gpiob_set(chip, offset, value);
 }
 
+static int vprbrd_gpiob_get_direction(struct gpio_chip *chip,
+				      unsigned int offset)
+{
+	struct vprbrd_gpio *gpio = gpiochip_get_data(chip);
+
+	return (gpio->gpiob_out & (1 << offset)) ? GPIO_LINE_DIRECTION_OUT :
+						 GPIO_LINE_DIRECTION_IN;
+}
+
 /* ----- end of gpio b chip ---------------------------------------------- */
 
 static int vprbrd_gpio_probe(struct platform_device *pdev)
@@ -412,6 +430,7 @@ static int vprbrd_gpio_probe(struct platform_device *pdev)
 	vb_gpio->gpioa.get = vprbrd_gpioa_get;
 	vb_gpio->gpioa.direction_input = vprbrd_gpioa_direction_input;
 	vb_gpio->gpioa.direction_output = vprbrd_gpioa_direction_output;
+	vb_gpio->gpioa.get_direction = vprbrd_gpioa_get_direction;
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &vb_gpio->gpioa, vb_gpio);
 	if (ret < 0)
@@ -428,6 +447,7 @@ static int vprbrd_gpio_probe(struct platform_device *pdev)
 	vb_gpio->gpiob.get = vprbrd_gpiob_get;
 	vb_gpio->gpiob.direction_input = vprbrd_gpiob_direction_input;
 	vb_gpio->gpiob.direction_output = vprbrd_gpiob_direction_output;
+	vb_gpio->gpiob.get_direction = vprbrd_gpiob_get_direction;
 
 	return devm_gpiochip_add_data(&pdev->dev, &vb_gpio->gpiob, vb_gpio);
 }
-- 
2.34.1

