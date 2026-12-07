Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671237;
	b=r1t9JGx8oXStSvxg96Wa+2pCc4iesRdfSYf9Q0FErT0nEN+tmZbgvPrx0bFqtp/vv3T+
	 YgtbT4FOQycw23KT7MqLwh5RDw5jrCd0CiTBY9F3d8ZdZkPamAOF4zXeXftbUjlHkkg4R
	 asQf/blWZwR2XStqxXmg99YFK3wk5eYxyDCNP2Q2eeimrBrr6Gh0/748Y/uhhYoRAqVw/
	 wzJYegduDXFNBHKqLYZ/K3PQan/Y2Enn760KOX85Bi/JN2M218fE81EGmtkyPXRfrGNJK
	 kqMN4xRnvmPGuBoUGyKa1FJDcrOPS3rGSuevdqyRB9kTsKySt/69RKunQrmzBPqCpXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yyIQE5IgHi/e2lkLgsijUGW3sDkFq1VucQOJhLhOyIU=;
	b=A1erN4/6MUbjf8L0RaOVvl9fST2zUS3gVplZ5iRylvTxkze8079n6ps0PZ4IzhCRA4WB
	 urbTpkGJZ66ZwLOZmmnOUsRdbDAEMwyeKyn1VWYawdjv8hCirZgKceRHNyIcXxluJZ8LX
	 sARXbe2lmam/mfiB1EKzV0/MD611bF3eF+yfe/qH3cBQHsOf8a8LvAmQ4aU5TN/1lyI4K
	 DIbEiPe5a3BRd+rptz7sW7PgeJN3MgOrx9MVP2rMW74ukP4EtkN4PtkM5oJnE0pbR8LGp
	 zMb9EVqIF0JfOC/ejbncQ/8O3z6BH4YzMK8B9KwUsEBVeUwxxv7RjNOs30lqR1YQP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKJOsmlN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309F1606A32F;
	Mon,  7 Dec 2026 19:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKJOsmlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AD31F00A07;
	Mon,  7 Dec 2026 19:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671236;
	bh=yyIQE5IgHi/e2lkLgsijUGW3sDkFq1VucQOJhLhOyIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DKJOsmlNg9v0C51wGhReNGOn2Lbzu8LhfWaLBuaHdrPirvFUMBSzVb4IWDJYwl/4Z
	 pZfn6xr07EmUjF117bdxlIC4QBbF0ZIAAAXPmuoVD21jYzejrMo5adhId7sRs/4hi0
	 Qll2GCZOzRlNoz618wQIgHg4mgFU/4eoE4wh/lDsxYV8kYU5lhrTvoLw7S3GuanFbJ
	 RvQdiyYMcxAdIc9rVQ9dZl0fKCZwsvaNHeOQRCxNpL7x0UUCCqSaSEZD9uLT/w4OCv
	 3Aamc+S9jfpM+g0RhWpNAgyfwOivKNDzXi+3EIBUCpxGd2qPKIqYCyS5UzbRFr5itB
	 RU2DA4l4etw+g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Andrew Morton <akpm@osdl.org>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 12/14] EDAC/i82875p: Balance overflow PCI device reference counting
Date: Mon,  7 Dec 2026 19:17:24 +0000
Message-ID: <20261207191843.1919506-13-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

When i82875p_setup_overfl_dev() unhides and scans device 6 via
pci_scan_single_device() + pci_bus_add_device(), it does not acquire a
driver reference matching pci_get_device(), so i82875p_remove_one()'s
pci_dev_put() drops the bus's reference and can cause a use-after-free.
Conversely, error paths in i82875p_setup_overfl_dev() and
i82875p_probe1() leak the reference acquired by pci_get_device().

Take a reference with pci_dev_get(dev) after pci_bus_add_device(dev),
publish *ovrfl_pdev only on success, and release the reference with
pci_dev_put() on all failure paths.

Fixes: 0d88a10e566d ("[PATCH] EDAC: drivers for Intel i82860, i82875")
Closes: https://sashiko.dev/#/bug/linux-31fec4e1-fe16-4d33-87ec-05b922f1eab6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/i82875p_edac.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/edac/i82875p_edac.c b/drivers/edac/i82875p_edac.c
index 59a92a209dea..d49fb68ed740 100644
--- a/drivers/edac/i82875p_edac.c
+++ b/drivers/edac/i82875p_edac.c
@@ -292,14 +292,13 @@ static int i82875p_setup_overfl_dev(struct pci_dev *pdev,
 
 		pci_assign_unassigned_bus_resources(dev->bus);
 		pci_bus_add_device(dev);
+		pci_dev_get(dev);
 	}
 
-	*ovrfl_pdev = dev;
-
 	if (pci_enable_device(dev)) {
 		i82875p_printk(KERN_ERR, "%s(): Failed to enable overflow "
 			"device\n", __func__);
-		return 1;
+		goto fail_put;
 	}
 
 	if (pci_request_regions(dev, pci_name(dev))) {
@@ -316,6 +315,7 @@ static int i82875p_setup_overfl_dev(struct pci_dev *pdev,
 		goto fail1;
 	}
 
+	*ovrfl_pdev = dev;
 	*ovrfl_window = window;
 	return 0;
 
@@ -326,6 +326,8 @@ static int i82875p_setup_overfl_dev(struct pci_dev *pdev,
 fail0:
 	pci_disable_device(dev);
 #endif
+fail_put:
+	pci_dev_put(dev);
 	/* NOTE: the ovrfl proc entry and pci_dev are intentionally left */
 	return 1;
 }
@@ -463,6 +465,7 @@ static int i82875p_probe1(struct pci_dev *pdev, int dev_idx)
 	pci_release_regions(ovrfl_pdev);
 
 	pci_disable_device(ovrfl_pdev);
+	pci_dev_put(ovrfl_pdev);
 	/* NOTE: the ovrfl proc entry and pci_dev are intentionally left */
 	return rc;
 }
-- 
2.56.1.915.g69d5ec7298-goog

