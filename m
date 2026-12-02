Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219879;
	b=0HdY8mU0wEc4NbohtBQ4T7KSmbH2gMnDnalOVF9XDfCwbAbkvuoCzp2rS+4eJqmrXyPO
	 mlLrEnzKHltQ7+ZzGL0Pt11aekNDKsQ9Azh2LklyFUmjFHZa0TgUDy59KKcU/JppWgwfo
	 TNkicVlK/m10vnlyS7MXT9Z9aKmjqSZqA0VpifvxXI1wTO32yutUzZmlZv+ndRk6xnjf9
	 BKe/Hii37tIcLPKhTp5j8R3Ce2xlak30cKo4uHnigSRbCnuaCL2+gYSh7stMmvanV8Z0D
	 SlWugEvUN9BUqdG3vp66K8FIAdy8L4QgVtwvRdQiEJ3KXbomWkSJrv3pE3GPwwhLCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=msvw5Aos4odl2Vo63GR2vb5veULQBJVQ+OBLb7RyvgM=;
	b=X5iiUt7n7Ov8OZa8gQAJZusqaUmDEnMcM78LNbTBi1pZoZewaPiTkWyaCzRFrc1mOhAO
	 VHtvkA71n9Z9cNtbFYxSV9v+v7124yd9MMJFFwkjeHbNx9qv76hQq+js3TxcmfPzSg9ak
	 eqH7VBADBIVmb3TrLDk+65R0SZ09NnXGy/GSYgVC9lErpJcioMW/EzQDRoYZBVt4bmP6k
	 hlq8CBPnYcZnN9DV1sxiMGZKgCdWPKS62tDiEMNWo7VaGNsSv8r3RPUAVzps1Lxm/LhWj
	 nck40iLsQ8XxiMVUXPaeLMsTZM0trjstvsyYPyuWbPXQm3kP3C2DksnxJxKaX2uMGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=CwZ7aTkB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="0mDwV/8Y";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79298606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79298606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=CwZ7aTkB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0mDwV/8Y
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 48BE914000F3
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:57:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:57:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796219871;
	 x=1796306271; bh=msvw5Aos4odl2Vo63GR2vb5veULQBJVQ+OBLb7RyvgM=; b=
	CwZ7aTkBdHrepgZGt+oMx2H+fNMlSvzclxveNo28Z1LsrhiH6bWynn/YoCyCkbub
	dYCHzs4U9j5vVEUBTLDJMoTco5tyCD0rsP2ZHsmUqdfBxnWEVzDvwRF5N1oui96P
	qxm+E3yaBq1BD55qQI+NMnN7EqCoVemi+BI51vQCitZBUawUbEEhjS/4159+tH2t
	M6bQ7yYzh3VBW6YCQS5BZO0vE1CaQVbL573P4AYKjkUdy8FB/5zjosYw5d+8rh14
	taxc8T6ezVX7uy2Vc7j2QwycBOnVMMszu1Fqnp3VUPFUnh+qw2vWtgDDm0NNLkaY
	vCQLrLJxa/YEa4hBuigzpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796219871; x=
	1796306271; bh=msvw5Aos4odl2Vo63GR2vb5veULQBJVQ+OBLb7RyvgM=; b=0
	mDwV/8Yy0g61I8PbdNJ/1dcZjZg4w5qQpdxbS4pSfoMgzcRVSihR4KCXPNjrk5Qg
	0qcG2JMEdthY8I0VT2H6cSN2BIyud6TWeLoXQ9mVNF/XhsNQFqClUC2KEifqc0K+
	4rSNeHKG1n68l0qoca5hiHHTQTk6/P2WUYyLsdSqTiXpp0Mr4QEhezxI6UmI8UIm
	ScMnBPc5Zl9ntGaAeraZcXAEcc9zSX7dCudRK+ak1PZ1i4ZTN9vJ5VxnLJY7KSIc
	glkBTjNUD0+N1OisIy6K+je+0vsQ8ACPmzGJ7Ec2Sfgbguil7CMOjhN7RVjTLFtH
	yL8OMlkULpYHZALfyJPSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796219871; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jaZZkjEdR8okk6t0Cfi0Tl4NqlJ23oIZbpBjaiYIbJoXMVb
	MePw7y6/O5NV9FlDlT0EdrcLNHFOglwifnO8nGMrG/Gm5RI4dr6517Af2dh4GKR/
	L5TBCVbjgelKCYoizkcn8tdbCBSMphB1cadE+YoAhRYfyx+1Q3SbDuOMcYgc0yxP
	n34+N7HLJqxCXuo6d0wrWXp0AEVMmFtGkUeG+Xpm0iLIQh6WhrrZPqzx79thVgrA
	ALOK0Knyf5WLoQEmBQVRhlf2h/yu8sTh5ErUl204z18S82rNPkV6aRstJlzddccc
	UqWTRzQpPyvSJQ5VQ30TUrryHvg2kHGCZ68LsXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7+ZPeLHX2v4Mgt6mNEGtAmjx613o4/+XK7LOfEVsmWE=:qUCggXNQzz+IekWSpp8Fv90vKYrAN1qWzG5RRX8zXs8=;
