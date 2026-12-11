Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957018;
	b=W9re+ZDLh5rrrkH0K+IqNyxp5lfcitpvjzcfViPJBypkLYSHe9i9mMlck3DEY6/9OeOi
	 V6ZwaBK3HNzfJ4JUGwRFnDY8qUuYeCyFhWUGmzGl+6AzLdAYISF0/RVAHrPDADfXPXla6
	 EJxI9fr472V0/zQ2ep6jPcb1aSMGRyxHMlih5qsW5c3EtXBITQVP8UPgh3gGmIaSXFK16
	 U7i12h8oLkLWR1DhfbnZrJ55KaVv+wZGZaIcJF2BWEYkqXty+p+WW3KLKfIk6dADVOXIP
	 h4nUpDv0iUlcqVR+VI76gp6xs5JSPEOw++ZE/yJradNta//gGySqAVO/2FwbJGkfvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
	b=O2YZTMcwpOSldYxABVlI8kUOZwtkofaarwtO6Z53i6sSK/I6S9j7v5tjiX2PnWPh7NiS
	 qPgmB2k65mNTbnTdiGa7Ma02TcoL0+spvFClPJBtQar37Yf0y9hcbpWm8fuBS/Yi7D9Hp
	 52ho/fvHsqggClIlgS4s1gzAQMb+xqszSaWgNK5yTlPWlpSc6dK3f1F8M9ON306Uk/iNQ
	 jzGeuyiZ+K9XOM7imZMlAYBtuec49jGHGWyyVuslGJnN2Zb6EtCBez/bv/M+TF9FruQiN
	 sD2zsnh6a4wsKui8hg/0OwyoHVq8rg/FkmkmnX4XCOtVDuLDkRBdouvtVXF2k7vzD2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FB3606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FB3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so130781eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957017; x=1797561817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=EKklWtjFflYfZq3uWCbTuay5eav9dLB/PxzhS7S0FBovCqy3BvXdJvFFGcM/4jvL6a
         BgsczsQgImlpp+d7iJ8GzY+GdlQ7h7GL5UHdxzhvD9oL59rR3xbNOTOgG4nnTtfJrXEl
         c48MXVWW8QTzUvNunZauuN1pZT4TSCOOTeZcHhOAFm3L0kwmCJVW8X+9RlsXrnuFNynL
         eHb1eJKMxAmPhtU6VUeGYMy1htLorFJ3j7YzPTjmwD4Aac01VHd7mlIgdn/Lbi8KakF/
         oSvxvYQfMH0PLq8ih/LU1o9laL0BufhVJjE3uYPKEuZBwvkVQlnZNpNv3BqozthvOcIR
         va1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957017; x=1797561817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=QF8HjxBMLLZ2nnH/wZB/7RMAj0NC4kXclkkRn3gaa5DNlr+Vk5KFgCtD++zBOKe7XV
         dB/oNvryTVm5r/Hbi6KvFnMNUofAAtKsNcJRuqO+/Fr8EluDi0FgbEVfL6UVtK6r/7KX
         WAhYnZ3yvnJdl4CNKkwZNU3Vw0YPiycD47d8kEWUuSqni+ChEcSFRjusJaSkmX3GGnoP
         2apHQrgIptfORdNg754I5m8qHxPHWQCS3QwCMSbtsoTOV8M1AERfn+hS/1nT5yZ9YShw
         1sFw+Qsuu9nJyYTkxfC31QgL0ZRGkexxqJ67teyCvElC34zatF0T29lbMYpJj4g32XVw
         VAAA==
X-Forwarded-Encrypted: i=1; AL+hErEvKNxS5qlvb2bjYV+VSZnGsXd7a/5gWGpH/up+ESE5wVpJJ89f+2trSKWQuTK0BqbnwQ91E84=@vger.kernel.org
X-Gm-Message-State: APuU4Z96UH0/WLObpUaSDXXpKfSL8ZB4LSg36hMxvYna6zkdxAdkmYub
	vfMBB4I72krz0wnGHBl/ocEiluj1sTzAo96CiSptdzzTdpmBTLRRDUM8
X-Gm-Gg: AZFdTZcW14/d90xleJylV8A1ztn3YpGM5nDkPF6jAYEzEgvz7IUrh6E+W3AgS23+KT+
	X2qJz/y21DePv/HuXKKibIjHgCDIdIkG907OCi48gFx4GdpMVK4bz9uhMsJcTj/A2wBb8fyBSnP
	v/AoYsV0KqzmHuNd8gLruOcZ3HCSLNziIi6CXM0MbRD9xKSlz0pBqe0ygT04NQxTYgFhsNwsd/t
	9CJ6TJGc6ym3IMTJV0KvrxrC2kyBw9r95TQRjhpEKm0gyQfa0HYTaVfDpZ5Wgr8gKLNQMSzJ5vZ
	4AQx39Q6zfXjDG8Kz46f+0PwSSJVrzJsACavTnDO9BMfYeSwO2xmzfu1eZWQGDYoEdwSoL5mHGD
	c5I2aWsZOBA/XRNwOZhePHES6bChJLvBZd8rwhn52rzTf6VeioiCvCazzpzAOLwaixNDAtFlTWN
	YoriT+Hiyljapo6SrvRQyCyWeOow7MJDQ80a/+pJ4/Dlupi24yH69Q0irBo+medCSE3c5DxZOWI
	W+Q6P2efFk8HeJJslB5i4Rqvr1oXMFsVO8zQMFEEaZH9hHrrwQBUM9+zR6WDze4zAPUxV7EvjOa
	th1I2aIWjFPcAAf5Y5Y7sn6M7dL9ahB9GvKYXKNBIvmxZiKksnaJiCn+eFGZmH79M5wvSWKahvZ
	oXNyLzS6gzKwZY6Fx7I7wPkYqiP6WU6pptUA6lCZ7RMFvGf0B3BuUGnzNSFUxfcrzi0cgpe07mS
	+yHkZIVGJ82LM=
X-Received: by 2002:a05:7022:7f01:b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b614ea022cmr1397406c88.15.1796957017123;
        Thu, 10 Dec 2026 18:43:37 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c09b34sm686022c88.8.2026.12.10.18.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:43:36 -0800 (PST)
Message-ID: <9cc9971f-8e06-4192-93ad-8dd4167294ac@gmail.com>
Date: Thu, 10 Dec 2026 18:43:35 -0800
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
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
To: Sasha Levin <sashal@kernel.org>, Simon Horman <horms@kernel.org>,
 Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
 <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Sasha,

On 12/9/26 13:21, Sasha Levin wrote:
> Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

You're welcome!

> What you did here is the way: a mail to stable@ naming the mainline
> commit. We cherry-pick the commit itself, so the authorship stays as is.

Thanks for letting me know.

Ethan

