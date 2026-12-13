Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178502;
	b=P8kCjdLDwLU5yT15sjWmoxMZWr0dgiI4P9D/Km/JT3yLs/V24c622Sw1dK6ZEDiZ1+m1
	 alodt5BEViR/AfoSElRsxTgMys0lyrpEiLw5eWvrxunpEWaigDkJuyTA9J3FP90PYPtYa
	 IZfP11UTgE542vZubT9egOLkc7Pk24Fx/Ge7CeFq5mIeJVmM1ppgyVMYlPPtsxcSYPhn4
	 eRNdU/QGgLXsxDfXCV34EZezNeRCJh15M6e+MH5Y1XNHnSgVzPToWJmdiW7U9Yhtjvrwv
	 l48ZEejlrOFZBzcUDpatPza5nub8lQtqodQ3DI9PvOb/L/4uLCXVz7FrBEz934+TBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H2koVNrLZhtzMX2IylXQJkSQgMhkorNTOkTWtz+wxWo=;
	b=VmFHIsLJU+4Jw/brh/U5tBj1HJs/6tE1YvUNceJhbrK6AxzHI3YcFjQd2yigpPSjI16w
	 g20jtRgI/Bw6mqNbTlpgXR7mANxAr5QAu1hzkR7vZvAiNfUuXCv8kvEjrBckzkrW/A6fw
	 dGhpidXsGCp/K6WJJ2bQDTOJKju+yF3xLtpxwh7hnFkBmu3VIvjJ/5v7uISG6Kxtssh4S
	 6plVhpFL3kbKASTLzzN9Bs6mZnwKjyWLzWjz0f5Q8QdBCp6SGGRkxdm/HoodNLmEWm5FB
	 rHyWEdPnbkHsSL4Kksa9ARiw8VDX3OYSjs3hffHmiIQA5JaBVaVyL+UekSWtmfKSl5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8ZNdzaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A69D606A68A;
	Sun, 13 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8ZNdzaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9095E1F01562;
	Sun, 13 Dec 2026 16:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178502;
	bh=H2koVNrLZhtzMX2IylXQJkSQgMhkorNTOkTWtz+wxWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P8ZNdzaTLLdQ4IFbLOoO2N16NM3eSE0OdNm1irdh1UcxZnvNS4UW+emwOMo25iX3I
	 YgyllIEnWKGQpVmjKo4j0Z3BeYyD1qyTfWsOw9WLl4GDZsgap/t5lwwHkiOBy42UFj
	 PJBA6SEUihd7zKAGq0xWu4fq4winp522Zvy5YtuFd4BO5UGjQzcC04McY/QIeQCWi+
	 rWX2ml12UzBVqmjV5BV22+5GwkYfGJV9NZOzFKe13REPXnbFYEukfbahRja+9wLCHk
	 7aDVZc0npu1tp5KxP+I9hdjdciYkCaZIaPeF2lSCTq87tm4oEV1JEWYalikfNoDrFK
	 jqFj/QP3hzMaQ==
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
Subject: [PATCH v2 01/10] platform/x86/amd: pmc: Release devres group before pci_dev_put()
Date: Sun, 13 Dec 2026 16:13:19 +0000
Message-ID: <20261213161447.3225155-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