X-ME-Sender: <xms:2yMQa6ZSpIQ9dttDCJJ110VXrln8Wtv8iyBpP8VW-0hrwYdcgKkAkg>
    <xme:2yMQa4Mozxwd6J52pDpC8CU90Tpep-sprq8CZNrcU-RlEWq2zf80cX2JC705XIYoX
    Zx_o_BvjAH7cMAdBALw7tRLWmSCsN-kqIMc4Wi_2IR5dkIWJHVZtuMy>
X-ME-Proxy-Cause: dmFkZTEYTE7Yom/qlGyiR+WW7T1UWzKDUOM0e9ug1uoVTx89HLK+S+xMYcTOBKIkBIGOx8
    o5uRF6WSjvVY6Jx83C+UwDBi/i7XI7VqEnhaz3gLPuQVAKtQUbSLw6l6tL9TNH7/RB5DRq
    6XqvP8pmZwvIOh3Aj2ksHak2vEJjZQ68IZschnvXzW3eOdoZorh9XuQ3QWfVQmJ8jw6V55
    IgO+O7YZtelw2pLF9u8pVpwxAxEJwMg5XBdXMFdridXzVOO/YxEqROBhiDZbGYzxjdo4jO
    RpU8XrjwV8jZqGeIoShrv4wuhk65+LZPSadFaUXXxXgdnfBHrOTbBGfTOo2e3l8YIuX/rN
    7MQOaOMAKOML83DkF94Dcs0oCwURV/01S5ReCGrqvRA4txzMnuKpkCPD0Y8g0BzWH4WD4I
    6HPE+ArgeydXicRWtM4W0Ov+dnGHeuL+54dpnUhYu02eDpt7AipItQGB4mcKnZWzTJBDCF
    uN07CToFpyTRc5dxhZfWcvXTv6Hl+oLj50+WqkdrQLi+sPJYhuuREm9ZXVuA+u9arZpf1p
    RgLCsAVQ5Rb64q7J869Q5H7HRVI0XvHIPFGNmQ8viz/HVbH68qGollohD0WzMU3ySbIXtw
    hYF7b7QT1peN5WbDb14gQPQRWqdvB4sNg1ycM+X9KCOLYSI2ZcrhvLdd5MVg
X-ME-Proxy: <xmx:3SMQa7lLk4lwXMkT8WA354Xvjnl1yi0eFfi7iZmHGybIqO7UvmEcQw>
    <xmx:3SMQa-COFvZXf5tJj1ANukMVTbfzRQrU7Fol7pcOhrG7Jo3JVjpxjQ>
    <xmx:3SMQa0WAqb9Zd4CHdgSDqoV4zOUWDcGuTuCPPb0thdcLOwAqJ27N0Q>
    <xmx:3SMQa8_UVsK6YAoTOI6IfVZU3UJpBUCBpVO5KeDdK7ikdPuFuxnQKw>
    <xmx:3yMQa-SM7lXWerawjQdGo9UbZj-TJek_c1FVoG7kjAPB8gN6AeyQlW9h>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 84BE932A0099; Wed,  2 Dec 2026 08:57:47 -0500 (EST)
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
X-ThreadId: ABybpYAEAiHR
Date: Wed, 02 Dec 2026 14:57:26 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Nikolay Borisov" <nik.borisov@suse.com>, x86@kernel.org
Cc: "Naveen N Rao" <naveen@kernel.org>,
 "Dan Williams" <dan.j.williams@intel.com>, "Kees Cook" <kees@kernel.org>,
 "Ingo Molnar" <mingo@kernel.org>, "Vishal Annapurve" <vannapurve@google.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Michael Ellerman" <mpe@ellerman.id.au>,
 "Suzuki K Poulose" <suzuki.poulose@arm.com>, stable@vger.kernel.org
Message-Id: <623409cd-d3b7-4f4f-9de1-fcef424cd47d@app.fastmail.com>
In-Reply-To: <20261130120003.136771-1-nik.borisov@suse.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential guests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 13:00, Nikolay Borisov wrote:

> Cc: x86@kernel.org
> Cc: Kees Cook <kees@kernel.org>
> Cc: Ingo Molnar <mingo@kernel.org>
> Cc: Vishal Annapurve <vannapurve@google.com>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
> Link: 
> https://sources.debian.org/src/libdebian-installer/0.125/src/system/subarch-x86-linux.c/?hl=113#L93 
> [2]
> Reported-by: Nikolay Borisov <nik.borisov@suse.com>
> Closes: 
> http://lore.kernel.org/20250318113604.297726-1-nik.borisov@suse.com [1]
> Fixes: 9aa6ea69852c ("x86/tdx: Make pages shared in ioremap()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Williams <dan.j.williams@intel.com>
> Signed-off-by: Nikolay Borisov <nik.borisov@suse.com>

Acked-by: Arnd Bergmann <arnd@arndb.de>
