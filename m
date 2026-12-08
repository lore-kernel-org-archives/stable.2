Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728014;
	b=Dfod3rKAQnAR+HtRvA9KZEyyQ6Mx03yxeWxfM5vqZykWuHlDPzYV9AFRKyqAHf5+1ULq
	 OkPQumYq97i7lYeEVq8koFIgPunyzSSWZQXrnvZp2TStagA8QqeSxlca4+UurTvxLrkvS
	 jm+QXUUIQJ9mQzrYgk1fJ+0Td73DxeDwd4Mvw7Lkrb2/mkK/yLi3UfscWP0Tu5VstKN60
	 B7Le2zZsG/ecLZhUxtO1zgpZvA8vqC4sE/9BChqNqziwjNoGHuqMKU2NmZkNLrOZbPGuH
	 0PcvdnSGi0p2xBh1yvZP8XJoIb/4Wl+pSSMCLqDj7Y6abdDAxmUcByob2YpPb0cqK9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=r+8tLsKuQ45cHtr6Omt5HkQPwaAIYpigYgBOdWr9aVk=;
	b=DO2aAo72Qro2zyb/l3RgiJgcLySOy51N15AQNUQyex5dlK+YKfmL+pAPaqsxc5hp0MOF
	 tuo1W3QEge0744i2mCYEgvSa6ttHT4tAm31ht+fRQvJMfoqo8YNag+qX6Nuro3M5Rj4Tk
	 0gJGwUlfXUr96ozIlHyTWp2LP6KCdYX93f5MzUNwOszKbmyOkWISJ2GOa1RdrzQCegZRL
	 jPsTRzf+VCAILNg89uJZkEReoHrbvz7pJfG70s/168miE69RurUvIQZ3XS9q1OpZzEPG4
	 Dc54Ok6lGu16sMk1leIoq7hqkyUtZOyWcllpF3kVUNWs1qMyJu+hbBVdlRgGOQ2l0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oER0y6qI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FRBKqoR+;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F68D606A33C
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F68D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oER0y6qI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FRBKqoR+
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id DF8401D00208
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:06:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 08 Dec 2026 06:06:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796728011;
	 x=1796814411; bh=r+8tLsKuQ45cHtr6Omt5HkQPwaAIYpigYgBOdWr9aVk=; b=
	oER0y6qIY+zhAibGiqDniUB2GrrdiNQHl7bXWCQr+d16pbj0cDxZsUoORzYhOUCd
	OzB70E5Gshe4TjfvmgA+pGcSMDjERXSK4b0oCf4X0MYH/Pf1Gdr/0un6nuHRfC98
	p3lvT/YqDCsRCbybbGTemoHNsX4abKxLBvoZSOUjF/VDr0jhxTwYXoH74DgRGhie
	UNZTGyfVvX2fzhbBIHVR9Z2Ilphzalq2luhEBH8+hvVoikKo033fUkEyqx8EBkYf
	WOBiS505mz6TgxwvOOsqBef8ZkuoJCgMp84F7rtxJX7B/teWoizpO2LXmeCtrwfn
	EVB61ziohVf/VdpT7fhcLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796728011; x=
	1796814411; bh=r+8tLsKuQ45cHtr6Omt5HkQPwaAIYpigYgBOdWr9aVk=; b=F
	RBKqoR+2Lo75hiA+sTBDL4hzUp5Ed9H3kUb74xwDu1MEpB57yVnnF5fm0Vd7HDcO
	ypmhbo/auKUhEnJxlzOd5GqXFqo3wpyysf4964iuhjvLhTSSuwGx2cQWDwvLnR41
	JMA2O5kl94HvZ4qN4pjtLEDxVqIuEbhwsz78xxnCmBibgolnSQTDJV1rHvtJLgxT
	7Crt+6t/nC5hrxYVS7wpcDx8CVre4MuyLJffK/eSU1vDfvZZuteg1fCwzMWdmwKZ
	fn+dAYJZBT3q/4vXGInzwsaDK2cFuBlTUkoC+EL+bb/WcdWIkkzptd+63y6t+cs8
	/gocoC0TmwaYAND4KPIbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796728011; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:RPwaBmWMW+FrIEYi5ag00gj+2/Nako1JaBW3c0WS0a4HyFP
	39vs2edpkQGtfd47sEHBFROchCVHKcwUF8lc5rMPYkll/VcJ3ZNilmYlnEHBCGvG
	clZ1GoVUbGiV/H3iYHAbCeTTO7YTgZc/6H69XsjEHX1G+FFA9HvfSAmxKrczwudS
	hdiJr4bbicVEUYotE7yrpUujtbkhA81MAi3bIDuwiv1d1oINklV3xBIvsMKoXsp+
	iqaMBhgtnJL8Hdc1/LkVOXtvht5K8Lc/Ge2Q2ytR3t4AfbFZhmUXJzk1UrC6ocIF
	/RyRgGFk+oszZNO9LgzBpUg/5raTAt+bh2Rt89w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EWWO6Cb0yw0tJL0PFYyufoT/ASxxKQ5ugx0XY2CyEuE=:6nvkDCHoH6lYRGibot0Qx7MBw/jmKRV8Kvl4rkEH5fQ=;
