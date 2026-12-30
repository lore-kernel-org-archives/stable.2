Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636607;
	b=1HZnzpr+Hs6vXHcqTnniFtl/NpHhEkE90pG1aeaTUDopmcpUBt2wvPNi8rG/cnqF7BH1
	 Pj9gcqHP0xZbPmJWAQL3bIBK5Xo7ZOms+Tq1sHSrK6cs4V+JQb6HwDM7OH/808J8JLfUF
	 AhxAW6ISolwkuSJ/anF5du8rBVc3S1cjvxd/owVHL15eDaQOg9xtS33WzTSWs1dAhGiso
	 qK4Tz4QF4LJMjmLQcaxnCGN4Rl9uVnMG08lDI42eYV93Mi7pa6K+XnU8eLgFDax9y1fi4
	 JqnwbimZ8gQaslgzCRVJrO3IrRSTMC5Nyyh0hgSxAWXejKsOvXuxH0LdlHELzTeprHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
	b=Y4wLSckFMPmWqHd6H4PDfQQx3fR/dPkV21IOy21+ufRu3Yt2z2Z1xj11KjAQhPzjRYje
	 XhQJkywksAE97OStByM7fwx4JZ3mMTkYWo9GTRtRkhRRQyy8fmxC8ctjUqPCLjF6cZbv0
	 QGL6CUkqyF0p1GsdWSPQ84OvYP3Rf/iYsiuKWJ/7Zyo17i+vUaY2JwlpgRq9JmkV+hUGY
	 m6ZP22C+EU80+q2Gtd5kEeEBob25X4XLL3dUbWkb/poUIpWilydZgroIelNZ9MnFKKdCW
	 e+4qM+8Psb5wMLQrV7iUQph+x3sTJ9nl6vL4V25Q0OOReAoqiUverY0nXtu9eRlF6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oUBjh/Ou";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D236606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D236606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUBjh/Ou
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4471638a91.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636606; x=1799241406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
        b=oUBjh/OutHOY4IfINvwl9eEpt7EBH0gV3m2EZlpWuFIsZ1XNa+iacEVopUh69KszhW
         zYtlw7S2G25mipT6zcg0aaZ5JmB9eyQpheFG+FHlwbGYLPB4oSatTftHRz/exz4IXpex
         sIsydCb/lVPnt0dHce4udnPlmYi4ZKcyPJv+UAGeCKa4EhfmldfabuM67NlPQgxi++Gw
         +QnOCa5TnDMa6JuK42lIr66lycdcRko0aMEimKuAZ7uItLXXkDpbZsW7C3+0orSwMWZp
         C5I1npfBcnfLG7uNK3zv577EToRA3KV/E1a62RwdrYLJH0WwFKVVBJaycqn4G5nSzape
         Fybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636606; x=1799241406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVlx2CXyPw3vy7umaJ9GVDl4TMVyIb4yHu9NXuDCj0I=;
        b=0G1irgA17/S7EZJ8mJ/YibKW7d2IkiAaNuv5MaR8auJ4r7hCh4aW4ENDLtyrvcP35g
         ch4NS+1oL57G0WA69WksdW8AfydSwAFTvz7DIlWmHb70BbjarQBJq2xOzBGwVVwuJdp2
         IEhvrwrl9qWZ7DKKNUPftiCVjU3xWWwBVtqR7dwZC/NO0dAQtQMxZnHqoGKBo9zbSrRd
         MwCwPKZca5cv81zJNLznXA7xcGG6Hl2oNVuJW+NK8urw7230zHUSE1YXGlUseGjPPMFO
         q4Q7DPbl38jSdVhblqMgCSrU9Ztyg1aujbgGSki+T8SrDyM6oowXUW8Cvjl/+1n1r3CR
         ORUQ==
X-Forwarded-Encrypted: i=1; AL+hErHzhU7F7KkbyS/I4mQgSPfjiwoXUYOdMwLc8xEOOkbafRLcFeA9Z2ZkbKu3oxMY1PrT7ualnXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDwsEKvQOv1C/JcECpz6+MRcFoN+oJtiR/N21XBvtUPsIwMCx/
	VHlRifJlrNEG5WowcTOLE1pKjBNko7lMQXO48Px/jbocXvcG67+zr9oW
