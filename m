Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237814;
	b=SPoNJFyFioTBnHZBDI8FuzjVXxBymqrayHUr2kM5/d7z7uEUZw6eMlO1gbG7xWgXNIoV
	 RQD8i+eXkal60w3zHPJ3u3ZfbLUSzyil+9YYVQEIyO2zebuEOqclKAm4/s0aDKLKd7Y6h
	 K7hCUnzls2iKHTnMH/UbcKYpHgJ67xpAplGNbGBo0RXahUm9uNyT12BABG6TBucUUnwH4
	 AMv3bba2RLtx0QaVui6S6GA7YkoC2j6n5MgzkK+bVjykh4KhGRWxK2PUHzvlZa8BW2XAQ
	 Oi4PMpxahJ1l6ERkb2voWj58blSX2Sd1DVFoECCNmeZHp88ixn4J+gB4WYcxFLkFvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IptWbnK5UwrUjRn3YNAWgMmP9tNdKeeHxcQ8P3kQxlw=;
	b=BBUCpUJN282yDUSiaxA7iOcOtIYBZmCaw0kbvO0Q5bewajX4yLYNtiLp0LBCnXAnwVmt
	 uv5gg1vhAw1YvjSobYBnLGCuYGZLfDlGBVjZpIKbJ4QfzWwnFlv71f1Hqxj11BWDOeTsi
	 zYHTOVqj3LMvsdQcoSnIkHtf6lqt2MH8qK2u7p+kqYIxiHx/pg2CkIbWsnbzpRL4TYSHh
	 fg0XrsZPNyhzdnfbj1dJ/Q2859EeujVMgEtCEhcU6R1YQOs/1DljJhh0p8uOHo+hC29F+
	 ggZ68Mxq2zIxdWJl7odyit4r54lMCGzhE9F023SyLCCxH71RWxdrOQLQ6nOuOQO66YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEEC0606A327;
	Mon, 14 Dec 2026 08:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEC0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=IptWbnK5Uw
	rUjRn3YNAWgMmP9tNdKeeHxcQ8P3kQxlw=; b=YhRADRB7sISd9+rdOk2Et7ztl5
	lJ/+Q/zSbb6lBy16B1ezp/AMsP4aV1SSLY5SjDAHqkrNgo5j/KFSOKVPvrsp/pDv
	zJhhwzBXrU8y62vSF+QHI99/0ZHIiL6PP58NsGa6VNbkjXpx/O2QM9pYRoPnmuGc
	gVnxckRtofuOHJfuc=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBmL8knrB9rVF8_AA--.60052S2;
	Mon, 14 Dec 2026 16:43:19 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH net] net: ksz884x: remove __init from netdev_init()
Date: Mon, 14 Dec 2026 16:43:03 +0800
Message-Id: <20261214084303.519437-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBmL8knrB9rVF8_AA--.60052S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFyUtFy7tFy8Jr4UtFykuFg_yoW8Ary7pa
	yDGay5urW8tFsFvay0q3yxWFyrGa1xKry3uF9ay34F9wnIkr1qkw1rtFW3Cr1UWrW5AFyf
	Xrn0v34j93Z8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5pVbJUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUHBWseseBhHAAAsc

netdev_init() is assigned to netdev_ops.ndo_init and invoked from
pcidev_init() via register_netdev(). Because it is marked __init, its
code is discarded once module initialization completes. A subsequent
PCI rescan, hotplug, or driver rebind then jumps into freed .init.text,
triggering an Oops:

  Oops: int3: 0000 [#1] SMP KASAN PTI
  RIP: 0010:0xffffffffa0020051
  Call Trace:
   register_netdevice+0x635/0x2370
   register_netdev+0x3b/0x60
   pcidev_init+0x2fd5/0x46a0 [ksz884x]
   local_pci_probe+0xde/0x1b0
   pci_rescan_bus+0x31/0x40
   rescan_store+0xf9/0x130

Remove the __init annotation from netdev_init() so it remains resident
for the lifetime of the driver.

Observed via kernel Oops traces on PCI rescan and confirmed by code
inspection; compile-tested (W=1) without physical hardware.

Fixes: 8ca86fd83eae ("net: Micrel KSZ8841/2 PCI Ethernet driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/net/ethernet/micrel/ksz884x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/micrel/ksz884x.c b/drivers/net/ethernet/micrel/ksz884x.c
index 773fdd215..8ed79a084 100644
--- a/drivers/net/ethernet/micrel/ksz884x.c
+++ b/drivers/net/ethernet/micrel/ksz884x.c
@@ -6398,7 +6398,7 @@ static int fast_aging;
  *
  * Return 0 if successful; otherwise an error code indicating failure.
  */
-static int __init netdev_init(struct net_device *dev)
+static int netdev_init(struct net_device *dev)
 {
 	struct dev_priv *priv = netdev_priv(dev);
 
-- 
2.34.1

