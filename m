Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208858;
	b=QDgjNpL7W6IAHl+G7JLsV5c/tO288eTYj1cjMBzKal6avzpCCWtzLRiKE2yL/i6TEuyE
	 vU0KXqBJnUKSV/kzCQCcnMwHV1O8FQ0McMI2VIi5yTeIaB395L6xfV0NvlggtmJoN0RDX
	 HioqeglbjBmvvGhD1OI5uIOlZP9B5+5cOxDFACLGKnIUMwCWEtR8NDoIT1gSAfgkilBYA
	 GFgfhkoqscIuAQM3dllidkFWxJVyRwVlQKSEUtB1JcMXRljj7Uu4d70NxsnSIqyc2+E0T
	 x62D7BZvabKxDhOZICUASA4xe0R4c8DCf7m5S+gpbQFbYnvioptrFRxR5XR2pf8G4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208858;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fs9yt+Ae8SkV6ja0W8/L95dmoijbvn+6biSS/nZiWiM=;
	b=5GMFudyf/u0w8/SFXZVrcMbqAmo+k4bcg1CaaQJi57FFGI4UDrDkHQLff4vTbidGxlcz
	 pwuZDxEGyK7IWPvD+tKzhOUo9J1u1e4KdPZQ7WmvI8FnC+yDKipgRHujIJJZXiq/v9zda
	 ZwgrKDOr6ca7xBQmY/kfylDKiJNgqTrEaUA2Lrgbj+pAs+SZ+0ur/r6dX0lGLjGzNPiIM
	 ZKJQ1Do4LMgBOpYgntmC1ekcs/llQY3AII/wvptwUCOqbcroIvUq4Ja0svO+mnf+n4TlD
	 tYLD6z7Y00A8n5T644L7n4F0Rk93oq+4PJ/8GXEf+I1oGS6j4JNNtesclEifFt6AJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml6GfllN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35B5606A31A;
	Wed,  2 Dec 2026 10:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml6GfllN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBD71F0089A;
	Wed,  2 Dec 2026 10:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208857;
	bh=Fs9yt+Ae8SkV6ja0W8/L95dmoijbvn+6biSS/nZiWiM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ml6GfllNFz4EhyPixljaA8MSJ77f92/QTuExfNqAz1+doJR3cYNMUWPvLmWF8APbH
	 hetFk5bXJSH4yX1lfc4RsRz1T/6nEO9FUAxv59ZICsiAf8Ye5OhshGhMZKfUis2v9l
	 bdFzfk4zCaEfYr8COxqPdhdCiRoRqEoZc06HSPbLyQ3eZeojL4Y4jltGzY62lH5Hjj
	 8sfet+FIN440o0vNfKs3mkNqusLEH/T814Uz2EcwHqf5Wbd6pJ2X9PhHm9/bdAm1oR
	 HGy+9XmWKB2qwS8B1ecydJRfB9+tlRcwSq5oOEP6gf6NbP2j2wI9vlRV9CMJ2RMMXj
	 +sCn57GZo6BfA==
Message-ID: <9d9577f3-a463-4fc9-98c5-cfec8e32ccdc@kernel.org>
Date: Wed, 2 Dec 2026 11:54:13 +0100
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
Subject: Re: [PATCH 3/6] w1: Return actual bytes read from w1_read_block() and
 rw_read()
To: Lee Jones <lee@kernel.org>, Evgeniy Polyakov <zbr@ioremap.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <cover.1796204137.git.lee@kernel.org>
 <cdafe0234e4cdb03ea28f75efd565fedd29d6cab.1796204137.git.lee@kernel.org>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <cdafe0234e4cdb03ea28f75efd565fedd29d6cab.1796204137.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 10:36, Lee Jones wrote:
> rw_read() discards the return value of w1_read_block() and always
> returns the requested count.  When a bus master's read_block callback
> fails (for instance ds9490r_read_block() returning 0 on a USB error or
> allocation failure), buf is left untouched and rw_read() exposes up to
> PAGE_SIZE bytes of uninitialised kernel heap memory to userspace.  In
> addition, w1_bus_master::read_block, w1_read_block(), and
> ds9490r_read_block() return u8, which truncates counts of 256 bytes or
> more (such as a PAGE_SIZE read).
> 
> Widen the return type of read_block, w1_read_block(), and
> ds9490r_read_block() from u8 to int, return 0 in w1_read_block() when
> len is non-positive, and return the byte count from w1_read_block() in
> rw_read().
> 
> Fixes: f522d2396138 ("[PATCH] w1: Added default generic read/write operations.")
> Closes: https://sashiko.dev/#/bug/linux-ea892b13-33ef-4375-ae35-db4cafb332c0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof
