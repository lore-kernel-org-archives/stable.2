Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433029;
	b=Jsf2jTf7SgbOv/jXTGFEZtSVyjleu0QEamgUUZlpe/FHEi9Yj747oehdCZckb6svdYIO
	 Zsu7WhkgREX2a0NPsMAL1U2ctIeZGT9d00WG4E2W5gXGKGEBYvaFEtBiLtxnTE7GfZnQD
	 TtXdfypry3AOjZVagWykTs0WgwYNrDo6yUzti77KAKwS+34DV3vIrWVVPbNfJ44CZVj9E
	 5Oj6sOtFVC5qdoBOpmbl+A0r2ysVtBHHrVOsmnV5zSXtVJ+98NzNthHU+N862kqbYW4JX
	 O9Mt56ygBGEboswKL2vXBjS5lexASlfRK9FofJntoDiqMRGN1ToIOkQ7+uy+r/S3FRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kKfhZ828NH25SpTh2xTxWx88HAfLgu430MqOagTbsq8=;
	b=XuCQaBDIfBepJwdoUbL8cA0tHbhkISVRW2ALR7T8vr42NmI/Wz7hh98D0W8gWcug05sy
	 7fKS1GjVxaRDf8dGqgiC7s4kf/9kcNdSIaeeERxAFzaRNkGHokaf89j4e8Y2mclaSphxZ
	 tFo4v19DnSBE5YntQTgjZM59hwctIhncnZyeNaIHNf+T2rPrmIbPVsh0OrE8QolrSJklq
	 km2qBX8/AxHwGNggJoOnK3N8qPRNPFOO4AVFuIcSqX9jLidsoOe9dukUmd3PdJqpXG2/2
	 56XuSP1DadyVQFcFXH3dJjSExcHFyHUnDINd+64l/TsPff4rUTYt5sPx3GdoPBLyjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAOe4jES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED83606A320;
	Wed, 16 Dec 2026 14:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAOe4jES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743911F01566;
	Wed, 16 Dec 2026 14:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433029;
	bh=kKfhZ828NH25SpTh2xTxWx88HAfLgu430MqOagTbsq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAOe4jES1gPLHHZ2r0DzTSi1LttxFqFkTN2fI+bEcfNVvZQijIGYgKIcytuIVNAxo
	 FWCvEv4fORlO0umVkHwCwbVWVVioOtx+xGOCSOVW/QDpcpaknodDTorH7FH7NxatW5
	 CVHcQdKCVDPZBi6aJ3qjZUxoVAqp5jBj90HTZgcXMA+R68IV6OZQte07Tip1C2vTL8
	 Sq+9ynNJor8FI9B56Abff07zdrkKICg/LeFU1ftltzGX9xrao5BK63m3LP6RlSPxel
	 R/dFA/mtCpleK398v9CEw7gSZG8Fm9LDhxUiRhqKiFEuqlCDh2F24KK5KVX+tokKTO
	 QYUZFE6LCIzSQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 01/10] platform/x86/amd: pmc: Release devres group before pci_dev_put()
Date: Wed, 16 Dec 2026 14:55:43 +0000
Message-ID: <20261216145656.2305738-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

amd_mp2_stb_deinit() drops its reference on pdev with pci_dev_put(pdev)
before calling devres_release_group(&pdev->dev, mp2->devres_gid).  If
that put releases the last reference on pdev, devres_release_group()
operates on a freed struct device.

Release the devres group before calling pci_dev_put(pdev).

Fixes: 2dc77993cb5e ("platform/x86/amd/pmc: Add AMD MP2 STB functionality")
Closes: https://sashiko.dev/#/bug/linux-65ffb871-dbdb-47e2-bb32-23c9d818b68a
Cc: stable@vger.kernel.org
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/amd/pmc/mp2_stb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmc/mp2_stb.c b/drivers/platform/x86/amd/pmc/mp2_stb.c
index 293cb4602fef..dd8283183717 100644
--- a/drivers/platform/x86/amd/pmc/mp2_stb.c
+++ b/drivers/platform/x86/amd/pmc/mp2_stb.c
@@ -213,11 +213,11 @@ void amd_mp2_stb_deinit(struct amd_pmc_dev *dev)
 		if (mp2->mmio)
 			pci_clear_master(pdev);
 
-		pci_dev_put(pdev);
-
 		if (mp2->devres_gid)
 			devres_release_group(&pdev->dev, mp2->devres_gid);
 
+		pci_dev_put(pdev);
+
 		dev->mp2 = NULL;
 	}
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

