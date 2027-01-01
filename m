Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813581;
	b=o8iUbwnJXL6D3cUNbdNmAeFMBCGFSmHzJNRqvZ1IBouItQUJKhXWqOiP7hJXlX7aX2Pd
	 yfhBDuO5398fOObSkdkToC5ay8UgRkU98h7pq+HsHY/9T638UKaku3J+tVcP1cHXjk1pZ
	 7RGtF6OngUuVAU2S3Yv9giOx0WuVQrtdl9M1Z0PgHa3vgaKvUqlSUaoHaFOrJbjiybJlS
	 GZjT/Ab96GH9GQlLRXVMsH5Xa/3x1Jyr2NZ1TjolanDNGfZ2jdLT2GTgE8J48NaWjlmBk
	 09ghICwzwBWr2T8ude/k+cSwgTcVetHZ6OoSarp1lzXn3f2FO3OYSe3G1nwmOauiDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IE3h5g/nDT+1FRxCAoIdHA+A8RVwdzMmpKzp23G5v1I=;
	b=JPaxq8IUVQzv+6CnIQlfCXZrUyq8N/0ota7TpBaswrVzDk0qSd6/H2n87+xe5VeyaYmV
	 tC3zO5r2vQ7nyvkYUeit8MO/Co5U4AV2eGv59MN3y0XPf+99SBLC5plLnWJ8zItaLd9jJ
	 ZqoxbneWgcVaAFj7Cr09gGudHInQSqO/sCHJSdbHldxfl1iak1gZ4O6/JXLTqHUPL9ZXd
	 i1xlEroOC4QBhWsmQvZmyEnH6LHAAs+MTiELZHusve+zjrIR5+cmqe7UHJdW979rn4Tll
	 OLkAbolJATEbgGq0lMg4J7xeJlAYXh+nwQE1Gwf5a+4ay3kmSiiJitb0wKV8nXief+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mFE8Kjrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B05606A68B
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mFE8Kjrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965201F000CA;
	Fri,  1 Jan 2027 14:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798813581;
	bh=IE3h5g/nDT+1FRxCAoIdHA+A8RVwdzMmpKzp23G5v1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mFE8KjrzoNDjRw9Q4iGd8UdQDO2gjs2pQl1v/YpTKUAPSXFiY3h77TLyEB3Uwf2rd
	 8GA1TeSkYqaQ9rErIVUAeKQp/eAhKHOuInz/uAO5sYeh7KjF3MDN0h9KZ/L1lKtL6s
	 TMxvwVo++aNce5YhIMwhav1Ntggn404pEUYbpoQM=
Date: Fri, 1 Jan 2027 15:23:27 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: iNJiR_ <sasaspicin0@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: [stable request] ftrace: backport 976c208caaf2 to 7.4.y
Message-ID: <2027010143-onslaught-emotion-c2c6@gregkh>
References: <CAAoS0mBcXiKU32UZUjNFZiipxTeQ57tx0t0hqop518UsY2hCag@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAoS0mBcXiKU32UZUjNFZiipxTeQ57tx0t0hqop518UsY2hCag@mail.gmail.com>

On Fri, Jan 01, 2027 at 05:40:14AM -0800, iNJiR_ wrote:
> Hi,
> 
> Could you please consider backporting commit
> 976c208caaf22187bb19c0efbccc73da86961584 to 7.4.y?
> 
> The patch applies cleanly to vanilla 7.4. In my KVM tests,
> median AMDGPU module insertion time dropped from 2.774 s
> to 0.242 s over six boots per build.
> 
> On my ASUS Vivobook with AMD Rembrandt, an adapted backport
> to 7.3.9-arch1 reduced Linux boot time from 9.6 to 6.8 s.

If you want this new feature, why not just use the 7.4.y kernel tree
instead?  Loading modules is not a "performance" thing that a normal
workload hits :)

thanks,

greg k-h
