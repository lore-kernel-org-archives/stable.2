Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780365;
	b=2jGLUgN9W4pH0HC0XSXyHTy5356rUwzpQ0IM0nmEHt2b2rK0L1eYbRIlm+LPOP4iKWZs
	 HO6/vA5ovp4XSlRWCUshZamuIXp33/ruPWFEuGZVBEvxWMtzhsINwiRpnptNIcmpBGTLh
	 nHBSAdsZyCwolJgFDDRCLenBKJZAs++waJdjHyBckYgke/65jRz26vubcwIbqGubvafv6
	 9rosCox0i8WgmQh0bEtCwKXY40klFcZwxzUiytITIx8yK101aanP3hvV3pYVUSRDPA/SU
	 pUdYfBXD2yFs96F41fF9dpWGW0qUdXEItsHQyNsGJ6hiam/dojRHydASd2J0nFyNmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v4FhK8EOpppwigDpAhHrEmxbTzvFCK8EeycNZcs+20Y=;
	b=1qHzxyJwYM0ridkwx40Sr5e5y7xMsonv4TE283YSY1UZeOsYVsGa4NDjgIDbu8oit3vg
	 +u8GsvGLmINusoY7OJA1shCtq/yBNj88z/Lv46mpeTpb1+TUSdImvGSQ1SAKRfJYXRcH6
	 W8mt3CmL5P+bQPVeXY6q1CVlqrBtb90L0pKR70QyPuRPkHgkDjUI8CH5I9j50A0VnpMzv
	 J7+raoFBbxZCqQdx8wTRmaHk0YuNIPM+oOnK9OPKkhtu1/TfL3hvg8T/TPe7hSe2oIjm8
	 JikJnM2CdMoUwcjgIjJV0/sJxYczAgn3MrwPS+2lRkU3T4xrwBqmjE0bwGgk+uYlsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ft3KW70f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BD5606A31A;
	Sun, 20 Dec 2026 15:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ft3KW70f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC211F000DA;
	Sun, 20 Dec 2026 15:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797780365;
	bh=v4FhK8EOpppwigDpAhHrEmxbTzvFCK8EeycNZcs+20Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ft3KW70fYhBc7Z9iFlsnhcc3Lsa0LAkYw0XuGcLGA952wxOyCT4ek9MRpAbsVbhlg
	 WqoGYqFlucoZiinIJaIJasQOYnSrnPEVX8Kd4PwAq6hKFibLkdOq3WvIL0LVzudNRC
	 ov/cwQ3brVnOQw5Nyw5CeMFGq7uB1I9poOPRkKG8=
Date: Sun, 20 Dec 2026 16:25:58 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Athanasius <link@miggy.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>, stable@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <2026122023-backward-repent-c736@gregkh>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org>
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
In-Reply-To: <ayfmTFw25UJr8kmh@fysh.org>

On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
> On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> > On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> > >   I'm not currently subscribed to either list, so please CC.
> > > 
> > >   I rebooted a KVM host and its guests to 6.18.69 this morning.
> > > 
> > >   icinga2, running in one of the guests started complaining it couldn't
> > > ping various hosts, both remote and local.   Initially this appeared to
> > > only affect ICMPv6, but then IPv4 as also affected.
> > 
> >   Initial testing with 6.18.68 shows the problem is not present.
> 
>   Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
> 
>   NB: Sometimes I got a *single* icmpv6 reply come through at the start
> of a ping then nothing more.  Also, the VM I used to quickly smoke test
> each bisection (because it's none user facing) occasionally couldn't
> ping an RFC 1918 IPv4 address *on itself*.
> 
>   I'm going to run up a modified 6.18.69 without the above patch now to
> double-check.

If you could verify that a revert of this fixes the issue, please let us
know.

I swore I saw another report of this, but can't find it anywhere...

thanks,

greg k-h
