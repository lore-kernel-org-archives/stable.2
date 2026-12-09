Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791107;
	b=WdHR2Xtaklt4b2VbpkatX8ur/cROCD4SPgd/HW6hNOMad7G+dkliSzfkkwF6qSPaH/eo
	 hcF0sEEglcqCrpMXanHBfgabPqz/G1EUb31Q4LCM+9Pg1uQtM0WFomMX9l0qUyWgwxShe
	 PdqKXiksaP3vu7lEitlzFket4IsbNYz+e2vfx1So9MhoVAONw8jzs1NxEdUxNsbydRoEJ
	 IyG5a8GBdvQhnOPQFQQPABugxmQJUHNiKcWEieD+Lkvt3oqlC6iUGE0lZN2iVwcW1WlAY
	 OqFVGfDo2GkdWL5H60ZvDEscBRcvl5uGAU0A8fHnCb8GkFtuP3vde3rTWDay1OkozQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
	b=rY8V473JVhWrvu85CIwf35aJ2X/PLNUZc5sRPmO0oihFvLa9cyeqrG2MJiRBImgwp/s/
	 47IqPt4S31/qxyOiQisMRxKVyVSfUaS6mVKKzi5aUhu/PuaoD2oRockRnScqAmsAOcTpi
	 JUnNTV3vXhBPzH7+U20LL8zS7EFbjJ9KmbF2a7qOTLgSxq9Y2W+SuacpHGV4ZZCnMurXt
	 ydb9ePt8vn/8l9D5DVi7an59wUpcXt5haLyjIwcCfDauxNygWDmxJLueePvUnwdxcsk1Q
	 9dmlJWY0bR2RPRz8LnAfUt1lrnq3gPJC/DMKgGCN+IhbDl8f5UlGGC7KWlZwJXQJIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED52B606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED52B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so192490eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791106; x=1797395906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=bK5hTmRdDfTJohsTGi542xFLRJBOyb1tX622Hy2/pG3xndo/C8pvUD0024k7KsV6D+
         NneUGEDF+NVtB4ypHoNh43MrYuSoudmiY1ZiCLx3Dq+SUuBDX6wdAWqYACgnYTkay3Ci
         86JiEwh9fDqLo35Z4hqamLfSYTywboFjtAAScT5hAZBL9c6pWkwdJwjIp+ejzIUpFBOe
         xDOIDeq1VXFrwcvuUSz1ciyc2iHJY69wxv3xnYnxeoCJBApj/RDIGq5Uq4d234s3Cu8f
         5b6L8EHJSotyDP0gNq8TnuKzL2bykAAdXxtHDD+5CWO81vn7baNDD+UIVl1JnHnPVHyc
         UE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791106; x=1797395906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=dFuLpPQ4vyiWUmL/adbkTOrmuIul9DhAQM0MGx3NRZZtIUGWy2RIcmp/BNXl7+cBrK
         TquQDjHj1TSzU2PGVGf/as6PDo6U3MKt3UcQOYO0m4MQLJ1IsUYZJm87PSTfYhOiXA+q
         YF0nYAUUIl9E1psGZKBc/GzyiwgbQuIXz4xz/RiRwJrlGsneirTiedsvp51P9JaOSTe/
         owdCStBo8p6H4MQc4QrRHEJTf5GBBTGwrsph+8x/D+M983ENb/foBTHfvioZSG7oyuSE
         xuVu5Ia8MNaj8JxGxcf11O5+WFf+VU6ULVBVx2zJ258UX+OsXM7QnRJvz/idclc7bzNm
         q+4g==
X-Forwarded-Encrypted: i=1; AL+hErFG14GjZr+S6ognfFxsGpxA0mFtBbuVHelKyq8y3jRK3ByC783X+g3OOp+FdJUFES++8JCULQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9p/iEaSMHRReY2PHRTahhy8rxhzQnMuNqprXs1IsI0cKFycQi
	2Mf6mTC3x5yZpd1OYrRPykgYVfezcVc9ExXcmahdBC20AOol3UAXvcAf
