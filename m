Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994985;
	b=bwp/s1K1vES5kQlnzPL9WAZ++YFuUAMp+zun2tN0GXF2dMT5p5xbG2aM3x8VFXdz4oND
	 LXCWYP7WBjfEqKEXxufCDzU1y8llUdBJC4EdoHVbyT7ZjLAsNOIc6DsFsSvnBJWgiPkbC
	 n9xHZR+NRraA4ZcqMR1pCqRhId8OIq4Z7ClmT8PYEaewrK07AemYeXZB0hVzpb7HEtdX7
	 wn542spKBS/aQk5fz3LW0uiYU4ZhsP5Q4X/3ESV9GI2n6grArvW2Oyt5FEoxC/THokDSP
	 K7WZLohlQHI8mBrLift7Wt0HT244/7UZZ/hHDpSWeCoUFSJT6ePaS/4XzXo3Cx/9qMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
	b=F3qzGC80krDShbBiUz3/EM6MN1HwPls8Z9kPhnoo4gU8Q/SoetvHUSASfPZ1ahw50zdR
	 hBTz/WdjxXhrNxoUO8ftIjtGy9pHOrgPmZ4slHl48NbiBRN08+p3wLKJIqvPVzJ2IiBOC
	 vzvoBqknu+v5j//wbhyFAsjLcxh9697IYW2UKnzMSHO17Lb55jYGFy9FS98QmqtP7YwZg
	 aLsBPT5SXOEp8cYBc2ErOEYLqjUfOstVigh7sk6GOSuCrsCmsaTUWdaSuMXjlpH0a/JOu
	 UGA798/pU9iYKr3f7p9P9/SDAIUkrE8E8GCItZERxV2LSK2eiw1Cj7gMRqIzAVEfABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132D8606A338
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132D8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0082525edso8423651fa.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994983; x=1797599783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=HHYcmtmTgpEDukEIikdE+sUMpYzybsqMVwtClhrMYbVZ+f5LpPL1b7QHYaJb7prUUY
         F48gqgyWuB41qIEXnaGpa+ePuhH9i9QfwuVRQ64nTwAEV6hRe2WmBnB1XrqrIpWo212x
         +YwxAIGkVVT15gZPFVEsd5J0JxdOGcemZ8O+SF849jvtiavRMNJVk9ahk5QkK+UElQER
         CWTGEaKo68HhKiUA0K4Xj7L9E/xrSTdlzy1fR9OYCPrHRjrwxccRscEeS5VcQwqby0tY
         UNkNDeHXy8VHLm4cehn1OC6QoZlZ1iWY0rtpSz/Tw97hdSCeaAq/Jjr5Am6Mgr5NxTUO
         j8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994983; x=1797599783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=v8nPckjOsh6fw3jyt3Y+kFSmA9CVNGTZ65P5NNbtRTJhJ5IlIRldVxL4rjgjbS4eK0
         wn4ywixlSz39yqh526oQn6/tJFsOflKGh62h9eYU9x8emo7fzsBK6wJgX0MgTxqI1/Qh
         rYTmHNSJGVDmsVX0JkMbnVaDpcZYn/6wSdMw53U9nc5/n7uE3hUVu0aZ+uDPqblHDFCF
         t0bKjnau5oVwzg+IgFiHeIIUQkj+sBzp/Uk6Q+CaL+LORfDZlmnqwtIdQmV1zgOiYVrf
         +efXNxiXBAupbB6bOLRUrldYklrZ/R/RZfUNow30eLhOH7UNuFJp46a2ZP87r1MKI+Fw
         FUaw==
X-Forwarded-Encrypted: i=1; AL+hErGf2RUOU08iVY5UromvAE9JSIkztrgAbsFp1NW2iiOvflhKygJL6Ql0Nv6L7bAAOISmzT8tgoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy/FNyVEZ/jjLg5cNBs1lNyfRNsV2H4vLJ8bIEaqP3djyicvr0
	fzgBqiw+iKnhPBnByhEcL3OxrgcOvWaPVJS8pHJdplmG8run62lm6BIo
X-Gm-Gg: AZFdTZcIjlXHa2XO+phmuZCkfbrVsNQ9RqPqfC0KAnJSC3WA4ZF2boOyc4t+ZNm5sMk
	W7ihU/AMNSNQ/nMaq5fZDro81fLPgYyf1qqnrlQTC550z/mhozwp2o4jRQGCBR5i3zMTucFXtRo
	NSCsq9+PqFlZ4eoDgXcebndHirMAvu2rtKqS5pxD84qQU0ecxZrihhErepDlEQRskYXfVfX++jX
	HVFqqYPXkRTVOXPOdTthCgP1h9PCAS6PD2tzizxqLuPQiDBCHHUsjYE8/VkvPQklzOG0G4Aenx9
	T11uVaYaRssgK/+OgJ6rfJgDuCh1F1KG9Fipi2fCZ69fCKhZIjyKlPLUIid9F2WKQTxWZb2jPLu
	BJ7aQQUPJNQQ9mHGQHuv48BeFVOkd5968BSVb64Ns+YKtQvYmsA7i+HaK1vpaKOrAjXfWlcX0AH
	PBfQgPjFTGBhlKSG38zHnew3hNnXgmSVt8SlLdtO6t0KXUpLZS1WswAmuksAQ6nJurovy01R4aE
	CrHiaOMeyzHYV+leNrt/AJ8AI63ML8YKTB1CkrlXEeccGZVO7IAjKHT4etNvWWR3wpctDiUvM+R
	ti6t2jNhDb8FNDFk0to3LTB1C0+8edSqRyVGDHWR0qUoQOX0fHwScTWcibCo09h/rMf298f255T
	CyNwdZBMX3lA0t1dTvMT/u/HtTk8puZ5mrnTjBf++R7XXJUsXrQf3CcrJS5EBbltF4SkInSzJ2K
	bYC4eoj6rXqS/jtDFMFZqQk1RQRBdkdQBHNYYEWmNvV5VPLQ==
X-Received: by 2002:a05:6512:b9e:b0:5c3:94a3:883c with SMTP id 2adb3069b0e04-5c5054a1382mr699421e87.4.1796994983100;
        Fri, 11 Dec 2026 05:16:23 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a20511sm543388e87.41.2026.12.11.05.16.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
Date: Fri, 11 Dec 2026 13:16:20 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Jens Axboe <axboe@kernel.dk>, Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 17:29, Jens Axboe wrote:
> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>> Hi Jens, Pavel,
>>
>> A gentle ping on this patch. Is there any additional testing or info I
>> can give to help with the review?
> 
> Queued up now! Fixes looked wrong to me, I changed it to:
> 
> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

Let's not change user behaviour without properly assessing it first,
please. It doesn't fix 825f2764919f, the very same commit explicitly
says that it's a user's responsibility to kick the queue.

Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
enhancement? I had plans to improve NODEV, but for now it's a testing
feature, and it's better to avoid changing it in a way that might
complicate optimisations for the zero-copy path. I'm not strictly
against the change, but I wonder what's your use case or issue.

-- 
Pavel Begunkov

