Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323632;
	b=YP/Bs/0jlk0vvK0QmOOKWy+zq2Lqxkwdh6d5M4W0EYmY1xxlZFWORLgQezWpQO04MUuk
	 Viz2KQGYNHEABbZNPRyw/aYKI98PCs38ZyaKlAb89mJMup4wEtu/VWTY4Gc7jMxlbD+R7
	 0qh6Bm9LA1MBK8xGewWJSsxIo640zexInk7mMxzILgsrLTqhzy2iLeljp1yrIyNjgUnBw
	 nMCxbLTPk84LS8aTkEBrLXA2g4uDXWwhKAnHmu/734Pl3Gp8aePSY7N8YdWz1QaOBFQJB
	 DogTj/gZ473MWJNxHWs0as7Sa0APnfEedlRlXmQNK2tz28Ixzz0UhQq/7fPEuqEvGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323632;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=JCAzc+x8LdlvJTnCxApg4ax8VjPZoekeAjQXNA5UEHQ=;
	b=ynFI58vXrRiVKZldFDrnS+zh7PWuIMZ4LKFNAvPh14nfVW8ZRMiJo7i6oM8yyB663QOs
	 7xWBS/JGt2ciK4mu2jaMklggXzQXlHv2uyNGxPwQagT+6jSTOijqxlvBpNdXilslqz/pS
	 540xtLg70AcvLY6o8KjecmmnwQl04hEaeaXbBARz20HiWAu/9fK47W5o4zWKx+TsK5mPG
	 jWMyEOddSIv4rtiua5QNPNZzY/B3f1jAd5oVfiUW+bQq/yeA4G710enE2yGuzlqlhYG8L
	 PKFmzgPXvSZe54ilMVNOGQqOKSgvFHTyESE92BETxlhWDeM4Qw4COrOPvpTqixMf9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=mQFPqFU7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E58TutlB;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F7606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=mQFPqFU7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E58TutlB
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id 3D2C21D0013C
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 17:20:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Sat, 26 Dec 2026 17:20:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798323630; x=
	1798410030; bh=JCAzc+x8LdlvJTnCxApg4ax8VjPZoekeAjQXNA5UEHQ=; b=m
	QFPqFU7grnBTPrpfN9LN77Sjs28uifIwSWu6td9h3qP+QeGnkTo24q3rjwz8ZwBA
	/hrRKwoATilKgoT3dVa8BuAP7pJjyiGJc/5rznAsdWO67tPt+IkLcoeUA/Ka/pP5
	2CbxhC1LGoCyLwuBJ/Loti8zs7nyvqwWD65+QyBuage0013/Tr9mQNomRlNmuCXL
	dZJF8hAYANo1mPuHgYfjnTx0BGDkRsjvQmPVXv+kMeswNNXo0bWct8lQ3refpOLh
	Yd7fgVWuCVsGaizCKoBAuaFt4Zx4RpDvVRgiG5qhZhLx8J8FNXPkY/nm054dg2la
	SnlVewcw4524g7oGHoQhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798323630; x=1798410030; bh=J
	CAzc+x8LdlvJTnCxApg4ax8VjPZoekeAjQXNA5UEHQ=; b=E58TutlBoc+zoSN5W
	ozVDI7LD112pi60p2QTglPS5znQzhDzqCj3LVZmHn5MDQ4/v9RZCB1+CrNj7nP8Z
	xM30PxE/L0XNd89cM48Qbr66ZLOyU46tWkkqhGUbMGuo9C99X/P8iXnPBeTqs5GB
	2cWySqQ9L/JMCfBsTmqZqE20PjCYfxpm82xNlWTEXwZVpCSL6stY+YOBPBdQduai
	uLjDy3Q5i6X+dvP1Ae1HzuEZgcOaAkritXwkpHqqhWZ85npOkJ8tJ4vAvnU4khXB
	qNETFccgyODmspv69uygJpsuB6IWdzb8qKHc79IBy0AZqUajsxQoVxs//0hCqg9/
	rhGCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798323630; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cRNYLnkKv70xREdjRJUWW4YIGZCcPqcARDOvp7FBPvMksrb
	ISeH2rao/NsLPiBbOvLacuf09QzosH/dQBQ7j93Y1IIOIxw+Dfua+VThIKEYeO9A
	vCZLVQ6NJc/W95Ky8S/aJr3urnusmgKUi1tzaBIiL0IUFZAPBSTBnPzRidsF0BQi
	V9KQO3Fc6mFIO3fU4dn+78SGWq5gkgQ4ASbjNwIugt/WCZOUmmj55X8t1OLDqItM
	+SU7vR5BUGp7IegsVUu5PTJdd7mwnb9DNju6WMCXLHgE6pv/MQ87CT90cJQ1ojlC
	yF5eKTA54zJh9XJEnBzOI8cK4oHQs9mFjcrns3Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:N2cDpAhIrSswyuebU7j1wvlBga2MayJ1X9iPjcpQlAI=:OyROPdnUMHSDQzrGtd/IFuCuFDd2RQF852RYwLT4j4Y=;
