Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784796;
	b=stKn5MZWlfNqXbiqS7ccuDbJaz2La9WY9Ne5ynZf3OMIG8+v5WiNhM1aJlqSwzekdhxw
	 2ZdZsbnhR7zux9nTW4QDASeYOeaV/6RRm8mGf4gbQlwVswOaXhL9rx0OU4ItDRNgAbsXN
	 iMa8ImGiszBQ/G+XwIUU3KOttIAGUFp7ZPrSagkjHTFZ2twAA5OKwXrL6sm9wkZ4etE1s
	 TfnoPuAEOP1D4BcsH+k0kTsQQimk+mraWxXnfC0HYEpvlnCRsmBg+PwdiaHEo2J1ipIOu
	 m5gYghsx+zvym+c5OWGDEzv04WYcngiAk3jt35/0y4s8hSNL/EDgFs6gXfasTxJAMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784796;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Pri3grQvyaj0G4XIwjCFDqsXx1IztR8OPSY/BgWAf94=;
	b=xCy2jPGyHH7ufblXklPtsjyqiaHWOrkhG5JGF6uCkdcFXCnMi74TRWTyA+MUVMyaOdrG
	 pAlcvT3i3MIExCjgKpTTc8unJ2MCbR/cEI24HAD4jzCS83ktytctmLek1sUYDCdvEtVca
	 j5aqqG5pObqINbili9GchyofizIPjHdWeBNJGt8ouqwcNxbeO66T+KHRnJwG9viz40gJv
	 JfMvlUZ8uj0VX0KgnSPRtREw+93B3zjokfuCAUmP/MQJFJRy133NCnZIGB6T5UVaoWc06
	 EHD8fageg0UEEZkkQf3+AeqTUcuI8P39bzczZsKGbNuu4rumXZevkTK6IQ23rVcDHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3536606A32D;
	Wed,  9 Dec 2026 02:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3536606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Pri3grQvya
	j0G4XIwjCFDqsXx1IztR8OPSY/BgWAf94=; b=eKtG4e4SMFdvjxByf99OSmWA3s
	apATymB0J7YDs5i2SXi6RbXSX/042s/ZMAl/yGzfjOecZVDWT0Gnla4l/O6f34Uu
	L2rP2RjnC9EiKTxzajWQbqqi+kgKsBUaTqsAttfRw+bjG4r432YaRepqSiZMUZem
	MY+A3DyTSXsByEfOM=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmSpBowhhrIPIQAA--.11799S4;
	Wed, 09 Dec 2026 10:53:08 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Steven Toth <stoth@kernellabs.com>
Subject: [PATCH] media: saa7164: Bound accesses to the card module parameter array
Date: Wed,  9 Dec 2026 10:52:21 +0800
Message-Id: <20261209025223.3453-3-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmSpBowhhrIPIQAA--.11799S4
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW3Gr4kGF4DWF18XF4rGrg_yoW8uF4Upa
	9xtFyFkFyqqr18ua1xXw1I9F1Y9ws7JrWfGrZFqw1fCrn8JFyYyr90qw1YgFn8JFyfAFW5
	tF1YkrW8C3yY9aUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	Xa7IU0wNVDUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUCCWsYGl9TEgABs6

The device number comes from an increasing probe counter, while the card
module parameter only has SAA7164_MAXBOARDS entries. Removing a device
does not reclaim its number, so repeated removal and probing can make
dev->nr exceed the array even with a single physical device.

Check the index before reading the override and before reporting whether
the board was selected through a module parameter. Devices beyond the
parameter array continue to use the board detected from their PCI IDs.

Fixes: 443c1228d505 ("V4L/DVB (12923): SAA7164: Add support for the NXP SAA7164 silicon")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/pci/saa7164/saa7164-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/saa7164/saa7164-core.c b/drivers/media/pci/saa7164/saa7164-core.c
index debcfaaf36dcb555ec4768432718d10e8e716bab..0cb405cb32899c58333123d59ebde0c287a5a65f 100644
--- a/drivers/media/pci/saa7164/saa7164-core.c
+++ b/drivers/media/pci/saa7164/saa7164-core.c
@@ -936,7 +936,7 @@ static int saa7164_dev_setup(struct saa7164_dev *dev)
 
 	/* board config */
 	dev->board = UNSET;
-	if (card[dev->nr] < saa7164_bcount)
+	if (dev->nr < ARRAY_SIZE(card) && card[dev->nr] < saa7164_bcount)
 		dev->board = card[dev->nr];
 
 	for (i = 0; UNSET == dev->board  &&  i < saa7164_idcount; i++)
@@ -1001,7 +1001,8 @@ static int saa7164_dev_setup(struct saa7164_dev *dev)
 		"CORE %s: subsystem: %04x:%04x, board: %s [card=%d,%s]\n",
 	       dev->name, dev->pci->subsystem_vendor,
 	       dev->pci->subsystem_device, saa7164_boards[dev->board].name,
-	       dev->board, card[dev->nr] == dev->board ?
+	       dev->board, dev->nr < ARRAY_SIZE(card) &&
+	       card[dev->nr] == dev->board ?
 	       "insmod option" : "autodetected");
 
 	saa7164_pci_quirks(dev);
-- 
2.34.1

