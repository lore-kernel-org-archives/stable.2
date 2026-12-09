Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.181.117.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810236;
	b=3hBA/bFNTaAmp12IjSP4lwKLUX7pZwFdWPJ265nPgooupmOzUSkJXbyowAAzTByAgQ/x
	 g2RxPkUdaRZ0wfBPeyLmHB1bB+4nbbDJvaekMbY9I+OFiot3p0TnN5FaQxUy5eCpvLsfb
	 gIWSMBN8glF/C2vzUakP5bViqfovEfT2bpcOikeeCAXQFqq/nZvWKWHveMivH8Kr2Ylgz
	 12SDwDizD5dL181Zc+bpKTVqHD6vEm7PsOO+eYJAB2bwflSOjNDd1Cmm6pvpB6SDxOtxQ
	 3g2gRswttHVmVI3kVzAFZOr+4TT4wBpbGHGMGXh00KkKpfyEPe8ZttkR4iKEkmQSKQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810236;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EsetResult:X-EsetId;
	bh=e7WZYe2iuNbBn7ufzZ/xx3p3vvVHPjuojloRuE98ock=;
	b=4XAbfNeVcYXS/WU4w+q9zsBukd/M1s14v68Cv9yik0iiG1gid+nLPCWjhmZxXbOlQX9T
	 kLOCV4R5VTQHI3itIVRr+B+8Uu4gvkGvaWtfDe+2tfX+zcWdc+CTmW9FGrAuqpGbCQGbJ
	 /EnMCZ6vb/JwO6qUm+oBmL20GSRyXeum3Pk7orF418W8nfgb1lV2YFjRRDh2gGCcrrTSg
	 Eux2D7zoEiB1IPSbnU+B0mLwmSUvEOW6iEIH/P0THxL0urd9Fm0wkdwp/bM8mqNuLRgLw
	 7oAG87MwtqkitotATZ/KKpAJWztWwXJsh5JaSHn0bdRqIrfJVOu0pKJoOaCbBFROfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=actia.se;
	spf=pass smtp.mailfrom=actia.se;
	arc=none smtp.remote-ip=212.181.117.226
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E99606A31D;
	Wed,  9 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=actia.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=actia.se
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:57:07 +0100
Message-ID: <e0f70952-596b-4317-b31e-94f0055eb441@actia.se>
Date: Wed, 9 Dec 2026 10:57:07 +0100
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
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
To: Shuah Khan <skhan@linuxfoundation.org>, John Ernberg <j@j-ernberg.se>,
	Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nobuo Iwata
	<nobuo.iwata@fujixerox.co.jp>, <linux-usb@vger.kernel.org>,
	<stable@vger.kernel.org>, Wiliam Puranen <wiliam.puranen@actia.se>, "Michael
 Grzeschik" <grzeschik@puzzle.ch>
References: <20261208212209.3537871-1-j@j-ernberg.se>
 <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
Content-Language: en-US
From: John Ernberg <john.ernberg@actia.se>
In-Reply-To: <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B637066

Hi Shuah,

On 08/12/2026 22:38, Shuah Khan wrote:
> On 12/8/26 14:22, John Ernberg wrote:
>> From: John Ernberg <john.ernberg@actia.se>
>>
>> From: Wiliam Puranen <wiliam.puranen@actia.se>
>>
>> The work queue used by usbip is not pinned to a specific context.
>>
>> When usbip_in_eh() evaluates if the call comes from the event handler
>> it doesn't actually check if the call comes from the event handler but
>> if the call comes from the same context as the event handler was first
>> called from.
>>
>> This can result in "sticky" devices on the client side, due to the
>> teardown path in stub_disconnect() being lied to, and thus skipping
>> the teardown when it shouldn't, or vice versa.
>>
>> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
>> Cc: stable@vger.kernel.org # v4.6+
>> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
>> Signed-off-by: John Ernberg <john.ernberg@actia.se>
>> Signed-off-by: John Ernberg <j@j-ernberg.se>
>> Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>
>>
>> ---
>>
>> Fixes an issue we've seen in our CI where USB devices remain in the 
>> client
>> after the server side has been suspended, even after the USB device 
>> having
>> been removed from the server.
>>
>> AI was used to help us track down the issue and fix drafting. All 
>> testing,
>> verification, and final patch was done by humans.
> 
> Did you test for regressions if any in a normal use-cases or was the 
> testing
> specific to the issue when the server side was suspended?
> 

I asked Wiliam who did most of the work on this patch (he can't send 
plain-text e-mail yet).

We've extensively tested the device removal path before and after fix 
and have not noticed any negative side-effects from this patch.

We've also not seen any negative side-effects in normal runtime in our 
systems since we introduced this patch internally in June/July.

Best regards // John Ernberg

