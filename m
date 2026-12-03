Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309489;
	b=Rp1tLSUtm/m9qYVAa7oK0qMoaIdgKu7lobghvXYBQ2MyKRSfBcUGV2m+FZdIbf7B6yGO
	 jtncCJe4HOEEKJTAjmTMJ0RkhYTNj8KFCWWLHuDG3NefRyT1QP0Dp7brb4TgYVETRLSvS
	 xJJjl0OPdsO8SCOSzp7ywaEzxCYOCE1kaCu2XOJjUGxFH/6tfIH9VoRW5riGJ7oopz5Da
	 Y8GIYcPQXYAHRV+hfdOhhpcXNq6LpArPYXl3grAzQfTqgaVHsfhgg/WJ53idafaXjb6H2
	 UzaPh5qjsUwoz0lExxZo9PNzWmsAQZOObIxqA1u070B3rQi327i76XhEggJvladB0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
	b=i5HmwPCKJl2N01j9qXGZWyMswt2BIlJYq1BFmc6z7IpSMHn0hSljoQDgqJGa1404D+g6
	 2qSnbyCxcBy58TBzV8JZ8lyW+qWEavcv1tIsyJDmbkoCPW1+lXMBQWs8hLXqiNZmTuKxd
	 /7yCckdkul9m/8BlcPfSn4rOBEkrS/4CZrhf/GwNRMSH55Kty6cPPk4URyScw+IiYtcP3
	 EIeMbzR5oYFrdLdLHN1y8it7diHhk3/rTwHid6ZJzncX78A2msiWhG7JZ3JQ31alfyHdD
	 i+DBcpC5fXD4EF7mb3licTvU4SbCsxulcAMw0pEYn2hB3yfak6+m4JnL2DmnU/dBdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA8E606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA8E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so8845900b3a.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309488; x=1796914288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=jGZplFIXGZDL5JdS+uZoiSgoEIhC86lpCyk/zlDRk/kE/VJYUd9algMvIqZAiDiBX8
         hJJLceBT7htLbZV17bsFNoO2zfHARmdUgLptpQttdEqVh1FBEj1BbbJ/iHdH+r9Q/yrO
         KnOtuLVvJAvk5WAj+2LglXKjvhAD+KMRa9ECUPPMvZuYg3DEAoXIlfK6g+A0x2QcGEcf
         qiJN2OrRQK2wgLc7aVc0o4KFnehbrV0m7cSzyow6332CehHhKS90ahnBJcWc8tTm7Mwr
         oxgCYqLOW6IRFaclZFQUSfba8PrHJO6czOC9oFObWkWKDssHFIMbVQKZpY/u/SEN3bFD
         RoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309488; x=1796914288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=s3/rK40erJKcLcGYAJVhYw/OF4gtjjF4VsaOmTWC2aBd08MpffUirwNsHveOu6dIbH
         /7Nog8hBQX6Dall9mq3uUt0Cy+qxQIvpJP/5F7gDh/MewbkEApsGBaDmGpKsKLPO9grv
         yhsEpiRMSJO+9gOYpvgAOKXog7XpmQE5pzWzOLUwNlEnv5FMwLQhsnJx5hd9BnnY0AZm
         3Ly6yO86olBY+uM9J2QWcWAV9+q/LGHzf+x0xUQgnM/0KBRiVYI9P2+BRHqROLSp3eOF
         J62bMnf1CAhKLpdfnuffFFoaMisz78RFbe6fPu/LCRGIadkoIbwsFiYVCXQh3kKo38X3
         +TCA==
X-Forwarded-Encrypted: i=1; AL+hErFncvuLpiCg8itGeh/2c4HNzF9wH91nDMp+zEv6q15N5jN7CQxBhLpvdgsboqV8ro1/pdnmA2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bcsB9YRGcDrHkWrPP6MPtMBZhW0N5/vuULmy0ewMhVYkVpbvM
	j+CXjJ90OZNXRumc2pNO8WrJQ2Wk/ZS10YIEcwR3kLnEiO5+48B68l0=
X-Gm-Gg: AZFdTZd6tirBvR770o2RYQCI8TunByCjLrNooJtnOpYAM6UWunXY97fNvqyxih9vILZ
	nGSTrcZFi8rr9IUxkA7kmawQQ9KJltC4jX2gf6d1zAAisbwpt1bPCH1rdzPvLG0t+nIJVZsHjSU
	71VE84jFfhXzCq9dTJ1UVxyhz0pcj9EFbKusNSKY1qL4W0jdQ8G18/rbuF5sicYfkPpZmVyjea8
	nOp/udNqkWXc2DlJPjnTo01ka4zT6tCS94UcpPCzXkDsmj7PcjuCFrqLXQy4u6RBwLA59a5Laz9
	CeonbAiIY0F6r5MCR58wzRiwE767lmGNoULxE5+07PG4l+G5nX7FhMr6jylx0gPbV6mbFe3BxmH
	d6c5ypxhPbds24HB/mIB/L2KEFRfEvx7NMXdZRVNC6g5GFU083LOETQityTaE1ce4CvfW3OXYZm
	iz2Kue2rHUYyX09qfr+9gs/VWO7Lo36lLhpyRIXFy6W6QlQhAmBSPC4rlZeEE3Q2MC0Y2zxnAcC
	qD8eRZp/Sw3LqSc5hyjxyiHW2UfyKBJvqA/ZSXfxEmgO6/GPLDl0l9DfsTwyIWcgBMBx2lh4efU
	X/FjBAXxFx+qSlmZWPZGVtf1wj1rggLWZcdEzi/hR5hxYndi9xAQ5Hi+adlPwWxtBfEg
X-Received: by 2002:a05:6a00:8a09:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8dc926f339cmr2077633b3a.10.1796309487677;
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm18114545b3a.20.2026.12.03.06.51.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: mt7621: Release port reset controls on host registration failure
Date: Thu,  3 Dec 2026 22:51:20 +0800
Message-ID: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
error from mt7621_pcie_register_host() without releasing the reset
controls for the ports on pcie->ports. A subsequent probe can then
fail to acquire those controls.

Use the existing remove_resets path on host registration failure to
release the controls and return the original error.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Drop the change to the device tree parsing error path, as requested
  by Sergio Paracuellos.

v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.com/
Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com/

 drivers/pci/controller/pcie-mt7621.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..9ee0961ef050 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
