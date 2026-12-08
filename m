Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751101;
	b=AQxTQDR+MAJXJf9RZO1aGiy1/XYP5lmn0xWwCpgKxzV4x6b+LuiGuiSDsV16l42RN8CD
	 3MzbOHqt8wk8Wip8pGuWc+KrQ8Fj9HYfPgajz4VDRXrJaJ+5qmlFB0Fdh6pupG2Im4aOk
	 zLaF+vCsHU3V9u3WyH2o46NEAvksY7Wo1pR1esGaLXfm5FBQvZyd0bYKAgAq5xsR3scBU
	 5jRp3/w2AnniuhlIoxY+mo5TfzBSC781ASV535BkFxrRh++U1aAWxJ4qtVT0Ss1N4oOzF
	 GfV+ya7GM5o9VVNjYf855ncqhpu7y/jT/sSqN1XRvtwhqaLK4VEYZO76fdhjYhdk7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L3Zi8pNFpSzLi9MnaaKWpf2dcFVhzRHDTd6f3zZqQw0=;
	b=jA96eZRauujKMEdAAu6hgcpzk+Cr90nsruZZdYNnmm/n+0UbXuPW7F5AVhHOrEA+VjnB
	 i4Rm+pf3sMnh+n8pytPI0y+7aVCnWtaUUoA6DdBIIxofvd9d8cGXmQiXkpUeKms3Lm3tT
	 fHrIT1fA7QEVfL/6gfctKtXPNvQSG/qEJ/X9jTaIUUXbvBAIExAp50LN0DE9HexUKk9RB
	 MmM/VuM/LSqj6m548V2u6M3eTPOG159NzqZUalipSfBmYcodYofTqlQ2+zDmcaJ6XOg8h
	 xqxB7y42XXWCMxurHxyQBVC15jha86XSlS2nJ7B/MRlUZinYV+gQyUvLuwfsBaYMs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NKdh3yys;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A718D606A333;
	Tue,  8 Dec 2026 17:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A718D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NKdh3yys
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=L3Zi8
	pNFpSzLi9MnaaKWpf2dcFVhzRHDTd6f3zZqQw0=; b=NKdh3yyskREIkJUVxrv/d
	etxGaxO84fNuYTic6KrMx5N5eZzd3HRwXYo6667lc+DY93GDyQxM2QZdyV2d8IUJ
	Ea9GRXHOOe0JcpecNzcd6t+93U+8KMfdcKYnaLDdP3jzFIYHetGpccaf4Qws+u+W
	PzLzStW9/JaguySen7mBdI=
Received: from jbt.. (unknown [59.66.217.180])
	by web4 (Coremail) with SMTP id ywQGZQD3uAbmPhhrYxWVAg--.1554S3;
	Wed, 09 Dec 2026 01:31:31 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Mark Brown <broonie@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH 6.12.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Wed,  9 Dec 2026 01:31:12 +0800
Message-ID: <20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQD3uAbmPhhrYxWVAg--.1554S3
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1kWFy7JrWrJr45Ww45KFg_yoWrXrW5pF
	s8uFW2yr4jyr10krW7Ca4xK3WfKa1Dt39rCryxWw4S9Fy5tFyrXryvkryq9F1kAFWvyF1j
	yFWDAayxJFZ8Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUml14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1Y6r1xM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8MxAIw28IcxkI7VAKI48JMxC20s02
	6xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_Jr
	I_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v2
	6r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj4
	0_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8
	JbIYCTnIWIevJa73UjIFyTuYvjfUbHUqUUUUU
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQUPDGsX0WR7WQAFsp

In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update node
parsing (allow -supply properties)") refactored s2mps11 to let the
regulator core handle DT parsing, dropping rdata and of_regulator_match().
Because that refactoring is a large feature change unsuitable for stable
backporting, this is a minimal stable-only fix for 6.12.y.

In s2mps11_pmic_probe(), rdata is allocated with kcalloc() + __free(kfree)
and passed to s2mps11_pmic_dt_parse() -> of_regulator_match().
of_regulator_match() registers devm_of_regulator_put_matches(), which
stores the raw matches pointer (rdata) without copying the array. However,
__free(kfree) frees rdata as soon as s2mps11_pmic_probe() returns.

When devres_release_all() later runs -- on probe failure or device
unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
array and calls of_node_put() on stale pointers, causing a slab
use-after-free. Observed on 6.18.y (which shares the same kcalloc() +
__free(kfree) probe implementation):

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

The identical UAF was reproduced and verified fixed on 6.18.y under
ARCH=um with CONFIG_KASAN=y on both probe failure and normal device
unbind paths.

Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regulator_match of_nodes")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Separate patches are sent for all active pre-v7.0 LTS branches
(6.18.y, 6.12.y, 6.6.y, 6.1.y). Verified for clean apply on 6.12.y
only (not separately build/runtime-tested).

AI tools assisted in analysis and drafting the local KUnit reproducer;
the fix and the 6.18.y KASAN verification were manually reviewed and
run by the author.

 drivers/regulator/s2mps11.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/s2mps11.c b/drivers/regulator/s2mps11.c
index 7dcf92a..efcf0ff 100644
--- a/drivers/regulator/s2mps11.c
+++ b/drivers/regulator/s2mps11.c
@@ -4,7 +4,6 @@
 //              http://www.samsung.com
 
 #include <linux/bug.h>
-#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
 #include <linux/slab.h>
@@ -1121,6 +1120,7 @@ static const struct regulator_desc s2mpu02_regulators[] = {
 static int s2mps11_pmic_probe(struct platform_device *pdev)
 {
 	struct sec_pmic_dev *iodev = dev_get_drvdata(pdev->dev.parent);
+	struct of_regulator_match *rdata;
 	struct regulator_config config = { };
 	struct s2mps11_info *s2mps11;
 	unsigned int rdev_num = 0;
@@ -1170,8 +1170,7 @@ static int s2mps11_pmic_probe(struct platform_device *pdev)
 	if (!s2mps11->ext_control_gpiod)
 		return -ENOMEM;
 
-	struct of_regulator_match *rdata __free(kfree) =
-		kcalloc(rdev_num, sizeof(*rdata), GFP_KERNEL);
+	rdata = devm_kcalloc(&pdev->dev, rdev_num, sizeof(*rdata), GFP_KERNEL);
 	if (!rdata)
 		return -ENOMEM;
 
-- 
2.43.0

