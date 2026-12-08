Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751104;
	b=u+f4ZQ1bfMSqQJYBdZt3mtuGEz1rCLXBkxj11DRrwTFODtjBIE69We7AoL9NXlu5D23R
	 nuHoCZimlWfDmgT7KRoIZ19f9V/FLv4WF8h77l5QnLA3p8QDrxaugKHjXphwF5w5GrQJW
	 xZN/hJhgozxALx1GHf8Ha40z4Xt9R9SPyyCljDASfMzF0Ifi1WJky4EwF/VcDPtmdXeXy
	 Axil8oAPd2trrQzN/dUaHwZHtoKnB05z5GyeG09Pay/cQoodt9hUYJr7Pd8EpJtnDop0X
	 cwowRQJib1MIFd/KEmG3/M1WTURGZPa23pUkys3uocim8wcmMx5fzEC1SgIHgoiR4gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xAWBg0Kh4BCLvpaOdVn/giXhyWSRn6C4MXUVu4Zntr8=;
	b=JVVeTrL5nMXbH6T+L851zA0Uo0t+9AF84tmWgdXGwxR8J5UXP1GIrvVqljk70DbSCvru
	 /eGzhwKRKggFZc5oWde5/oNzKC/MdZPbr1J90QLxPZBKiEwXSXcmKYtH82VJWHDOU9ZVS
	 VHq6sX2cXP2yryT/pofxbKGoAKJH0ibMoQ2ZkInI/JwXBdTkqFcP18BasssbizoNR2FwB
	 sHGjBFPRGDrNnFan6Z04BZCkw9GVttvCi6jjLeilOrTTZ8PpP3TwD3paFa8FUMYFz2j4R
	 LSCseRaLKjvzXamZ+u6slZ9tORdXlG/x3WJiK91sJyWSC2o5EuKDT8wc9/8TzFR6vUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QS87IxD+;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FB9B606A32F;
	Tue,  8 Dec 2026 17:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QS87IxD+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=xAWBg
	0Kh4BCLvpaOdVn/giXhyWSRn6C4MXUVu4Zntr8=; b=QS87IxD+C81RMYytUWwFg
	NHGVWk5+kcY3hYAGQD2Wkf7G962YZ4AALKKUZrNdt+4K0C21AaPG/u8b/Ea8COiW
	65y2lb9w0xx1lOA9XVZO+ta4TQShU0aOj2IV+YzkqDKpvoeIvqWTPMiTwrCOFWje
	QWjKCp/ZNc5TWVF3IMIV/0=
Received: from jbt.. (unknown [59.66.217.180])
	by web4 (Coremail) with SMTP id ywQGZQD3uAbmPhhrYxWVAg--.1554S4;
	Wed, 09 Dec 2026 01:31:34 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Mark Brown <broonie@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH 6.6.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Wed,  9 Dec 2026 01:31:13 +0800
Message-ID: <20261208173114.589411-3-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQD3uAbmPhhrYxWVAg--.1554S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1kWFy7ArWxCw4fJF4Utwb_yoWrXF4kpF
	45ZFyayr48AFW0yrWUC34Iy3Wakanrt397Cry8Gw4S9r1Yy3Z5AF1vyF909Fn5tFykZF1j
	yFWDJFW8AFs8ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErc
	IFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0pRRWlPUUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgIPDGsX0oSAEgABs6

In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update node
parsing (allow -supply properties)") refactored s2mps11 to let the
regulator core handle DT parsing, dropping rdata and of_regulator_match().
Because that refactoring is a large feature change unsuitable for stable
backporting, this is a minimal stable-only fix for 6.6.y.

In s2mps11_pmic_probe(), rdata is allocated with kcalloc(), passed to
s2mps11_pmic_dt_parse() -> of_regulator_match(), and unconditionally freed
via kfree(rdata) before returning. However, of_regulator_match() registers
devm_of_regulator_put_matches(), which stores the raw matches pointer
(rdata) without copying the array.

When devres_release_all() later runs -- on probe failure or device
unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
array and calls of_node_put() on stale pointers, causing a slab
use-after-free:

  BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0x67/0xa0
  Read of size 8 at addr 000000008cd60018 by task kworker/u2:0/7

  Call Trace:
   devm_of_regulator_put_matches+0x67/0xa0
   devres_release_all+0x132/0x1b0
   device_unbind_cleanup+0x31/0xf0
   really_probe+0x318/0x3a0

  Allocated by task 7:
   __kmalloc+0x6f/0xa0
   s2mps11_pmic_probe+0x218/0x630
   platform_probe+0x7b/0xe0

  Freed by task 7:
   kfree+0x6b/0x90
   s2mps11_pmic_probe+0x507/0x630
   platform_probe+0x7b/0xe0

This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
("regulator: max20086: fix invalid memory access").

Fix this by allocating rdata with devm_kcalloc() and dropping the explicit
kfree(rdata) exit path. Because rdata is added to devres before
of_regulator_match(), LIFO teardown ensures devm_of_regulator_put_matches()
runs before rdata is freed.

Reproduced and verified on 6.6.y under ARCH=um with CONFIG_KASAN=y on
both probe failure and normal device unbind paths.

Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regulator_match of_nodes")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Separate patches are sent for all active pre-v7.0 LTS branches
(6.18.y, 6.12.y, 6.6.y, 6.1.y).

AI tools assisted in analysis and drafting the local KUnit reproducer;
the fix and KASAN verification were manually reviewed and run by the
author.

 drivers/regulator/s2mps11.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/regulator/s2mps11.c b/drivers/regulator/s2mps11.c
index 570b61420..69c9fd372 100644
--- a/drivers/regulator/s2mps11.c
+++ b/drivers/regulator/s2mps11.c
@@ -1170,7 +1170,7 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 	if (!s2mps11->ext_control_gpiod)
 		return -ENOMEM;
 
-	rdata = kcalloc(rdev_num, sizeof(*rdata), GFP_KERNEL);
+	rdata = devm_kcalloc(&pdev->dev, rdev_num, sizeof(*rdata), GFP_KERNEL);
 	if (!rdata)
 		return -ENOMEM;
 
@@ -1179,7 +1179,7 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 
 	ret = s2mps11_pmic_dt_parse(pdev, rdata, s2mps11, rdev_num);
 	if (ret)
-		goto out;
+		return ret;
 
 	platform_set_drvdata(pdev, s2mps11);
 
@@ -1201,10 +1201,9 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 		regulator = devm_regulator_register(&pdev->dev,
 						&regulators[i], &config);
 		if (IS_ERR(regulator)) {
-			ret = PTR_ERR(regulator);
 			dev_err(&pdev->dev, "regulator init failed for %d\n",
 				i);
-			goto out;
+			return PTR_ERR(regulator);
 		}
 
 		if (config.ena_gpiod) {
@@ -1214,15 +1213,12 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 				dev_err(&pdev->dev,
 						"failed to enable GPIO control over %s: %d\n",
 						regulator->desc->name, ret);
-				goto out;
+				return ret;
 			}
 		}
 	}
 
-out:
-	kfree(rdata);
-
-	return ret;
+	return 0;
 }
 
 static const struct platform_device_id s2mps11_pmic_id[] = {
-- 
2.43.0

