Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517765;
	b=u9GyUMmq5+gYEqSOGfbbhfnPyhrkiL93gMP/EdMWvNfaDqI5Q4+ADs3xbHX7fZV2zWg3
	 rukhKYLX4Lh5SORizzstRbdZkuRm/pMs9O6xaep7gx2dv0zk0cTyyvln4ZDvHcCI8ZAEp
	 lg5ml63mbw7uJ9x2RsFoTHGjfT7muE4kbCKYl5k8ci/UbiKAWBSJH6euM5ORRIfB94u1Q
	 2U2zTbYrC6OlS3kBExjoLn/KWxNv/65FQGLmAiBKtvHPK4UMTfSZ5SFGyRLTkjSZLNVii
	 vB6Riyo5xkbqmPEP/uIn7RPZWgEdSgX4nayedFHtNVqVMuVeyP/Y38vPZYOiZjmyH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517765;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZasCb9nhskl69Wl58+PInlif0AshUVIbUJlHd0h3VH8=;
	b=sHEqruMsf09ieaTGXHpNG9Jzk9GNDmsV5Io0ZIY16cPLQfbMCtJgj5bU/EE1T+s1WUR6
	 bWy+QDtf0/CPC4XY6V3EifcfWafFpB6QeAzYcm/BrgEvUQK5Jix/YAqeqUsK9gjBsQ9ED
	 WyrZq9oQFA/sPfy/b93WVcxNVRrAg4dZ78jCGxuvFYTqFHaAOzvRMHwoxp6ZDfLMhnhEV
	 KdeJhKG5g5FN0XJd4hn4TX1E0psXYbmPLIATubxYbVup/Z0JcgTT3N59XepQENHsN0LL5
	 TP/oQ4JMysmxnDYHTAQMlaDt4gAqVyEA46AEVn8YTanqTK0CudozIwUP8ScW5ilWfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BopP3tjs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B458606A31D;
	Thu, 17 Dec 2026 14:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BopP3tjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691221F01564;
	Thu, 17 Dec 2026 14:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517764;
	bh=ZasCb9nhskl69Wl58+PInlif0AshUVIbUJlHd0h3VH8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BopP3tjszyW5jN0vhMwZzICYHT2qrwTHpJSVEg/Z0EROPJz+3PcTUvIQFLQOSwLRr
	 U1lEHY9/CFIhnf23U57+oN2BrmbhN13MC1WGQZ9j9QDZJGWB7/ICzBvzfCSdKBcAV1
	 hNZKLE6keDq2xDfPgtmxC7qUvyvaJaLNmgDrFPf8=
Date: Thu, 17 Dec 2026 15:08:53 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before
 using them
Message-ID: <2026121711-reseller-clever-ee29@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com>
 <2026121437-giddy-blinked-79c9@gregkh>
 <20261217140423.171408-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261217140423.171408-1-vineet789thakran@gmail.com>

On Thu, Dec 17, 2026 at 02:04:23PM +0000, Vineet Thakran wrote:
> On Mon, Dec 14, 2026 at 03:08:39PM +0100, Greg KH wrote:
> > This can be made a lot simpler if you let vendor_comand() call
> > usb_control_msg_recv(), right?
> 
> It would be simpler, but I'm worried that it could break real devices.
> usb_control_msg_recv() fails unless all 8 bytes arrive, while the driver
> only uses the second one. I don't have the hardware, so I don't know how
> many bytes it really sends.
> 
> This patch accepts any reply that contains the byte the driver uses.
> cypress_cy7c63 does the same check.
> 
> I tested both in QEMU with an emulated device, reading temp, button,
> port0 and port1:
> 
>   reply     unpatched      this patch    usb_control_msg_recv()
>   0 bytes   heap garbage   -EIO          -EREMOTEIO
>   2 bytes   works          works         -EREMOTEIO
>   8 bytes   works          works         works
> 
> Is it OK to keep the patch as it is, or do you still prefer
> usb_control_msg_recv()?

I have no patch context here, sorry :(

If you don't have hardware for this, then why make this patch at all?
Worst case, you read a 0 value, right?

greg k-h
