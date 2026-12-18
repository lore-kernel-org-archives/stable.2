Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563927;
	b=AtOFC4Auzhfte9FtgLHg6f6fmwLI24lbzCbcqXZf1ckwIJbSFx+84THmCLu6gnpBN0YS
	 c8Ke2yOjhHuASBgzBKItbQ7TCL8XFDCsUGahQ9SWybxN5mOhKmmNrKfs0et2EDbOYhCvj
	 dPo/DH3vHky4gERqtIlz+a92wJ7KT/S3rgVVOXV4pk0RMtZXjmRlKVfEdYjsptfk3Wzad
	 as3aS12VOtIEY3d46nzoOdlBARCIkDzRnagM1vIhxeGxtos8xXC5oZ2PrTgRyD05mjX03
	 2xbwEPiDJaF63OWnUQwvk25oMVrHf1YSO2wNbaZfV+XrL/sveCqzG/KQI4b2ql82WGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
	b=xtcaZ92OiqFHaJHiYPXaJnAaF9v3eGe2WpRTpFrPIkgmwjvV4rmkpc3EGXn5T2w3WgmZ
	 srQCONBXo70MvjcS9ipTgpwFCTfCPu7wBaIdUcU4SJftLmY8RyP9OJSrfU3s5bRKJJvvF
	 kA0CzRKLk/ixhrluzqENVIS1qKSwaLTUfeD4RfpKG1i+dj19XqKo0dUQPU47B2TLAneAx
	 uSENpfXGMLXy2NwUGjv0mEDqXQbekcsmc9V/eKWYMNoePV/HxpI4XK/5Wb0mJN2lle+lx
	 qN26O/nHH3qAjLpubTsq78tRcrUapTrZvVvMbxgOKihsJr0YD0a96prTPluf8NZh6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj0McTLQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E873C606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E873C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj0McTLQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so3719229eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563926; x=1798168726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=Oj0McTLQ7+m1hlijWRRXobngCwD1UXZQXfq4w0/yTgZOA4xf14HQ1tMraVAnkGMfrQ
         E8NL73HN3brUUNFYnKFfXaS4j2aT+qaANw/+x+snXGx73XLybFz/cScyiXPySfQ2UWnx
         pmxP/iFWei0rj9TVKePRPGXK6GP+O+8lXnmEH2iQ+Y/6Z2wSqinfbuJJCKLkFNfA7mRF
         sE+BQ4dBTHHUuz2BnRAC02dcqNG2nGJbiUOILm6Wb/eaLjIgQ6yyyge7SzzetcWoQP/k
         1uqnU7Vsb0thJTi30VBm6hs4S2aDcGOqdeZOMDBW+TX0MuS5xNcf3UnZpne8i7v7ZQ3X
         Q5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563926; x=1798168726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=FosWzpHZRaR2K6rC7j+IBgPNP9d1rfyfYU/kbY3W5yKuj63qSXMbD0XbVDNbSD/4Zg
         10A6mYivHVgRSFULRjI6Y6l5BIOrLf09Z+wfY5j+X2Xfjb04y9CbMuDy1DqVIn7Hku8k
         E38WjpmP2HVQS9vcbWwt4+R/MgpJ+MhPx+euljkJM/Cxcuh4mA3bldwwR1DFq1ZBHVyb
         F2nVj+Tj/w/Y3hxZyI21ACoHNP564PMWY8roO3z0tDiSXZlzwQ2hjEFboE6XMBhpxNQm
         2WsmJDiYvMXKmld2m+Wd1OxRa57lrMEVCG3+yrZDIZz3GcvD7hY5X4JrSlGNmpPFE3mw
         t3/g==
X-Forwarded-Encrypted: i=1; AL+hErEzC55vPrIKe2HHnWfAEQDofLH61B1dz+FTDN+Div6n0FkqYzTyMa0K9z63X9hkkgFjSQfCZDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlhkN8kimbzLxYz55oY7j5dUl06d+1amd9Scww1Vpzys6p0hxi
	8R6AwUBPv1g92xl1YKkA2JKhJCgA8owuhFgk2mCmplTneMADpKKGiqvl
