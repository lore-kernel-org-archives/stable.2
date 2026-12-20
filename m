Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.248.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780690;
	b=rsvXZGuvRcGvL2Y/mPtSYHHrsTbHaQizkoEGExxGWDJ5N4rCIoM8AHoJrRQ+50Q7G4rj
	 PsN3bsZfN2ftXEFQNIW0VkZri0AkvGu4JKIsJ3tP3EP4shu56tNrRRV+iigbdubRzd47O
	 2hDL1XMC/TnsAOS2m2YJwU9/wcHpBy2zfT0DUQEcrEf10TamiGgoDuVUKCdCfi9a/58eV
	 CVCxqdoCUUTBzU/zVdBhqGS2c3Nn3hOT65om7neGWKgjTDtEgpbbbOEz7gt/E0kgrys1K
	 wRom9kP2FxhOkdD+LiA43Peo2w4h67RKclz5Tww1rEktPA9oFuRogCWp2hx8tBGR6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780690;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-gpg-fingerprint:X-gpg-key;
	bh=iSTpmdR8tobz8DR4ANrGDoTTee+IltZAKLVLtcIUpkY=;
	b=foCXsk2MTnt3/qfP96xnBp4+DTyVJfalwZ0IqYrZ/YN69wt+Jr7436HaU862dVKqipAO
	 Jh8jB3cj6j3RyU0vgS1yr3jJlNcaszRFZ/je9ubnQz/S/YvPuJJ6we1tURnjyu7VEGKiO
	 O+ecGRSRz1Wd6QZo7mLyvHkEni8NE3e0SOUDNHAGOpvOqIXRDinmxE+7WdWS6Ijqtx+J4
	 fegL4yzxMSfE7uoV/m9NmtQScEmLCK4Ki+Lnbvs/WA4rUijMtj8ZiMrqPUbOjJSIw2n7R
	 sSrmtsYkt/+rzhtJgKgV7hV/1IhbbW8ebwYlK1QNUVU3BTCnzOzXLmpVJ4Vs7w8g3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miggy.org;
	spf=pass smtp.mailfrom=miggy.org;
	dkim=pass header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=afNtp7BY;
	arc=none smtp.remote-ip=87.98.248.19
Received: from river.fysh.org (river.fysh.org [87.98.248.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EBF606A31A;
	Sun, 20 Dec 2026 15:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miggy.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miggy.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=afNtp7BY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=miggy.org;
	s=20170316; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=iSTpmdR8tobz8DR4ANrGDoTTee+IltZAKLVLtcIUpkY=; b=afNtp7BY9hfaP4dwlGWaDVOpAF
	zU/r7gfVQAOF4wF41ZqL6iUk+/QttLEIVfJ0x+vFgPmZjx8WORuu5WxOjeWobK1zuFR3k4MYuFqLG
	KjFsqjd4vwukrNFLHTeDACoWNLORD99OThVcK87dNoh5D8SEA7esPs6PnnjHo3tN27jk=;
Received: from athan by river.fysh.org with local (Exim 4.98.2 #2 (Debian))
	(envelope-from <link@miggy.org>)
	id 1xfIsh-000000006M8-2FKe;
	Sun, 20 Dec 2026 15:31:27 +0000
Date: Sun, 20 Dec 2026 15:31:27 +0000
From: Athanasius <link@miggy.org>
To: Greg KH <gregkh@linuxfoundation.org>,
	linux-kernel <linux-kernel@vger.kernel.org>
Cc: Athanasius <link@miggy.org>, stable@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <ayf0z1B098KjhKep@fysh.org>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org>
 <2026122023-backward-repent-c736@gregkh>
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
In-Reply-To: <2026122023-backward-repent-c736@gregkh>
X-gpg-fingerprint: E218CE1D
X-gpg-key: http://www.fysh.org/~athan/gpg-key

On Sun, Dec 20, 2026 at 04:25:58PM +0100, Greg KH wrote:
> On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
> > On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> > > On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> > > >   I'm not currently subscribed to either list, so please CC.
> > > > 
> > > >   I rebooted a KVM host and its guests to 6.18.69 this morning.
> > > > 
> > > >   icinga2, running in one of the guests started complaining it couldn't
> > > > ping various hosts, both remote and local.   Initially this appeared to
> > > > only affect ICMPv6, but then IPv4 as also affected.
> > > 
> > >   Initial testing with 6.18.68 shows the problem is not present.
> > 
> >   Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
> > 
> >   NB: Sometimes I got a *single* icmpv6 reply come through at the start
> > of a ping then nothing more.  Also, the VM I used to quickly smoke test
> > each bisection (because it's none user facing) occasionally couldn't
> > ping an RFC 1918 IPv4 address *on itself*.
> > 
> >   I'm going to run up a modified 6.18.69 without the above patch now to
> > double-check.
> 
> If you could verify that a revert of this fixes the issue, please let us
> know.
> 
> I swore I saw another report of this, but can't find it anywhere...

  Yes, reverting:

	613a9d413557bbd88e6d0e8895c9a33a2f256e25 (dependency of)
	71b18200f1937d4f69c3a4b17466fe5fb5b12f58

has resulted in a working kernel.

  Presumably something about this change affects virtio network devices,
not just tun.  One of the VMs has some tun devices, but it's not the one
I originally saw the issue on.

-- 
- Athanasius (he/him) = Athanasius(at)miggy.org / https://miggy.org/
                  GPG/PGP Key: https://miggy.org/gpg-key
	   "And it's me who is my enemy. Me who beats me up.
Me who makes the monsters. Me who strips my confidence." Paula Cole - ME