X-Gm-Gg: AZFdTZdmsZ6n0qeAwjBNZzSmRLVUeoFV3drOX76KTIEoi89oputAMrb1gIaTfnTNQUC
	uZ1C3QKVgjbbF7cS4W8n75WtJ3gf2D5E32NB+v4FYErGWUTC8mtY2agb6zGRH5PKEMchLQrPtAG
	adKTelC66fSul5uC1+RhPYJwEBNslDYI73re+Jq9jehRFsy12SRwDPK2H3CJ9qzYcXLETuEvKNU
	BotgGjb2hzVCReYo262ag7Vmi3cbHHb2Pyt/4k5sZGDXJait/uq8kBnywbwynZho0Q+Sa8JPgx1
	0iOtr0+y+/GbflQq2fPe13I9pSPCBmKeIvfptPORpxpZM9+t0xQ6p7eDlI4kn6JGhAC0FiKlWXc
	JCAdnS4DJgWr8mq/WW3XWhUHrTLei+hcBqii2z1rvb9x8tkIXhzSohjHiC1wIUHuaWreat4E+6W
	zsPK++XXEV6Umx2N+QGCfQOaOz2YqeecQNTKxdE4fSW38Wf5vNUWTGcKr20jHH+XrUVGOFwRxS+
	XFrPIYySzX8yqy/obZ+h6/PTjlnygJOegjlZCjSNMbjVxhF+bpwyWaodLedxuP6fJb28BFFfr3+
	RlVBlajNdXTVfad/7I+ElhZbRcoiz3leo0PBbLnKNx+re/nAiVjUpbAmDglt8w==
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr18312531a91.20.1798636606486;
        Wed, 30 Dec 2026 05:16:46 -0800 (PST)
Received: from localhost ([47.82.70.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm31710260a91.15.2026.12.30.05.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:16:46 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	marek.vasut@mailbox.org
Cc: s-vadapalli@ti.com,
	Frank.Li@nxp.com,
	cassel@kernel.org,
	dbgh9129@gmail.com,
	kishon@kernel.org,
	den@valinux.co.jp,
	nm@ti.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] PCI: keystone: Deinitialize endpoint on remove
Date: Wed, 30 Dec 2026 21:16:30 +0800
Message-ID: <20261230131630.1745139-1-lgs201920130244@gmail.com>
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

In endpoint mode, ks_pcie_probe() initializes the DesignWare endpoint
via dw_pcie_ep_init() and notifies bound EPF drivers via
pci_epc_init_notify(), while ks_pcie_remove() disables runtime PM and
the PHYs without tearing down the endpoint state. This leaves the
endpoint eDMA, debugfs, outbound iATU MSI mapping, and EPC memory
windows active across driver unbind.

Cache the controller mode in struct keystone_pcie during probe and,
when operating in DW_PCIE_EP_TYPE mode, call pci_epc_deinit_notify()
followed by dw_pcie_ep_deinit() in ks_pcie_remove() before disabling
runtime PM and the PHYs.

Fixes: 23284ad677a9 ("PCI: keystone: Add support for PCIe EP in AM654x Platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Cache mode in struct keystone_pcie instead of calling
    of_device_get_match_data() again in ks_pcie_remove() (Marek Vasut).
  - Keep pci_epc_deinit_notify() in ks_pcie_remove() rather than moving
    it into dw_pcie_ep_deinit(): dw_pcie_ep_deinit() is also called on
    probe error paths before pci_epc_init_notify() and on PERST#-driven
    controllers where epc->init_complete may not be set, while
    pcie-qcom-ep and pcie-stm32-ep already call pci_epc_deinit_notify()
    explicitly before dw_pcie_ep_deinit().
  - Rebase onto linux-next and capitalize the subject summary.
  - Link to v1: https://lore.kernel.org/r/20260916080030.2960608-1-lgs201920130244@gmail.com

 drivers/pci/controller/dwc/pci-keystone.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
index 93332fa2fad7..2e65d060d4fd 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -137,6 +137,7 @@ struct keystone_pcie {
 	/* Application register space */
 	void __iomem		*va_app_base;	/* DT 1st resource */
 	struct resource		app;
+	enum dw_pcie_device_mode mode;
 	bool			is_am6;
 };
 
@@ -1218,6 +1219,7 @@ static int ks_pcie_probe(struct platform_device *pdev)
 
 	ks_pcie->np = np;
 	ks_pcie->pci = pci;
+	ks_pcie->mode = mode;
 	ks_pcie->num_lanes = num_lanes;
 	ks_pcie->phy = phy;
 
@@ -1336,8 +1338,14 @@ static int ks_pcie_probe(struct platform_device *pdev)
 static void ks_pcie_remove(struct platform_device *pdev)
 {
 	struct keystone_pcie *ks_pcie = platform_get_drvdata(pdev);
+	struct dw_pcie *pci = ks_pcie->pci;
 	struct device *dev = &pdev->dev;
 
+	if (ks_pcie->mode == DW_PCIE_EP_TYPE) {
+		pci_epc_deinit_notify(pci->ep.epc);
+		dw_pcie_ep_deinit(&pci->ep);
+	}
+
 	pm_runtime_put(dev);
 	pm_runtime_disable(dev);
 	ks_pcie_disable_phy(ks_pcie);

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

