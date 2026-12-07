Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671249;
	b=ev2Gww/Cn5ZggcvoVq/Q0+b/KopycJJRXIN2AG6A+GTeK9LizslrZdOL5HxThRVR1Qvv
	 zWJ/H8/ePYTRY8OrN5PIyg9VcaFLVLzSWEhhGN6qGzjbd2SFkyUuqhTQp2M38FdCq5zf9
	 4+29spWibIGqCjB+9N5ZnBxYccwpr0P/0oQ0QxGd3VcrE0fqlh4jrxWrVyNO6icYvla7c
	 sl+V2oDgkkTGEXegB5axlIA1hczGyefeR1oqb4+43c9jTTN9vFQ4/pyh8aVP//q69vY2x
	 Xp889oudXq5w/Nx76JuFIGAm+gE2KwyO/9t1muCRgSYk68jho+ZTDxOR1fB91lKAFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WJvs0KO3QdtjWh6bxmcOJ+I4T3dYDQWhH6+nuvkLWaQ=;
	b=g6jlOcebfjkWvldVk328wqIoJfd/JAbgjLFslojXGBGZZ4Kh8kF3byH+oWwPuNII2b8A
	 cEOaCQTs3YEjRHXR0fVTsUCY3ZXbINJzOpXV0FymFanVlEU6qL1mUmCHvZP/IY8mGAMC2
	 ++di4njAMwoJHKtug6sH3r2R9ExYPC6FM3hkpK/3P2tSxvW5NOk6n8eDIvwQSsJDOU2Tr
	 RBiWOFV0vxV/NNillhIc8iW09NZHzVJ3sYn6q93K7KHWh/FSVqqAMRG4ETHyZzYmRLITY
	 BSfq1Lx+JpRFVGIMGgX6DuPZrLTiRoTFKGSiOeSdtHop4n2yzb0ptwvyy8MvVDTMCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cymqip49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7769D606A32F;
	Mon,  7 Dec 2026 19:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cymqip49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7FB1F00936;
	Mon,  7 Dec 2026 19:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671249;
	bh=WJvs0KO3QdtjWh6bxmcOJ+I4T3dYDQWhH6+nuvkLWaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cymqip49PT/6wn0gX2hMyF17WdXbZq59Mqx1fwMztNMP3MlULS0bh04OpZ/PSDEMi
	 cENjWEChxipfsfUPJotNK9k5t+oAQnn5vcjRpRgJkkBebKaI8+gJY6tXHLFQs5BaAs
	 z+WSGiNz6IABTqsA42uixY3ZBqclKY+VCw8q8wCJSI6pEDx0u+QTWqK9O/MWtkP/C0
	 9G60HgaKCVGZHWbD7IdVoSO9J5HWGrzrW5tjp6uMVAwcdNX8km4KuuWJrA0f1ouiai
	 jeCykoqJa/DNHUDafAzgJtgtdZM+X1aamyPsZWyBqgnwMfQkWMeqGko0g4OKOne8HU
	 woR9ylluBwtsw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 14/14] EDAC/amd64: Restore ECC state if enable_ecc_error_reporting() fails
Date: Mon,  7 Dec 2026 19:17:26 +0000
Message-ID: <20261207191843.1919506-15-lee@kernel.org>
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

enable_ecc_error_reporting() enables Northbridge MCE reporting in
MSR_IA32_MCG_CTL and UECC/CECC reporting in NBCTL (recording the prior
NBCTL state with s->nbctl_valid = true) before attempting to enable
NBCFG_ECC_ENABLE.  When hardware rejects NBCFG_ECC_ENABLE and
enable_ecc_error_reporting() returns false, probe_one_instance() jumps
straight to err_enable without calling restore_ecc_error_reporting(),
leaving modified register state behind.

Call restore_ecc_error_reporting() before jumping to err_enable when
enable_ecc_error_reporting() fails.

Fixes: 2299ef711400 ("amd64_edac: Check ECC capabilities initially")
Closes: https://sashiko.dev/#/bug/linux-bd8f46c3-cd80-49e0-9cc7-afaef261dd21
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/amd64_edac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index a8e76a79833b..bb1e49b311c7 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -4032,8 +4032,10 @@ static int probe_one_instance(unsigned int nid)
 		} else
 			amd64_warn("Forcing ECC on!\n");
 
-		if (!enable_ecc_error_reporting(&pvt->ecc, nid, F3))
+		if (!enable_ecc_error_reporting(&pvt->ecc, nid, F3)) {
+			restore_ecc_error_reporting(&pvt->ecc, nid, F3);
 			goto err_enable;
+		}
 	}
 
 	ret = init_one_instance(pvt);
-- 
2.56.1.915.g69d5ec7298-goog

