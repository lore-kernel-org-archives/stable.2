Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867224;
	b=t8lyWBwLZU1i01QxFqoI4g0zH/J3c0hzG7yRrwNMcSwFMy4gW3GE5z10L3wBI4DiRsJn
	 X3D2/TSe+NcQImucUAyQpF1pKJsVmiGIthKPwE+wWYyv3phnC9ecL4jRhw+HB+ltCLaA5
	 /CL4yTwRksA581DkvmSrQKWdkE16/QCTsvvVpC9lYhMoahhPlhKnEUgK76Fv6RRh4YJfj
	 BqOrL9lOv6bw224qaq0TI7b6PoTxhuryQQe8dP5nTUlrgw3UTofeumy3wFCkGO6g/EsTy
	 wQuHajxC/B7BaVLZ3HJ3fiWOGhPpivN+dfRICwNRVEGy3jmoBCuG1NVNdrUBXZXkovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867224;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate-ID:
	 X-purgate:X-purgate-type;
	bh=//cNpwORoVSBGPo34xciE6gefIwtGtHYHqu3kdPPIRo=;
	b=Gc29s0+1Z9BOKu+JQb26lHALfl80Jd6PrcQGNcAqUlaFrlY7SIiwrWg0sSyMVaqfY19q
	 PEijH2RvgMFQ5bPT3P8ASYO7/mGe0NuLiCwpG3mV8/vYOlM0EyBLzEN8iOGBY0cGvcFdZ
	 quEUtCGmJHxCSPLO48dPtbYsp/QI02N4xVVmC5Q4E3j6RX8CU6AE1zG/7dkh6TnxpFA3J
	 jNRfyIWN8w5/96D3WKpAVXv7OJgVPqVhRXnWla2oWPL8WUaO+x8Lsl0PO4/v1RaHuz/Fi
	 lNI/jU32wCjyzHmyCnBH8xdOKk+PsUyTazB4SBrR1b3Ter/SHzTDHhntv6EN2y+ec4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b="SLIOHy/j";
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BAF606A687;
	Mon, 21 Dec 2026 15:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BAF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=SLIOHy/j
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=7829a42c10=ms@dev.tdt.de>)
	id 1xffOK-0000000EHUq-2nyV;
	Mon, 21 Dec 2026 16:33:36 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xffOK-0000000DrkU-0Oxu;
	Mon, 21 Dec 2026 16:33:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797867213;
	bh=//cNpwORoVSBGPo34xciE6gefIwtGtHYHqu3kdPPIRo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=SLIOHy/jxgKZW5WGQcZ8hTbUZ93ABpCy8FKaUF9ubSqUfSVet6T8JuLkoYvOVILE5
	 IpLsa3RE98Ex97p99pCv7Af1g6VJWq0fPHfohe8DHwTA74FpKo/4DmdiBhSJOKKFaL
	 s/Q2UnyuBMl2WOSEX0Q3x4dUd2kX3BmTaZ7XI1CHCQh213czGYiSgSanFoDwtaTrjW
	 mA1qYgEw0fX79k8P6SFdY6WwslgF9tRJLr6ikveajB96Vllheuu3CkAeQvW1TQdcoR
	 IWx8V/G3N4Dyyx5w/ppD7ICHQ6MAyV0XVg9sYj0/QtAAVJ4UHj2gVj5O9d7PiXKgkA
	 P1/jcykgeAFmw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 1C099240041;
	Mon, 21 Dec 2026 16:33:33 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 0D90B240040;
	Mon, 21 Dec 2026 16:33:33 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 3E61D2BDE8;
	Mon, 21 Dec 2026 16:33:32 +0100 (CET)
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
Date: Mon, 21 Dec 2026 16:33:32 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: Hyeonwoo So <sid753855@gmail.com>
Cc: linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/1] lapb: orphan skbs in lapb_data_request to
 prevent UAF
Organization: TDT AG
In-Reply-To: <20261221145751.504-2-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
 <20261221145751.504-1-sid753855@gmail.com>
 <20261221145751.504-2-sid753855@gmail.com>
Message-ID: <d9cf7ff6e00e9cfe674c9da0516d1715@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-ID: 151534::1797867216-70CF301D-1D24213D/0/0
X-purgate: clean
X-purgate-type: clean

On Mon, 21 Dec 2026 15:57:51 +0100 (CET), Hyeonwoo So wrote:
> When X.25 sends data through LAPB, lapb_kick() places the original
> skb (with sock_wfree destructor) in the ack_queue while transmitting
> a copy.  If the sending socket is closed before the LAPB acknowledgment
> arrives, lapb_frames_acked() frees the queued skb, triggering
> sock_wfree() -> sock_def_write_space() on an already-freed socket,
> causing a slab-use-after-free in sock_inode_cache.

Thanks for the report. I agree that the use-after-free is real, but I
don't think LAPB is the place to fix it.

An skb that is charged to a socket keeps the struct sock alive through
sk_wmem_alloc, but not the struct socket and its wait queue, which live
in the socket inode. Protocols normally call sock_orphan() in their
release function, which clears sk->sk_wq and sk->sk_socket, so that a
later sock_wfree() -> sock_def_write_space() finds no wait queue.
x25_release() does that only in X25_STATE_1, X25_STATE_3 and
X25_STATE_4. In X25_STATE_0, X25_STATE_2 and X25_STATE_5 it jumps to the
end and skips sock_orphan(), so sk->sk_wq still points into the socket
inode after close() has freed it. That is the case when the peer has
cleared the call before the socket is closed: x25_disconnect() moves it
to X25_STATE_0 while its frames can still be in LAPB's queues.

I can reproduce it here on net with a deterministic test: the
callee's veth drops the caller's data frame (small MTU) while small
frames still pass, the callee clears the call, and the caller is
closed in X25_STATE_0. Once the MTU is back, LAPB's retransmission gets
through, and KASAN reports a slab-use-after-free in sock_inode_cache,
in skwq_has_sleeper() called from sock_def_write_space(). With
sock_orphan() also in the X25_STATE_0, X25_STATE_2 and X25_STATE_5
paths of x25_release(), the report is gone, as it is with your patch.

So please fix x25_release() instead, so that it orphans the socket in
every state. That covers every skb still charged to the socket,
wherever it is freed. Orphaning in lapb_data_request() hides the bug
only for LAPB's queues, and it also takes the frames of other senders
on a lapbether device, such as packet sockets, out of their send
buffer accounting, while LAPB's write queue has no limit of its own.

x25_release() has skipped this cleanup in those states since the
beginning (it skipped clearing sk->sk_socket there), so the Fixes: tag
stays the same.

A few notes on the netdev process, see
Documentation/process/maintainer-netdev.rst:
- please mark the target tree in the subject, [PATCH net] for a fix,
- send the patch to the maintainers that scripts/get_maintainer.pl
  lists, not only to me,
- wait at least 24 hours before posting a new version, and
- describe the reproduction in the commit message, for the tree you
  tested (v2 still says v7.4.0-rc6+).

pw-bot: cr
