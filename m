Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781684;
	b=LZ4dGS8xCgIBUWnSw8xUfLZt6O6iGbewOJTSAccauPfVglBD+4ifpe1rwZa4znKHIfSp
	 u2KcbDxZsDUvZkE/o2RgPd3pQQ3Vhx/jHAGGxDEoDfKZxw5dqAGFRui3mimQ8Rc8rzzs6
	 D/WQudwG3ShaBAuSTdQUqzFgTAJ/mUJ1bgn1IRFdm9gnEsKknHNM4Zy45B1Xn7L4MWZEk
	 hQpj/6vJcszq9DPkbQKB/ewY5S5lVFhK+qpZmaUn9foxQGBidFoCpjE0Bzf1rxMn+rbhd
	 ijuZ3MUf726yAUAjEG4yCcDz5Aty/wkTKQvt5wKCefOCceL4yLpCmZWQvui5df8yruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AdPXafZAcSJntwZqBZ1808i7Ks+J60wphkbMCAxY4dQ=;
	b=UP7QLw2EPrTgU+4lBevXJNQ+jupE+DM7DcwUpuV2sVoFpGNXMsoYK5Wo/0QQkI013713
	 18N9op5kAST1GoJXbb2fBfX0cs5f+5BkBlW32n6x7bvJHa4m3mn7Rex+61UViQ7+79hLr
	 mrSrR7yFfQ+VggPsL7zL30JP7wCQFtDNWQRvisKYSZuykpXkWX/51rG+uG1dZJ7SXha0G
	 rRTzmPFtMpgIJzsFwrYWVcRuY/lxPp7NruU1JggsgEiYnrT/noUUoElotOopyx2lx4lCQ
	 /7IxiEwj7MuI7A2JjQUuw/InqgpeZr+LG8PQLOmu4Nvq+ACkTtpRhOQdIyXlsphZShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YqioUJpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7626D606A31A;
	Sun, 20 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YqioUJpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54851F000D9;
	Sun, 20 Dec 2026 15:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797781684;
	bh=AdPXafZAcSJntwZqBZ1808i7Ks+J60wphkbMCAxY4dQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YqioUJpfZlLS6rKOVnE6tZN3HvIIZYa65LCM+n7ifSd5ogI2mlM99OXpFCO6zFhrb
	 +crBq5aYNNzfHkKb6SZSpgxtlM+BbjZj6QHXd8WvWb2QQtLnzpoySuX02jQnO5yrVj
	 Jzmc7NJG5MBEo0F5qjIkOPEc4tLGgrjIcWGl6VJI=
Date: Sun, 20 Dec 2026 16:47:16 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Athanasius <link@miggy.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>, stable@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <2026122049-raven-hurling-c660@gregkh>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org>
 <2026122023-backward-repent-c736@gregkh>
 <ayf0z1B098KjhKep@fysh.org>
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
In-Reply-To: <ayf0z1B098KjhKep@fysh.org>

On Sun, Dec 20, 2026 at 03:31:27PM +0000, Athanasius wrote:
> On Sun, Dec 20, 2026 at 04:25:58PM +0100, Greg KH wrote:
> > On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
> > > On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> > > > On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> > > > >   I'm not currently subscribed to either list, so please CC.
> > > > > 
> > > > >   I rebooted a KVM host and its guests to 6.18.69 this morning.
> > > > > 
> > > > >   icinga2, running in one of the guests started complaining it couldn't
> > > > > ping various hosts, both remote and local.   Initially this appeared to
> > > > > only affect ICMPv6, but then IPv4 as also affected.
> > > > 
> > > >   Initial testing with 6.18.68 shows the problem is not present.
> > > 
> > >   Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
> > > 
> > >   NB: Sometimes I got a *single* icmpv6 reply come through at the start
> > > of a ping then nothing more.  Also, the VM I used to quickly smoke test
> > > each bisection (because it's none user facing) occasionally couldn't
> > > ping an RFC 1918 IPv4 address *on itself*.
> > > 
> > >   I'm going to run up a modified 6.18.69 without the above patch now to
> > > double-check.
> > 
> > If you could verify that a revert of this fixes the issue, please let us
> > know.
> > 
> > I swore I saw another report of this, but can't find it anywhere...
> 
>   Yes, reverting:
> 
> 	613a9d413557bbd88e6d0e8895c9a33a2f256e25 (dependency of)
> 	71b18200f1937d4f69c3a4b17466fe5fb5b12f58
> 
> has resulted in a working kernel.


Odd git ids, don't know where they came from, but I can get the right
ones...

>   Presumably something about this change affects virtio network devices,
> not just tun.  One of the VMs has some tun devices, but it's not the one
> I originally saw the issue on.

ok, let me do some reverts and push out an update, thanks for the
report.

greg k-h
