Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046162;
	b=IvBs8TmMkrGuvD1c+0EMYQjvAf7iSghj7fAXqp3FM4rtxvg1B0EZroS1ylIKJFD+u4Wz
	 g/IZoV1RW60fx+ApZczUdrR6mpEtoto0FdKdMEYT0BWzHPXaNduydONSOj/3d67AaWkOT
	 9vomP2j5gH3EAbxfclqvn4R93m/YGgUER1Idx71m+zwR3oqhGLj3VnzbwMdM5XloSzlda
	 OLwTyLa53GvzqSUEOcHoKhF6Kcoac9TxQSHV7zX0CkkNAFfUr/Oc8FCX2wn/lLp52bSuH
	 dwPQT4++KqmhYUpOhUHvnjKYVXu7SesZBLBFBpuM9QT+g4fjT1OTzJ6Dn+hs28PQLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046162;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wIy1VFSCcLfoHI9cD8f68e8nmu/bDHOm3qWJsbNAulk=;
	b=JguUz4S9mOzotyjFZUaXnoiKsafUTQ6h9VBd9nFJpL/aI9TywV7x92vF5K09kJ+wUqGK
	 xm1cMrv5xvUHOnMuUjpXvLMKDuhQVe1md7mYfKLEQdLO7IhV633BUFZ82GfAbCYhsFMCM
	 4vNLaBsxlvg/577VDa1Yt2l/mOtXxwcyANrOjf3hl36JTOJBhBoh0fcwKsJodtSez/zP/
	 Y1o4RMrkyPIc9f+qfN7pLR6+jwb7t2VpfnlQ/qAu5M085iKMhK/5xddRobDkdIKogDKQc
	 0m/XmRwSm6BY5ek6E5VqOzC/0mmoGJlSvD8WTWQIaHSfvfRHMp+/jmFWLtgtmK0o2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c3iTfTWh;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13271606A32A;
	Mon, 30 Nov 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13271606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c3iTfTWh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wI
	y1VFSCcLfoHI9cD8f68e8nmu/bDHOm3qWJsbNAulk=; b=c3iTfTWhYGt0Cy4QsD
	Hp9WyCVqg/Z269lkt08exr8jH4Y077Mt97MbE3RtZMQ/Jox2QNOTZb3vViImfQ7s
	KjApbGQHC1XX9quFE9qEbnzWlYaF5r4uYcPHzT3QrRZL3wX8blTCoqshoBprHud4
	j86WjkylOUv6q8sug0dijt57c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHvnogfQ1ry6h+IA--.57692S2;
	Mon, 30 Nov 2026 21:41:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Machon <daniel.machon@microchip.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2] octeontx2-pf: propagate ME IRQ registration failures
Date: Mon, 30 Nov 2026 21:41:51 +0800
Message-ID: <20261130134151.1412009-1-zihengw03@163.com>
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
X-CM-TRANSID:PCgvCgDHvnogfQ1ry6h+IA--.57692S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF13Xr1DXw15Xw4xuF47XFb_yoW8urWDpa
	y0vFyjkr10qF1IvrnrJ397AF15uFWUJ345C3y5Cw4fAr45Aw4qvFs09F4j9F1rKFWkWa4q
	qFW5XrWFkF4DZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jfpnPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QOF1WsNfSPzVgAA3j

ME request_irq() failures are only logged. The next request overwrites
ret, so SR-IOV is enabled without its ME handler.

Return ME errors like FLR errors and unwind all IRQs already registered
by the failing call.

Found by LLM-assisted static analysis. Build tested with allmodconfig;
no runtime fault-injection test.

Fixes: 547d20f10dc5 ("octeontx2-pf: Handle VF function level reset")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Fix Fixes tag to 547d20f10dc5 ("octeontx2-pf: Handle VF function level
  reset") (thanks to Sashiko AI review and Daniel Machon).
- v1: https://lore.kernel.org/r/20261123102322.8620-1-zihengw03@163.com

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -213,6 +213,7 @@
 	if (ret) {
 		dev_err(pf->dev,
 			"RVUPF: IRQ registration failed for ME0\n");
+		return ret;
 	}
 
 	/* Register FLR interrupt handler */
@@ -224,7 +225,7 @@
 	if (ret) {
 		dev_err(pf->dev,
 			"RVUPF: IRQ registration failed for FLR0\n");
-		return ret;
+		goto free_me0;
 	}
 
 	if (numvfs > 64) {
@@ -237,6 +238,7 @@
 		if (ret) {
 			dev_err(pf->dev,
 				"RVUPF: IRQ registration failed for ME1\n");
+			goto free_flr0;
 		}
 		irq_name = &hw->irq_name[RVU_PF_INT_VEC_VFFLR1 * NAME_SIZE];
 		snprintf(irq_name, NAME_SIZE, "RVUPF%d_FLR1",
@@ -247,7 +249,7 @@
 		if (ret) {
 			dev_err(pf->dev,
 				"RVUPF: IRQ registration failed for FLR1\n");
-			return ret;
+			goto free_me1;
 		}
 	}
 
@@ -271,6 +273,14 @@
 			     INTR_MASK(numvfs));
 	}
 	return 0;
+
+free_me1:
+	free_irq(pci_irq_vector(pf->pdev, RVU_PF_INT_VEC_VFME1), pf);
+free_flr0:
+	free_irq(pci_irq_vector(pf->pdev, RVU_PF_INT_VEC_VFFLR0), pf);
+free_me0:
+	free_irq(pci_irq_vector(pf->pdev, RVU_PF_INT_VEC_VFME0), pf);
+	return ret;
 }
 
 static int otx2_pf_flr_init(struct otx2_nic *pf, int num_vfs)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

