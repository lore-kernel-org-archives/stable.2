Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485096;
	b=XcpGg5st0UqoknmZiD3ez4WPzXenulXKaQqjZd5Tfc6GuHKEL2vW8jRJ7ANlIpeFxEEC
	 UMoM9I42VQAZHYweVsyWaIGYFstNV4F/Xz87iIK0wcVvPfltte/irWNbk00H9++T9T/lo
	 T7n30/IjtqmDoEIAju5J1Co3GP7Lx1P3E4gjc1G14jg0iR/Ia2Q3h+ohxxLxnuT8dNt2F
	 Z2yVYc1C8WX8/o1ETzmczbRNcuCHcASDeIRKQEaQXZfu0BbQzpjRwyFGpgcXX+qKe5kQ2
	 Gqqt0je3cpoCfbRQ9yYtI65V6fxDBWwtij4Vf76Un9kER8qmPZqdiBis0+vSGPe3nWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485096;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MaN38qwEfdzfPBDsF3b0TD1pfx3RPci/+FjPAnHKYHU=;
	b=TYPSGZ7iogp7wp91azhSE7WZgKyY/+XTWC751SmJdXDRZLVs7yJPuyhU7kN0fkv+ca8I
	 xem8K+/SFSaBe+kK2eWV3ystCxZmE/QjFElcIQ3RV5UCWGwOeXttfKXvNsJq7gSo+DxXp
	 uDZrzfwv0ZCDmaz617aKxp34N/0Bv7IFQ0WDEyddbXoRwNFvZ3i85EjhU0//5pdz/tqd4
	 yrfZtAiwakDaHrRh9AYsbLhKBdE/0ZlyjiR2e4Y0C3mamMuNjRpwwgrXWSQbc9id7hdaG
	 uv/UR1wvFGDyPB13sMUvEccKiMiLjNoSsBjfEzvybAL5LSN2GhpxFUUi2q/6dJKyiww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7310E606A31D;
	Thu, 17 Dec 2026 05:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7310E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=MaN38qwEfd
	zfPBDsF3b0TD1pfx3RPci/+FjPAnHKYHU=; b=Oeu8rWz9x/umSWOsBDNNy+2lzW
	u5gQ/1bgPFs7v7eRe1hOfWUekD0KP4ZihPojCsvM90GquLvUVHuEoZkdktCTGrqb
	DxAR3hwESouKwyrO4R0r/eK4Wia/0BoqHz8Eph7OfyHy7Izsy+RJuenHdm+n9ftG
	QseBic/GCg4KO9I34=
Received: from localhost.localdomain (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkBWe5FzcSNr4rJgAA--.6885S4;
	Thu, 17 Dec 2026 13:24:46 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: David Dillow <dave@thedillows.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] net: typhoon: Balance PCI enable and disable calls on device removal
Date: Thu, 17 Dec 2026 13:20:50 +0800
Message-Id: <20261217052050.40021-3-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkBWe5FzcSNr4rJgAA--.6885S4
X-Coremail-Antispam: 1UD129KBjvJXoW7tr4kAF15WF4rCrWrWFyDWrg_yoW8Aw4Upa
	90ka48Kr93tr1vka1DAw4jvF95Wan0vrWrCrWkC34xuws8AF90yFy0gFWUWFy3JrW8GF1a
	yryqy3ZrGan8JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQ214x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1l
	nxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I
	1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUOzV1UUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUKCWsipmBkFQAAs6

QEMU Q35 fuzzing triggered a warning in typhoon_remove_one() about
disabling an already disabled device. Probe enables the device once,
but typhoon_sleep() drops that reference before registration. Removing
the device without opening it then drives the enable count below zero.

Keep the enable reference until probe failure or removal. Clear bus
mastering before entering D3hot and set it again after restoring PCI
state on open. This keeps the PCI core's bus master flag in sync with
the device. Codex helped analyze the logs and draft the fix. Testing
was limited to x86-64 driver builds with W=1.

Fixes: bae94d02371c ("PCI: switch pci_{enable,disable}_device() to be nestable")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/ethernet/3com/typhoon.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/3com/typhoon.c b/drivers/net/ethernet/3com/typhoon.c
index fadc86907ec2cff966f55bcc6fd3d8182c51a739..f6f30dff4140c95cb05ee82a711a7ca063d79563 100644
--- a/drivers/net/ethernet/3com/typhoon.c
+++ b/drivers/net/ethernet/3com/typhoon.c
@@ -1861,7 +1861,7 @@ typhoon_sleep(struct typhoon *tp, pci_power_t state, __le16 events)
 		return err;
 
 	pci_enable_wake(tp->pdev, state, 1);
-	pci_disable_device(tp->pdev);
+	pci_clear_master(tp->pdev);
 	return pci_set_power_state(tp->pdev, state);
 }
 
@@ -2075,6 +2075,7 @@ typhoon_open(struct net_device *dev)
 
 	pci_set_power_state(tp->pdev, PCI_D0);
 	pci_restore_state(tp->pdev);
+	pci_set_master(tp->pdev);
 
 	err = typhoon_wakeup(tp, WaitSleep);
 	if (err < 0) {
-- 
2.34.1

