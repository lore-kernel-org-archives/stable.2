Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944373;
	b=GRKlUmNCJt9vuMN4xXS1r6LLqPeAvVfbh674n7ZK1HZrw8bdwIbVTGGlWDrUPOnwXK0z
	 swtN29ndexrvmD5SJwBEOAmW6dWovx2OdxmsGlnTOKwplf5bM1H8L9x4W2g9Vt2tKqltr
	 uA7QIGnyOeYpMTKn9O+7xIJlezfemtraI9d9FVMDfanDwSs+p7NmF/eVnKwkpVCrsF1SH
	 YqIJGrlZ2DU29FVRhAiP50DwEpg2xG+kUMVK3b4m8chOuVYFYcvNJYPNb5qzFiCxlpPq4
	 X1ZbRCEU4X5lAec+7gT5LaJP4aJwy4q8835lEN/YQcFNS/+YR6La/ZtRjMK2cDoOAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
	b=d39aZNsNEg1SibHDAYJHwAiKkht3+MT4TeXMZzYMALLSamQ89TVhVVvy8aa2Uyy56JOy
	 +tXQJ1TFvYB6U8Z23J2wvaBCHT4KokfwA6UHgxVkfRponcJPG+Nzem9Znn9SYpkHUdQww
	 oX5kKTPd3y6iFtwGIADT0U4R2oK5buo9VINxzIu/V5CM9pN6pK2Bgta5qTFmexL9v9BFk
	 kMS3h0/gk28aFJnUvHuxXczXxVRQj2xsBFo6dmfLdbxxMa/EUhi3aPMnMHfIZoaY4gNdn
	 W8oqn9EB7ikaQASnc/j18Gp+NFzIXx1Ztn2s2+m/NtF14TqpUpRwMp7Djv1Dj1BV66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A998606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A998606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so26759f8f.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944371; x=1797549171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=Lgn2HUqWWbYro1zv86vDtV4+5C8yopfipVXfhSDupCrwSCfKuF+7KbqcYhqveem7OW
         Ttg6hFUMHBhzM+s2b+Dyl3s51FPBVbjmRLq+b07WZBaWM4SmMAfxRn/M5L/KY5V1XhVM
         xgZofBQgxlqzlR6u+QsRJiNJjYd4YPbg9cL+YdP45oOdsIrsU/WDPC1020ROp4R5GlAJ
         Zg9ugUZFFjERUEmziWc9hMMCDSt1NgjG5rOyqeb+ZJqwF4/SgKAtg/r+wjYeEf4wjaGD
         Zcdi3tBs0anXF9kPZyDk8r6OVmrFuglRKR+bN0o+OYHLBAF8+++gzRHtTM1YUPYDtZGb
         6ZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944371; x=1797549171;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=B6OBQYhwYUhvkiML/Hllc61Qjs3BBlOWMSrig/sBqhlDVfXdacNnZWAweOXOyQxLAp
         UYqTMGxr4hPmtD1JdlSH7fcFXnF3+FIfvXhejm532r5ROKvRNoLq8Z6erPM0WcJ0dYwl
         /eAwkpzj9y0+qzbP0TUvDfmlmmEpbdX48CbyMyFIW2plBUSIjpjZ6o/W3JgJb5PNs8tC
         r9Al+GgLk5koCbb4RaTM/mNt/4PyNXV843qnfjal//KNcyf3Em21BirdlaZMbfSFgk3E
         6phQ5AbaDS7b6j40yFG5zkeehitxGH5TA566rr92wxBy9KwXThBXijUdqhmQuq87+0dR
         7VyA==
X-Forwarded-Encrypted: i=1; AL+hErHwkUmFfCOgKPCEHXJ5SZjVSJDYcH6jz5jB/e3Nnk8wrWj1wClTDv3WPxpxkh4rNkKE8GbqCnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLgxQ30Q6+Sg42WoZ5f5Y2BVx3ym1FMvJrH/r+aqix6ogG9vZq
	k2dims8fwfvvcYxw5KxN/Li7Gw5k1d0ShePeiEFQ24w7671GHhQIkmF8
