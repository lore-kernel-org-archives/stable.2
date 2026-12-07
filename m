Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666043;
	b=CX/+QNNEPt+bhWAfvorxuL01uW5UDTKH7C/HDJCPviC3gyZy9Z5ZH2MntXamV6U/wpIS
	 7xWga4WeKlUPLL3yJj1rL8Y1/VIw//YXYHddaNvk3rFZz1lKqEdSOfRiILHfCdd6tVgxu
	 PHtaj0NgwymGIRykA7Lrxdj17MXBld2Ma9AKtH7EC4hCYzOSB/89FdSU0UzTY9ekuYwNp
	 hb9suJXNww72C1fTr0YhhqLgeK339/9IzdBSbJeEniA4Pp0QnWdg6Mefal2STH70mWuJI
	 e/38v06hc8MNrihJ+oSau21yxce7MNygJHyBkJtRCDPL0QZJptiDUSKoE3uXiz9T22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWH/7FOKFKiNeWLsEM3WkHE0fL8Vs7qWg24XGU0xXF0=;
	b=ur2C57JEh21ij7/HZ5AlF6S/evwr3nXomIJ8F+6ZS/bIijgq9OqLAewyP13JIiSlOscS
	 wLNzP8rZG/A/Zo2MCQ51YrHAxGd66t1IlCQhIXhl2W5NNQDljCkcxe9aI5aG3V7G5hsce
	 cUBuT4RA3aPZpcHDAiiDbZyhcD8m+rQMISlmwfx9QLSakwPkuuvv6qgvljCLRzeNOxwAB
	 Q31k80/zrdetxjC1eaZ8cbQALCzXbH8+BXVIMn3Gf3cfu8nkFFD8fNJLoBgenLBY7tN2X
	 VNlnoUe1iQupQFhIYDKSl2oScXRKRJJRno5zYz3gkZHUl5hOhelooD4Ha5StRNBSSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5lOSBpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD26606A31D;
	Mon,  7 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5lOSBpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE161F00936;
	Mon,  7 Dec 2026 17:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666043;
	bh=UWH/7FOKFKiNeWLsEM3WkHE0fL8Vs7qWg24XGU0xXF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f5lOSBpwRN/WyIbZWnKr8M716pIExugV+wU7pss2n8PQROeiU62ELCRN+65n+xNtk
	 c7Ld/t+wW1qMsXz2ad3c6b/ox4cJ4+1dtmNNXFt+5DBL5d2urnDI70Gt5aQitbCHOF
	 agb/8iWwoyLD01gYoTC/2kvroVRJmS3q4AMHEmH+pnTf6ToMt8DvXEbvJbcmAknmCB
	 ZNeOvDVKtFJ1WiIkYBAVlK5/PgVEqn5xCZ9UyRJu9KLqg20QlDchEjNEKmcUqh0J6R
	 79anGBL87YUOMPvFFgvc95ZyUhBG4nxw8+h7fq6STaeskAb8zhf3hES7Tn+DvaBgy5
	 8p2t4GbUrxvaQ==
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
	stable@vger.kernel.org
Subject: [PATCH 01/10] platform/x86/amd: pmc: Release devres group before pci_dev_put()
Date: Mon,  7 Dec 2026 17:42:48 +0000
Message-ID: <20261207175250.1097664-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.915.g69d5ec7298-goog

