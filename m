Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859163;
	b=JPfuARSW+GSkw68f6lV0xg/7ASvEdGDRDGgDkQXBuRntWL5lCed7Ihvcp561gNarKqc5
	 o03s1uZNoBlBfbzlZs4Rqa63Yq7wMy4nOUO2fub8/O1GC4i1gvkWmLDU4W1F5voymnvSS
	 FyszmJfmBbPG2sDr31AuDFx728Iyu4rqcI+Ak23QDk9/KkyGRPtvCYgjIZOAdtpXwzr3K
	 IJ1cnRmThvfpCGeUEQpY+7YhG7sTFu62bSzDp4whvQuKvkGprueP0aeH1DQ+JuU/dcyjw
	 qJHzT9kx64RaezW9wXTa3Ba9IRJLmwyhgPIG7M8CcMQ8JxjVOXq9Tiol5dYjXldx0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9MK9ZCM+4nEI1fQTt1T8x95L7kfgCrjJInaMGob7cKc=;
	b=NcE7cJt0qrqyEf5tgd2jQxyJwvefLM8RqnghvjElOnR9WJ1Uxnm7Zf4slbHYD1MSMeQm
	 e1UKTJ1aje0sOy78OWrHyQWL3yFcalZBSoI+W+ROSeIA8Bo9TIeG1TubbxzgJHWcubTYU
	 r2gFs63YIzKlXTeMxHQFkmd+Ud8dS0daq9C53P+bx8ABUFIZloT87ZhbMxAHcSpFeEZVZ
	 peuXh3ySfiYdPIFXX2eECFNABa3WBUI02xanfbalSFkYAdgl2y4TF8vwqdf2d9a1r0M6u
	 PXg8g5X7TRnMt5LS9aKJExWUTiAOyWQVF9qDBOtzjZosU1+hnqC1SiAk6dnVICURhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUmS2Iq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6707606A31A;
	Wed,  9 Dec 2026 23:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUmS2Iq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0BD1F0092B;
	Wed,  9 Dec 2026 23:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859163;
	bh=9MK9ZCM+4nEI1fQTt1T8x95L7kfgCrjJInaMGob7cKc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GUmS2Iq5ZEr0T2dsAwDugsOPOQZt088Vy1BiNDj4pTlHP2sEQny6Tk3fALXflskta
	 Z/5KKU220ioptY5504Mc4Fght7/H0gaQlWKguuFoFSDQafWAcb+gVVPDSlenP3GSJa
	 NcFqQtxCrasdB9mo5xdEuCUhK418L9+weg7u8B+gtV/BU03j5wYJmhO93BPcGS1fIK
	 6D454AGbX53VlMwmMfIFs+h6JVyRGvnb9E+uTaiZlWc7NlnlPxrlZzrDV1MNgAA1fG
	 xptkYyjQHbSZycf8Yrp5x/kY12vEFC/zZaqFbIzTC/6qacDytrM8cIYaHOI55LyjNI
	 Tqi8CoI4Pb77A==
Date: Thu, 10 Dec 2026 00:32:40 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Lee Jones <lee@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Werner Gartner <Werner.Gartner@congatec.com>, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Markus Haberlander <markus.haberlander@rosenberger.com>
Subject: Re: [PATCH v9 00/11] Congatec Board Controller: Add storage devices
 support
Message-ID: <axnkqKsmb_ktFwGj@zenone.zhora.eu>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>

Hi Thomas,

> Lee Jones (1):
>       i2c: cgbc: Propagate hardware errors when polling read status
> 
> Markus Haberlander (1):
>       i2c: cgbc: Fetch the status of a write transfer
> 
> Thomas Richard (congatec GmbH) (9):
>       mfd: cgbc: Fix use of negative error code as valid session handle
>       i2c: cgbc: Use real I2C bus names
>       mfd: cgbc: Add I2C platform data
>       i2c: cgbc: Use platform data to get bus ID and adapter name
>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>       i2c: cgbc: Add support for fixed frequency buses
>       mfd: cgbc: Add virtual I2C bus support
>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>       i2c: cgbc: Register known I2C devices on the bus

as I didn't receive any decision, I took patch 2 and 11 in
i2c-fixes. They will be sent for rc7.

Thanks,
Andi
