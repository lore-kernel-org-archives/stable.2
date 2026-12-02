Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224175;
	b=uMARLtbfG12+53BEyGPpQXeaKuRQuHyUvfvwNBzDrtph5phZaCD9ZM/L9U0ZsJ0Cm5/x
	 DH9QBP2aDMaIFjGMdUkgG7phdJIcPik7FVdMZrIiJIqGdRES38+/SONSpkTJf8Fah3wGt
	 om4gkLFV/JjEBzrXbG+rxawrRzrQx6Lpd4J4e1ckmf0CpynIRDMQZue/po8HL75Uyn9vE
	 by5FNE+HCwfni3NpXXeBdc7+Roc2gbHCwxpu8GWupjYaNaSVyilD2FdLKNlSTr/AIcu0b
	 EqUhZcJW0xth5rWRYtaBMyxGCijhyPi9Nnxvj3DF0Lm4oD5kfF5oxiZGPnG0/pOyJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224175;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=K28KlBMa9i5lS9tMpnrNsVB548dcDpSfh+g1r9MyvvI=;
	b=xvQFO8g2yvAjQhWDwZccil2uW3R6Z7CCEpYzCx8wGjRaozhOKbh50b3X82u7QHwpu+KN
	 hToYj4No8kaWGvblA8YcAM77a1BnQqSmIenFtn/Y6HBjsxoTDpOD647JXORQMhgpDB9Ir
	 /hVgMYd4sc6K6l0jdt+/7SESYgp9/oBGCTIV9xO+Nfq/2Easw4cOSnXpYzdpOe3Rdj7//
	 FjW1RqephoFevu4VJ8O2xBU9YcwCf4O/n0ky+vBMNsVvHaeKAEkQVsMzAUaTCR+cDaLfF
	 6MeoS0X8QglUR24Lt3VwxR1cT9p1sxdALFjxp213+wnY/h0iuEZjudFHKoPk7M1KyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B2qmLL+e;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E391606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E391606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B2qmLL+e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BE42C4E4184A;
	Wed,  2 Dec 2026 15:09:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8B2C56075F;
	Wed,  2 Dec 2026 15:09:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 253A811EA1BE8;
	Wed, 02 Dec 2026 16:09:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224170; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=K28KlBMa9i5lS9tMpnrNsVB548dcDpSfh+g1r9MyvvI=;
	b=B2qmLL+eu0TZBfAR5UsS+g6aZ/bQ48laqxJD2g8uJFcnk+WzCz0Em9TRAXZFWnfr7fRCe8
	0GpjOzEryH3rOq8/dhaYGs7AE7ghJfVEjQgwsTJP6s/E1OHuLeAmNQn34OTj2LHSYpVC3r
	OeYAcKPRi+FFCd1WETqDjvKtLsbEkTiBgsJLbJkwY9mR8zT7h6071DCPa3F+aVfG6nZB/G
	i4B3OBynDtEXCwVIT4jR3uLwlEIHv/Zj900746AcAjiSPTmOI/iaVsLZwiNAjb+Wb7bXYa
	VA455nvUCuIa2uoe/PXDs6joApZ58C+TcK4GhWeET6OnaWl7v57vY91H+TPjiQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:48 +0100
Subject: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Make the cdns,num-lanes property optional again by defaulting to 4 lanes
when it is absent from the PHY node, restoring the behavior before it
was made mandatory in a previous commit.

Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
Cc: stable@vger.kernel.org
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

