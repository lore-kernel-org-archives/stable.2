Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539290;
	b=dA6oDPPFzZpIOUYwlm+jqBAYE2m29XhavEqZUSlRCalbeJQa+Sw/ijZY7S67gqxLhRih
	 sIC1s6U5vF82YNWkiR5hfErylgrsHxHyDEwVvokTrzh3xCWuJbrMUFUClJ3Ctii7d8Q25
	 BNUWumySTJ0MdIIzOxFe9yyR5JiPwUabc/5V5wEZJ8SscdJUs1PsxKT2ajsHRenPGigel
	 hovH3bJqwc8HwSEEsOmb6OP0NngZ2jpQjY3+TjOaRMk6RmZCHQ1MJ1KURgRlFqrptTCcM
	 ne+NIVe5e1pRL1GCed933MMm0n+BEUub7+JFs8TLXOTSLRGIk5qQzA9I01uKsOQrOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=H0/A1/6HpuyMGvr+1R3pbYTWg8ICZYcoQztUoPKfdn0=;
	b=KAZeZ8YVGSQ49M84OyQn99nNtmxP8p6KE9ZwzF6ZjC2xxT++52u8TOWgWRHE0aOcUuRb
	 Kt1RW45QY5uLzaPFa+7nZ2aVn7zgy8I3d1Cf9knuqVZx41SYcn/0DzO5CAViaOkr6DjyG
	 1lYhRLK5YIRrm97FkHOi4uoU1vSECVEJROah2DrjmWl0SDHnMyYVyj0uXMaa2NO/7VK23
	 zShYFzzu6gDv1Q0gF88qnDCvjgjkG+aJKUS+c23A+PXcu7EWAO4wMI3MUc9saPc/Kq/nA
	 9sF8F+Zs2Qj0BtKFt8wG//w4+sSARZjIj8RPKwXk5ITOg/YG31qQ8mlpWFnO3YGGbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWlJIvKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C11606A31F;
	Tue, 29 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWlJIvKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4277E1F000D9;
	Tue, 29 Dec 2026 10:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798539289;
	bh=H0/A1/6HpuyMGvr+1R3pbYTWg8ICZYcoQztUoPKfdn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IWlJIvKA7q8j8y1TJPUT6Xb7IucC/1jr3dlN+/ys31FGapA1VTlSqG8wCNJ+fXin8
	 SCRFxUWLWTcaK0Kdnp++oEGFDjib+1AvjuHCtS4s8bQhFQjk1Ju3BJo3vdQsNKoA7k
	 54wgq0NTeEH8Eot6gGgkD8dOec1H4f1fspsv/xmM=
Date: Tue, 29 Dec 2026 11:15:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Saranya R <saranya.r@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
Message-ID: <2026122912-gradually-unknown-f726@gregkh>
References: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
 <20261228100827.1165696-1-saranya.r@oss.qualcomm.com>
 <2026122850-placard-wreath-eaad@gregkh>
 <CAAw7ZUfpnX+uoxP463bdipKGsPjypyn0FqdF+ZLPav-Ktco2_g@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAw7ZUfpnX+uoxP463bdipKGsPjypyn0FqdF+ZLPav-Ktco2_g@mail.gmail.com>

On Tue, Dec 29, 2026 at 02:37:00PM +0530, Saranya R wrote:
> On Mon, Dec 28, 2026 at 4:21 PM Greg KH <gregkh@linuxfoundation.org> wrote:
> >
> > On Mon, Dec 28, 2026 at 03:38:27PM +0530, Saranya R wrote:
> > > Greg,
> > > added cc stable on patch v3,
> > > Please help to merge this change into mainline kernel.
> >
> > There is no context here at all :(
> 
> Greg,
> 
> Please find the missing context - This patch fixes a spurious suspend
> event during HS link training in the dwc3 gadget driver.
> Patch v3 (with Cc: stable added) -
> https://lore.kernel.org/all/20261207095840.3960284-1-saranya.r@oss.qualcomm.com/
> It's already Acked-by Thinh. Please pick this up for the mainline.

This is long gone from my queue.  Thinh acked v2, and v3 was sent
without that, AND it seemed to have sashiko issues.  Which is why I
deleted it from my queue.

So please send a new version, and get Thinh's ack on that, AND most
importantly, wait for the -rc1 merge window to be over, as I can't do
anything until after that happens for obvious reasons.

thanks,

greg k-h
