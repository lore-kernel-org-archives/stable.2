Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784796;
	b=gwlbJo1FTfKQxqfZRY0zXfjIbojIkzKc2B5UO0GA19Vk360IGVt+kZERdqxJMpHHjP2h
	 Wja8jIe57bKU+sTeiEHdlEwLbX6Oh6cYoArttUn3vi9RN6UV4GkSeA/kIC1Joy92RHgyq
	 6+tBM+T6bM8y6ddLw6XV4hksj8KYPsloR+bEL3r2A56h1EFPFE51i4w+ukmNFBohDqWCI
	 l5YT8J4wsz0sXH1gvayZTEfBbci7/waF3gItBe1Ht/JA8LUOmO1BALY1XZnQ+8ciXul0S
	 biSVjIz/Nk4NY8Br/gQOctEPswij1p0K1OiV/6xO34SvVIAPZuV1Wp5KtoPQJmDqpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784796;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZJwFb4T3tRfEclBUS5J0hoYUX/552YkeXpCC0MY/cfM=;
	b=KzvFemZxMN56oyLEnNAbrrKA8k2YZK+x7uIj56eaZVWOjO+YxFOdYkG5SVHFCZ59QJ/u
	 cQsvhcdBWBObh7/WhOEGGlfeu3Hxkidx0gVaqK4mKfGzf0dAikXVFgYS3+mH7Vm/75fyg
	 IWJkeLBWR+BRUV1ZryZvpw2W+WuBsRXL6rWEnGEc8HHBnTucXsaNHqvjRYOlh/9gPZfL8
	 9eJD+ULL625FZxxLNhjL46AFyZbK9172UiGqEyJMsNYXOMYMD0lMQyI7JKuMGVtnsfEGY
	 4BntI+44IAbf11wYecQ6X2rPuGY9NErwsxQVddK0DUI6zQlg4zmjUG0a+Ml/+GxMXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5697E606A320;
	Wed,  9 Dec 2026 02:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5697E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=ZJwFb4T3tR
	fEclBUS5J0hoYUX/552YkeXpCC0MY/cfM=; b=HQGcdeoLhq+ZzaTIrv5g3tXA3o
	fZ7YAz2lmwZwNLvs2Cv5VTsUfgeFg/mVun+64EjPNxpTMcqzFxPV0lwtff28AJHk
	gy8uDDxn/r3jd4/W+EXQ+ZmipM/LCxWW3ivkOgOw6GWnoI3ZxJPFAQ2z1ZCu6hUq
	pyH/QyJOkU7MEiPGY=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmSpBowhhrIPIQAA--.11799S3;
	Wed, 09 Dec 2026 10:53:06 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Steven Toth <stoth@kernellabs.com>
Subject: [PATCH] media: cx23885: Bound accesses to the card module parameter array
Date: Wed,  9 Dec 2026 10:52:20 +0800
Message-Id: <20261209025223.3453-2-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmSpBowhhrIPIQAA--.11799S3
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW3Gr4kGF4DWF18Cry8Krg_yoW8tr4Upa
	97JFyFyFWDtrWUCws7Xw42g3s8uan7t3yrKry7Gw1fArn8Wr1ayF9Iqw1UXr43GFyFyFW5
	tF15KrWIkrWF9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I
	0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU8J73DUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUCCWsYGl9TEgAAs7

The device number comes from an increasing probe counter, while the card
module parameter only has CX23885_MAXBOARDS entries. Removing a device
does not reclaim its number, so repeated removal and probing can make
dev->nr exceed the array even with a single physical device.

Check the index before reading the override and before reporting whether
the board was selected through a module parameter. Devices beyond the
parameter array continue to use the board detected from their PCI IDs.

Fixes: d19770e5178a ("V4L/DVB (6150): Add CX23885/CX23887 PCIe bridge driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/cx23885/cx23885-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/cx23885/cx23885-core.c b/drivers/media/pci/cx23885/cx23885-core.c
index 7498091176b7a016eb780fdf578807936190081b..79d05f47af29bdb3ee47450bf5e17179ee43da37 100644
--- a/drivers/media/pci/cx23885/cx23885-core.c
+++ b/drivers/media/pci/cx23885/cx23885-core.c
@@ -910,7 +910,7 @@ static int cx23885_dev_setup(struct cx23885_dev *dev)
 
 	/* board config */
 	dev->board = UNSET;
-	if (card[dev->nr] < cx23885_bcount)
+	if (dev->nr < ARRAY_SIZE(card) && card[dev->nr] < cx23885_bcount)
 		dev->board = card[dev->nr];
 	for (i = 0; UNSET == dev->board  &&  i < cx23885_idcount; i++)
 		if (dev->pci->subsystem_vendor == cx23885_subids[i].subvendor &&
@@ -1014,7 +1014,8 @@ static int cx23885_dev_setup(struct cx23885_dev *dev)
 	pr_info("CORE %s: subsystem: %04x:%04x, board: %s [card=%d,%s]\n",
 		dev->name, dev->pci->subsystem_vendor,
 		dev->pci->subsystem_device, cx23885_boards[dev->board].name,
-		dev->board, card[dev->nr] == dev->board ?
+		dev->board, dev->nr < ARRAY_SIZE(card) &&
+		card[dev->nr] == dev->board ?
 		"insmod option" : "autodetected");
 
 	cx23885_pci_quirks(dev);
-- 
2.34.1

