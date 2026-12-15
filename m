Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312387;
	b=gHCnh5nL5n+TkISjJ3/wT6/CwR+SWaojPYjFYsf40dNkYtgBTC2wq/hNHXTg/8zWGKZ7
	 2v/smhXP3Ql0mChBlJpagM6RSMMaaf21OmlYaKavwF7sMqsQtyuRLf8d77qBe8yyMlH6r
	 zdI+eb35t6gpRV+N4FJMVFbYnMMokfh2R8KFEWtqyKomgxyg85YNUx9LicF050jj0eyCi
	 llS6OHQBfEnZB9snhSHZak+vOoVqTEytQBSKv3e8p+/wJVqmUKR5w/dgfJZlPIPHGOUIZ
	 HtD3VSes9LMMk53LM5PDpS9Aj6+4rV2scFpYRVGyjbGQA6EDXw1QFhLuBWZQQGjXeOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312387;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JM5KU+m8dLqQ+3vw/dvBVlztQzsF6eRLeT5WuOACakM=;
	b=zGe6LfbVwiiypLJ5eqUvahn9WXVIrM8oV4yrNXRl/o4WiScEusgC8YpJKez8a2HdtNGE
	 SpP7PUmTdkTaAw2F+HqEMjRLIzd4UAU2qSpeUUasjONqwYlSZpYA+ZtLQJHdcE80o2SGF
	 kJtW7EOl67KRFFwo9UeJstRu0xdlgn0jpOdKeG9dcj4bJOnXZe3+Jf+TO722CQkLte+ak
	 5wDOlhOgg8q8TpAWKKiQwSrMbYCxVysrCpDBw8PhxVtaLmIgyHW469DsfDxor/cwkOiPm
	 dBy3U445wWAk6ZgLEEteUxsi2vUqP80t1QZWLsbfzXBIbyoimoUw4EYOxvxiiE5pJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0D1E606A321;
	Tue, 15 Dec 2026 05:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D1E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=JM5KU+m8dL
	qQ+3vw/dvBVlztQzsF6eRLeT5WuOACakM=; b=42SVW/5ji1WKlEp65csumm6d4f
	z7N0Ed0uMMTjXFNMbdARrLUbL71qDYmKNSEMJ6+jnEMaOmCDh1cJwpt9dz54anYx
	a02pxUU6BQSnk1TQxJ9/k8e+9sG5ckgcECgTMWeIbh6kDce7nwi7eRCzJEyRHn9q
	ZvTSsMeiREWWrNsBY=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkCmbMZqzyBrtA5LAA--.2472S2;
	Tue, 15 Dec 2026 13:26:03 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] mtd: rawnand: cafe: drop redundant DMA buffer free
Date: Tue, 15 Dec 2026 13:26:01 +0800
Message-Id: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkCmbMZqzyBrtA5LAA--.2472S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF48Ww4rXryDJry5GFW7urg_yoW8Wr1Dpa
	98Xay7CryUJw40vwsxua1akry5Aan7J3y5Kryvv397uwnxZFZ3C3sIyF9F9F45G34vkr4I
	qFZxXFyrCrn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJV
	W8JbIYCTnIWIevJa73UjIFyTuYvjxUcmL9UUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUIBWsgAYBe7wAAsy

nand_cleanup() calls nand_detach(), which invokes the controller's
cafe_nand_detach_chip() callback. That callback already frees the
coherent DMA buffer. Freeing it again in cafe_nand_remove() led to
the following report during driver teardown:

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1846!
  Call Trace:
   ___free_pages+0xfc/0x120
   dma_direct_free+0x48a/0x630
   dma_free_attrs+0x2e1/0x440
   cafe_nand_remove+0x1f4/0x2a0

Remove the second dma_free_coherent() call and leave the buffer
cleanup to cafe_nand_detach_chip().

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: 73a27db86581 ("mtd: rawnand: cafe: convert driver to nand_scan()")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/mtd/nand/raw/cafe_nand.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/cafe_nand.c b/drivers/mtd/nand/raw/cafe_nand.c
index f3117b031..e700f45d0 100644
--- a/drivers/mtd/nand/raw/cafe_nand.c
+++ b/drivers/mtd/nand/raw/cafe_nand.c
@@ -824,7 +824,6 @@ static void cafe_nand_remove(struct pci_dev *pdev)
 	nand_cleanup(chip);
 	free_rs(cafe->rs);
 	pci_iounmap(pdev, cafe->mmio);
-	dma_free_coherent(&cafe->pdev->dev, 2112, cafe->dmabuf, cafe->dmaaddr);
 	kfree(cafe);
 	pci_disable_device(pdev);
 }
-- 
2.34.1

