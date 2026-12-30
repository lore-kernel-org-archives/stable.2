Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601650;
	b=RYTpnPfCuJQmkfPUvBDrOlTJ3vZrstNDW1SE16jT59lv8eUm3ocMscTEWK2dUSYYfU47
	 vF5mjVqqnL67Sy6aFY5lceusEHyq05ha2y5F4gPK4jTkIleqiT4HhYNzt9JqPRXjUvuqH
	 HRKOrxagP2aUE6dS381XKhioYBZOjL+kVuC0a1Pd20znuM9GjVLS6bMvrSWs0yJE1S2YZ
	 nQBQj28OHSWZwrbvIx1PFJdwYI2bmkgv/ZmzeBrl4t2f+rMxW2bn1H4xbtOm6rapWXI96
	 L463nKKHgMtAnVw8H6SKiO15Jop2Y3n7NnsGZK6fMkI/w0o76w59b0LpQtLLd2l6SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CO-INDEX;
	bh=m0OlP+Sh3Jhb8xJ6v6EGDbeQ4k/B5YAQDDP0JH6noQw=;
	b=DVeDEY55EJIzCJz3hCXeq4VNXPi21F0czldtldlQj4ihXspfQYLX4AxborqV7QV1UTk+
	 YYInnfXh/oOpJUw+AtD2yrXnT0ueGgO8qNsB6qtxDn8GesM2kixgCkiIqjvGd80XvOi8s
	 uG9+RJ2Z8JY37IUqSS/qR/3oSuaeKG41GXpeOkNHQEctBXW4nJuen/R2yUb1Pg1NUqAlU
	 t7fmqRjlDtDSyakJRIWA4uYPYRC4ZgZD+coeCwy9Q21McRzrs/odyiYsOGRHCGth1ekWH
	 R9f0ttpOCaWi1yI3G4fZPXX1aIZTBAcoJPSRS4nGLIZKbBuDRlb1beeT5hkXwPmryxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b="E/Mt7PHN";
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC768606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC768606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=E/Mt7PHN
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 47523242E;
	Wed, 30 Dec 2026 04:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798601645;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From;
	bh=m0OlP+Sh3Jhb8xJ6v6EGDbeQ4k/B5YAQDDP0JH6noQw=;
	b=E/Mt7PHNKv+gfadkwU/AdrFdTSBV7mHuBoHTjjI2bsuVNbXOEtvJ7yu/BhONpvN6
	rgjIriga+a6ucPQxC6E+NIrwY6xxlt0gD0KIFoDjX+s1/fVn5gGBx5LH9g0owsBhieS
	rMcOsKnBBMIUJ2ZV8pX9bnxZD6SyxiOMPDPQ+Pwg0ZVMHQ3gor8HpoYlWg07mgjmEMr
	K9u+lO8fQbvPf3D8fdCGKyaYoq2sZSwwMW6/plUYNquAHhiwbPERpQSpa9Cfkq6LtJI
	xJ1x5HO9554HwDqtSaekyYDNiCjx9MHgohg6eEWx27w1BZnOlFS4W7047FYUJ2RUqht
	CHyiwSwu/A==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 30 Dec 2026 04:34:04 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3 (2646:5025)
Date: Wed, 30 Dec 2026 04:34:05 +0100 (CET)
Message-ID: <20261230033352.10149-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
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
X-CO-INDEX: uLZl8B+QhtEKUEyn8jq52mQITbTN8316U8Mft6NIzjc=

A Kingston NV3 with PCI ID 2646:5025 (KINGSTON SNV3S2000G, TC2201
controller, firmware P3BR0A27) logged 580 page-aligned AMD-Vi
IO_PAGE_FAULT events (flags=0x0000) across 16 of 24 boots on v7.4
(68.4 hours), and none on v7.3 (4 boots) or v7.2 (31 boots). On a
faulting boot, the fault address matched the exclusive end of a 4 KiB
small NVMe descriptor pool page.

With nvme.quirks=2646:5025:dmapool_align_512 on the same v7.4 kernel,
4 boots totaling 9.8 hours (including a kernel build on the root
filesystem) logged zero faults.

Add NVME_QUIRK_DMAPOOL_ALIGN_512 for 2646:5025 alongside the existing
2646:5028 Kingston NV3 entry.

Cc: stable@vger.kernel.org
Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..e4c45c46b5c4 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4523,6 +4523,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501E),   /* KINGSTON OM3PGP4xxxxQ OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5025),   /* Kingston NV3 (TC2201) */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x5028),   /* Kingston NV3 */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x502F),   /* KINGSTON OM3SGP4xxxxK NVMe SSD */

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3

