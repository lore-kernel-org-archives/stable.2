Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.232.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003164;
	b=G2G7W4aQUjN1GYQP/YaCqml9119JNu08pMeZhurCCgSgB/d6ALWPArYpPfL9PmKdD5kR
	 DB2b/V9mvoNCr86Xtq7vxWuyQgTAHq/1Y2dtQbE32b/O9eL8+nIjGi5OlMzGgjX21er8/
	 N4ZiKGygoBhh/5XqIUZziFW9ZWiaafGp/W7wAWU7Tad5mKVRoVkI2ABGjWUm/FVuq4Cr9
	 zktb+7nTPIpKZcpENeW7rA/7Kc0eDp7FlLCeguX/iJp4dE/MujJ/Awtn2JRHGED8NtvLA
	 tQl6jN+3hlXlhTJrEvQ5JlTT6UTq9XtvARsOgwDWl+8H5eCyaeWEGDA+h7mJG2TOTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003164;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:
	 X-Enigmail-Draft-Status:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uOnlWTCsrNeuIeuhZCgfVGoY7Iut8VYqMtqspVLkJgE=;
	b=UkmDGMrZ0e+NZ7/Q8klDrfClGUe4fOeVdw1vc0sEO68sYhEdkqCQ9q+1Y3Ug8/NOgEXX
	 jrMFZ0+06hNQXZ3ET6KIgE9IDnwo86A4V9odVPXcqW3sackp9hytYK/rsJBj7nLbm13Uf
	 CpGYxMgMoFED7ppuyQF9tHnSRyPYwaKx39cU6FuAu1tNzEjq+C5CXmyajnnh2uNKwg8Ok
	 6mbUEvGhu6ruHP9vwYoUde8tm/kTJ3tPevu63ehOgPKJTufkiJKWTMJOvSEJLcSXwwC8N
	 Ishil7asU5Y5P9MxpuTHLwH/SOheadV5/O5HU5Ey9dzfFTn7aPri9DltVBjEE/erQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enpas.org;
	spf=pass smtp.mailfrom=enpas.org;
	dkim=pass header.d=enpas.org header.i=@enpas.org header.a=rsa-sha256 header.s=mail header.b=OYjrF3mz;
	arc=none smtp.remote-ip=46.38.232.102
Received: from mail.enpas.org (lighthouse.enpas.org [46.38.232.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914AD606A31D;
	Fri, 11 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enpas.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enpas.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=enpas.org header.i=@enpas.org header.a=rsa-sha256 header.s=mail header.b=OYjrF3mz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=enpas.org; s=mail;
	t=1797003161; bh=uOnlWTCsrNeuIeuhZCgfVGoY7Iut8VYqMtqspVLkJgE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OYjrF3mzIyimQ6SkEXikQ+CUhkYLJsuADa3bUJBbfiOk+2U+y9bNkoBzxqTt9vEES
	 J5WT6hzfD0HXriU1SKJcyCuPaWLFhizJNvslHeETVthuXjmTBNUTthw820IdQE//Vg
	 ZjOTrIEnJsakYzyB+UZlPRFGtCnNRBnUub8FcZOmLypjApxryivDBjmuDXLzg4YZ3n
	 a3ASqPDjzXl0F3sSlAwqRziefExTcqUPxh4weB8jeD2G9HEvI9FDcLWV4A55F1iuLm
	 0CnpbCkHUI/RGLYpbXcbxj75vwhkXoTUkZC0s9Vb9wYClEkoQavBH7bxl7rU9xMvPT
	 +zPIabmX7T8Lg==
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by mail.enpas.org (Postfix) with ESMTPSA id F19E21052FC;
	Fri, 11 Dec 2026 15:32:37 +0000 (UTC)
Message-ID: <b51ec0cf-e56d-4e26-9f95-4cc558ccb2b1@enpas.org>
Date: Sat, 12 Dec 2026 00:32:34 +0900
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
Subject: Re: [PATCH 02/10] can: can327: Validate DLC and skip payload copy on
 RTR frames
Content-Language: en-US
To: Andy Shevchenko <andriy.shevchenko@intel.com>, Lee Jones <lee@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oliver Hartkopp <socketcan@hartkopp.net>,
 "N. van Kempen" <waltje@uwalt.nl.mugnet.org>, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211134857.3855305-1-lee@kernel.org>
 <20261211134857.3855305-3-lee@kernel.org>
 <axwNBH5cO91KjnaU@ashevche-desk.local>
From: Max Staudt <max@enpas.org>
X-Enigmail-Draft-Status: N11222
Autocrypt: addr=max@enpas.org; keydata=
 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
 1Nk4wgjdif6n69chAwuDQyOfWdz/dQ==
In-Reply-To: <axwNBH5cO91KjnaU@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 11:47 PM, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 01:47:45PM +0000, Lee Jones wrote:
>> -	for (i = 0; i < frame->len; i++) {
>> -		frame->data[i] =
>> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
>> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
>> +	if (!(frame->can_id & CAN_RTR_FLAG)) {
>> +		for (i = 0; i < frame->len; i++) {
>> +			frame->data[i] =
>> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
>> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
>> +		}
>>   	}
> 
> We have hex2bin() for this
> 
> 			... hex2bin(&frame->data[i], &elm->rxbuf[datastart + 3 * i], 1);
> 
> which also checks for the input correctness.

Okay, okay, you should go fill a lottery ticket, because after all these 
years, you've made me concede to hex2bin. You're far from the first to 
raise this, but maybe you can be the last :)


For the record, here's my previous explanation why I refused to use 
hex2bin(), for readability:

   https://lore.kernel.org/linux-can/20220317211822.7d74b49c.max@enpas.org/

I still think that calling hex2bin( , , 1) for every single byte of 
payload is unnecessary overhead, and it breaks with the code pattern of 
showing exactly how many ASCII bytes it looks at, because the "1" 
actually means that hex2bin parses 2 bytes. But if there was a clear 
comment saying that this parses *two* ASCII bytes, then I think that's okay.


Lee: Feel free to include this change in a v2 of your patch, and I'll 
review it. Please don't forget to add a comment that states clearly that 
hex2bin( , , 1) will consume two ASCII bytes received from the ELM327.


If you do this, then please don't touch any other uses of hex_to_bin(), 
only the payload parsing that Andy highlighted.


Max

