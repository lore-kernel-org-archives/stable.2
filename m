Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673589;
	b=kbdu8V/fixPQrKPDPPyyb1SAQNcGmMNs5+GT6f41UHRn552jkGl+4aaP9671wsXacgSi
	 B2hA1J5eZCutJmEq1m3ALJnBUOT501y8O0FzNIz0+89cmsREqmZsvNfv0TJ+nxw0ln7NR
	 z5hmYgImpm7N99UaFBkwGaTRadQWvK7Rz/aPLOV8UC6T+Q9O7v4py87Bmsxp8e/3Q8LTT
	 KQAHICEPFysDPnDiAGXDbkF/Dt+qPOovWZ+uS37SWIGCNp33JeEL5Cr6E0zV3kgxbfNTf
	 y58AEAaXHFbUirG46s4vjjaij2GoF8ks/yM+IDH5guT9tyG/DDV48uqGOeqTlEQEbCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673589;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R5Xr9LF0xklQhQ4vFxvmObo4Uw69sCGDuvuBLaFK9zw=;
	b=m4djt7o7Br9puvOOsypM9QW9bg4jqCbXqaPLdXPqqSvfNTWAa/+pY2AjEV7UkS511dTM
	 te2hohL3D/NiUdUknLkUOO+vMVWiYyzzQ986JvmB7pla15Su2RCLH+tMIXQNYXHCzOgOo
	 gaqmaqbrEYf9erzBKWqlxVFLJKK0SYttipTKhLDDVDrjqoCK9iv+/UUyjFNZ2UxQY8eVq
	 sCRDijWR2neV68liFM9dnPhqU9HiuEMS6yciohHgS5iGshnPTsmdIp+RP1CjbpeGuKv71
	 b2yZC6+MMAks9ztio1kmYyHdcfJQoGD09Xb64tBmJg1sGNz8TKJC+u70abRKVADsWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1gaUCPQ;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBB7606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1gaUCPQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796673586; x=1796932786;
	bh=R5Xr9LF0xklQhQ4vFxvmObo4Uw69sCGDuvuBLaFK9zw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=A1gaUCPQ5LdmVwL0U0lSDyAw8F7gvMg5SxdA2CjOWq/oKpkEQC0I5ggTB8CDE4wrC
	 GCxa7m8quMFs9HXbarEW82xHdk1lglAUKGJ7de3bndvnULOok6MUEBLE7QB8Dj2ovA
	 TKdeRu8H5/nEpclyHRd2pvb9ZR03VuRd0mshzKyj3l1zfSNxUGpw4R6YjvV01bOxX/
	 SEY9NDm0+7RJwiHkaEnnUQipWDfx6NN6wpmej3p0m+Q59EHv9wfQwcX3H2MT2mvdRb
	 HY1QXg0I60uq3O4EcvNSCyZLH0uH890+8S5FVItNZh8N2dPJbOvTc68kVLFLodNRHH
	 z8I/XTE6z3BHg==
Date: Mon, 07 Dec 2026 19:59:40 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207195918.993511-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 93904ddb9039f3aafb0556a1d75e0210bb6d62db
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Please disregard this patch. Already fixed by commit 84e9490f10e8
("crypto: drbg - Don't use uninitialized stack data"). Sorry for the
noise.

Ryan

