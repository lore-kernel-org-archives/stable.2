Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146765;
	b=0Lvob+CQfID0QL1sFoi6g/aAHy71KIpEoiu9RIrfSjPX2loyNZSAxbQnVU3F6ib4/OvN
	 bnRdOMQMiSmoYoYtgsS0R4yd8K0zPLI3/KFAXFHpY2JVRJs3aBdDfBV8mgswAo4VzJ2lK
	 ugjcKGGM7FCEi9tfdGPl43OzGOKcLdPmVt7yy9wC+pzJ86JIMJ1vUFLJwup+ahaQslI+l
	 yVoEEy94cHzZjVBNvzNv84xAlt47OkOZ1q8pAuGSIAUHu1OvXOB+z26fPu4+ikMXJx4o6
	 Q70XBQDkMvMZp9SPebrxpbC9Gog5s/UBgeeQGbL7habxSuuQEXI0yB0g5ZPvvbWs+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
	b=N30wYQXOYZDg2gKm55arJK0ya4R81pTy8H35MlTw2caesYZ68jco68Hxtedm1qXtNjbA
	 vBqbzYWsgn0AnvLoYzuBCyTVeqdNQdPgq7GFUKTXp5jTJS35Ez3VntW/+rjVIJVJ6352t
	 hhMbgPPEh1UMR+I8j8G0lz4Sqi7eRWJLRMOSgngslKWDKTneoezapxGvkkzGwSGvhBh3A
	 WO2MJWlLdiaFqnAd3h8RP/bpnLTxfgEDRsG/fPSgj9t4C1nSc+mNDUxQLIr2Lf1rkC/94
	 f/9m6l2I82vWFC3IvBKfe7dU5XG3jO9BvFZqkQluks52wzY/sZ8es80koNooDJcjGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DNIdYo/2";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D48606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNIdYo/2
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so2998571eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146763; x=1798751563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=DNIdYo/2akzZu0mMYu8BKY/3O/V/HOzG2o9kkkNg875rxiutoC5hzRuz9V4HMnOTU3
         KHN0xsZzccygkKibWHFStX5esHQstPPPiER6UZrGYzW1dfmq6MKpLaSxfy6qhqP4YqmG
         240toOJRLd8HlR05djQy6amEoELBw6Q/OSJWPZG2tB+C150j2997SQ9GsumDEgiNJMUh
         Fjl5jnJC1SxfxjwZOYkPUswVnUEEw5Ko3dESruo6UrlZiRWhhIHrc+cid5pYKwXnRNwD
         WC0KEC/OQj+Oi8gVv/KtVtvzr6xM5hG6WV8DwYCZXuVYadbPtItOZeC18N9kB+tN6wK2
         iIEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146763; x=1798751563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=znMoFMPZOrCHCDAFlWxS7uKxB3vf8Y1Va+iaGKo6lYb74/NUUWaKyLy5gWViD/k8wz
         8xtcpV85q5lC8+tFzTWNTDKIqX3KtKuZE53kgmpFgdcSpab1UzPH9gR2LJTYZItYlT/H
         AOnfetDrjNGwGtSGlK3M67JNihH6v18JOZIqX11Tl52PD7BcgQTfu1rfcRaFfjp+al3W
         +oMsins+uQJGybfI5cn7mNyH2NRDgRfFc/T6MB5rJ3nMOYvRzx5FcyL6VysrYqmYHe5P
         u9Hckio+TadocASL1+fHFMTX42HHfmfVLYDzApEVymVLbKVWX/opmnRbpPlrQIFVOhlH
         eFoQ==
X-Forwarded-Encrypted: i=1; AL+hErFta3Uy1Fm5tbyVzRTFx1RgdEKdg2g1qpp4pfvDHfT2BUHQ5/DmJyrxDxf3BJws33TyzHYZmJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2EHEcCdT1DzRh3u3uIRm4Q/0NbVV+fLbSMDy1YMf9dIzCnFOF
	rndHFFqq3zwrSK1LXFvXjL4edLRovtkIrlSxZOJi3OfC+j1q0QlUB0DH
X-Gm-Gg: AZFdTZdLO72fyxGUhwksipUpwq3C6SSEw/kXvVNVQzRs+6v60qKMLQl7T0JGPmcNeeL
	OJJp2vcty732Yo1vjh3AIVXysWa0w0L031GEv8oJjxCihooT7wqM1NC3jyOqmVXNd+euW3wcIa9
	OjMYuFGA+76aDV2/+bbA5bs1wHk7dsJKGLbFHE/NTynhujg9yvQdwToqv45AQioNIJygf04cAnP
	OYGO39qyIJZksQpRFrPTZIRLI4zCoV72l3FrNmdTgtb1r+b6MulJko3yaKw4PTd3/ebsRMrbZoI
	9Mt9O7iyKmS7KI/0l240tECOeuFIb9uviQDUAhj+9DF7w+sNWHKTP5ryRkngxPc405rGfU8r4aL
	nOLxhxkfzT6AA5ZXVqLmVkHJJ0kLcvt2JmBUi2sjHP6RpHANIp/rmC1NU2Ya/AASKgW39stPG1F
	duNmWe4sqVT4MS8WGBIAa00SDM7lJT+Pr21RS/6kRTW8U/dPYHkTORlDI3r7o4sjixUcHsKlUeF
	BXfny0STjXBU7rEvfUtN9CL7LVx3AFHRFUTageZ2c+OQstlpv3oPm5bY/7sw5l4j5OOF7TAWYk+
	xZ0MxFgolYeKN55dU7Wnhekse9FV2Gdgz948meORLMuQzjxVL+DLAgnneAS4ctYf7l5avPRVBV+
	XTiXxwcgWGRx9lGvLDcDl78ycat/vyvoi6Osh6GOsqcJu0g==
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr15180583eec.9.1798146763298;
        Thu, 24 Dec 2026 13:12:43 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm8774941eec.2.2026.12.24.13.12.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:12:42 -0800 (PST)
Message-ID: <fe1a8e46-19f0-4bca-90f3-e9075d9dc42a@gmail.com>
Date: Thu, 24 Dec 2026 13:12:42 -0800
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
Subject: Re: [PATCH] MIPS: rb532: fix RAM base/size detection
To: Gabor Juhos <j4g8y7@gmail.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Phil Sutter <n0-1@freewrt.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/2026 7:37 AM, Gabor Juhos wrote:
> The RB532 specific prom_init() function tries to determine the base
> address and the size of the available RAM based on the actual value
> of DDR controller registers configured by the bootloader. However
> instead of using IO accessors for reading the DDR 'base' and the
> 'mask' registers, it simply casts the remapped IO address of those
> registers to a 'phys_addr_t ' type and uses that for calculating the
> RAM base and size.
> 
> As the result, it always registers a memory block starting at address
> 0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
> wrong.
> 
> Change the function to use the readl() IO accessor for reading the
> actual register values, so it detects the configured base address and
> memory size correctly.
> 
> Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Reviewed-by: Florian Fainelli <f.fainelli@gmail.com>
-- 
Florian

