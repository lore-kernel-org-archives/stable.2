Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.240.209.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319621;
	b=ElFxcdkh16VRJDMlBz/XJs+3MQI2eZBjs1Td3mauvz2PTXSGt+mZJDFL9VpjUvV0WJtB
	 QFPf8+I+tHP7OJHbCnk/3WOXZMUHN1+SVsbjBvksyRI2B1xSNmDxm7aHEoVU/Bre4PkMX
	 bBYn9B6/QGnlA+vR2uosYmFC86yIEW8jyyNRDWx6X42Tjz5BV/mHBF/i7ytIbNcfffACi
	 0ApB17aH/Ek09FtwJRbzWWao+6TkmGhpAMO87EdhaG+408jMkvLeJ52SX2wP3RYycNU9R
	 CbL0KTelbreaecEcsTgGSbpdl1JWOLWrOAH9pG+CRQP2dDcK/SmJ/ToeXjD+Q+QAbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hV+qbs3QOE8os0HwVg7ZMvHVj6P2Tk8ghr4d9h5ewEA=;
	b=QBIR82Wixz6G+1v/rJlsYBQwP5PMQBc0LDJ1QTzRgZJJHFQdILrLgD4BoaMudoKmfI4Z
	 U0rqzhY2MaF995q6s6Lrr7taZX+GKbWZhJNx6+jYzno0hz6QBxKIYgtR6Rx4mWBepM6a9
	 4rz9toZRfZ7Slww9HrQ1Of1HYm1rGWzJRnvC2OHA+WpPYo+xTr2VOf7gUH5/PlmgKgqYS
	 yHG6emAjaBjruz3dCUhRTwKyLfIlOoMHwFPlU9LKt9YcxPfTEhjMjMw2o7VrvQ9sGq8+9
	 dumMBcy+IAKE+NP0krOxUxr2cS8IUiMilNJfqeOEDrpeCno17569OuDkH21mN39q/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=interstice.com;
	spf=pass smtp.mailfrom=interstice.com;
	dkim=pass header.d=interstice.com header.i=@interstice.com header.a=rsa-sha256 header.s=default header.b=TffpM3qI;
	arc=none smtp.remote-ip=66.240.209.103
Received: from interstice.com (inter2.interstice.com [66.240.209.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C34606A31A;
	Sat, 26 Dec 2026 21:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=interstice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=interstice.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=interstice.com header.i=@interstice.com header.a=rsa-sha256 header.s=default header.b=TffpM3qI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=interstice.com;
	s=default; t=1798319614;
	bh=rbXEXPfs5klILbY+b3a7CzID5HcoJuG2SQZl3l/Avw0=;
	h=From:To:Cc:Subject:Date:From;
	b=TffpM3qIHOcRkGRR3Uwok3rKDl9EwFfBWJ5MDaoNNSM/D/cV/kKOrhLC0rg/kaKWN
	 s+PfxM1pHO0mfqDOxyHWeMl87ACKTV5ZjEaUBy1y2HbpSdNdHSZ4WFoDEYs+kLWoHU
	 /GhuPclk3UKk8laL7FWG42iJbgVWuJr4WjY60u0fsroMiJVQZZlYitgU/X2jMrKcZ9
	 5zI5P4sAps4+grEPthlCZQaFRpH+YfYF5LBiTFGPIoV9dwO0WiLQWZ3dty/vv5hvDz
	 pYRRHJ4IdpBn1kKyOmtrZtRz1IE6jIQxT5Dnp3PoRId8le7x9S8qtRDcVkCEV+ES6H
	 uMS3xOdobGTQw==
Received: from anon.interstice.com (unknown [47.224.230.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by interstice.com (Postfix) with ESMTPSA id D5511642277;
	Sat, 26 Dec 2026 13:13:33 -0800 (PST)
From: Rich Drewes <drewes@interstice.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	Vijendar.Mukunda@amd.com,
	venkataprasad.potturu@amd.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rich Drewes <drewes@interstice.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for Acer Swift SFE16-42
Date: Sat, 26 Dec 2026 13:12:14 -0800
Message-ID: <20261226211214.35257-1-drewes@interstice.com>
X-Mailer: git-send-email 2.53.0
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

The internal digital microphone on the Acer Swift SFE16-42 is not
detected, and no ACP6x capture device is created. Add a DMI quirk
to enable it.

Tested on a Swift SFE16-42 (board Globefish_RBU, BIOS V1.06) by
rebuilding the module for Ubuntu kernel 7.0.0-48.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-sonnet-5-6

Signed-off-by: Rich Drewes <drewes@interstice.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 3715f871f..defc5f33e 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -1041,6 +1041,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
+			DMI_MATCH(DMI_BOARD_NAME, "Globefish_RBU"),
+		}
+	},
 	{}
 };
 
-- 
2.53.0

