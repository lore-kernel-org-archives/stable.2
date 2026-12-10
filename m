Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905564;
	b=gYba64+leaq6e5wUBsEH/R+9LV9yCU9699LHOIs9dt58dc8W8G00pxnfXXWek0Wg+Ulz
	 9XVHBdIqCV4+R05hySaIKjCGzkYZQzuEu+w/6ZvWF/ylxn/zBA4C5M7EGyoge2MtvgG45
	 5RbPY8fWlFOMQUgkDlFgO0RcI5maMqgmNw6bAqXFNA7hZ0lQgfdSuqTa1jaZ2ArnfUGWv
	 zAWEuRlmaR8dsoLP/cr3jUuQbKvtOut9zNaTfPvIqI+phiKpZdts9Dj3a3UNrrRHscYA9
	 5CTzcfUmdxUzCCbmNybhC1tbJZHIIKvx/CQX/r3Rly8+2XAT08WjGsA86rvU2J9zRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
	b=wJ3IScr6Drt8mR6aCYgnhqI+gmtG19gSgFxYXybf+ch3fFLZgATEN8SiwY8xog55nD8m
	 Ae3PwNMACyI3Y7xOyQlafuMIZ7nvQZKqIJFjnFAR9k3c0ge2PHQCtr/jhRcLHoVXSd7G3
	 nAi8fmrY42hYGaBY/U17hPUsXq74fkO5eA001jJpDllmhxMfeiSXViOvRdjDapofUdzlm
	 45ue/KgMtq8vdOd8ZLtmckhyFBvw/mRuyGjzlldqN/11ElpMq6RtjMjV6QrivsVUhd2rw
	 HU5NL7tMrBlKiOO0nfQyjZY2qj/fvGJOGzdgSLN5FVQj6+dzKufEMDqEC6yVvWElsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvAP2HRK;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE2C606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE2C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvAP2HRK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so1685456f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905562; x=1797510362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
        b=cvAP2HRK/53NHCA3Flx5Ba3X4P1RBVrXwlH7D4/ea+9UQJovS2wKTzXphdax0FeL5b
         8kfbbSse5G5Da/BtDH9mftFEIQCikovzuac+T4tTNm/s+KOXOqmxinJVc2aS/JtgnnAC
         cE3KpboFFr2lkhqmUaZ2q9mseeVKXHkPDqNQFmJA7GR3EF26l8P9zmn/sinU/0wkXUo2
         hsKJ/UOb3h5hcEOjQ7x0a03B4JV4tP9GEeRbzjIip9h7okyTiiTI4nvJKn5mst9D13NN
         kqN1f5S3HQkuzCS/zcIM5uMoqVJU1alTWj+j3TdY8S4a5YvtQSXt1/SMd2SOa1zcD42q
         XgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905562; x=1797510362;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
        b=ZF+xYRFLHGBraBTHh1TYds+3UY/PHmLMujdc5u+NuKwFMh2jpctsByEjdbB7oq55IE
         Je6T4g4swy6CX2Rfg3yl/bA2ck2E0Uxo4ThCuqGG1KN+ggQnZmgTfORVN0Fz2tdYqnWo
         HqYm+XVm16CJ0Qqlvgiw5km6Oa+5Cf+UD097OpaJK61qx5/EQb+saGXzM7zafeeegZ8f
         /QIERoKwE6VApWwglo5nuhIjvg3EI55Y3gPJ8504OWSQ2oxhCy8xLnKTqrWL9O73G6al
         TQq18BaO9CgeRB9SPr/XiEadQSfurF4GKdiF9CwkSoXqzVa7A9ojeoK2vMBEbK1392DJ
         QXLw==
X-Forwarded-Encrypted: i=1; AL+hErHeHKJ9VUyOfr5pA0ELNJyGLwI/0nS+kheUwA0WLrciblLgY6Q/lLCdzsqEpIU90R9Ju7OHXm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiUXqDdJGESSSaClVoIf5p2N56GKfuCLsIHNa3/nNusvhm6o9U
	tA0dlix78gw4hqOnpbAXbyFw6oh4HtTH9wCtyxNVGwJHL1jUWh62dsPs