X-ME-Sender: <xms:y-QXa83Lp9qabhgsOXPShifPneyhzCr03Qj65VZjJxpv4zTHIJt2IQ>
    <xme:y-QXa-rDGdgQlm_klFr1-M0-73tc1ef7s2pMyf4yE3B2SgKLEVKKvoaHt3dlp7fhr
    1WLMGZ0BSukwv4DL1DWSCMzBNQj-pE7C6_KaiLQ-E_fdK9hzYCkMfka>
X-ME-Received: <xmr:y-QXa0ixX8s3k790hsfSZ-suvVbL_6yeEXONkcV-xViTmUGq5fMkEJCih5mOBLTvJhrRACkDBAxqacTFXL6vkxok>
X-ME-Proxy-Cause: dmFkZTEQPnyYTJohBLlHA11Nxwne+dgFLtJgujEE5XyJixjI3gB+nRa3qLV47BCZ6weMEk
    1ZDBvxE4FbhuPGebP3SFjWcE7agic8FFTg57X0R3lWXnYyOhD3Uh5qIXzwjUTnxD9dHVKl
    mvkNmoMpJjSm2gKARMF+dPUD53I7PE47scQehq1MFUS5bNeT1mumrIEf+hEOYWhyDj5Otj
    olVrGaL2Pfu6iWQ6pJA4TCL7uEB9SZuUbT+8N+ldIyzmRKUdI7PfiOk7TvaFtntnWU6xWB
    +SH/wURyllI9CTvBBKy/ctrwV1Sl6z60I9GeoOq8Mrqv3Qlm/i0CUbdXQdnG3LUEAN+ePB
    MoWAdE1ffdVmHXpj87hxoI9kEByfg2PTlNa5eQ0YGTmc8SugtTRR5uYyZ3ur1seJcbz/mj
    PEWiyHFggR67kqEazzrtcpdZe9tnp0CHOis0UpJhJ0wZG24azy/LAAfOarUSQh9qHds+9l
    Njw9jnPhIMfiVg048nL79inYcV54L64vOCtBVZKbX/DDSPl/4dUHPRvuiGf5KJHsZQbNgn
    WbZ4Bgs1tXDyCxXa4H/PgaCtcDp1Hi6frCDdL4ZS/E6Slljonjq9t1xhkJQJBOTlSGdQlY
    23z9b40oFjwdbL3XMIRbgAjy44qY1rSrHtV526NW5o8Z1mtSwbXNyrUZz6tg
X-ME-Proxy: <xmx:y-QXaymLGCOlfVlcI53dRclkCrDebbKSy2lNiGW0_KGdIfxXi1a6mw>
    <xmx:y-QXa1qel-qHz3bPgdwenSI_e7JBjCPfYaXISq5TeYinvnPLs2Wtig>
    <xmx:y-QXa2KGUQGtO91XoHK1LXFdd1ZMrQ8hQYcKee7yUfWIGJMJHsjr8A>
    <xmx:y-QXa5BfxiJUProhbERQO51Q3oprWaLRjot9rDjiV7SHaTzTkRp83A>
    <xmx:y-QXa8KxOizg0NdKWKUUU5S_-doXCYpWkuAAsu7TcYn2_dC8YcG1vaUh>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 06:06:47 -0500 (EST)
Date: Tue, 08 Dec 2026 20:06:43 +0900 (JST)
Message-Id: <20261208.200643.1368180304479947926.tomo@flapping.org>
To: yusq77@gmail.com
Cc: a.hindborg@kernel.org, lyude@redhat.com, ojeda@kernel.org,
 aliceryhl@google.com, fujita.tomonori@gmail.com, boqun@kernel.org,
 dakr@kernel.org, rust-for-linux@vger.kernel.org, tglx@kernel.org,
 jstultz@google.com, sboyd@kernel.org, frederic@kernel.org,
 anna-maria@linutronix.de, georgeandrout13@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v5 1/2] rust: time: keep Instant invariant when
 adding/subtracting Delta
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261208075259.10310-1-yusq77@gmail.com>
References: <20261208075259.10310-1-yusq77@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 15:52:59 +0800
Shuoqi Yu <yusq77@gmail.com> wrote:

> +    /// Create an [`Instant`] from a checked [`i64`] arithmetic result.
> +    ///
> +    /// The [`Instant`] operand is in `0..=KTIME_MAX`, so `None` means the result went above
> +    /// `KTIME_MAX`. A `Some` value below 0 means the result fell below zero.
> +    ///
> +    /// # Panics
> +    ///
> +    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and `res` is out of range.
> +    #[inline]
> +    #[track_caller]
> +    fn from_checked(res: Option<bindings::ktime_t>) -> Self {

#[track_caller] on from_checked() alone only moves the reported
location from from_checked() to add() or sub(), both in time.rs. To
report the caller, add() and sub() need it too.
