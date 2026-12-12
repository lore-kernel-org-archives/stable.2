Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060685;
	b=XCaa0v+E0HNvu3ab0WAgz5Vh65FNAyZgk94AZ1IuJI25yubBOhUNCQoAPGCW4towPj3i
	 qyS+boUGJ5VXlywyFntUEyiD6OeNy+RepuE1aTDHasp28KhdGRSFZQ4nnf5tDW/CSEKz6
	 C/bxiNvKeRKBk1tz/hqvJL0/4ZesyBwbwX/e0Ovvj9I6lhs28yctlANfeo4ePignvOKxA
	 /yUJGL7Vmsbw7RRUxzGBQRronRTyOK7QcrEwQtoDzO6iGYFzYIZtF3LhM+CALY5x3zbix
	 ZXvXGNvOrxAeiMw98ez9ZlUfU0uVn/qCakT6aGRzBQC8FeQaR1AFcXsOHtc7Zo6m6Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
	b=Tpuy2k61Fan7Ni+Q4UlarT87NJKN1K4ZeNrz4llmRTzRCLhHN0Mj0CGG07ZtRLYSgxx+
	 B6nKf/NUAKkjXg79kxSU5693yKRcUe++jGNsyliw++Q4vURozJDMMmj4QwVux2MSNGFa3
	 B+bth/O2x/uOnagO0etg/SprOBkONm3rVwaktGwDnxGh3EHqr/FhzRF72wDdLJwYWNnUY
	 6oYVv2ZTuVeehQtKunxJlPUX15ZTDNASuMeDJLapOnHqyUdDtDXMiG9ETORm9S74k/F2i
	 UGTZHKkqnLJfFBnDFNqMHZsyAovL298gXR+RJAwup0uSfETzvgkmyM9NTZxbHWlrQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842F8606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so2490089eec.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 23:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060684; x=1797665484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=TWA8x6YmzBahqyvaoniBUiIG60aHM14Zrkrbgbj1qm+1vWJRjshYS5gUM1H/vb9p0W
         vKY6OYO71QjCX9arYzcI70fOXqoGNoj6PTsnrvwnAvK9qnz/GWAR1wWzka9HL3xFxJmC
         uV6chWjDkv8HXfArTP69dj9BtrLqTOq85Zv5CFvK19IvIQxqW2YSZbAjMUHcllqPqAdn
         3wlLLP3ZepfLquCi3fGjnINMuhwFkv8pPEVENAYXYOn3PZUE6sDIDU6jsxhvPbG1ObRL
         rM+ATFAAi55+AzMMIybOK1I9orDHyKKo/836mmF/sFiPzAzzFZMLn9YN7oR2KSmOhei6
         9axQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060684; x=1797665484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=pynGAghc9mKGzCho9B85L9UPclAJG88xUmqATfnP29WS1C/ZRjNyezMhlmCN4D6Tva
         RfBwVj2vL1+ZXDgGsDItEMhaMf6V7DDoCpw9uinJ0O960N0NSQFP7VMMDhHvra2Ez8oq
         i3Y+FEzl22WZYONPW7TJKg4+S+Rxy+VtoyS3bnJABfOpLCFT2AjD1Iafg0sVpPveTaXc
         w8fBeZVY8UX9xY2WlbFqHTlIFinubt8U3NT9BAyPWPjxgGMDj0cpOsjyfEBYaPuwP3p3
         9yn93bTRTs+AnMkP1NyPu0mvUbfxBmXppZ1JFbDbaKr8vHt8SSAVJUCTiF/MIxVVz4Zo
         ljKQ==
X-Forwarded-Encrypted: i=1; AL+hErHJEk9hrJAJwDH2V3gV0IjFLb9HMg/zWiJDAJIRLFDWIZWz6juUjig9fzyYgOMtQbaSnA/kbns=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBz4p7T+pXFKvF9trde8S2DtCCuQ5Iyf32gg6qP29kWWZsSwq2
	Z4xCjrdCMExjdmFuojky10cByv/yKP50J7Q9Tdu3o/oGmWHc0vXTKJ24PnUcxg==
X-Gm-Gg: AZFdTZf+4mV0CRb7fuoTum6Ft4Qb1j4tBbq58nsq3t20i6FxorY+GikGCJIvadAW5wZ
	VnzSJ3euKdNc/cUEOOaEIPcXfptbsktgxTEYML7oJXUDx5d3VG/SK+ZfWjbQK1pVqAfwkTjZ/6E
	Ou6SU5aO25C97xPeHIkbMfupyhBj8x/AogG+JFb5APk6JcKl0Zrjb2q6PWjHTRneFTf38pnlWS4
	FYYYrH2sceNs2mP/jIxuh35394S2165CG2kiDEXQfjlMqPdkxy51GqExdjvFDSvUE/5gkc9BfHd
	Q9pgrD+dMgN3B73NhaW7GD7ucQiUJZU1FjlNYgr+jf//VbgIyTRpG1EzdSAvPXX0/qooijZ0K/F
	cvz+9Y/GD3++SUYne9BGAG6EHyU8KUEpxl5vuNnhjS2sitU1ui13mk2htz2bWnBuNZbhavXU6hz
	M5i/5Yi1hBTiUIRk6rCKnz5Du1FPptC5/mwm1F5b9RWhlwgJmRUF6dIcfiU9E0oKdS0q9LWP7Ku
	n4lt89iY/z0EF9T73M1GHva6Ja5w9CMSA4Tq5+XojCAIzU9BjV2DFq2KQFCtG+3JeXUalANUrWh
	cz4NMZ5rCqGfUtMXsfAv5bNGvStwoeeoPIt9F/+uZTJeoJb9lH/2EIH9
X-Received: by 2002:a05:7300:6da4:b0:36e:800a:71fe with SMTP id 5a478bee46e88-389fc805314mr194156eec.1.1797060683505;
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] HID: amd_sfh: Restrict DMA to 32 bits
Date: Sat, 12 Dec 2026 13:01:08 +0530
Message-ID: <20261212073109.16992-2-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

Commit c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
switched from dma_set_mask() to dma_set_mask_and_coherent() with a
64-bit mask, allowing dmam_alloc_coherent() to allocate sensor DMA
buffers above 4 GiB. Previously, the driver left the coherent DMA mask
at its 32-bit default.

On platforms where the SFH PCI function operates in an identity
(passthrough) IOMMU domain (for example when sharing an IOMMU group with
amdgpu, as on the Dell Inspiron 7405 2n1 with Ryzen 7 4700U and PCI ID
1022:15e4) or without an IOMMU, dmam_alloc_coherent() can return physical
addresses above 4 GiB (e.g. 0x110ff9000). MP2 fails to address buffers
above 4 GiB correctly and corrupts memory, triggering MCE hardware
memory corruption faults and bad swap entry panics.

Even in a translated IOMMU domain, a 64-bit mask can still allow IOVA
allocations above 4 GiB (for example with iommu.forcedac). Since the
sensor DMA buffers are small and gain nothing from >4 GiB addressing,
restrict DMA unconditionally to DMA_BIT_MASK(32).

Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index a0a7cfa..25a5210 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -484,7 +484,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
 
 	privdata->mmio = pcim_iomap_table(pdev)[2];
 	pci_set_master(pdev);
-	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
 	if (rc) {
 		dev_err(&pdev->dev, "failed to set DMA mask\n");
 		return rc;
-- 
2.56.0