X-ME-Sender: <xms:rT0wayJqDbUm3OF_8WMDb9I85JjWx1lOfmbl_xhtg5sDPI_qdGtjhw>
    <xme:rT0wa0LaUez1AzSFGySZJM5TKe4w4tGyhmwtrmU5yJh5jrnWPi9v5v9r88YLX_BIb
    VIzbvLjHZ5PZdhT2BJv2uBY_NmWqg0Cbvo6ML4NXiJtJrYtYbYTciMTUA>
X-ME-Received: <xmr:rT0wa5XIB8K0gV9QlnE0AWvv3Ssb7tGKA7cswaRZIZofRLhvv6zWjoByHijd0dA4>
X-ME-Proxy-Cause: dmFkZTEJLl1Ij7tcg0DazUt0XY85ILRbyHzvyXQzMqP3onQwRkxavWaA/vAnUSTaBR7RFv
    Iysrix9xvRzzj4CbYytI0L4QhW6NU/aH9uxa0pRxOPUaC0PrlBCqnDkn1fw1jFjxux4GCJ
    pt0SK6Vkid7nmabR3oMU4AIeby0/PlGiaU4x8tpy0QNUQf2vLZAwb2BssVyqE5r3By9R7P
    lDdrRJpR5uJGbbZ0kan1El1m8fUlA77cnO/ADlVsg2LEzL9g6DTrrxKBR07VR8J6VuWhAh
    C1A5NoyOi4gmDhIBeAa0N92nng1yjQV0BtJyltcWKOhFdXwSEk/4BgfT+VDS1FCaVibPdc
    SH05mf+7DUgKd70fPBt8iOgluUSh3xmmSEwm4/giSFYcorrLr62c/uviB8RyW+ExzhnuKJ
    HbhUsPdrXyFyTUGiibS17gZQPuMRb8u1tGgHNfNvr8jM0qXENQ5SvmYo3bGpQPS5vZ61vh
    yIsPWzDHIzJVxJLaOZHhNoRXJYZBizF1MXGj8Kjs006N76Mr4hu7cpLZ3DHl03h2fcCg0M
    xCnzSkWoIeM3BeqiCIhwQKkjuAbWLvA2Vdu4RVTCguriuDcM+MloAHSK3FRTZ/GgXrdZMn
    b5clI2bcYmabrpjiYz1AOAdk7FB40c/EV8v4+O0U8JKNei9uzFCU3Q3a7a3g
X-ME-Proxy: <xmx:rT0wa1lDmpv_QR7ur33UgklIRPojeZYowXcn3KbdPxdI4hgPZhtrtw>
    <xmx:rT0wa3nz_59tXo32lOkIrxN8XkgoKsuqzz_tynPjNAPpuItP4EQd1w>
    <xmx:rT0wa9ZA-ai5Uep-XdqQT6HChCb_SHic7Y_V9n3PjfLCgQvM0d88Fg>
    <xmx:rT0waxS0xsLCX9UcJjA3yQTIgFzkDvXS7cIxRFWymaXmKB2F3r3A1A>
    <xmx:rj0wa2vwiuQg73MqtPNjEGnlqGZe3t9dTrooeLhjIKlzr4ux-F68iHog>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 26 Dec 2026 17:20:28 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: clear the cancel callback under request_lock
Date: Sat, 26 Dec 2026 16:20:22 -0600
Message-ID: <20261226222022.2948575-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224212337.66978-1-mike.michalo@gmail.com>
References: <20261224212337.66978-1-mike.michalo@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I did not find any issues in the code of this patch, just two nits about
the comments.

On Thu, 24 Dec 2026 23:23:37 +0200, Michail Andreas Michalopoulos wrote:

>  /* Link a fully initialized async work item unless the connection is closing. */
>  static bool ksmbd_conn_link_async_request(struct ksmbd_conn *conn,
> -					  struct ksmbd_work *work)
> +					  struct ksmbd_work *work,
> +					  void (*fn)(void **), void **arg)

The work is no longer fully initialized when it gets here, because this
function now installs the cancel callback. Nothing on this side says why
that has to happen under request_lock. Someone who goes by the comment
could move the two assignments back into setup_async_work() and reopen
the race.

Could the comment say that the callback is installed here, and why?

> +	/*
> +	 * The work may still be on conn->requests, where an SMB2_CANCEL that
> +	 * names its MessageId can find it. Clear the callback under request_lock,
> +	 * which smb2_cancel() holds while it runs the callback.
> +	 */

This reads as if request_lock were all that is needed. The close path
runs the callback too. set_close_state_blocked_works() holds only
fp->f_lock and does not check cancel_fn for NULL. That is safe today
because all three waiters take the work off fp->blocked_works before
they call release_async_work(). If a later caller releases the work
first, a close can call a NULL cancel_fn or use the freed argument.

Could the comment also say that the work must be off fp->blocked_works
before this function is called?

Thanks,
Ian