X-Gm-Gg: AZFdTZeakm0n3/1A/FZ0Vw4zpTxW0RCG9PkaA+sgxbM9ASVaGriitiekim/QUsfe6PF
	HAw6mY3dqRX/HwcPdm4gBOJt+Jrt2B65jCh2CDJX+OlmKYTqHe17jH/sJTcXs2TH5qw2wNSG4gR
	udwDghA5KfBEPQPl5r9KK3O7YMW1j3qr6iqyddzdvr6FFIeOzc5xo1c3adOI2FWiWCMAhpfKLE+
	fehtQbX7czzLZZ8WDFfegO6oKEQR6fuvBVoz8iON9E1sA6lepHaJksk8bxicwoopCmlmHkBJyne
	wgn1p3dTpvOYJ0RbBDCD0VNQbpobtSEp29mexD1NGWLw7e2dDbkrmarKdMBMn9QSNWOZx7cDKCb
	Yqcr7/YUHFlCfbS2DemyqxkkaVEdSFZM33irI2TYOdx8yIbTLeHtHzPIeb9kQoRQtFj8+MDsJHg
	2EKtfKzFIzM5FT2PjSVabrl5+HAnDkgEGj6KlQTY4di94dPF93Ob9Bl9Hu2jf2JbYOsPa4ux6iV
	V6vfxs/VdhX/9va9rrmN9ruOnRMKFuufYLWGgMTpVULZ8FuuGNPJ5jU2SxjujnF0AQ8TJR/r3/o
	9V/hjWqmXBS9Tul+8QLyZZlREfx+vCCOZ0z23aP2RhXJBIUy9G/JqrZcJR7nmxHGq4qnfrSaAL1
	nwtG18zIB7HMslq+ZUe/XOEbq5M3cwrPFIlCC3CfxA0KdjGfdH4+Xbcj2xCngnI+aX5/CR4pQP1
	T0QtMqT6r5fiA2MnXwEfHXGsyZnhMIt9qZeg0/j9RAoWv+zhsDXkRdFALYEbEBlWFBm+NDrA==
X-Received: by 2002:adf:e19e:0:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e336e1ecb7mr1244832f8f.0.1796944371374;
        Thu, 10 Dec 2026 15:12:51 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342817050sm1448452f8f.44.2026.12.10.15.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:12:50 -0800 (PST)
Message-ID: <babcfcc2-d354-46ea-8719-03cc1237b95f@gmail.com>
Date: Fri, 11 Dec 2026 00:12:48 +0100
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
Subject: Re: [PATCH net v11 1/3] net: hsr: segment GSO before per-frame
 forwarding
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-2-xiexinet@gmail.com>
 <179693874249.3148.8660209847134149057@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179693874249.3148.8660209847134149057@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> Is this RX cost for locally received TCP on these ports intended?

Yes. Up to v10 the series turned GRO off on the ports. v11 dropped
that patch, so this entry is what keeps forwarding per frame whatever
the ports are set to. For that reason it does not look at the port
type or at the port's features.

> The second case is HSR slaves with NETIF_F_HW_HSR_TAG_RM. In-tree these
> are icssg_prueth and xrs700x. Both also set NETIF_F_HW_HSR_FWD, so
> hsr_drop_frame() takes this branch:

On icssg the four HSR bits are separate hw_features and off by
default, and ndo_fix_features only ties DUP and TAG_INS together. So
tag removal can be on while forwarding offload is off. hsr_drop_frame()
then does not stop the frame, and without the segmentation
hsr_forward_do() would give the whole de-tagged aggregate to the other
ring port, where hsr_create_tagged_frame() puts one software tag on it
when tag insertion is not offloaded. It is not a sensible
configuration, but the kernel accepts it.

The cost is real: plain TCP received on LAN A/B is segmented again
after GRO. That is traffic from a SAN on a PRP LAN, and local receive
on ports that remove the HSR tag in hardware. I have not measured it.
The commit message only names the cost of the hw_features change; I
will add this one if there is another version.

> Could the out_drop path in hsr_forward_skb() be changed
> to count the same way?

That counter is older code and I did not want to change it in a fix.

-- 
Xin
