Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514526;
	b=id0mVcNMrYRhrxY7EZW3Ru149JAlLEr3b3Q4UBdDQB6TbiGm/NQCHQ4QEBO62vUA2Xt9
	 OuZPlhw0SwxAcirUrAdibeYbe7tHaIWJ71OEtV0W2JXIrbAojqCTvQ9e6yxUdEqcOFS3m
	 kr+sFn7XeHNwA8AqPZrHgo/bhPWcsl0CL+9MW6mUk/JH0xji66lCn7qA5bgPiQ1aUWpBu
	 BCqls2v8+5KN2F+ZbaFdeW8yRWRYD+i/l2Pfwby1IUZfnm4Egih1mzxcdA2okD+qzkm9J
	 byR94QI/gZhw7ZkTVZKw1Qd9cGFFEMOJvhvGiMeSShx+HaXdZExNVIfBWNevs23PRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
	b=P2BvheQRjI5wzD9jfNpUe/HUbGTnZT4Nacyj5Wf31G0JzEkHX8S6HVkVdyeOailSerj4
	 XB1hFB8U3n9MK/FzUhS4afrFIHN0AUepbudbHrXcVmkUlbUhK03X0FwpsYNh59mePhT8/
	 zXDe3kCQJXfwdynZonjkhMtBoQeuONoWVf+kPVKpe58/oJhiwG+ObmDxluemoUbnnmtlZ
	 VJsMUvf62Q0rYc8w4xUmMBbCvJ8/V1PEmawA77dEtkkwRQs38YX+K7vwzfuc2tvYoV/Az
	 Du2spG5YOocOsZWMzmEpv+RrOxeHdT/0lfzRHOUBlEULP1tEe+AC1eja3bcfkI1M8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fbKbvqoM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F521606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fbKbvqoM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso6981955e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797514524; x=1798119324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
        b=fbKbvqoMUMRFVdwL9UC+zb6ybKUsYWgH6rEOZis9mXMoD8JBCJTlQkih6ZmyoP1AMD
         mau3gAwPi8/iG19+1vcv+Y8ij1lXZJ8dSdKK8ujCHKoVdJqDR4Up4pzkVLnJBuePGD2L
         ET4RQAPlQkGfA3EJv2wa6SBhgmV2Xfrv2LPfSZWMOQjcKYzM5Zy8Ua80a7dsaKzJCBiN
         90EtkCi9SeIrv2oMe4qw1D3LkhUbmIVgERHc/TLnMhucQ0Aawidmo0YHykhrvXUS6hbJ
         c+TLxGjx1dLqOzJOa+aLlRz4Fb5/hxW/6BlVrKNHMR+mkNshkFNuVqNv5prH8zBJ9Vt/
         3azA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514524; x=1798119324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
        b=DBlaawTVklT/Abg2tvS3RyMShtHLZCH8oLTqIVjr/tsr71PRJaSwQL2U6bXEpkgblW
         KiMNvxuqp679oYOScdZgNC0WCvZwTt43Ca9eHPCip4y0MFQHDteaGFnDT+8qI3FxJOoD
         XbT2XyTguv1CTD3Eo3NCXzPNSVZ8oPVXuE1aEKUTg4BjtZGk3kfbfsb5EnS7gjx4hnxW
         ZQuH700/TnzxGUZNt2H1Qbl9X5GuvT4jdypEs9O/G1PjMA/FMdQqy+q9b/cZmvVyeoU9
         ujU0PkmH2HRcKD6s6mRHGSISHqSDgjgGaIzoZkjQ34BCrP169tmRtT310bVFbMzkKhuG
         67rQ==
X-Forwarded-Encrypted: i=1; AL+hErGl3zgjRDO5boY2SNfnOkkkKXFz0Y72zpLXkoRnhiOQhXEb1GRJAn+u+lGE6Q9752J/Ykx+KHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4FHG8aeFY6NHpD7jT+RanfjxOaBewkA0X3DSIr+4VgX1kJMUN
	e3ug4n/xIUJmoQOpmCrCfJ0UjfaXtECOQY0VhP4afdwYXv5H5IR0goP8CNo3HnotrUIRxI4mGBV
	6fXvkomw=
X-Gm-Gg: AZFdTZdwLe9MAXr9pGWs7CDuFC3UGVWuoz04bsGilL0GDpBJxCUwNwAPXHGM0KbsrP7
	7oAnyZ/dDWbMZtMcQdczTNrcyTMssDei+2UNxeQKtgNUS984A2lHLHb+ly/nTCK2eHttelsPVFG
	WyzcsChv/K9DEjxojvFHoq7A0ygFLVwkIRiDCgDl6vwfL6w7sWee0+vUb4/HTFZ6ssX/FljoCCE
	B4ws6ZYg7RW8qy1gzvJjoDyC3YpdmhtoFDNkligKod4426jftMnC8AvYZqCOEPyCbJ+w0KZhuQ7
	BM2/DdEcO3qLBrk2jjs9XLZTDVVHmqS5m2eLHwwG2/IcfsC6jDvW59wATi7IdsEcux97RXSDeX8
	m0G4l8zol6oEQ8xeb7J81w/TZbvzItexGjYv5eQV31FDPjNlM1pbrvaAD9IsdXZqJ2Cx1rItRjs
	1PBeRY3YJvb8GDcuTLB7nAMhUpGhzNzk0/EMTePLvg+aXC2phBIHt0i3u7HRZdsTKeVjnXcrAKc
	K+66ovduesrLmfBd92yZ5M8Fw3eeeCqX1Zk+tIxTywNsCHwAZnevP2YMT9mKi0Z64NoyTzd9na0
	wNPRUm79j7Kx7TzHHAYo/cRUyODscIz3dIDUrgE4Ak+W+DwvNZBOZUb6SOS64E9YXzM4nDbE6Si
	rYADyczE2EkI5PA==
X-Received: by 2002:a05:600d:2:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bda03ae425mr23530135e9.5.1797514524602;
        Thu, 17 Dec 2026 05:35:24 -0800 (PST)
Received: from ?IPV6:2001:a61:1301:8601:edf:a5a8:4ab5:4e5c? ([2001:a61:1301:8601:edf:a5a8:4ab5:4e5c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm168064715e9.6.2026.12.17.05.35.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:35:24 -0800 (PST)
Message-ID: <d9cdaded-8dc3-4888-9cfd-0d665232aacc@suse.com>
Date: Thu, 17 Dec 2026 14:35:23 +0100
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
Subject: Re: [PATCH 6.18 944/986] xhci: use BIT macro
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Mathias Nyman <mathias.nyman@linux.intel.com>,
 Sasha Levin <sashal@kernel.org>
References: <20261216145329.350441726@linuxfoundation.org>
 <20261216145351.610350108@linuxfoundation.org>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216145351.610350108@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 15:53, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Oliver Neukum <oneukum@suse.com>
> 
> [ Upstream commit abe93f27cdd7838007703ff02d0c5f7fc0e5d7f6 ]
> 
> We have the macro. Use it.
This is a cleanup, not a fix.

	Regards
		Oliver

