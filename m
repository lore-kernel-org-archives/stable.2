Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.78.21.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744048;
	b=nc/b+bm9VyYirZ6TIkIf7fOyfokcbVN46J7kbczxzHNWijmfTT23sT2rPpbZcoVWLcg9
	 GjvvwO8IzFS77Fjz5VK3Ku7VXjVXQmYjSzaW0WgTOW+dckJWJdC2hJC9BMVQCBLtaxdm6
	 vEXGU39uT7TLZn3GKWBBSJPGcYanKP7o3bMpvLD3A9CzxoUdj1f2Bq6+7b64gJKb7vJOm
	 QYhxsmTH++VBz856dXqnZMNO8xm+jxif2b4LLIeAkS78wuUPyyrjXAmW8OC/2bxU6NydT
	 lTLUJ7thJ3X18JbTzS3J2zmtXQzI6Yr0vPmD5jCqElmACYVpq4qTnMeLRzHVxX31DIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744048;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=96n8m8VX2rGab2vu1cAsnLQF7NGCVBURZ1bkAhROtMk=;
	b=0w9XwSCLhKFgExR1TaFxbPO4GRz9JjFIatAAn69YwL7H1ecmO3BLKFVzPOoMmpMkEVNC
	 kAz/pnmVGUGh4DQ+LBriFpHAy6eLd0qGN0rhauIjY6tqZfV0bTXKYM7t4PjNPx4opAwEt
	 Cu8qgP0wWg1Jerj4vxAquZo9gjZK3iBJcyUOcCFrMOe3i35Qh6WRdmynSlnX1WnDS2L38
	 usXjDde7rUvfXr3a1pISO/TvQnrg9UwMvbV1hKilsW1XAv3H/w8Y+bCMhuEPphPRwqbje
	 0b7MlUgM7wqSwbr0+PguEp8GInGUFSsKQAWVwZ3MpnXl+DICLG1Kdy5Rz5E3x2S7wyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=workingcode.com;
	spf=pass smtp.mailfrom=workingcode.com;
	arc=none smtp.remote-ip=50.78.21.49
Received: from carlson.workingcode.com (carlson.workingcode.com [50.78.21.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB7C606A31F;
	Thu, 31 Dec 2026 19:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=workingcode.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=workingcode.com
Received: from [192.168.254.12] (ryzen.workingcode.com [192.168.254.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by carlson.workingcode.com (Postfix) with ESMTPSA id 827DF1E201C0;
	Thu, 31 Dec 2026 14:07:20 -0500 (EST)
Message-ID: <a13e39a9-00ac-4cc7-aecb-69e5dbdd22e9@workingcode.com>
Date: Thu, 31 Dec 2026 14:07:20 -0500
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
To: Qingfang Deng <qingfang.deng@linux.dev>, james@jamessawyer.co.uk,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
 <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
Content-Language: en-US
From: James Carlson <carlsonj@workingcode.com>
In-Reply-To: <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/30/26 4:09 AM, Qingfang Deng wrote:
>>   drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
>>   1 file changed, 16 insertions(+)
> 
> I don't think PPP Multilink has any active Linux users these days, as it 
> was designed for slow serial links, not for modern networks.
> 
> Given that it's outdated, unmaintained, and flawed, I'll consider 
> removing it sometime later.

I'd agree with that. Though it's designed in a fairly general-purpose 
way, the big motivator for multilink PPP was ISDN. The residential 
version of ISDN ("Basic Rate ISDN" - BRI) had two 64kbps synchronous 
channels that were just about perfect for multilink.

It's technically possible to do multilink PPP using other serial 
connections, but it comes with issues that make it less advantageous. In 
particular, any variance in delay between the links gets magnified by 
reassembly and avoidance of reordering, which means that if you have 
typical error-correcting modems in the way, it won't be pretty.

Given that ISDN carrying PPP (sync HDLC, V.120, V.110) has pretty much 
run its course almost everywhere in the world -- I think plain old 
dial-up is more common at this point -- I'd be surprised if anyone needs 
it except for a very niche application. And even then, you might well be 
better off with good OS support for parallel links at the network (IP) 
layer rather than down in the data-link layer.

It had a good run.

-- 
James Carlson     42.703N 71.076W FN42lq08    <carlsonj@workingcode.com>
