Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411631;
	b=DjIt7Gm1YmWI4EsWoKFQDg9+vw49AzAyYZPjtBgnwMbITgViqtmZgle8WbIyVlXFiO9n
	 zbvPm65zQzJ4C2pnf+o+qnIF9o6fWrRdb+3rtgGz4Y020AUkXJA8kCuI+ZgwfOz6IIyYm
	 n/EMcPIiLoPqicfVdQDbTzyK9aXA8oNyYzVZLBIQHdH7NybR1COPlUmpIbb+t7q0LpH+R
	 am1YXgi9pPX9KCtzLZSbLqTQCNo1lxO01WdmRJwM8zVfaCoJ69M6WBjziwpLk6r70SJw6
	 V5cCSB6R+vUD+mn8FJ/HYiY8eBObgdNV973IaiTjdybcaK2cTRWBUyeLL+IgHcpbsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
	b=W4+Q1uMTi7yuz+O22XKjR22p92sgNlt5yl9WP+h/UKj3iqjIfF9Xqkj3+9SsADL6WXR/
	 aSmkFq7+VmPovfBnIl6fOkse5gpaW9gVE98/Mfz9NoxdXJDF3dQ2TAn72r5NFT3BBcknC
	 t3I1DJbwCDokWngk60tOAz+o5A9gx2dWRbHxaE6rkghWCix5zhSC03CNLOiV9aUJPTBqD
	 UX1hRS4IrlhdTZJ0jmURVpLtHK1Glumj8rBPR2RbFrnBk4qvvyK3VOr3M2bzcfC/afSYO
	 LT6UEo29hu/vqAkYJTsEX7J3wbR9BZqY5MdRg/bm4Jbwe0MdWPCETI7qrxyt91jAr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF83606A6B7
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF83606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24884025e9.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411629; x=1799016429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=mwatwuttWe52sYMvO8k+XfWiSSE65+Nv8QC5YPLvPXHC9OjwY7dFq7Tk4nP4/80Zxy
         DgPraBWEFgmvuJyP1CI8YYrz5wy7Z+DSem/nHAvx/6rSG8pqWPreu/nRwArnf/oTMhR1
         Oq+XVw/sGshd8lQ/LIoem0+0erB3sl/PArDDjsOuBzGccgpwdVSdno2iTWsCc9KQPIYv
         O8kzWO2W/krKrvzb3ItjocrfzjJgM+jgVaNbhiHjRfIJlvvo6n1g8GjOMRjjEdeZyrYX
         Qu8fIpQ3QQ/6/f/ZAVC1VHxy3GQ6nojvuR5j86hce5Kr2Sir/rQO6pKYyUJU6dCqDWZ6
         Acrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411629; x=1799016429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=Sr/w9XSlZqId8pk4rY438dUTXapzYMVKL4JQnPhenDuDf55Lun7zpamiGoRsEvHWnR
         oRPLPKbcCIfZoG+C0W9gxSd9YL3f9UlumXumHoZptyu2EA6nxUJsm0stpvgI0aTkXmBf
         bBoSb5Mf5lL5ybz3v3+A7b7NPcCpskxmocoV9xQhAXaCpTiuhB9HlN/0nwF/b12Bc5fa
         +Gz8WyN5oZI1h8vRQPZ0QJS4auZrgOhlSZYQAj53z4u/YgHL6XLfh4LlJc55UunCh1TM
         EkM4XujZ7K+4KXnc4v/pmqYhJtpQ15KNBmy5PNEb5IqGKtSeVMiLrZV/ud8S2WxE58TB
         QH8Q==
X-Forwarded-Encrypted: i=1; AL+hErHRlTi9e1Au56MH2tIYLUXvh5F2vEvKpZFy6Fcq7Kuk4f9bXP7zp03NKbeKbPuO9eud9baybQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK3j4QsHtvzkh4gCtsez4x9Mj/GhU4ofY6j42gOqVi7sDCFbVj
	V399wQA9kPsAi2cXCwl37jIzcDQX1OhmhOOeVwPOE7rzKw5i4dwm/p+8
X-Gm-Gg: AZFdTZcAWpRJOWJ4M6zjvidUTflZDW2EI2SVHd3XBUDGCO49ghOiKIRczNQDWMvC/UX
	/bPlukchO+VJU/gbBluu35pHBVNB5faVHLvwgz+PfXEdQCvH5BcgdcJYPHpd+jCqPmeTyR26i52
	BT92+xVRUkqVkNxzwe+UYZIRSVdi/Mk3otZx4BnwBW7gOdMvs8A1lPgm45OajuncASLNjaw59kp
	O1Yt2VimPj/FmnISa+2DucsjqI0NSkInPr54EcfLTfv2EZdghJV38W0X1pZ8R1aRAtK2eTjr6vY
	3Pbxfjuo/M7QzBrEVIcCxCgS1cUzz0OzCPrawkzu7ieh8JIQk5RIhW8mCBWvsNN5K7mJSiCT7S2
	c4sUFQTlBbbC+xYwJiA13lkKLBVuLIN2mIaR4x9iYhoRkEGDAVzmyvYZ1fLuElRFhqABL4Vu1QP
	3Ldl8qtdWuXumPh0W+9tAvsTb6vSshu331tmONc2VLVfaTfedIhymjZYb7alPxqVDCrKhD5ZmcY
	P5KcyB4l3pH0w9IbjniuI7dsUb6AADhM7UmuolEDiuJ8V5T+cAUTNI6m8zpt/y1bkeafeyRkopI
	2KdbtldxUk710Clctg5jbt72m/CGYZYQc54WlbyyfLLLxaxUU9JMCmV5W5PufhMWXlAJwQ5o2ym
	9SQcm131PtK1pBwJw0qD85DvIqWVxhYUrY0swnC670ws6YUNLgPCZa2M19F6wXzQd5oA0625Wjh
	rHtffERnF6PJ9RUM42eynaO6m6+V2olQ==
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr267554845e9.1.1798411628982;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
Date: Sun, 27 Dec 2026 22:46:56 +0000
Message-ID: <20261227224658.152862-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The HW manual states that no transaction may be initiated from the AXI
side while PCI_RC_PCSTAT1.STATE_VC0_NEGOTIATION_PENDING is set, and that
software has to check that both this bit and DL_Down Status are 0 before
using the link.

The driver only waits for DL_Down Status to clear before it starts
issuing config requests. Wait for VC0 flow control initialization to
complete as well.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 551206bbb153..0a2aa710fdb1 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -103,6 +103,7 @@
 
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
+#define RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING	BIT(1)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
 
 #define RZG3S_PCI_PCCTRL2			0x410
@@ -1517,9 +1518,15 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto teardown_irqdomain;
 
-	/* Wait for link up */
+	/*
+	 * According to the RZ/G3S HW manual (Rev.1.10, section 34.3.1.35 PCIe
+	 * Core Status 1 Registers) no transaction must be initiated from the
+	 * AXI side until the RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING and
+	 * RZG3S_PCI_PCSTAT1_DL_DOWN_STS bits are cleared.
+	 */
 	ret = readl_poll_timeout(host->axi + RZG3S_PCI_PCSTAT1, val,
-				 !(val & RZG3S_PCI_PCSTAT1_DL_DOWN_STS),
+				 !(val & (RZG3S_PCI_PCSTAT1_DL_DOWN_STS |
+					  RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING)),
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI,
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI *
 				 PCIE_LINK_WAIT_MAX_RETRIES);
-- 
2.56.1

