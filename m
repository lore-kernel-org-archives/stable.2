Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025199;
	b=EZ+/hhojCvapDooJz6gIAubzMvYDfW6KPU3nIkn2hKVWjitugnN8sBlgOXeSdGPGZhBc
	 yVowkrBpfFrlpj0ZKdR09enuaVrEzLR9+kUlhvirJU4ByN8T2pv36ECf9IxyGmuhsbiC7
	 y1VGUa22r0mVYDbfqseuzgv1SaZNuInnjAUEzHI616Fpk2+9bZ3dfCHWC4o2BHoke9IOi
	 qlYscrlHRxQgG9z/e8V6yBgs8jWsJudqrl4wohDj8fZjuo8/SYSKSqy9Sz5cntbJj4vbC
	 /SRCo8NGbvEJlYJgjDqzlsXOE9PrKWzQRXMRVjCYfEdcrfWoCAsaiyQwXjY74Ucmdvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=;
	b=gLPEYJN/cSlZIU+x0slKAMZ0ah8XhPf7bHX2vsClg+ndMUnJznX9kYlqS4xq7g+a7zFx
	 9brabu1II01l0waN5wDdrKenZUMQ21WkyerSD7eop1XBTM2ylHgNhrH4jo24XwRHCKWVB
	 iDBRfGq5lGk53beLmMWjor6UonGHBdQ4kOBeet2aGfhglQewNypo0HjQ5Cp+IKci8o0KI
	 70d6klCq+rvITvCVQLHZrzU0FNY+rJbLO7C4Hd0PHXygKqCWhwVfyF0OCvNXEa+gNAJwR
	 1d0JKO9ELYMc3l6m8yTcRhOzy4cYBa1oBrp+kOo+AuFoNhGPQu3wIUlL4qjpUdHqLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b="XTCTI/Go";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S6fkZyFj;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE62E606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE62E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=XTCTI/Go;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S6fkZyFj
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 11385EC0424
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:39:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 16:39:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797025190;
	 x=1797111590; bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=; b=
	XTCTI/GopsV5NtrRMq7s54JzKTY3sUdWXm+Jwj696ha4AImuXDAE0h8QIYgD+Qgc
	sJXiswNSzGGaISHshdl2B5ZvOXIPaBZF4QmgXgEtdTzMoasA9ZmrErFIwq0XwUsx
	pZXdyknWVjFdyIM+fqKJ/mOzzVZuFvruv9qv+esrYabtgzFeqvkRqH2TsPMNPpyA
	9smbAEIKIHtprq9L1M23ljKuOZ/zFE5qy2O9tqpPp7hCzmJfg23qCFeU1JcAkWk0
	JXnnrZJoGCd7VN4DRLB/GtDXfL4shXI3Hc2tXWh7GjKCnbugnMmfMFe33Xaf0vVp
	3kT+4ceYHD8ND31fuZUgdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025190; x=
	1797111590; bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=; b=S
	6fkZyFjDbGZLI9VAIa1Xhvl7DbxctfGy5LIYYZA/F6IY5Z4DoHmJ4D762PcFEEbT
	DSzl/xN3HhnELbdrEDOl2p0cV1gct4QNyS7cC6bQT4dNl0lRC7OoPzzPV620l/ZW
	QdIGsOLGEiVz5sjWGcKFoH1G74bvAdEIB4nAYz1Ic3VNDE9QS4IcibI5GSele+ei
	yhxtGqS8gXGM69s2+iVr102zLVHaJ4PBVuQNL+3kmLaI9b1kSpt84xleclFkJIdB
	b5qmcczqzisSWCWXRGHaYKHv/J0jEF6aAt3MrflBkG0/QvKPiDafMdGB8S9oKneh
	t+JLW7VL7Q64Fjb5agu6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025190; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Pb2Bsp6quxwo7f5gxtLCSVDiaScA8ij6P71l+HQ89wxWM/L
	cyeA7hFuH2jncqmaW7rZrFOgEha25VGM6Dl8yUUI2ykny1TqFj73AMvtDdgTMXqL
	qXqtixEo9mx1/YHn2t2cdsXgpRlmFyPwNbgsLmxTSJfv2hogZ1UHFvKByIoXKGsz
	XYo72bHKKweiS4Crair1sCMUNq2f3C/hkKw/PbM1eHDbZE4zfeGtnZaJi4nBSjUG
	Gws0Yh9yGPdTuU2kml9sICqC0UbXrdHFhFte8kTMavBko2QsTxfF+TO/Ovpftznf
	F1WeihD20jbYD4XairGad4An57SNaEXKCtkAuFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6hVM0RQTAgBb0v01cCRhxAud75aTxUrQjlde7G113eg=:TuKnpZLD9a+V3xi5oaBwmD9b8VHvpxrqGTYnMweZsz8=;