X-Gm-Gg: AZFdTZdee6Pyz66x3B8ejMtxyzmpL8ml/5pR/ckrngLWSRh07k54W6iRrXSv4mzWlEu
	uyUEmOhKOOn//UpiGxktKzGa8QHXgbIwidwcCsPC8MWmyn0P9eaPbEKD1ExEJrz528czEIwhM1L
	EmHmcO0qARYk3F9koXBYDz85WaiwqP3uigXeqShnh8oba2CJPeghLAQhn+Y03l/Tvr0PbZSsKpI
	3ShFyHdFb/VH27H65dk5Xi1oDVDGNl/UkxzJHE0Yvi1910cU8hUmhaIIzLUbSUl3fgC166uluS8
	qtBAMC9BXxG8k1xjNIjsklK4P7c22s7wFt8stTYFQ5l/XhePBsynCkzZ7mwgxxASwu0yiCJ187J
	mjgXNPJSdfhpCwBHfNd5whPECJ1iUhxeLlTaCiH0Fqke7qOBllxqU6Go05rvH+0h0tytkLYS7YM
	Z4E6XK13HndCNgAiXSZru1FGvf1FBGd8hZXZk3SbckHmWa8a/7DZbGjwd6i/PqemdLFqxT6GivN
	Zw2VV3kA5sm6rtPo5ft9r0FxVQdLqos87p6CTVuKLNZ1RY1h12XaBShynpxGegosGsxG4oNdmr6
	/QIYGFyno+vh/n5aFp09SWUzmX4dxNXV5/dq+mswFBczkb5n9Oa7z0w=
X-Received: by 2002:a05:7300:8c15:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a72613d7amr5492870eec.23.1797563925839;
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for link training delay
Date: Thu, 17 Dec 2026 19:18:33 -0800
Message-ID: <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218031834.2719139-1-yyh94306@gmail.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com>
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

In mtk_pcie_setup(), pcie->max_link_speed is only set when a valid
"max-link-speed" property within the controller's supported range is
present in the device tree. When no DT speed limit is configured (the
common case for MediaTek and Airoha boards), pcie->max_link_speed
remains 0.

As a result, mtk_pcie_startup_port() passes 0 to
pci_host_common_link_train_delay(), which checks `max_link_speed > 2`
and therefore skips the 100 ms post-link-training delay required by
PCIe r6.0 sec 6.6.1 for > 5.0 GT/s Downstream Ports during both probe
and resume.

Keep pcie->max_link_speed as the DT override (0 preserves hardware
defaults in PCIE_SETTING_REG and LNKCTL2), and fall back to
mtk_pcie_get_controller_max_link_speed() for
pci_host_common_link_train_delay() when pcie->max_link_speed is 0.

Reported-by: Bjorn Helgaas <helgaas@kernel.org>
Closes: https://lore.kernel.org/linux-pci/20261217224103.GA2783223@bhelgaas
Fixes: d24e3fab6ee2 ("PCI: mediatek-gen3: Add 100 ms delay after link up")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 32 ++++++++++++---------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1c..82199be284 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -488,14 +488,30 @@ static void mtk_pcie_devices_power_down(struct mtk_gen3_pcie *pcie)
 	pci_pwrctrl_power_off_devices(pcie->dev);
 }
 
+static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
+{
+	u32 val;
+	int ret;
+
+	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
+	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
+	ret = fls(val);
+
+	return ret > 0 ? ret : -EINVAL;
+}
+
 static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 {
 	struct resource_entry *entry;
 	struct pci_host_bridge *host = pci_host_bridge_from_priv(pcie);
 	unsigned int table_index = 0;
-	int err;
+	int max_link_speed, err;
 	u32 val;
 
+	max_link_speed = pcie->max_link_speed;
+	if (!max_link_speed)
+		max_link_speed = mtk_pcie_get_controller_max_link_speed(pcie);
+
 	/* Set as RC mode and set controller PCIe Gen speed restriction, if any */
 	val = readl_relaxed(pcie->base + PCIE_SETTING_REG);
 	val |= PCIE_RC_MODE;
@@ -595,7 +611,7 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 		goto err_power_down_device;
 	}
 
-	pci_host_common_link_train_delay(pcie->max_link_speed);
+	pci_host_common_link_train_delay(max_link_speed);
 
 	return 0;
 
@@ -1167,18 +1183,6 @@ static void mtk_pcie_power_down(struct mtk_gen3_pcie *pcie)
 				  pcie->phy_resets);
 }
 
-static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
-{
-	u32 val;
-	int ret;
-
-	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
-	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
-	ret = fls(val);
-
-	return ret > 0 ? ret : -EINVAL;
-}
-
 static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 {
 	int err, max_speed;
-- 
2.43.0

