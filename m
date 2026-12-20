Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744080;
	b=KwpRUAC0rbLopkRmTkNlJAwW5lKGD5xNKMePYGSldEuRTkqu8jYulLOrzvXN26EEk5jv
	 d3pzCXsdChs719MOcdud7Eg1pEyUiUNXq1lolgRB4AjSBgqZelG9cjVyMFOZ+yiWLmdGY
	 +fBfS3Iq+jwtZ/lpcs83e1fMRLpm2rubloC5a0I5goJjMS9b9CgmwFKvGo+WIKgdBWJjj
	 t7+6/BJD6yAFQYzKjV9+XOgCPL6Ii5+t1Y0acWzHjhZYbsJCqpEGVQzJZ/Ze2z9NCTFk9
	 yZpLEnnCcapGu/0mg4e4fEwcML+69nxnDQKCuFOce+0xvU67pl6Wre24YAfsdizK9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
	b=rCGYBVe0K4/lO7ddaeR4b3oaqIA1bNaNt9soFfmJVsCcjT2v3jBjopPwWiRqmJnsbggr
	 qf3jVD59+veWkOLHF3fGn0tLfts6atp3JiVk6lYrdWaEwe9H0cy3O5S7aMOk35jlQsuoq
	 ijAd8uggf5J4hgj4gIX39WPei+bIT+IPH8gT2UlsZ7VfryfEXc+fAybCUU/atZz6dnYB8
	 5VaeBfCMwBME3MAaJwCGBLzdvmmFgPnVXIMdXTohOnB0Arc5xcjGjnibFnYfgHgjkpnBf
	 Wmot3V5PHOIyP0mtskussqlrp2oxbV2XYaOe7mPoSqdyWatmlPLVLc5X8K/olM7nrBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AE0606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 05:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so6860eec.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797744079; x=1798348879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=MbX7aRxBUQGTk+IyxXL2+z694pulMY0e83iw+AwDVBE+8Lfx4c6H3LaQaDo0d3YU+X
         uJXWCHepiz8l5FuxGmok5PE/lbJHFe69HFG9gs5vZRDvCfg77czD5vyIrOK8OrLCZMQT
         fhqOpNs50wy8f0x1MXP6UzK4Cs+frcqEIN64PdtgtZRniEzHEHZ015YBM1ecaeVRQU12
         WDdMM0UT4WKMoYkY76zv7LlYmrVt85HvsOWIxmI8APYxO//ratwVCcOcSmC6UkbzYVNN
         JHSBuWNlzc2z7EAcowom+7kt/aQ2iwkyvZgIjYT9dsaVSHYvcEAMVQT6uGK0uTUq7U5R
         VQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797744079; x=1798348879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=qynF/wRbm6E0m2E4dJMOOCniqad/EbdHn/Ny/QL/bc21VO04cCgrwqCb7rxbv8OSMx
         Sp5JKJMhnTfApfMcWiFEuoUai8OILlP37efhV/1f0OrnmJaL+EGW+w/ngv4lvwZhTSTU
         VRvD5H1kZXkzLOHJg1+zOj156E+E9S1TMbIsX/0l/E/su6jvJ10Ljp+9K44SHoiz7lGL
         26AMnMm6XSjGDGdHyyqIiMsAyQAHj/t6t5NRl8sqp5H9lKG/kHnuIgxmopw68PkxgPee
         FZUCdlg/A7YZn/4mykwBfX96UOJJIL5LgV3mny11szLlcw047DN5X8iSI9W6o27yDJ7k
         ZgjA==
X-Forwarded-Encrypted: i=1; AL+hErEBpnPc7TJ7iHbbtwV17KZAiSjv1evOtludXMs8vs9GV/vMcNmfmsIPApG+Gzy07DYZ7xIJJ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uETL40JJiYLNLpLMGdJDnCcIKUq/2QjK4e73c5fmJts1sx4YaUy
	K46IjpmeV5mz0ZUVzQSfZRPUgfOXEtc4qld33Nf5l+U/CZ8A3yBtO5jx
X-Gm-Gg: AZFdTZfghO+0gbLqX7CKPbYsBYVcY8zGJ5lv5VV1rM2sr2E9fnTJDFFKZ6vziLdbvMl
	FlFTQjeGSaiNYy8NMDENLs83UtMFRGdooJCmIwLvR7qUCrrKVR/1WqJBWyb7HuFAAUzI8trO6ZG
	/M9UP8Jt+PEPY+W4Q3zUz3ESGB6GwMpXyg0G2A4ApCSMG8AJYIU9qVouaGmfdDQjUn7uramdHxF
	WrUq4Lcvz046V4P7h22PK+rvpuRgKHjGKfojE1/88KZECLnv/Y/vr7cilduItHwMG5uvHjprNuH
	Lpx79qJtLFv3as4pyJWuvM78J08EnUuEPC/vFhQjXH0CHrHgaBeGKr/h8v2jvQlrhGuKeXUNBWi
	MZdir3xjYx92ZkaR+Jb2JX1jgLPXiUKWcW3eZg8PaJCC2RfF3b2puGOESryYn9HsSdZRkkWR20l
	sIMF1PNuPoYYw3THZvEER+tqitFvXWLkaYlkWfpp20/LBxkCWLMhg0qv+eUOldpk/nlps4Pbesv
	LjZigCFk9QSqupSjV2fywpEW7WFFUBfaMr0Qu1Bn1YfsQsHJs3T5xTanHMtSp+4FgHGP8agU2/x
	B/fPM6R1NMxsyok5SmqirKRbaWPSwVt5l6OIJ9bgBQ7rycCnbddwJz0xy4uhrAFfFQEVcqu9Rc9
	eQ4SWMYFbvV5vx+hQ
X-Received: by 2002:a05:701a:cb8b:20b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c1c351c41dmr3093352c88.24.1797744078561;
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm12278861c88.7.2026.12.19.21.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Date: Sat, 19 Dec 2026 21:21:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Gabor Juhos <j4g8y7@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Linus Walleij <linusw@kernel.org>, Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: rb532_button: don't configure GPIO direction
 during probe
Message-ID: <aydluwGF0qCIqJ4S@google.com>
References: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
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
In-Reply-To: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>

On Sat, Dec 19, 2026 at 11:12:42AM +0100, Gabor Juhos wrote:
> Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
> descriptors"), console input does not work on the RB532 board. The
> GPIO line used by the button is shared with the UART RX signal,
> however the devm_gpiod_get() call added by the commit uses the
> GPIOD_IN flag which in turn reconfigures the function of the pin
> from UART0_SIN to GPIO and this disconnects the RX signal from the
> UART.
> 
> Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
> direction of the GPIO line during probe. This restores the previous
> behaviour such as input is working on the serial console, and the
> button still can generate input events.
> 
> Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Applied, thank you.

-- 
Dmitry
