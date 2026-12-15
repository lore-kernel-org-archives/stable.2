Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313735;
	b=EK/M93gNQ4JlVDJzzGhD06fvsY93/wiWEW8mlR89AFDyNA2AYQNdZZeCPBPP1Tx7oqX3
	 tbCeOw94I1EKjw4qtP1MfyPRJlwHWTu2Td3JAtaAn1FyOOPK9GvAnVx/Md26zRFrJZVjQ
	 DsYfj5sMVEfXeuxQKwlzjkgscxKd+7V4g1ZIATfem735QcIp4DNPDUu+t8fT0CjvtBf0K
	 CZR7rr1QOWliDifO8YIIdjfOM50tRDXQeFJ+Wfy85VO02PGnxI25/q2ZTueL1/w9gxYsW
	 +L1sHrwVgpPAUvczOXU5qBHNp2MqVrjXz8raYlwnIriOVh9e/Db7FTAhJllh64p/ZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
	b=AtBAv7FPNu0KIV9+0wE6vDfZ8b9ZykPdNNQQkRXEm/hNVlGLw/HgTGdy8KpamXLmomWz
	 4OJNAaxkEJuIWGHF8s6CUOUK3fhiVwO+vGu95DQtZT4P9MGE/u7/ezhW97hSqiKnN3p3z
	 wZ2W7/hjzs5EcJOoEsH6T4LldD/uJqj35bAimyq/xqR9+gxMPokbWENJ+YM5pq+pCwK5b
	 gT4rT0Sj1I1V8BaASOSf/f4ZM6QnJKOb50yiOjREmzXwJcx6lW79/+WOBimAJlx5Cnb3m
	 dF4djLt571qSPj1k6v+WqWZO4Adfj5bVGHK9XX/468ZPE3vjIspvD8bLKLNZSkXmT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED267606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED267606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so222859a12.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313734; x=1797918534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=e0q5ApQ5tPB4t4gQs9PiPNjQ+K45VO/pAUm4D7bWC1NgilbTDAOBoUODSaa9i78sKx
         UZVMuSZIBxcqga5c52pOn2qXThyDOAg/Jy+TSaVWSU2W8HBlYqGtG88FNIR7y2AlbTwg
         ZPr3FtbJZh+VJnzJ/difAGQ2s+OLqpsSkHTdZD8T3kvpx7Kk+LxyNeYMUDBRxna2wUEC
         JtaDCdthQEKrF4B6kQvosU9VhDwaD+Vplnefg/KIHpNStqMehpSVa1t1gO+NAYxy9/IT
         04VgnZFZleUvt0mzco0Xet+P+wh+0Nl+VczF4pasWt8NpKWfBPDTCsY6O2E7pMsQ/2dT
         jFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313734; x=1797918534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=ZQfzAhT8V7pFp1BLsZauB3bwMna5XC+L20OFk1OZf44En7jbAaVNHKxrkH83Xj5LBK
         bi65grZUkrgRXBX5xG2QQt1LuV/83Qo9uQn2+TU3+ogWZUV1IfX2+g8fCpBAokvXiEGX
         +5RRfougpnDu4U6nxZOd1MSpZNR8MATtuoUbc2fSpXnFRSxrAFDwgiaPtjcKBkEvf0f/
         OcosIm2stjTgK596GDn42Owwad9k0Z0vYuHJWby4Ro1zaeLLZSIYlKfj1l1BHy2AD8VY
         VOijyASU1J+AH9ug0IN/Tg8C9iBhw0zuH/NYrLW/XlGIgkQr0MPca6Azkksp2hLpiV7/
         BhXA==
X-Forwarded-Encrypted: i=1; AL+hErHxfE0YnRKrChlrVGmX8srNhZm+7sbeLstoqtiJ1U79xrcNkiTbWwe4MzyKzLJXgVOaO81DulA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyo7amF5s3LmRGaMOF2oESi7rcbxEmigxXdJ/v/xmHqXqj5Cz8
	iJzgVPHwYIsTU6xzad9UFnhnOUdlnxzCfxuJbjTCWfmjQwEZBY1jeIOs
X-Gm-Gg: AZFdTZdneqEkX+qRWwwzD0GqKK1iHTp5M9d7iQThf5QdysyplnaXBlM2tO3JajLxlJE
	CSWUPuu4doOROgPBnRRUyTZ8SYJMmX07J2a+hU+Zqaj+xGPiFuiJxyUrsId+yArAlo0WkrFKszg
	2PugZifPZr1spYRBFjZAhw3vu6DEEqA93HiDIByq4RxwR85kpNfItEx0Flq4zMuWJhI8lVVKxDD
	hysJxCVaiqrxMiktwy58M54Td2Op4D2mq86NFop+/3aBFvQMPa4rum32EomRrS58vZDAGiw5+ny
	9B7O3YMhb5RzoMh7g5yJwOTsaTnfq4JRGvXdYpK03dHJPm7YBNmiYlmCmre33i1qOXEaMZPtGe4
	geGgPqWbB2AtQEmlMunmmAQ4M1rY16hyk/nkAFAkZ4lCSDrOq8M/Ej+5sKS5jMweQm46GQK0yc9
	f/iCYOtvFd4XPXinEDaQQbxlVpZ6MWlAZms8imaQouZDpSVRMgD03LrkfiTT2w3lWYsopImFeyM
	JMGoHludOS+1lwsr3//AzhWTmg7F/Ib5a+7TjkCbN7QKn2Uw/jKQngluUlccrzvPRxFHdvrHvk3
	ATnimZAOaIQT9ME8JH8TKL1ejeP2Q5F0AkZatDcHe8n2+4W7jyGQdegZjkojOqLsA23nSq9rDg0
	q2B1NlDHoxB6lXPlAw6VFflZemugk1Gc=
X-Received: by 2002:a17:90b:1dc1:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b931377806mr1244302a91.65.1797313734016;
        Mon, 14 Dec 2026 21:48:54 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1487343a91.17.2026.12.14.21.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:48:53 -0800 (PST)
Message-ID: <eccdeb0a-bf8f-4320-aa4f-80c1653ba03c@gmail.com>
Date: Tue, 15 Dec 2026 13:48:48 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 stable@vger.kernel.org
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
>   3 files changed, 14 insertions(+), 1 deletion(-)
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang

