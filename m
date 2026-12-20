Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.248.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776974;
	b=nz/NaZZjsQVcN87cSNqvZzkaLv7r6/QzwWoGH0hWQXY3CPPjnmard9X7ZHR1amUWN48z
	 xqcvW0yQ0E5p8k+pwBqSjeLuEbcpDbt6V0W7R39V3gfHysnVZ/z/mlMff2Fc7AxR1vOQY
	 ecr+TlgkbZuuilC3BKeWDVwQq7fd4H2/gae/fJ6NtWs5qYIIUW36Xqzc8ZNdxmqaYjf4G
	 BRwShFOXaaWNbtBZtGH4VpQPWkKNs5gvTGxyyg2zUtthC4ZXmNj8MXipXAQ/+ec5dhued
	 UnA3MGz8Kss5U0aDGwWS+Fadt9TSsN5q8NZfUiKCNuHetjBj4hjgvRVCAUZuYw8OQ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776974;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-gpg-fingerprint:X-gpg-key;
	bh=toHxtV78/lsl9ZmLnQXm+Cd7Ly/3Zfvs5uMIe6CFxcc=;
	b=2F4NKwTDzNPt+lfjHVNbSlF022f4HPxM2EEteAl5X6ffScXB5eaN4kydxnL7wjKcJPGU
	 1fI2TgAYf7uesigrg9udgS2le0aEJ6yBahqj4OX6JX8yIdBw2p7mB1FRToPEqYg5QtCfx
	 OhLBBop5WIjFYN7gJ0d1JSHC0H69UnLxTMzQlk1TEEEsdMNcjC6ex6wWEeb68Ls6VuQ8x
	 q9pr8GSMp0VlQbG5V1YOwIX4238I4u2TpArBph9E38TC5aLogOdpjisUMj2FbbNof/XVa
	 m0bh41HvYLuruzc00eZi52XDZ75dmljHehCmtljPQMUntiglo6j8Gf0QIFovcR5TrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miggy.org;
	spf=pass smtp.mailfrom=miggy.org;
	dkim=pass header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b="CIE/aqFm";
	arc=none smtp.remote-ip=87.98.248.19
Received: from river.fysh.org (river.fysh.org [87.98.248.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80DD606A31A;
	Sun, 20 Dec 2026 14:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miggy.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miggy.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=CIE/aqFm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=miggy.org;
	s=20170316; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=toHxtV78/lsl9ZmLnQXm+Cd7Ly/3Zfvs5uMIe6CFxcc=; b=CIE/aqFm4KDq6Ja3ROQy2WD73w
	6U9VI0aOMBCKKsbTDGd373RjFvwJEVbMugGFBnlZ14YIo8a3oXRIDLRsXPcO5Dv+Pc1RNCrwzhZAW
	6uz7z7Cp6x+63HFg61PmPQB+dCTjoF3qgev4K/6lNZJ03KrPY6D5OtYTJwlfIsFI5uAs=;
Received: from athan by river.fysh.org with local (Exim 4.98.2 #2 (Debian))
	(envelope-from <link@miggy.org>)
	id 1xfHum-00000000cmW-0wRe;
	Sun, 20 Dec 2026 14:29:32 +0000
Date: Sun, 20 Dec 2026 14:29:32 +0000
From: Athanasius <link@miggy.org>
To: linux-kernel <linux-kernel@vger.kernel.org>
Cc: stable@vger.kernel.org, Eric Dumazet <edumazet@google.com>
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <ayfmTFw25UJr8kmh@fysh.org>
References: <ayfMlkuF8_AEwBTu@fysh.org>
 <ayfTFa3GoLvawX9Q@fysh.org>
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
In-Reply-To: <ayfTFa3GoLvawX9Q@fysh.org>
X-gpg-fingerprint: E218CE1D
X-gpg-key: http://www.fysh.org/~athan/gpg-key

On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
> On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
> >   I'm not currently subscribed to either list, so please CC.
> > 
> >   I rebooted a KVM host and its guests to 6.18.69 this morning.
> > 
> >   icinga2, running in one of the guests started complaining it couldn't
> > ping various hosts, both remote and local.   Initially this appeared to
> > only affect ICMPv6, but then IPv4 as also affected.
> 
>   Initial testing with 6.18.68 shows the problem is not present.

  Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a

  NB: Sometimes I got a *single* icmpv6 reply come through at the start
of a ping then nothing more.  Also, the VM I used to quickly smoke test
each bisection (because it's none user facing) occasionally couldn't
ping an RFC 1918 IPv4 address *on itself*.

  I'm going to run up a modified 6.18.69 without the above patch now to
double-check.

-- 
- Athanasius (he/him) = Athanasius(at)miggy.org / https://miggy.org/
                  GPG/PGP Key: https://miggy.org/gpg-key
	   "And it's me who is my enemy. Me who beats me up.
Me who makes the monsters. Me who strips my confidence." Paula Cole - ME
