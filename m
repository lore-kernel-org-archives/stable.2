Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208186;
	b=HPos8zjfk5jLEBrIo6u/MimOQBaSa7omzaXkK3b3iuHVGHDqAXDTFyyVCP5UPSz56+Ir
	 +h9LyeiHRgTf2UZTJPvvsUaeKxWqpaZurCh5IY7b2+5MiX6FIRl6WnCym3eOmpiM/x+bz
	 YRRqbuMbIcpqJqqJ5EMYzXe2UVML64fIKFOuJb1sZQPj5DsoP+S8x2+qz1mIlQ9ab7+20
	 +l8WFgoH3DStjJznRzg/Vb+iIMF2z0NCWwwMlmt26n6Ct/5dPhyElRUH7TD/QxBWyFS4W
	 j6wY/3Wh6k8MOcoAs8q29hscQ6FSn8LRtJseuiyHkR2BOAoAcukJK9drPN6h/P12foA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208186;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZPRYrD4UzDflPqwa1aZnhj7QsYTrQ/jhkJuc5CMjWLA=;
	b=3OtTj2g6F6aOt0AfZ6+Fx/YFic6OB3QaIZrjcwnX0ib5bJapItxwvtpLrnEy6hMkQYQk
	 jVQW93PtfCcNLFppsrEhTKBjUVrohHSVwOugju54wHGGhpLUSN1XEgPo9iTqqwQwV5q4t
	 5HC9Ydqkl4RnZQR+vSt8+HPh65dWqpdV+Ug8rCOoCR/Bs2kzqfWsXLCMZpcBuVKFqWXLv
	 Scub07saIUr11rWAKyU+yMLh0iyxNDzZKu8iOB1hcFrxgSibNyZx2n+TgECaYZJYxOJsg
	 Ye0Bq0/IIXulvrJ4qt3mB+6ukhd5uV/uDLOXwZz1SlCCgJ3y+OzILwO8tjAse+pH9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik5ASWLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4135606A330;
	Wed,  2 Dec 2026 10:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik5ASWLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90CCE1F000C1;
	Wed,  2 Dec 2026 10:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208186;
	bh=ZPRYrD4UzDflPqwa1aZnhj7QsYTrQ/jhkJuc5CMjWLA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=ik5ASWLjaHSKKS1TcPU0H9VA9Y5G3DKlK3Utl93DSQfcD0Ok7VpZPsOZ9aTwrm2jk
	 Ifo+qANKssMm+b7u7UVmw074tV6xyk2kIKphhR2sU9sAQtKQHyTmH16JUc+tdmA04m
	 DipjTIyJLsW9A0Uqk+Si7TvbYnLzKaIpn8nK5/OItzrcZOLVJFGIAe0o9gW6W1TGC/
	 MV/1btZiTV10/EzhhYqHnN9cCQDzB4AKrvS4k6YND/BUKMakIaVDCd0M0FM/HSWFti
	 lh3J7NPqi+Rc7kvETIIpiemViB+JZI3Obee3+UJv1LD93rcnr7gNfaLveaZujvRZf3
	 6WBSabwwOtIKQ==
Message-ID: <5865860c-2347-4341-8f1b-ff9c38e9a9a0@kernel.org>
Date: Wed, 2 Dec 2026 11:43:02 +0100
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
Subject: Re: [PATCH 1/6] w1: Free slave structure in w1_slave_release()
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lee Jones <lee@kernel.org>, Evgeniy Polyakov <zbr@ioremap.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Fries <David@Fries.net>, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <cover.1796204137.git.lee@kernel.org>
 <04fc999ac2352c9b97aaa284983a2a44bd0c12e4.1796204137.git.lee@kernel.org>
 <9c529882-3686-4177-8eca-d76dcc338389@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <9c529882-3686-4177-8eca-d76dcc338389@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 11:38, Krzysztof Kozlowski wrote:
> On 02/12/2026 10:36, Lee Jones wrote:
>> w1_unref_slave() calls kfree(sl) immediately after device_unregister(),
>> violating the driver model lifetime rules.  If another thread holds a
>> reference on sl->dev (such as via sysfs or device iteration), the
>> embedded struct device is freed while still in use, causing a
>> use-after-free when w1_slave_release() later runs.  Similarly,
>> __w1_attach_slave_device() calls put_device(&sl->dev) on registration
>> failure, so freeing sl in w1_slave_release() means
>> w1_attach_slave_device() must not touch or free sl afterwards.
>>
>> Move kfree(sl) and the final atomic_dec(&master->refcnt) into
>> w1_slave_release() so both the slave and its master remain valid until
>> the final device reference is released.  Adjust w1_unref_slave() to
>> decrement dev->refcnt only when refcnt remains non-zero, and update the
>> error path in w1_attach_slave_device() accordingly.
>>
>> Fixes: 9fcbbac5ded4 ("w1: process w1 netlink commands in w1_process thread")
>> Closes: https://sashiko.dev/#/bug/linux-8d066669-dde3-4c3f-a842-12383edebc99
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Lee Jones <lee@kernel.org>
>> ---
> 
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 

This also looks like:
https://patch.msgid.link/20261119-w1-slave-release-v1-0-c2948c825d08@gmail.com

but I was hesitant to take above.

Best regards,
Krzysztof