X-Gm-Gg: AZFdTZcdxroKADlK3VYiNNgM3w82saQdpx8OQ6YnTqj7UYVR8A6GFRwyZg+jucwuMD9
	oIu85m4dZ6Cc8GGYy/EyQKq8kysYA4iuOVB7SoqgdufSAEOuE+Dv7LLopWshuR3DE0hKTCrPQUl
	Ggmbj4f/tJVw5thmFoGB+5XjbskCk+HwrdAsMsvb7i3dvD16aLjq6XGhaFyF0Cap+sqRIhe4HNZ
	dZCWmmjXc2EzSDAfFE5/A2BWu3UHPptt20PKf63LP2NJcM22W0adwx3df+bIRD978i5pvcyfdu9
	ogDyZKhyMs6fTfTZ5LWbFRWiyq9CloUSAVXvSZW8FPzy0RwVBLtbAoJ8tq8vYCLLAMQShyscK6P
	A5aMBQhm2ywDKdp526nzvvsDrMFUjWrxBkd0mIjpAZGd6o6/SJd2x5QUvRPwPWdYCPTGC58bmeR
	kFPBU1RtJ1F2jOpuQ7o/25f97dD4PW3YRHXf+f9+kTU70wvFeiO0qh+OzPC3l0oF9GEeADNm/9U
	c9ldIo2QQ4QbGZziqz/IfIozMbR43+uBu3/sG9uEdMCD3vGKYjEKY0EDk7LjEbmaUsbVxM3YLeX
	fzaH9853ATzlnPVadD4ckVkMTnoPzfUnLBQ4JIR35kqS2jZg92qD8/tkyADJ4187iiZQw7GHxvw
	XEapgvHFWKElJybNgn2LkmnrzEfVEGSUUWYXA7di81rX1rtL/AMl1eeLq1MIhjrqp0KNRz/G0G7
	TogMmiSdsnatg=
X-Received: by 2002:a05:7300:8803:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389bc61cfd3mr1618535eec.28.1796791106071;
        Tue, 08 Dec 2026 20:38:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm3526121eec.13.2026.12.08.20.38.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:38:25 -0800 (PST)
Message-ID: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
Date: Tue, 8 Dec 2026 20:38:25 -0800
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
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Language: en-US
In-Reply-To: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 20:36, Ethan Nelson-Moore wrote:
> On 9/10/26 02:43, Simon Horman wrote:
>> On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
>>> ioaddr is declared as a signed long, but is assigned the result of
>>> pci_resource_start(), which returns an unsigned resource_size_t.
>>> On configurations where the BAR address has its high bit set, the
>>> value sign-extends when passed to ioremap(), producing a bogus
>>> 64-bit address and causing device probe to fail:
>>>
>>>    ioremap: invalid physical address fffffffffe480000
>>>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
>>>
>>> Change ioaddr to resource_size_t, matching both the return type of
>>> pci_resource_start() and the type ioremap() expects for its physical
>>> address argument, rather than unsigned long, which is not guaranteed
>>> to be wide enough on all configurations. Switch the associated error
>>> print to %pa accordingly.
>>
>> Sorry for not noticing this earlier, but probably this should
>> have a Fixes tag. No need to repost just for this but I think
>> it should be:
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> Hi, Simon (and Ivy),
> 
> This patch didn't make it into stable because the version committed 
> didn't have a Fixes tag.
> 
> It fixes the driver failing to work at all, and was tested on real 
> hardware, so it should absolutely go to stable.
> 
> It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
> causing ioremap() failure") in mainline.
> 
> Is there a process for forwarding someone else's commit to stable 
> without destroying the attribution?
> 
> Ethan


Oops, misspelled stable's email address. Fixed now.

Ethan
