Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914697;
	b=QLbm9BGZWsFg1XQE9T9Yo/UMSz5TG0ewUVUUkphOJW4LMerxDrI4ojFVdFsdftPoYADF
	 xqcDzxm5w0uzn7BHncoC6juET8+g04xu+O+H5UNxz4bxvqSjhzBzvGba6WUTmXw4uqiYr
	 WYB+fsueKsCLzHQ6qmHqXqzvNNOgHTrD3XGWkTWddUEU5xjA+Z4VtYIz9wxjdKJ9Qid5K
	 eNOnCkPEMl3gx0oRsKRvGd7dp1CZTq8tEq7M1p8qyTTDzeBZfPS6/g9MCOAdYhaootX5s
	 PR21/ODrHcPbBtxMxJ9ed6SB35zVfs3KFxq5PyeqF3nRNCX7oA6gc5+Q2UBhHiAcVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914697;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3X+/5PIbkNtAjy786KZTWsVZgz3ec+4L68GaZOkvFh4=;
	b=ZGyOKZGqE26nsSqs2r3eJb1XQ23vioCXl7VpLpe7n9RhOvGHbLHdkI1tQ/WkkaJiylhz
	 Lw+nTd38TNkU5fwSe3ffj9O6aejmU1K0Hv/VzZbIdTR2uWtbLcR4Yp7+iRjKvtaj7TT3t
	 kOXoQaqNAwAHwAPXte3LCFTYRoJWG2QqEJOOkaLnBaXLKwMKT1jzf9+UW1XV6VWDCu+Sn
	 dOBy/K/29KU/TQD4LZuCr/IN3Qi9bUV15G5eAx03pzcng7X5G+IEkamNhLqagX/v0F/Fx
	 a06m6F5Gfsuctck8jLvy/DEJYluCa1k4ZYiqmaA7+WNGt5/PVtRB5X5W4JoOvkxGV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ch9OP21F;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1107E606A686
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1107E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ch9OP21F
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1DC27C08CBF;
	Thu, 10 Dec 2026 14:58:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A25F604ED;
	Thu, 10 Dec 2026 14:58:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67F8511ED0BE5;
	Thu, 10 Dec 2026 15:58:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914692; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3X+/5PIbkNtAjy786KZTWsVZgz3ec+4L68GaZOkvFh4=;
	b=ch9OP21F6qay7QnqB6mr1K7jqs0SeW0jtr2chXzexMrD61OVQIr37uz5TEYMxUd/3UHpWV
	am9E0hEE+BJYXG+/U40eV42k773q4nrpbUpUxw74YFqVbvNJVV7FfGgt/WNKP6rYabbzPF
	sWUR1NktTrTl1Kk2uK+theEhxMlaGtAeGae8C1AhN3t6CiZQwFiwKAxrneshAy1AZHb914
	Cj+QAgOiX2v/JE53m1C8p5KRJB5XTYD6lNP8oByS2zdsL8g0e1aetORwb9O5MxlV14edxy
	T1diONIK39Ix7dp/s5zvmVgd4rjLYZ9sUJ5atXxGmULTrjEt2OiFScwPg3fBNQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:11 +0100
Subject: [PATCH v3 03/21] dt-bindings: phy: cadence-torrent: make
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-3-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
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
 stable@vger.kernel.org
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

