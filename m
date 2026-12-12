Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061507;
	b=wtxSIrkOJSNwJVrNnqiJKiqTHFWm4e9twCf5Wz1B+Gy+IHMKNfQTuWwzbCzCCiauiPot
	 lZNVYSMKYNEAEUwusIhlcgW+8mlSRHhrtKEE6aAqSLL01i1GiZPvVcMssrJodFZjC7dAo
	 vX0MK5/7KS7v6gmo7qQibiEzsGbGuqDONxszlLZnEI77h00cRlteFfIKn+BwK90YwJjZ5
	 SngbISMdOfME8rrcEm9sh25C6M5KjOTbeCRZlSquR+A8ICGrVJBXKN4CM3YfbK6sujVib
	 fyeNXDBBcv0CvcSpA2fCAsoRK/WDscuEzudvjs7+u0ojg7ZrlzjNAxHdFmz903S7HWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061507;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=o1pBef3FCWntjqnhzbqF5rZlmpjtE6NKSvLxiGxTtf8=;
	b=e8Q5JY1VZF/TmcwFbnXQhj0zmrqq/P+qt5UGN+PjIIbClUENHK8/sjW8NBs2XIakzbJd
	 sf6kSbnzi2gbmQoSA+l+3XgGmMXT/udS8JPVTgkiEY6S4ylTvLxppY8e91CRfrBGx38ZJ
	 zarnMGqH94zWJn9x+yWcXDBsLV88JX7HGtiX250d/8LZQg0b/5S6KcfHFQWq9D5RNfPtx
	 +rU5aHcClSI+okZ7mxVEL0MpoKxcey0KkqrXBKNZOMfiuLy+oTBLzBaAZUUciZuAiMbOj
	 IkAgDAOaxDjOmL1fIFOw1b5JvQce65oi8mYISlzjqviWXEdlPgxcTQqs9k8v7t077AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZM3w+p/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F9D606A329
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZM3w+p/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4520E1F00936;
	Sat, 12 Dec 2026 07:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061506;
	bh=o1pBef3FCWntjqnhzbqF5rZlmpjtE6NKSvLxiGxTtf8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZM3w+p/FD03kBDGrAOOTSC6OIQnejTyEXcv6Wuu8BH8Ds5anZWr0EYrTCtBm42tf9
	 ObVfMoyCz8S48YhZYt95KOvjGHFzA5m2kj5aBjZVRnZly4cw40p+KUCeTa18W/G90+
	 3imAk0SWLAxn6uzcJK0Y79qFb+PxMfU9jwZPko7BVhlE8qFE2YgLVCpdMfEPJp2ZMP
	 PDPYxYn3HD1laVxksrEWDq16BubDRNm+zpJsAKUoxH4NpaLhpPNG3Q3IqYns5ZzhvJ
	 9YuB5eLd7wjNsjgASFOpTy+nS36s35dNz9r++MsEYxHDipQv0qeQ42oORKv1Lc1gYz
	 0fJlw5u9nWhoA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 81C70198003A;
	Sat, 12 Dec 2026 02:45:04 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sat, 12 Dec 2026 02:45:04 -0500
X-ME-Sender: <xms:f_sca9MTt978fcrchtQkmZrk577VIQR_zZO9n5puGZJMHyBPrtPy3A>
    <xme:f_sca6zW1WtF8Fu0Y4weoeBdLv2vFD-DQUq3KIIY4DePX9ATqmgtUEG98SCgqkdjR
    0GzFp2Jh2BlLyVxczB8h9KQNmktuKUOu4TWh9SjkmG92P9zycK9VKhw>
