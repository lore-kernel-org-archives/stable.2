Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815017;
	b=yTHF8POIWt75eOYbzBmuey/7syEI2UctDjSWZssxCyGkdoSUn9+06+2q67G2JuMfo19X
	 hOAfCsXePXRN8MRcdXC8ftF8PKExPfchwKI9vsnsursX7xJVeS6B5Q5/PR6aYjmfqS8n0
	 Cl2pK5IvrMwGAezCF25rAzzblT5lJfqd2AcGUvquN46x+9xZXdtA+ddU/WyFT/ASBLVUI
	 5pJpkVmdWyl169uT7QlInmBbLmDyUFQ0snpKpmdJdcN1/WHOIF80Z53zZE2VM0GtRqEub
	 tbTqGUV9OTLzdaQp/aapnuClz4nqsczCEgirRB3gQi8NvCPRh0A0kRz2mARlfWPZUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I+VOj1+UeFOvwOv1ZfTiDxcXHEenyI7L02zDYe1F+UY=;
	b=RFGyYmbU8q7gORMwZGV+s0JE5pG8Co0q2UgkQ9vf9ylC6f0An6O0ZgA3GFosELMcqf5K
	 Np6gVewfxWNtlShMA6YK02pfzyjS7+1R0AqLkPTIUGlBbaLz5IMKhmP8t5Kfs+5OUg5W6
	 Dp+gDcU5xEFmL7QT9tB+vPZneM+iNW78wdhsBE1ChhU9rHbsYTl74LVDRjnYO6bcdgR2L
	 Hsy2BR5D0yafa/vx6Wn1Pdrrihjfpc2jcmIG9Sygw48Gg3wpftrUhvCv7YWdIvRpVolO6
	 guG557nBCmfSeqXib4BIAkO0t8ikbzi2Ihl6lHbvhmxyiDcd9nUIC0o54K/52gbpbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Gtnxy/pD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1691C606A68F;
	Fri,  1 Jan 2027 14:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gtnxy/pD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E9E1F000E6;
	Fri,  1 Jan 2027 14:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798815016;
	bh=I+VOj1+UeFOvwOv1ZfTiDxcXHEenyI7L02zDYe1F+UY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gtnxy/pDmhBRVdkPLweTYUnUyqbDjejohJpHv5dzy+FS0vxqtU2Lcexr/4Lj3BwxD
	 HQPQsFA3baWJqYX+xR9r24dApjli1RDKWTNrSz5zd7GYieh4SpVGd5T2TkMFPURcN1
	 iwBk6uL1INv2oxzg6tbs8I8eQzIp9vU9tkfxXBjs=
Date: Fri, 1 Jan 2027 15:44:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Constantino <brainlessvibecoding@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Wenhua Lin <Wenhua.Lin@unisoc.com>, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] gpio: pmic-eic-sprd: fix interrupts of EICs 8 to 15
Message-ID: <2027010150-spray-trickily-b95c@gregkh>
References: <20270101143316.970881-1-brainlessvibecoding@gmail.com>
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
In-Reply-To: <20270101143316.970881-1-brainlessvibecoding@gmail.com>

On Fri, Jan 01, 2027 at 03:33:16PM +0100, Constantino wrote:
> The cached IEV, IE and TRIG values hold one bit per EIC, but the cache
> is a u8 and the controller has 16 EICs. The bits of EICs 8 to 15 are
> lost, and their interrupts are never enabled. On the SP9860G board these
> are the volume-up key and the battery detection.
> 
> Make the cache a u16.
> 
> Fixes: 0f57b21300c8 ("gpio: pmic-eic-sprd: Configure the bit corresponding to the EIC through offset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Constantino <brainlessvibecoding@gmail.com>
> ---
> Tested in QEMU with the keys of the SP9860G and emulated PMIC registers,
> and on a Nokia C01 Plus (SC2721, 7.2.9, out-of-tree 32-bit port): the
> volume-up key on EIC 10 works only with the patch. Not tested on an
> SC2731.
> 
> Found, fixed and described with an AI coding assistant.

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
