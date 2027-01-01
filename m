Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821521;
	b=TSGvZIO4RxilsWntwUNZbtrodsPM8gr+P8+FUyg8/oaNR3ZftnkR58h+H6ZnWiJKbxCY
	 q3DOmkQCsn5iK8zzg3ZcSUVMW8MxaKKdYxC0BrKxnvUuYKESQx7V6l7An9ol+ccsJWcPW
	 Qu+HgDfkPMKGObYc2DqrcJW+0Ge4MCmglVGgvjBj6wF6s178fvZ+hgf5sISScdpY2Jyk+
	 RbjWqMoM1tP2HHjlVuiT/Gb30R6cbUjPBWEgHoOP1Cn5d7vbdPZmYh+2yaDIHG3hPmzjO
	 Cs5I2qpctrrwBsPeZ5NiWuYW23gjrodewG2p3Jsq9qkce6ByQLxiBpUjzSxMHY+aopA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821521;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nWhvFf3Gi7rUk01P+6tsrmt7EVCosyVzQkDH2Hwm8d4=;
	b=SvbTDLGS4OiVs2chBTh88y/Rf+91c55FVvvwHXYpKPG28GVOLBpAHWzmvPtGsd8AGwLu
	 i+2qzmWrC1xTqF4aq81R1zYFcpJLwxlHARe/tD4543BMtugj/0dtKR6KaBsg1KIjQ5C95
	 VLssiQvOW9aHq3v/Li7jYLwHwK6TnvzAI7xP8wEoS7vTxYbRiCOOI7YY+peJ0Vb0JW7vQ
	 9raytKSI3S8CCugrHwMgmhpH1rcD1+TrEtjEBnaMJulmFgYe2XB1SWV9rq9jQFU2LZujc
	 zKB4O6yZNbwEtS9zhUgiFjRumyhRClk/XF5AehjT6NHGU/27QbjsasqirMWmPc87aRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qit3PYoR;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EFD606A31F;
	Fri,  1 Jan 2027 16:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qit3PYoR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798821519; x=1799080719;
	bh=nWhvFf3Gi7rUk01P+6tsrmt7EVCosyVzQkDH2Hwm8d4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qit3PYoRp/tDmKRFrEvskpTP/MbWc564Btwu6QgsftjiYDHYzD+TzMgwbyzLK0YHI
	 TfZ3Zfb7RIrvZ6e0I+Kh7RDlGFVgqPhbHz0sgYTAig1VfTqo9+m3aiyBvfcbzoUVHx
	 N4eVP1AkDaVLoAJwxzRmYwcP+f1DSaG4lS5hllpjh58fqOU1GKpiEyxMkZc0A2d4Lh
	 BFo/CtbkEyz11S4yBieLy++iyZpwbDheatGNI43/JgzuTDs2B7GNnjYQ5Eq6LYtNuw
	 g2N/3dnmzjAZzR0X/AexbKIx6A91PUByO/Ubd2ABqGC/TekdFlUu74qXDzF36/f7p0
	 Gp9G9KF4tt6KA==
Date: Fri, 01 Jan 2027 16:38:32 +0000
To: netdev-bot+sinfo@kernel.org
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, steffen.klassert@secunet.com, herbert@gondor.apana.org.au, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH net] xfrm: state: fix packet offload fast path bypassing state checks
Message-ID: <20270101163810.96273-1-rc4d5a@protonmail.com>
In-Reply-To: <179882041574.3287.11463778217879068518@kernel.org>
References: <20270101161631.92061-1-rc4d5a@protonmail.com> <179882041574.3287.11463778217879068518@kernel.org>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: aa2c40e4389898b66927d2e0c1f4b8bb50b17707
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

Hi,

The issue was found by manual code inspection of the xfrm resolver,
assisted by an LLM-based audit tool, during a review of the packet
offload fast path.  It was then verified with a QEMU reproducer using
a mock xfrmdev device implementing packet offload: with a software
state whose selector excludes the flow in the scanned bucket, the
flow was encrypted under that state's SPI before the change, and was
dropped with an acquire emitted to the key manager after the change.

Reproducer sources are available on request.

Thanks,
Ryan

