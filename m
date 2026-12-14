Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237814;
	b=MKPNnVVAPcE08MDi/3FDkIm8z8yBntjHykhKjP//0P3dUxeDjXcNEKv0jZhnK50L/Q26
	 fKAOkAsfU3h7+sY3IWuP3Q9wT+SGZ3ltyXHiZHL5VBJ/LLzd9BZcjEXGbd0YXSvXm3CaT
	 ywUhywaVC1VpbW3GexXMhUMZQQ4HN4nNgd5rFZbBNV/ShCDqMsErgxbja5mUScTtQQgwl
	 VrgXzCh3RHTOn0Wlslxa0tY0B+XLntCz0nANb897DtugGJrJfZw5LuFb+j5cm8agBQMJj
	 L/Fh3C3yhHrlV80bloyluvtNE3+uEHbwD7oAIznCyyQ7NETUFbOnoG+e8+S2XlThwgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qqEtTdXMODyjv1wyhRIwFDYQfjRKJhd69+BBDesUzJE=;
	b=RLJCfRgoVawpk2vUWFY2cd1N5xDKcGPDFdoiTWbzmw72sP2Y1uOorIKECq92iGwGCVpf
	 /0HsPNRw0RLeg35XCTpz3pMdTMMtF1Y8z5N4sGflWDDClk9H/slN9u8/JjBNWpjddZuHU
	 6P5daoBxu5+YBoBQ48+qkTStsANEx6qe6brlaBBKYTrOt5mCkb18NkizWZsK77xyioRHO
	 YmruAN1UIHSla32D4fxs/ijEXiMzeJs/bYhDWYjDQtWtpWM/0CuUiObYLZk9Ju8Q4xiVn
	 7pDqMS0SbGzcgc+8S9X0se4w2Y5D0vwsi/CAQzl0Ck63Bi1h9nT4jjVvFLYPA57nbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14319606A334;
	Mon, 14 Dec 2026 08:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14319606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=qqEtTdXMOD
	yjv1wyhRIwFDYQfjRKJhd69+BBDesUzJE=; b=S+AZhaRh1UapgwjcKtLaPxZTpU
	A2vtdnMnMdHkoNzYLDaShPIy3UuipU8lxOS6vpb7N+psx2MObcvuDaryr3qWsubF
	6uQN6zas/n8ZUD72i5pVqofDXu019yQ2PCvkv7fu+ZlNjpEHOxPz8d+L+DD50ki5
	w3f2htQifvRv1Iqy8=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkA2_cYqrB9rel8_AA--.59870S2;
	Mon, 14 Dec 2026 16:43:23 +0800 (CST)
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
Subject: [PATCH net] net: natsemi: fix slab-out-of-bounds in dspcfg_workaround
Date: Mon, 14 Dec 2026 16:43:20 +0800
Message-Id: <20261214084320.519512-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkA2_cYqrB9rel8_AA--.59870S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXw48Xr4UWr48Gr1xGw1UGFg_yoW5GF4rp3
	Z8XayqkrWxtrn7Krn8A3yUu34Y9r1rKay3WFn3Kw1Y9w15Wr1kC347KFyjkFnxKFWrCry3
	AFs7ZFy7KFs5AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU86pB7UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUHBWseseBhHAABsd

The dspcfg_workaround sysfs attribute is attached to the PCI device via
NATSEMI_CREATE_FILE(pdev, dspcfg_workaround), so the struct device
passed to natsemi_show_dspcfg_workaround() and
natsemi_set_dspcfg_workaround() is &pdev->dev rather than &netdev->dev.
Both callbacks call netdev_priv(to_net_dev(dev)), interpreting a
struct pci_dev as a struct net_device and triggering KASAN
slab-out-of-bounds accesses:

  BUG: KASAN: slab-out-of-bounds in natsemi_show_dspcfg_workaround+0x86/0x90
  Read of size 4 at addr ffff88800d32cdf8
  Call Trace:
   natsemi_show_dspcfg_workaround+0x86/0x90 [natsemi]
   dev_attr_show+0x5b/0xe0
   sysfs_kf_seq_show+0x1fa/0x410

  BUG: KASAN: slab-out-of-bounds in _raw_spin_lock_irqsave+0x4b/0x70
  Read of size 1 at addr ffff88800d0f8e20
  Call Trace:
   _raw_spin_lock_irqsave+0x4b/0x70
   natsemi_set_dspcfg_workaround+0x8d/0x150 [natsemi]
   dev_attr_store+0x5c/0x90

Use dev_get_drvdata(dev) to retrieve the struct net_device stored via
pci_set_drvdata() in natsemi_probe1() before calling netdev_priv().

Observed via KASAN reports on reading and writing dspcfg_workaround and
confirmed by code inspection; compile-tested (W=1) without physical
hardware.

Fixes: 1a1478096088 ("Subject: natsemi: Allow users to disable workaround for DspCfg reset")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/net/ethernet/natsemi/natsemi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/natsemi/natsemi.c b/drivers/net/ethernet/natsemi/natsemi.c
index 35a63b788..c6bddd26f 100644
--- a/drivers/net/ethernet/natsemi/natsemi.c
+++ b/drivers/net/ethernet/natsemi/natsemi.c
@@ -669,7 +669,7 @@ static ssize_t natsemi_show_dspcfg_workaround(struct device *dev,
 				  	      struct device_attribute *attr,
 					      char *buf)
 {
-	struct netdev_private *np = netdev_priv(to_net_dev(dev));
+	struct netdev_private *np = netdev_priv(dev_get_drvdata(dev));
 
 	return sprintf(buf, "%s\n", np->dspcfg_workaround ? "on" : "off");
 }
@@ -678,7 +678,7 @@ static ssize_t natsemi_set_dspcfg_workaround(struct device *dev,
 					     struct device_attribute *attr,
 					     const char *buf, size_t count)
 {
-	struct netdev_private *np = netdev_priv(to_net_dev(dev));
+	struct netdev_private *np = netdev_priv(dev_get_drvdata(dev));
 	int new_setting;
 	unsigned long flags;
 
-- 
2.34.1