X-ME-Sender: <xms:oW0ca9YkvWrgByyIMXSZsPNpBwHD60UEWrqYtab-cgAcWPsDVduDjA>
    <xme:oW0ca_PGd8Y2fcWa6ALXi3H8Ro-8X3-zzT78VDdyASOnlvT6H0tNDdRKBITRF_Fe0
    AisJ5rIUqE1mb7Sv_geO75V1wlNZgVMCjG_Ay85k31Hv9MB7G4De7sM>
X-ME-Proxy-Cause: dmFkZTFCtRKw+L3Rm3Hxg1gQLtpaFftpKDRRyKS6f7A5ekV8dQlJqm8apmNY/v2Z/pmtYP
    PTlDzNDteJhapNvE6JH4r9Wa5DO32ABVNsz43NuYLfmWcb7EH1HrsW1hhbCD8Fcz9PC2j8
    YtGWboGNvFYDesci2IdHIDEiPEt87GFKw5LNRz5R+/mIgBUydQTzM6ChBVoyIQsCB/WFtX
    pi0Z8xPeg3KBDU+NEmfPGzBrSpmC8BQV2guwcUu043AqudvuXla2T/LdIOPl7n+SQdnFic
    5tqf35CBcnLEO65jPmO6QkAgevUO9RdEFntdZb9zoK60Y28oyWYByVGvGxeNLJLALKEzTN
    t+YpS2hkJ+qp7YFaXitaHZLqXpJrcndBj+fEPlDn3bVAlj73pVYkXZNH8UqWhB5gwAAQoT
    fUWT/pySfmbF0WGbmnLdZIu+AkpSu4Xa7525j165aPWMzWt/90KP8tpH8KGjDxdk10FGJu
    ovVVbgmtlgdz2ICvsOnWVXtbRc4CrMrRymdIKV4GWmvYv3OXnEjpwyWCx4VLjyELLICc8O
    hnRymutknKuAq3t/WmOmttSwEknI95BAZI3EsTgsYW6pkQh6Vg2IBoYPZEnr3zWTZ5Q1Qa
    FghX5tyGiwg1S3OMN1AHzLChXeEERl1hKmCajGmmcvN33iV6+wRIF8VIh1eQ
X-ME-Proxy: <xmx:o20ca9qbbHXKDYw5stJz4S0ZSeZ-QbOWqFtKLmEedA6uIgymcNkGxQ>
    <xmx:o20ca8C3HI2DE0siL07aaiCI4LsjzclbPGEb9HTkwia98AymH_1jDA>
    <xmx:o20ca-pNDAoVtkOOktsPrEyFoh5x46cLJyS4RLX8ch87KbpbjQtioQ>
    <xmx:o20ca3B9KpyIz0qlHg_QtMH395zYnktlhxZ8r7G3w2e0ggwo8QJUIA>
    <xmx:pm0ca8nc8N8boVhh3qEjeFAVMAEnJ8QsIzPafP0h5Xgu5q0YZpeBJAi7>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5072532A009C; Fri, 11 Dec 2026 16:39:45 -0500 (EST)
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
X-ThreadId: AC4ZuDaUD-5g
Date: Fri, 11 Dec 2026 22:39:05 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Dave Hansen" <dave.hansen@intel.com>,
 =?UTF-8?Q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>,
 "Sasha Levin" <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>, linux-mm@kvack.org,
 "Michael Kelley" <mhkelley58@gmail.com>, linux-kernel@vger.kernel.org
Message-Id: <07490901-5ee3-4f69-9c3b-8967d8b8f6ad@app.fastmail.com>
In-Reply-To: <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32
 PAE
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026, at 22:25, Dave Hansen wrote:
> On 12/11/26 12:07, Radek Marci=C5=88a wrote:
>>> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
>>> 64-bit hardware? Is this even consistent with the current Debian
>>> advice for running their remaining 32-bit builds?
>> I needed to compile something in a 32-bit environment for testing.
>> Incus was handy for VM setup, but always uses qemu-system-x86_64 to
>> launch it, which explains the 64-bit part. And I bumped the memory to
>> 4GB since I knew x86 supports it, an I wasn't sure how much the
>> compiler needs.
>
> There's _something_ else in that setup causing this whole mess. I have
> run 32-bit kernels under qemu with >=3D4GB of RAM all the time without=
 issues.

As far as I can tell, the analysis was correct, but this only
really shows up when there is an MMIO area at a >32-bit address,
which is rare in practice because PCI memory BARs usually end
up in the third gigabyte on 32-bit systems.

IIRC there is a difference between qemu-system-i386 and
qemu-system-x86_64 in how they handle memory and I/O at
high addresses with or without -highmem=3Don.

There is also another issue that remained after my patch to
remove CONFIG_HIGHMEM64G: we should not even need a 64-bit
phys_addr_t/dma_addr_t any more now, but my patch to change
that to 32-bit had to be reverted because it broke booting
qemu images that have RAM at high addresses. It is possible
that both issues had the same root cause if qemu attempts
to put an MMIO register area at a high address.

    Arnd
