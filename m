Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969285;
	b=4jPIzcqARTPoQ9ZdMl6+z5rb/Jkub56pnJA8xZ4jtMWN6VAk2dCHcaXt3/lROFDTUjsb
	 koDRGkv3kjMf49h9lSsv9h5AjG3hF+SbPv0cEB3My7fEq72d+jur9XDWAS/4nT2ZNEBXx
	 YETk7hS4Qcqi6ATkd9Xi+gU5Pg+z5b06wtE9u5L72i9Hb46GYs8rG1ABBZRg4f61WlFnx
	 tWMb9sKnFARYK/+3H9fN2rzVg4iWzfghhi5ZO5lg/gap/J/Ha0H0HwctgCscSeL6TUOnQ
	 B/Q4wYCxuJwAn77A0zd0xppxA3OFK3QNAxFQ2oxpuGDX4mUmubKawnYLrHPy9VQU/iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969285;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8x6UTThseOUv0iaB8FhyzIpSbsOdteGYFNWmROO9EVc=;
	b=DflXgKMVGbK1cny6aP2bW/4DzAAWCHeP0MQ1T+ARxE1FoiNjZhHptFol+a7rXCmHbVn3
	 YibH8GtTPtSggr9Fk3kZMFIX2n8TueNnWWLmWrISsNLZuekksYByHSPJG2Mx02q2efCGt
	 c83fV4dE0xtIf8s7szvRyWRQY592IKiCcjeurtyYnDUEQqvavPF/giWKR9JMBPmK3Qp+V
	 g3ne7GiXF7/5woxR3z6TqRM0qOQMRvE2VoRwjnE+9D8KUIPJ1DVkdFK86QWFX8GOS5NUe
	 Ns40Qdb+mKkRHviyFG8ILTcjfkc7x+rkqjvKcRmFDDMTUjXVdxS5ViQiGt4pq4U4vdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VmJSg6JZ;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65177606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65177606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VmJSg6JZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797969282; x=1798228482;
	bh=8x6UTThseOUv0iaB8FhyzIpSbsOdteGYFNWmROO9EVc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VmJSg6JZFF0lAMiMYCrfv4ZH+FTlV63tSPCGNaXAb5gZyT0juqt8hnpkQMUpac5KB
	 YGRZifeOGoQ3cmzIX52UKT3H+sNIT8KgqWrQFwdax6FJMV/lgD/GhFj0oo4D8UDVxn
	 SJv7UNm4k2njJVX0rl5uRmYX8x3ynyJ2fZFnczI5ZikrXak1SFl3cjrGJz8GCCzt1J
	 unYsH0Bj1Nct6FPr27LdPb8DUisu1WmFB2DTKkf+y5+4ri2/eJTEfkmcsPL16yFftI
	 r1+DJ5TpFc+JNN30ZS2kGu7JBb9mW7HxPlcvp9FHwI4zvAQeAvSywvtfO15yHOZXAj
	 930cYDkh+IY+A==
Date: Tue, 22 Dec 2026 19:54:36 +0000
To: "H. Peter Anvin" <hpa@zytor.com>
From: Zaid Al Shareef <zillowez@proton.me>
Cc: Ard Biesheuvel <ardb@kernel.org>, x86@kernel.org, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] x86/efi: Fix mixed mode boot with RAM above 4 GiB
Message-ID: <59804LfFMmLZFrmIKwle1NzfnDY3I5Hi7sRZIxXRPUVVnNuWdynm6EpFjXPF-7lZi2Csrz_6Bbt08k2KacFYP4O2XA79F-ZsL4dBy3qdwek=@proton.me>
In-Reply-To: <95e58246-a940-458b-9363-e1e099e99b0e@zytor.com>
References: <20261222-x86-efi-mixed-fixes-v1-0-80ec5efaa978@proton.me> <5e819918-bc00-4dff-add8-893a231257f4@app.fastmail.com> <95e58246-a940-458b-9363-e1e099e99b0e@zytor.com>
Feedback-ID: 82360170:user:proton
X-Pm-Message-ID: d5fa63854c58c7e057083d5b60b765e82ee7a48f
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 2026-12-22, H. Peter Anvin wrote:
> It would kind of make sense to simply filter out memory ranges > 4 GiB on
> UEFI32. That's pretty minimal, and odds are than UEFI32 got it wrong in t=
he
> first place is pretty high.

Yeah, that's better than what I did. Patch 1 can go away then, and KASLR
just needs the same limit since it runs before the e820 map is used.

Ard, would you take a v2 like that? I'd test it in QEMU first.

Zaid
