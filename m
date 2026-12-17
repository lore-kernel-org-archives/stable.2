Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491179;
	b=oplRtNk69rNOB0cU8YCSARfRY3CFyKE+5ZwE1i3bpuPiFdfA8hka0GHrCcL/a027DdBg
	 QC9hPtiE++PIlZJNh8V19Xo9pWnPUpYFBH7kiEMAFaeaRqe07gWHpa998/Q6WMlT9zzo4
	 RiZyxgHDMvYQiGAsJUmFkKLgUDMrCuXAHWTLWe4P995Ko3X1/imBO3MlWf0Ps/NxVhxWY
	 KSmrLrBdwruW0MdJcIPXOiGchDNlvaHwEmXlH+LPWaD9lxOMdRfIXrB+SrFwo5rijyBBz
	 NiKU5ZVz6jN0Id57mCO/o7GbtC6aJNG89Un8vWSoa9uRzwTfVh3pIW0gs/Fag89ZzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491179;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate:
	 X-purgate-type:X-purgate-ID;
	bh=o2hfKwBnsYqkBbrfM9S4VSfZyds8Kmz7c7EaMzKr0Wk=;
	b=iiDQlZUwejZLXwWortqEwRkCrSvmVbpUDdYdFgkNMWCRDyI/ancQOd4Imup/8AIoD4H5
	 jDJLNXjLawB/XEOUsQMQszVzCxjuCEV1kucLmROTIvjtSjJzsaXzABKNLHL9aF+przsbX
	 li3wbO57WhHGptRr5fg6Ytw8H0+Baz+vGnc7S88Y/TKq75PBLP06Ll2Qy5yFKN/zIqNGy
	 2EzE90HIFvAjfvmRH1S5mDDcKgMNbOhMOU+GhzSthbOAHIkXLDWv26gqO37aGwmOuzZrj
	 OltTB9nVwVQMmEtgotMaLbcuSgZVEDExkxfJZmYW201Ljt2L4cEaa/ouSzozchk+Hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ceC3K6Tn;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B419F606A32D;
	Thu, 17 Dec 2026 07:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B419F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ceC3K6Tn
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe5Z4-0000000EIso-1j1e;
	Thu, 17 Dec 2026 08:06:10 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe5Z3-0000000CYEC-2fdm;
	Thu, 17 Dec 2026 08:06:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797491168;
	bh=o2hfKwBnsYqkBbrfM9S4VSfZyds8Kmz7c7EaMzKr0Wk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ceC3K6Tnp8qROv7a8uUKo7x2SX07HldcWgeAId84Jk8GrB0XnbBWJsq2jdYIYci+X
	 oLUqsmzIQPdxpp9woFk3dcov/uD/za5Sz/61GkzT2dcqyS1ZiJw+CZy5H7u0ORd5OH
	 iSXux81ghCenlYFpczO5ElQ1Anp4xw6QZinsgJwDNRP5tDjGORtmQ7YwGjGrtMOytE
	 qB9FEE/kidB/uVF0BWPSseR1PomZCpyIIoi2P+dDQagbYS1Gsj6YBvn1rQL7BuIUvg
	 4fGBeBa54T5n/apiBXbB1H5Su9djLqbreshBjZrmsJABo7FAAuuVw65ofnm2ETHT+e
	 E4cpfEI4TnIZw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id DD6D1240041;
	Thu, 17 Dec 2026 08:06:08 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id C9ECD240040;
	Thu, 17 Dec 2026 08:06:08 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 8AFC32BBCD;
	Thu, 17 Dec 2026 08:06:08 +0100 (CET)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Date: Thu, 17 Dec 2026 08:06:08 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/x25: keep the call when a signal interrupts a
 blocking connect()
Organization: TDT AG
In-Reply-To: <179745989273.3136.3617389040108873411@kernel.org>
References: <20261214-x25-connect-signal-v1-1-60899c6e9117@dev.tdt.de>
 <179745989273.3136.3617389040108873411@kernel.org>
Message-ID: <e80fc439a9bb1e51ab56f86dbe97ab66@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1797491170-A151D07A-36BE25AD/0/0

On Wed, 16 Dec 2026 23:24:52 +0100 (CET), netdev-bot+sashiko@kernel.org wrote:
> - [Medium] The commit message understates what the old signal path did.
[...]
> Since this is tagged for stable, could the commit message say that the
> old signal path could cause a NULL pointer dereference in x25_sendmsg()
> and x25_output()?

Yes, I'll send a v2 with that; the code stays the same.

The commit message describes what happens in net-next, where commit
0d1ae3bc2881 ("net/x25: re-check x25->neighbour after re-acquiring the
socket lock") makes x25_sendmsg() and x25_output() check
x25->neighbour again after lock_sock(), and send() fails with
-ENOTCONN. This patch is for net, which doesn't have that commit yet.
There the sender dereferences the NULL pointer as you describe, and
the sendto() path before CALL ACCEPTED exists as well.

I reproduced the dereference on net in QEMU with KASAN, without kernel
changes. A thread stalled in SIOCX25GFACILITIES on a userfaultfd page
owns the caller while CALL ACCEPTED waits in the backlog, and a sender
queues for the socket lock before the interrupted connect() does, so it
gets the socket first. With the smallest send buffer, it then waits for
memory in x25_output() for its first fragment while connect() takes its
signal path; in a second test, another sender waits in x25_sendmsg()
behind it. Once they get memory, KASAN reports a null-ptr-deref in
x25_output() or in x25_sendmsg(). With this patch, the data goes
through. I haven't reproduced the case before CALL ACCEPTED.

> [Severity: High]
> This isn't a bug introduced by this patch, but x25->neighbour can still
> become NULL while x25_sendmsg() or x25_output() has the socket lock
> dropped. This happens through x25_disconnect():
[...]
> Could a CLEAR REQUEST from the peer, or a T23 timeout, then cause a NULL
> pointer dereference here with the socket lock held?
>
> Would it make sense to check x25->neighbour (or sk_state) again after
> each lock_sock() in these two functions?

Yes on net, and that is what commit 0d1ae3bc2881 above does. It was
applied to net-next on Dec 13 together with the x25_kill_by_neigh()
fix [1]. Both functions fail with -ENOTCONN there, and x25_recvmsg()
skips x25_check_rbuf(), which had the same problem. Krystian Kaniewski
had reproduced the dereference with a CLEAR REQUEST from the peer. The
commit goes to mainline in the next merge window.

[1] https://lore.kernel.org/all/20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de/

pw-bot: cr
