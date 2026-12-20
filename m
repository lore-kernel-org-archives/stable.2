Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784715;
	b=l/pEb5IQPm+rEOiyDZWtAeuMF4GkumwaEP8sCH2Ohy0UlIkBc5gmhZFbxC944WsVu09f
	 2bp2+E14miePwdVkXJP32xVLZ+sd3Aqay0BjkzXOSHblurryH7gslQZ9MsqeviFM2K/JW
	 guiw8efDNaQRNznZvxgnofcZjsWmJPeyHRbLtf5BtsfLWlUwyXNUF1qNhKp6rrhSg5lDi
	 2Liu0uDeigKz+vnkCzj3a+4ezoUGVKH35ckjZwUryacIs+rQlGPhRPj/eGhlDi+ARzHTw
	 FUa1dIt6FFoerpVPxxnvcI5VEfIS5oEl+K2H10FBrAkDBA4lcBP7GzPc8h1VwxtUdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784715;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FZt4pva736Vj32rUweSUM/0kbmA0pRJsDQN4gddjorQ=;
	b=SDi9HX/RO6CSQbWbetSN1dhiyMYwD91NElHFvRIQE2dEHZWv5KyPuJzI2uX3sGu/xaKx
	 hlVMOSevaMxDV+ZWvOe5Ts2KxiqiQMNKlCkvw8YNsEpCohfoUqwdYfxGtF/8hpK77bIyr
	 nnvbAJDbUy6Z07pg0lnlI3aw1SAIq1MAlcugSBzihtLfdK5uGZztQ62jxXB0Cf6pz5c/G
	 DcEIGD9VXVs5I643QhYciFwuCCgUBslmJHrevlOF3k9Ns6PRa8PKL8ZS7UaVDrht3Dku0
	 GThdkEDYg+FeTg03TGK1xc31SEo2w8UaI5ymhEA+wWUz7GYRL3Z9ixZ3FABLuN+w21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDmrVLDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30804606A31A;
	Sun, 20 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDmrVLDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CDF1F000D9;
	Sun, 20 Dec 2026 16:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784714;
	bh=FZt4pva736Vj32rUweSUM/0kbmA0pRJsDQN4gddjorQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IDmrVLDMCqu13eRgezt+56oOqHBObjQzScfZPpkN6a0ZyvZAPS9CmdjHObWLn6pm5
	 uEH8LsFFzAlW1b4MwwxJ5+YEHfSfoldgDBuLrSAgYYQOH66x2wtM5EFgScYlV/VhqT
	 bYuo0NID1A5nwcEafYnCGQlXZTj3NsH25ZKWmZgk=
Date: Sun, 20 Dec 2026 17:32:37 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Athanasius <link@miggy.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>, stable@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <2026122017-jackal-earwig-87f1@gregkh>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org>
 <2026122023-backward-repent-c736@gregkh>
 <ayf0z1B098KjhKep@fysh.org>
 <2026122049-raven-hurling-c660@gregkh>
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
In-Reply-To: <2026122049-raven-hurling-c660@gregkh>

On Sun, Dec 20, 2026 at 04:47:16PM +0100, Greg KH wrote:
> On Sun, Dec 20, 2026 at 03:31:27PM +0000, Athanasius wrote:
> > On Sun, Dec 20, 2026 at 04:25:58PM +0100, Greg KH wrote:
> > > On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
> > > > On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> > > > > On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> > > > > >   I'm not currently subscribed to either list, so please CC.
> > > > > > 
> > > > > >   I rebooted a KVM host and its guests to 6.18.69 this morning.
> > > > > > 
> > > > > >   icinga2, running in one of the guests started complaining it couldn't
> > > > > > ping various hosts, both remote and local.   Initially this appeared to
> > > > > > only affect ICMPv6, but then IPv4 as also affected.
> > > > > 
> > > > >   Initial testing with 6.18.68 shows the problem is not present.
> > > > 
> > > >   Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
> > > > 
> > > >   NB: Sometimes I got a *single* icmpv6 reply come through at the start
> > > > of a ping then nothing more.  Also, the VM I used to quickly smoke test
> > > > each bisection (because it's none user facing) occasionally couldn't
> > > > ping an RFC 1918 IPv4 address *on itself*.
> > > > 
> > > >   I'm going to run up a modified 6.18.69 without the above patch now to
> > > > double-check.
> > > 
> > > If you could verify that a revert of this fixes the issue, please let us
> > > know.
> > > 
> > > I swore I saw another report of this, but can't find it anywhere...
> > 
> >   Yes, reverting:
> > 
> > 	613a9d413557bbd88e6d0e8895c9a33a2f256e25 (dependency of)
> > 	71b18200f1937d4f69c3a4b17466fe5fb5b12f58
> > 
> > has resulted in a working kernel.
> 
> 
> Odd git ids, don't know where they came from, but I can get the right
> ones...
> 
> >   Presumably something about this change affects virtio network devices,
> > not just tun.  One of the VMs has some tun devices, but it's not the one
> > I originally saw the issue on.
> 
> ok, let me do some reverts and push out an update, thanks for the
> report.

Now released 6.18.70 with these reverted, thanks for the testing and
letting us know.

greg k-h
