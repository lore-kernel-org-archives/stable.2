Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002631;
	b=XukKSe9gEgbw9NqIRPBKRjzSeOmD6KiPF2tW6h7P1oyOsNfhnXJ0/G6IAmNqW3obOhce
	 AfS4l7wvCqE+wRgXDHITDa7KsGi9A/p+4AXAitsQKpOXS+kzzlajhDg/pjTUCcFVE3ghh
	 216S9QcggGOSwud1pVlF2DgF33ryX7mo4Pt8d8K1YBOxlH2rxK/DZshJJZpwrnUh6Mrkt
	 BrwhmwcICEPKPMnrhxVrzWQfMNVGkk/bJlZVohfqhRsvy+utkeM3xZaeYOCG5+3703Pvl
	 N1uuPg41egGAAtACc7HvvgS1WH+f3TjsR4+JoAdMY0lBCG6UwA0ldoFg2ZJBSvoYwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002631;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gpo7iMyQcOZcH308TBIY/xWJEZr6Yom2ew3IrSa2PBM=;
	b=U7BT6N4XFIApaBHGgF5A2wQrYYPKxrTFeOqnmzRD/eX52rG0BXNZFLTyx2n7TIr3nUVs
	 J6EzfkG6t8DBXbJ9hiowooQwZrex+lAMLA3b+4b4jzglZMByNDuEmBf76ttTasZEO3wLa
	 x7FATAfD27QfONmZIUqY7iywuc7kkklbd7S5V+fa9MuQifo7c4edwT3/MKRQRfZXn5RPs
	 08aPnoJswZtK4IMU8TyeRGyZYihF5gE0eG97FDfVR5IKuJ8H30pebbku6sWs4eiKJKPHh
	 vc5//4P9GGZCuNfPr7tGiRtpnYJkA1RSIcWzsQ83yq9cQZZxBZynoC6rPHQTXo2n2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bY9yKqoD;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5D6606A329;
	Fri, 11 Dec 2026 15:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bY9yKqoD
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f219d6;
	Fri, 11 Dec 2026 23:23:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ti: icss-iep: fix NULL plat_data dereference in the cap_cmp IRQ
Date: Fri, 11 Dec 2026 23:23:42 +0800
Message-ID: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b406f503a1kunm75a1dfafe3dd2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTRhJVk8fGkpNSEtLT0lKTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bY9yKqoD6jlBQvuXrZwTOYW3m+RURyWVKf8MwOb8N6aftKE0GTbqv70k57faHOAxxbBFIeHMI6iDk7sc+MgzFaQF3y4ZpzNA0KkZkRCVPcqRKREYoQ8DNmD65kMwPyvWz7w/Yet/Ofjnr9BAog9j8aPRsW8sv5SjDC2FiBGr+yc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gpo7iMyQcOZcH308TBIY/xWJEZr6Yom2ew3IrSa2PBM=;
	h=date:mime-version:subject:message-id:from;

icss_iep_probe() requests the "iep_cap_cmp" interrupt before it sets
iep->plat_data from device_get_match_data().  The interrupt is level
triggered and request_irq() enables it, so if the IEP block has a pending
compare or capture event, icss_iep_cap_cmp_irq() runs while iep->plat_data
is still NULL and dereferences it:

    BUG: KASAN: null-ptr-deref in icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
    Read of size 4 at addr 000000000000003c by task insmod/79
    Call Trace:
     <IRQ>
     icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
     __handle_irq_event_percpu+0x115/0x430
     handle_irq_event+0x59/0xc0
     handle_fasteoi_irq+0x15f/0x3d0
     common_interrupt+0x79/0x90
     </IRQ>
    BUG: kernel NULL pointer dereference, address: 000000000000003c
    Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Assign iep->plat_data before requesting the interrupt.

Found by static analysis of probe() ordering and validated by injecting
the interrupt on a QEMU guest with the unmodified driver.

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.4-rc6 (292ac9b693fa) with KASAN + lockdep on QEMU, with
icss_iep built as an out-of-tree module from the tree's unmodified
source: with a pending compare event and the interrupt delivered while
probe() runs, the unpatched driver crashes with the KASAN report above in
4 of 4 boots; with this change the same interrupt is delivered to the
handler and no crash occurs in 2 of 2 runs.  Compile-tested with W=1 and
default options on v7.3 (c03c1a14507d) and v7.4-rc6; checkpatch clean.
Reproducer available on request.

---
 drivers/net/ethernet/ti/icssg/icss_iep.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259933..0c20c5185026 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -853,6 +853,10 @@ static int icss_iep_probe(struct platform_device *pdev)
 	if (IS_ERR(iep->base))
 		return -ENODEV;
 
+	iep->plat_data = device_get_match_data(dev);
+	if (!iep->plat_data)
+		return -EINVAL;
+
 	irq = platform_get_irq_byname_optional(pdev, "iep_cap_cmp");
 	if (irq == -EPROBE_DEFER)
 		return irq;
@@ -882,10 +886,6 @@ static int icss_iep_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	iep->plat_data = device_get_match_data(dev);
-	if (!iep->plat_data)
-		return -EINVAL;
-
 	iep->map = devm_regmap_init(dev, NULL, iep, iep->plat_data->config);
 	if (IS_ERR(iep->map)) {
 		dev_err(dev, "Failed to create regmap for IEP %ld\n",
-- 
2.43.0

