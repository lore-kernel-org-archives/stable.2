Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751100;
	b=s1/yNO12Dgb/+zkeiR2X3Jk+YYDS6wUFD5+lY1sj1ZZ03h9MtT4zkA42nxvSssay9jOg
	 AzUlr/YAiNL/14n21M6gkNs8YYuaI1jconoBVheXQWQvBcXe7TEEgzTOeQOHb9/qs62tL
	 XXyq7ere4OTswaCopK7B0QmsXjcLm2w6cK8hKfNy/dbm9ZDD20brzETZfBKvJHBAT5sAO
	 HN15HH0ccPehoVgs2d4+ZqKh9qgw+5ABroAeJD7g/7CaoSgQ2VZ4qSHVWLIakphY1k1nQ
	 JM018lS1wSHH+TqoTbUOcSn9vRlOMDl5b96IzcuRFrfYPuqUpOck4ErgdMtM1FsGVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BD+zAJkbQjXM6bjs0SUrTIvyGb/VmldnG4qOJyohNdw=;
	b=2br94YjqkhxJ6ME5ku1YNskni9fx47UETF2xPHgSM4U8OkjFrVhTJNOCxI9hbc/p37SM
	 CDaZUn90/a/qGrMxslddp8TgkYfkjNG+guh+hd20elBfwfWVyHRzNMbJl74K9TXbP9MoF
	 HyaiV80XZ88EcKFVGTo4zOklUtrJm0ZUoC22YJhkSk76O7mvtFqcDCDed0foW3iOjYsUX
	 QvClnKoDHe6F1Y9I3MG/nKITjGZvKvRYJ3KV00d22u5PTID2oG5MaiDI+87eLjEl21uy0
	 RKxYWrAjr1iZYRHZwH4O91v/zg+qkm/RWMjUpRD9OS1dUCCo+VPhQvEh298CVKN25uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WWTPyKXN;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3483E606A32D;
	Tue,  8 Dec 2026 17:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3483E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WWTPyKXN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=BD+zA
	JkbQjXM6bjs0SUrTIvyGb/VmldnG4qOJyohNdw=; b=WWTPyKXNBODnk280HMWLQ
	radiETJ3Z0GfTzyimlz4t88s8fNpJ8oQehd0LtP7SDVteoqWLSx5wMZnWy19xmQR
	yOoDS+g3JgqMM2Gne7MuMYMjfmxvYRHsEHIzolFPZ5pPk8PMcpwlct5Fu4+MLFTi
	wegv+VZ0OQt+x+dLZRj6N0=
Received: from jbt.. (unknown [59.66.217.180])
	by web4 (Coremail) with SMTP id ywQGZQD3uAbmPhhrYxWVAg--.1554S2;
	Wed, 09 Dec 2026 01:31:28 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Mark Brown <broonie@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Wed,  9 Dec 2026 01:31:11 +0800
Message-ID: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:ywQGZQD3uAbmPhhrYxWVAg--.1554S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1kGFy7JF1DCrykGF13twb_yoWrJF43pF
	s8uFWayr40yr10kr4xCa4Ik3WSka1Dt3srCryxWw4S9F15tFyrZFyvkrZ09F1kAFWvyr1j
	yayDAay8JFZ8ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUU5Ef7UUUUU==
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQUPDGsX0WR7WQADsv

In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update node
parsing (allow -supply properties)") refactored s2mps11 to let the
regulator core handle DT parsing, dropping rdata and of_regulator_match().
Because that refactoring is a large feature change unsuitable for stable
backporting, this is a minimal stable-only fix for 6.18.y.

In s2mps11_pmic_probe(), rdata is allocated with kcalloc() + __free(kfree)
and passed to s2mps11_pmic_dt_parse() -> of_regulator_match().
of_regulator_match() registers devm_of_regulator_put_matches(), which
stores the raw matches pointer (rdata) without copying the array. However,
__free(kfree) frees rdata as soon as s2mps11_pmic_probe() returns.

When devres_release_all() later runs -- on probe failure or device
unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
array and calls of_node_put() on stale pointers, causing a slab
use-after-free:

  BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0x107/0x130
  Read of size 8 at addr 000000006177a018 by task kworker/u4:1/16

  Call Trace:
   devm_of_regulator_put_matches+0x107/0x130
   devres_release_all+0x194/0x2b0
   device_unbind_cleanup+0x1a/0x240
   really_probe+0x4ac/0x720

  Allocated by task 16:
   __kmalloc_noprof+0x187/0x3e0
   s2mps11_pmic_probe+0x293/0xc20
   platform_probe+0xaf/0x160

  Freed by task 16:
   kfree+0xe7/0x3d0
   s2mps11_pmic_probe+0x666/0xc20
   platform_probe+0xaf/0x160

This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
("regulator: max20086: fix invalid memory access").

Fix this by allocating rdata with devm_kcalloc() instead of kcalloc() +
__free(kfree) and dropping the unused <linux/cleanup.h> include. Because
rdata is added to devres before of_regulator_match(), LIFO teardown
ensures devm_of_regulator_put_matches() runs before rdata is freed.

Reproduced and verified on 6.18.y under ARCH=um with CONFIG_KASAN=y on
both probe failure and normal device unbind paths.

Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regulator_match of_nodes")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Separate patches are sent for all active pre-v7.0 LTS branches
(6.18.y, 6.12.y, 6.6.y, 6.1.y).

AI tools assisted in analysis and drafting the local KUnit reproducer;
the fix and KASAN verification were manually reviewed and run by the
author.

 drivers/regulator/s2mps11.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/s2mps11.c b/drivers/regulator/s2mps11.c
index 04ae9c615..831fee7ee 100644
--- a/drivers/regulator/s2mps11.c
+++ b/drivers/regulator/s2mps11.c
@@ -4,7 +4,6 @@
 //              http://www.samsung.com
 
 #include <linux/bug.h>
-#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
 #include <linux/slab.h>
@@ -1205,6 +1204,7 @@ static const struct regulator_desc s2mpu05_regulators[] = {
 static int s2mps11_pmic_probe(struct platform_device *pdev)
 {
 	struct sec_pmic_dev *iodev = dev_get_drvdata(pdev->dev.parent);
+	struct of_regulator_match *rdata;
 	struct regulator_config config = { };
 	struct s2mps11_info *s2mps11;
 	unsigned int rdev_num = 0;
@@ -1259,8 +1259,7 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 	if (!s2mps11->ext_control_gpiod)
 		return -ENOMEM;
 
-	struct of_regulator_match *rdata __free(kfree) =
-		kcalloc(rdev_num, sizeof(*rdata), GFP_KERNEL);
+	rdata = devm_kcalloc(&pdev->dev, rdev_num, sizeof(*rdata), GFP_KERNEL);
 	if (!rdata)
 		return -ENOMEM;
 
-- 
2.43.0