X-ME-Proxy-Cause: dmFkZTEw4rHVH/OxQzKk03u9coK6lBldIpBKjtf5+OJ3mpOuXUv9XJcN+ZgEthdJ4ZwG8R
    ExG2lTy58DNhl2q5xjVgmUenU+wbvy3CJChZjBxuPPOXSXRqO6IXnt6vHfF4tgBXJASOf0
    kET8bDzoTr3vOcabHv1LaCNhbDbB8tVKlTwO9hCB5XYIRZzK1P8BtPeDBpNwAt6Yn2X1U0
    dRair43SXuqT4fayru55szqMDjs1NG8xo+qf9JPqzcuROql9sptn7SqAC51TKt3p0SuvaX
    5kaYYepQBhRsltK3D1THCGFS1uahc2StRyunl6I1wAm0g/yYjDaiLsOv9htY4Jv18/FkHk
    7xuJfqixq2Wk2QdVVrhJm4KQ6++SPfTGkXHh4TSMxZTPGACpOFbMHoQEQRaJ+v1jo5ay2q
    PxawS31XpW2JN9+lw3ZsjPmF45k4XYBnSmWxc8N5SgfmkXsielaC3g5ISSUezO9PjmempY
    mByzhHSw+G2lvLCRuF72tPtzLgpGkoQEZWXRbnSDWYie96q1AG70Su4tOXsi2Ly8tmxZL5
    EcreS3RxrmL4KPrlraxcerbb+4QDAy6FCYA3aT9KzIA3GErDNT1/Wa6KT93jEeSFr+rYEa
    LNa93L2DOa+vAQnJUEgJ2yF7dTZXYTGy9GKGg6Hv4upFeI5UEAuIsnYxr1Fw
X-ME-Proxy: <xmx:gPsca0ZlpZeOERhgNVM-ZmOGCwGFerV7mxmLR1tFn1sM70mg2r5tPw>
    <xmx:gPsca2x5-UjlJUR25rvzZTFLT1yQRJivx3OnL1ZVDvwq9feTcRLfdA>
    <xmx:gPsca0i_rcu3aC4TswCU-_HCH2n5QtxzlEa6-lfkamGRXA5pHocIpA>
    <xmx:gPsca6n9eIT7srn4p4NXuv181ZpqA2xlGV7kDKJ2oTMXg9LjvbLZ2g>
    <xmx:gPscayhF5Q8lCX9BfaQDIcceu2pY21Rv8Fvg7qrNz89roCEub9ka1pEE>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E0649F80093; Sat, 12 Dec 2026 02:45:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ATdDR1VaeI7g
Date: Sat, 12 Dec 2026 08:44:42 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>,
 "Andi Shyti" <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <39ccab36-d348-4a34-ac03-9c502ee77fa1@app.fastmail.com>
In-Reply-To: <20261212034750.2883173-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034750.2883173-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] i2c: synquacer: initialize completion before requesting IRQ
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sat, 12 Dec 2026, at 04:47, Yuanfu Xie wrote:
> synquacer_i2c_probe() registers synquacer_i2c_isr() with devm_request_irq()
> at drivers/i2c/busses/i2c-synquacer.c:576 and initializes
> i2c->completion only at :589. i2c comes from a zero-initializing devm
> allocation at :542, so completion.wait.task_list is {NULL, NULL} while the
> handler is already reachable.
>
> synquacer_i2c_hw_init() is called at :596 and writes BCR at :245, after
> both. An interrupt delivered in that window makes synquacer_i2c_isr()
> (:357) read a BCR with MSS clear and take the arbitration-lost branch at
> :374 into synquacer_i2c_stop() (:177), which calls
> complete(&i2c->completion) at :195. swake_up_locked() treats the zeroed
> list as non-empty, derives a list entry from NULL and passes it to
> try_to_wake_up(), which faults:
>
>   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>   Read of size 8 at addr fffffffffffffff8 by task repro/79
>   Call Trace:
>    <TASK>
>    complete+0x5f/0xe0
>    synquacer_i2c_isr+0x129/0x5c0 [i2c_synquacer]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    </TASK>
>
> Initialize i2c->state, i2c->dev and i2c->completion before the handler is
> registered. All three are plain assignments and initialization that do not
> depend on anything done after devm_request_irq(). No failure path changes:
> none of the three needs to be undone when a later step fails.
>
> Fixes: 0d676a6c439028b046610f7593f4ddb62680f1fb ("i2c: add support for 
> Socionext SynQuacer I2C controller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on a v7.3 KASAN + lockdep test kernel (c03c1a14507d), driver 
> built
> out of tree as a module and bound to a stub platform device whose 
> virtual
> IRQ line is driven every 20 ms, with a kretprobe holding the return of
> devm_request_threaded_irq(), the call devm_request_irq() expands to, for
> 1000 ms.

So you are use a fake device to inject spurious interrupts into the driver
before it has actually enabled the hardware? 

