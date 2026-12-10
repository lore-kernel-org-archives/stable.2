Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927508;
	b=p8pYlslg2B17GBHsARC0KggFD9i74UKgmlPaeUZu1WCKkdEH8mxsi6YvIRcl8eNq2Ry6
	 wz1zTn6z6omgxLjbg5BooyRA04JpSF/KLHwQ0/pdwiPysZDvi5wwQpCSwc8UguRyCKck9
	 LovCaRVIWFjMRiDFaB7Do6H9v3f4BfmcRHgwFX8plgAh3RiOQA1O89OwT8KTkhXagq25n
	 OCCK+KRlvmpOHb0pvCEJGpJtUc2E0c/EtYl7DgrJdYxyJ1SA4II/hWCLL9irW2Yowc0eu
	 UkufEzH5tSC5+Hl4RjOfTqV8uwdnlPt+v1ZeQEL2KWRkDyIddafxniwlF3L3MCNQX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ueU0138s0sEL8D0ur9VUhtMMTNCJF9whCLO/o060DDQ=;
	b=St3f7ZoSPADofNyx1m8dC+6rqa/27We7HdgayuMvGnGkYL0/L/pHf1wi0nm9D2D5YDMd
	 FE6TpfyClSy9FtgARQt/taqDaF7r2648Wmw5UfFsDYcNSwssXcU2lntXMbZiSfUcV17wW
	 UfjGd/XFVXZdvkJUZCfF2t3wenAWv3G6wetE+QrHjAYK4UaIobTwQ0VyT1TE3iR5ie9m4
	 Tqhcdd/z0XQsVGDwL5mVsYUxcYFjwADlU0UJjumSnmZEEl5qCK8nCI+ZgSZE0Tny/mugo
	 Agas3Ym8e0fsJVGnV2M/rKwXnTKZiXfUkv3zuzZsiHPK28Egc4jjmrF8M47J2KAGRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLvkClCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCF4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLvkClCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3C21F00A04;
	Thu, 10 Dec 2026 18:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927508;
	bh=ueU0138s0sEL8D0ur9VUhtMMTNCJF9whCLO/o060DDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LLvkClCugSbcut43Kxq4okHGzRwOa9R7Pz6r0x1sk9MY/Y0/GHDLWG44m5lqsZGes
	 XkP/1Kcs0KrWaaEXrapwV9zMT5lH/TyiDrEYXBC6/LcUzBd45UqszC7TzQY9/8YOd2
	 wPGLDQBCj6VDsU1YHhhxtdRPKP89UfWiH3V+QJ4rdoRFU5fhq5jaVDyFoNFvBjbLRj
	 pYl+kPbwXGLbziudUtobFckEby6umSyR8C0FXLNGqJPphhldrpnlRiX7FVYH8UmQb3
	 db07NQq4pmjpJjo1XCBeJDPvPWblPnUGQ0oZ38rpZjY4KB8KlTIe9+8EWkyyBTtX/8
	 MZrFDVufXYhnQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/3] usb: dwc2: New bit definition in GOTGCTL register
Date: Thu, 10 Dec 2026 13:31:44 -0500
Message-ID: <20261210183126.4045930-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210183126.4045930-1-sashal@kernel.org>
References: <2026121028-handful-stood-a072@gregkh>
 <20261210183126.4045930-1-sashal@kernel.org>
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

From: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>

[ Upstream commit f73220f7fda1034b17fd5739965b73066ba6e305 ]

Added new bit EUSB2_DISC_SUPP in GOTGCTL register.
This bit applicable in device mode of HSOTG and HS IOT cores
v5.00 or higher.
This bit used for Device Disconnect detection with eUSB2 PHY.

Signed-off-by: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>
Link: https://lore.kernel.org/r/21e4401895d586afa23c3fa3d3518bd4b7ebd4d5.1708948356.git.Minas.Harutyunyan@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3424a1e60694 ("usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/hw.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc2/hw.h b/drivers/usb/dwc2/hw.h
index 12f8c7f86dc98..4b5a876b13ac9 100644
--- a/drivers/usb/dwc2/hw.h
+++ b/drivers/usb/dwc2/hw.h
@@ -11,6 +11,7 @@
 #define HSOTG_REG(x)	(x)
 
 #define GOTGCTL				HSOTG_REG(0x000)
+#define GOTGCTL_EUSB2_DISC_SUPP	BIT(28)
 #define GOTGCTL_CHIRPEN			BIT(27)
 #define GOTGCTL_MULT_VALID_BC_MASK	(0x1f << 22)
 #define GOTGCTL_MULT_VALID_BC_SHIFT	22
-- 
2.53.0

