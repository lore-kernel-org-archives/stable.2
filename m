Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957937;
	b=rx0WXSf86kNsE0IbR3yftO8oN+vp4vOliM2729wVwrGJtMsqpOKVhDb3TucKGtjq4/7M
	 f7vRL82KTS955fhJ15EEaoaNE9jVMYL3FJqes2dGD13LmKQTjgx9Y9Qt9CzVWWm5gqTTA
	 gAROrk6IT/IFGt22eyZq4IgIaN1ZPdoE2ppYC2xB8dHGNHnojjTDVUKq7zvzq9y+biEtx
	 5BgvyHOkKQ5bjlG4KRZ0S4Z+SlCtptJGrvZ49SnQ7h7ytHJZBw/b78Th644wNRXRAyP1Z
	 nVp4DG/phS6UbEIhJgxghVs+X+PF4Gzib0zFMYhhfLJPhIu8o9z8e89jDc6Zdivmm+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957937;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=zBWfmfHVFqSx5plcR5gkyoRw1s3SMHFb5xKeMtQ+1Pk=;
	b=S/ePgOfoy6rnb002Wc49GyPXOnD2krKTP50JViJLkVQWWKVXYMmFC7oZjrPsaUhcdAFZ
	 rL95u1/H2MwZTruRFjcEc+8o1TJeyWfOw2LOAFIF1HG6R2b6dFzhFKG1HrSB00t5n1+mE
	 KXAV//25cZSQaYigh1MnPQ3z5gjr5SoowAqdnznCZ/2r3HlG/40Taa+bQpjAcEJm8+bbr
	 prCeu7c9dhDbFeMMXQ5NilpxtLoddqlab8ykG889smWucdIKZmWfXWwKs/dI8eFuwSxwp
	 h4k2cUW3Ka0lNCiGVzckQC82jCTRD9dECQ4HT3lUDWBX+o03cpugS4rxmIA2W5h+clA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="C3bdqM0/";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0646606A333;
	Tue, 22 Dec 2026 16:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0646606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C3bdqM0/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5350FC072A7;
	Tue, 22 Dec 2026 16:45:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1A09602E5;
	Tue, 22 Dec 2026 16:45:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69A04103C1016;
	Tue, 22 Dec 2026 17:45:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zBWfmfHVFqSx5plcR5gkyoRw1s3SMHFb5xKeMtQ+1Pk=;
	b=C3bdqM0/KCMOpLePwUcSqushK6VptwM4j0ATFe/7x8rahbln6Bfa9TW4ZstSUJjRgTtXT0
	ouH+k2/Mb/JAD7OUjwizjVw+fvqxVnv8gMcJwz9COvj/4f4xZDxmI/1klmQRacqTYYeci5
	6tDDt83uoojWFByeQNtenyNDnX7aFACgRMfx2c3fEk3lVcZySl2ZEU6jPLIAqtqgmb/XF/
	np+it0NBr431l8CDQfJaoLnNJpGCfF98I9zhHMWPVziGL7z//9rmYBKmxEJhuEvOzVZpTJ
	6w+xdLDM5oijsEKUDNLJP/h49hvkp37RfnW1p+tpisogBhcNfs3R8IuD1oGPxw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:36 +0100
Subject: [PATCH v4 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

The binding originally allowed cdns,num-lanes to be omitted and specified
a default of four lanes. A later change, as specified by the "Fixes" tag,
made the property required (while leaving the default in place) causing
probe to fail for device trees lacking this property.

Remove cdns,num-lanes from the required properties to restore the
previous binding for PHY child nodes that omit it. The default remains
four lanes; a corresponding driver change restores that behavior.

Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
index 9af39b33646a..827f76e5edba 100644
--- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
@@ -129,7 +129,6 @@ patternProperties:
       - resets
       - "#phy-cells"
       - cdns,phy-type
-      - cdns,num-lanes
 
     additionalProperties: false
 

-- 
2.56.1

