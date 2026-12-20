Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786598;
	b=anHpU60UPQglpNS+RrxgjT4LYiNiDDT5s+qWwrStVlAq7uhIg+f999ECmd1ppoGTM6OQ
	 MHtIRvclJJ9Ly+oUUUT1QxF+huZPm8/t7NLZ0UTFGyqX9m478UgJ++B3pNnWs9AHYnfol
	 ykGYFZBpowXZMwYUpKC5Gikv6y4hp5RFXsuvHayp+F0PBYHkUh36eCSyOYzfjsp2sycSu
	 vwnaG8BGXKkuzW9phs50/il0wcMUXEmsB0vGMXIFTM2tV8mtrWAJDD3baRIAARGdv5zHK
	 DnyDNr5ErWj98TZqrogqKJFYl7NKPAT1zQB8Z7yjacnO0wF+85XYWpnlXazDRFOfB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786598;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hh6wsOgA2YgwmrjpGgFtWPk+GDcc0MgCxVyDceYRsMQ=;
	b=gbSg5wBYESkZ1rpumeihxHC9nyULIKoif5SCtrZxIUNUup5TkTKlmL2rhyoZLnWZpBu3
	 zx1faP68ZApJrxyfMsiDe+TuBF6FxarXrOwgDolhppFG1+IiSNvmC7ezBcgG/hgSZB3OG
	 b6dgm6s0hoEPK9o7+20XklWak0xZTdo6Bs/rzVRbLyQUZgIHEkJp+a+bm1zc3/QB8b7OS
	 bTQuvAJOqjFRTbQT7w1pkN5RkoA1uYt1M7qyL5TA0dQoGXLShkg71xxWmEGNN+4AFviE6
	 bx6EJ7kGJBbZdefilIEzICdJYjJvoJOaGA2p4QIyGCSQ6uuuiMaXdC0xO70vAGxfn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GPkG29fF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143D6606A31A;
	Sun, 20 Dec 2026 17:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GPkG29fF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FFD1F000D9;
	Sun, 20 Dec 2026 17:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786597;
	bh=Hh6wsOgA2YgwmrjpGgFtWPk+GDcc0MgCxVyDceYRsMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GPkG29fFD67Cd3GTP6fsOXGyDHWCvHxKxRqiTIxgr151UYPje/No6k6Br5lKlz31D
	 ZpyIhzbvmvRimnXr/wSjC25GzV/Vg1Ao77In3R0xvRijbHB85/rPX/z438GHsq2Q/u
	 Dyw76HsW8LABBZZGQQ4kr96bqEriA9rwq7BxvLjQ=
Date: Sun, 20 Dec 2026 18:02:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Eddie Chapman <eddie@ehuk.net>
Cc: Athanasius <link@miggy.org>,
	linux-kernel <linux-kernel@vger.kernel.org>, stable@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <2026122015-stiffly-affidavit-383c@gregkh>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org>
 <2026122023-backward-repent-c736@gregkh>
 <ayf0z1B098KjhKep@fysh.org>
 <2026122049-raven-hurling-c660@gregkh>
 <2026122017-jackal-earwig-87f1@gregkh>
 <6b76ddcf-e1b2-48c2-8c57-c14df2089b69@ehuk.net>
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
In-Reply-To: <6b76ddcf-e1b2-48c2-8c57-c14df2089b69@ehuk.net>

On Sun, Dec 20, 2026 at 04:56:02PM +0000, Eddie Chapman wrote:
> On 20/12/2026 16:32, Greg KH wrote:
> > On Sun, Dec 20, 2026 at 04:47:16PM +0100, Greg KH wrote:
> > > On Sun, Dec 20, 2026 at 03:31:27PM +0000, Athanasius wrote:
> > > > On Sun, Dec 20, 2026 at 04:25:58PM +0100, Greg KH wrote:
> > > > > On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
> > > > > > On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> > > > > > > On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> > > > > > > >    I'm not currently subscribed to either list, so please CC.
> > > > > > > > 
> > > > > > > >    I rebooted a KVM host and its guests to 6.18.69 this morning.
> > > > > > > > 
> > > > > > > >    icinga2, running in one of the guests started complaining it couldn't
> > > > > > > > ping various hosts, both remote and local.   Initially this appeared to
> > > > > > > > only affect ICMPv6, but then IPv4 as also affected.
> > > > > > > 
> > > > > > >    Initial testing with 6.18.68 shows the problem is not present.
> > > > > > 
> > > > > >    Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
> > > > > > 
> > > > > >    NB: Sometimes I got a *single* icmpv6 reply come through at the start
> > > > > > of a ping then nothing more.  Also, the VM I used to quickly smoke test
> > > > > > each bisection (because it's none user facing) occasionally couldn't
> > > > > > ping an RFC 1918 IPv4 address *on itself*.
> > > > > > 
> > > > > >    I'm going to run up a modified 6.18.69 without the above patch now to
> > > > > > double-check.
> > > > > 
> > > > > If you could verify that a revert of this fixes the issue, please let us
> > > > > know.
> > > > > 
> > > > > I swore I saw another report of this, but can't find it anywhere...
> > > > 
> > > >    Yes, reverting:
> > > > 
> > > > 	613a9d413557bbd88e6d0e8895c9a33a2f256e25 (dependency of)
> > > > 	71b18200f1937d4f69c3a4b17466fe5fb5b12f58
> > > > 
> > > > has resulted in a working kernel.
> > > 
> > > 
> > > Odd git ids, don't know where they came from, but I can get the right
> > > ones...
> > > 
> > > >    Presumably something about this change affects virtio network devices,
> > > > not just tun.  One of the VMs has some tun devices, but it's not the one
> > > > I originally saw the issue on.
> > > 
> > > ok, let me do some reverts and push out an update, thanks for the
> > > report.
> > 
> > Now released 6.18.70 with these reverted, thanks for the testing and
> > letting us know.
> > 
> > greg k-h
> 
> Greg, I think the other report you saw somewhere but couldn't locate might
> be this regression report sent to the stable list yesterday:
> 
> From: Daniel Suchy <danny@danysek.cz>
> Subject: [REGRESSION] Linux 6.18.69: ICMP/ICMPv6 RAW socket receive broken
> Date: Sat, 19 Dec 2026 19:47:23 +0100
> Message-ID: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
> 
> The regression can be fixed by applying prerequisite upstream commit
> 734ea7e324ad1cee2a21f909f756b5e2d903a224. I tested this yesterday myself by
> applying that on top of 6.18.69 and updated two physical kvm host servers
> with it very early this morning. No problems observed so far.
> 
> I see Eric replied on that thread with a backport a short time ago.
> 
> Of course reverting as you've done in 6.18.70 also resolves it.

Yup, that's the one, thanks!
