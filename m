Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795034;
	b=rwhe+HUWcUOeDIp/57oOALm35om7Oq/ivMHtg1XIaUbT3rSK/5LM0UVI9HWYLxLM4EqX
	 jKSDftabIR54hV5Cjec9ekvLcKJYC1yZTN1jY5ClApxfvwmEbTwEt28KAjDsnqbcn8vVD
	 Xa086Bu4wJ691L9xRIAErognPctzuGa2yZ76B3J+7YfJHarib0Spw06K/4zejiztIuUUL
	 fZM1AHm736b13aQIRz0tgH6uNBjYFXseKEL2pv+gzI1gdgVejjZLr2wuwBCNJXfslAYR0
	 ENMphHheloZE8WENQI4X2+kg7L5OKRcxrODrlLfONyRwXUIIrOERnS6bD0Y48TO4XKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795034;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UAVr+V9/as1yT03u0X0nAl/Tx+gG8P10o+XDonUd9+o=;
	b=Hrp0S0XQZlTp/54b1cXpyjuw4LEABRj9FMeb5CaLQsx1Os4Ra2T7hZxhIu+C9Yvh8mcc
	 lghogr/YbcbOCf+0ChFEuyXwn1TnYYMv1RgoNSsEnv/zgccasPxrqeBD4vSdBLjowZboW
	 /nGjsUqr/BGYNpGKXiXDwBx7gstytT+tUNEArrQBEIqXN2X24IJ3mrOuLMwM7AXi2qm2P
	 jImlOTcLjZphnt7lcgKF7oTYw4bl2RQlKVnUbAlr+wYpH/F5zWhbOus75NXbCnq9KgTxh
	 TUrzyPhssBWzcueOQxu3DweUcQ1TbMmpHcMr3EwoCD5aYrMEgenD22JKzqPDRVM0caw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TbqwBKif;
	arc=none smtp.remote-ip=91.218.175.209
Received: from out-209.mta0.migadu.com (unknown [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D6E606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TbqwBKif
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5OiTf54962tf4hLup3pvnTV0fokPT3/5YGYiu3Xyn2M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798795025; v=1; x=1799399825;
 b=TbqwBKifYsAqv6MDA6yRRkyk3gxkuRTUnMRY97joUxSIPmuwTN6BpUFoDpFuaehzoIJhkViM
 TI3XtZpHitelVIb1aI9DdV91GwKRVJ8PdyT+0DGxbEmV+F/sEJ8U05qc5Ie62uM8QmzYx/3ZLps
 au3bRBAp4gmjIWU15BYSAtCI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 952b429a0f593a0e;
	Fri, 01 Jan 2027 09:17:05 +0000
X-Mizu-Trace-ID: 952b429a0f593a0e
X-Migadu-Flow: FLOW_OUT
Message-ID: <0a6778f3-85bb-44d9-916a-1eb6575c22b2@linux.dev>
Date: Fri, 1 Jan 2027 17:16:59 +0800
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
Subject: Re: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
To: James Carlson <carlsonj@workingcode.com>, james@jamessawyer.co.uk,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
 <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
 <a13e39a9-00ac-4cc7-aecb-69e5dbdd22e9@workingcode.com>
Content-Language: en-US
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <a13e39a9-00ac-4cc7-aecb-69e5dbdd22e9@workingcode.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 1/1/2027 3:07 AM, James Carlson wrote:
> On 12/30/26 4:09 AM, Qingfang Deng wrote:
>>>   drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
>>>   1 file changed, 16 insertions(+)
>>
>> I don't think PPP Multilink has any active Linux users these days, as 
>> it was designed for slow serial links, not for modern networks.
>>
>> Given that it's outdated, unmaintained, and flawed, I'll consider 
>> removing it sometime later.
> 
> I'd agree with that. Though it's designed in a fairly general-purpose 
> way, the big motivator for multilink PPP was ISDN. The residential 
> version of ISDN ("Basic Rate ISDN" - BRI) had two 64kbps synchronous 
> channels that were just about perfect for multilink.
> 
> It's technically possible to do multilink PPP using other serial 
> connections, but it comes with issues that make it less advantageous. In 
> particular, any variance in delay between the links gets magnified by 
> reassembly and avoidance of reordering, which means that if you have 
> typical error-correcting modems in the way, it won't be pretty.
> 
> Given that ISDN carrying PPP (sync HDLC, V.120, V.110) has pretty much 
> run its course almost everywhere in the world -- I think plain old dial- 
> up is more common at this point -- I'd be surprised if anyone needs it 
> except for a very niche application. And even then, you might well be 
> better off with good OS support for parallel links at the network (IP) 
> layer rather than down in the data-link layer.
> 
> It had a good run.

Thank you for the information. The Linux ISDN subsystem was removed on 
Linux 7.1, which gives us a good reason to remove multilink PPP too.

Best regards,
Qingfang