X-Gm-Gg: AZFdTZdlsQVgbw7lGWS6/Mv7+5O2YMygm3VbhKBScYzv/bqtuu+bGcWNTtyxa7j6jti
	9Q4ncUp87XNjX698RAAhNu8eHDYL0kvOYxXwB2xud/3YGJOGfl6vpI59bkqRTkoBP2kDfqainru
	QIjxFmVqPtsV7vPGZeQMpEpGwcaNBuU+6pF1f4ihgvjUpMIBdP22pb6iNGa8OHlReGBn+cTcVtl
	96nZDdpmaPRhqfL9cDS8baQv7VvvOqoQYbRVp52NfX8tfTdSbqBSa8Jj3j4URt2ULEA2fmnLzOD
	5amw3YXsl0vv48nkXZWggW/D9u2iGi5I68U22VtaGJmqjG/q65HyDKbECF0fCDPYpaNUkYdN1cR
	KKtHBTTCG5StB7RB95hNMOiRhaNeg0Rl6v0KMK+dUEvpcBLcLXo7z2y/tWlUOY57UNKRoE8+9n/
	9E0TAt6uOOM5uZ3j2203cISc58w+a9w3Tb7oTnOJ4KzqcfEStk+lkCGrEs/nRHltXtmEweNO1C/
	mfUTLDfnjvB0hfYdirtD8tKE5xw7pMsUsXVLZwfwgOO7v5LUSOfJ/06LFbPcbFwPUD9ZyfUnaHf
	Uu5fxOi8NaIXqGpxEnpAGqhyA2rbpjlfqJOd4mfX5+OTYnsIXsK6XuzdfjHPnED4FJJckzmxt6z
	1y/EdtHeiLCA=
X-Received: by 2002:a05:6000:200f:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e045f4b285mr10145783f8f.29.1796905561808;
        Thu, 10 Dec 2026 04:26:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028a4800csm14029098f8f.31.2026.12.10.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:26:00 -0800 (PST)
Date: Thu, 10 Dec 2026 12:25:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Horatiu Vultur
 <horatiu.vultur@microchip.com>, Richard Cochran <richardcochran@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in
 lan8841_rxtstamp()
Message-ID: <20261210122559.6b314ad5@pumpkin>
In-Reply-To: <tencent_1ADCB575312AB284DCE0E3D0FC5A624F4309@qq.com>
References: <20261208160845.4ecfb8d9@pumpkin>
	<tencent_1ADCB575312AB284DCE0E3D0FC5A624F4309@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 19:24:16 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> Hi David,
> 
> On Tue, 8 Dec 2026 16:08:45 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 20:24:43 +0800
> > Jingyi Sun <1045704958@qq.com> wrote:  
> > > Observed on QEMU ARM32 by invoking lan8841_rxtstamp() on a PTPv2 L2
> > > frame: ptp_priv->seconds = 0x100000004 with ts_header >> 30 == 1
> > > produced tv_sec = 5 instead of 4294967301, and ptp_priv->seconds = 0
> > > with ts_header >> 30 == 3 produced tv_sec = 4294967295 instead of -1.  
> >
> > What date had you got the system time set to?
> > I think it has to be some time after 2100 :-)
> >
> > Hopefully no one will be running that code at all well before then.  
> 
> Good catch -- I did not hit this with a real post-2106 wall clock. This
> was found by a research static analysis scan for 32-bit ~(GENMASK(...))
> truncation on 64-bit values, and reproduced in QEMU ARM32 by injecting
> test values into lan8841_rxtstamp().
> 
> That said, the second case does not require a post-2106 date: if the
> hardware LTC is still at 0 seconds (e.g. before userspace sets the PTP
> clock) and a frame arrives with ts_header >> 30 == 3, the wrap-around
> adjustment subtracts 4 to ts.tv_sec == -4, and ~(GENMASK(1, 0)) clears
> the upper 32 bits, turning -1 into 0xffffffff. Switching to
> GENMASK_ULL(1, 0) fixes both with a one-line change.

The code ought to be setting the hardware PTP clock and saving the
associated 'full seconds' value before trying to make sense of a
returned value.

Given some other constants in that code, just using ~3ull might actually
be clearer and safer.
To grok that code you have to mentally convert all the GENMASK values
to their numeric equivalents - which (to me) is a waste of time.

I didn't look at what the code that reads/writes the PTP clock value
actually does, but ioread/write (read in particular) can be horribly
slow on some hardware - and it seemed to be accessing phy registers
which are even worse.

David

> 
> Thanks,
> Jingyi
> 

