Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210831;
	b=m6ZW6jjZg5coJB3uOIJtU12mzD//z91vHqpyPIsHxhSgIztnoR9wkvDcEr/hic0iJ6jF
	 xdYiQ74N7TCjLnstDnFJy3GwjMGcHWpo/YJS+gsVNLZWMDcwPcvEiRgoihXLKNFEmBa5G
	 GmyK6WF08OGyhkItqOOZeOU1dAYZWgrhScGPk3bf3LsavxxuwmLanGa8hLwT9fCk24OgE
	 pJbLsXDvi9AxMVL1KIfSYe83NvV3bpqQl9f9cPDRFgEzX7dBVYK7BpkLh+kB0O5lA8N38
	 aOBbpRfE6D0rKNiQCGAD10TYTFCAX18Ko3Jy4jYk9BmJiVK/v3dK3PD2VgPphsPFTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210831;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQTGsU3WSv2mk4lfXFxgAPlL9vXD6Ep95pgNbbcR61Q=;
	b=AthYiq3wg/1jEdqVBuBNiy7y4u5ZoK5DBaVooWbCRZGfim5LJFIdd3C5E3BSA1TlHU1F
	 kb2CFKXTaN+FofrCXB4Qw0EZ3Raa52haf5YEnSBkKUBN4y+R/OhrzQdQiORIkHaVNm6nX
	 c8pVNBkst7R05p887yrZG+Hz3Gwl2ZFyW3sqppfvYbV/b9yeV6lYx80xQ5viEK4XyJz9E
	 rwkPHCC1kzB3eq2YzgqPApiatthNoNJfcMfaWJIb+cMOB6aV60hulHQv1xfxmo8gGAfRc
	 s4zHAIt84guxUpyoYnFvKZ8oWKNSwrnx1EMG/9Q9hxj3u1T/8LUqRjGOTyxbBZBS1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b="PEqBIF/7";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=nD2htbVj;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA32606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA32606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=PEqBIF/7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=nD2htbVj
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BA87A7A016D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 06:27:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 06:27:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796210828;
	 x=1796297228; bh=GQTGsU3WSv2mk4lfXFxgAPlL9vXD6Ep95pgNbbcR61Q=; b=
	PEqBIF/7XkHnmTDm1GcGeBt9c56Tybh/wvIOk70ZOOwUigJUDKgWp9EylvoWMLM/
	ml47qr5RZe1eEcVBgueIzhGCv2MqNV2NGScM2NgEyQh5kES+sft9UazrXF2Y6ZrB
	dVZ3YnMCC6gJy+xbBFYRV3lBGj70IXROXjL6o8XcYrbqX29+602Q3VCo1IqzlFRt
	Kumph9H3oevhjAATkzTySKmjSjUuG95Q+UGnblHRS57+tVboeujqsnjDJ266uXtd
	jsdgVQltwzic0xccm7lcGTg4yL4Y1i9DFcdR7CVesuzcP07psquzFjLMf6xgd5K2
	iy8yO7N8wozEopDWwHtXTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796210828; x=
	1796297228; bh=GQTGsU3WSv2mk4lfXFxgAPlL9vXD6Ep95pgNbbcR61Q=; b=n
	D2htbVjwlpeTeGGruzJGVb1hYb/DG3xAwXSbDaSWQmfQasYINK9/dqyRZvBM0O/b
	GPgCqZtPfLeXJz2n4CC1v2EWNddJRHWzxrq9tSEKBngSruAzMfzkJCLEgv9T2ZKk
	QODBhRfUfNI4bI8NAyQQpejeK/rk2yQgCLic4Q8rO2ipEV/NcCH4015kA1ISlrp5
	HX45Jpn74/ZJPdsP7I/rMuAsTzA209f/JVsQyOYflG8w4YbNGEqyvcpvbgiVmicR
	/7RjCa0t349N61kz+69TeAcD3v51qk8kR4zIEZ59g3RMR52snw8I6gdFPfWmGf6n
	R26ukZr6JSUDX1Ocg1kkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796210828; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:mgyjXN3pghKhtHIrreRZVJnDPdgSP/iZZf5VJ+xaU+1cBx6
	sT4Vb1kCeL/1AAdYC5enu9RZiOuS1Vv2XUdIvq61w2X+O1S6hFDVhtpMmhAZ7UdF
	95p1Pq2Xs7rONt3ruk2PqgQL0KT4dm43gXX+DvLFA66sv4/9zRbV4b3zBp3lp2ra
	m8y1roRPAujM2Fiw/bqX/46S6qhMBrLSCN/6qM7XW09qOPddJawUGSrgsXfwGc3m
	oEkoxNlEaAyuNlMh4lVESRp8jxdQzoTie9c3YjDOXO6ifdqUrmoWGT5T4Fg8lL5u
	m/dgtOxtOFyucBPw5IZURAzx//EDHhw3InALl5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KaEYIjOKp5dGoZCyy2r5ZSbZ+f+KbJccFmxROsMc7pw=:QqzwHIhnpn+n8txkyOPp1EQt60sSrcix2eCD7nefMRg=;
X-ME-Sender: <xms:jAAQa1xblw4GRLTudJlGVJKLbiDJYjiMrEaYLoTRcFFK33fSLCN32g>
    <xme:jAAQa81d6IlsiMb5pN1x6j2K3Akvm--2g0qLRyFR7T5BNmtAW3uq7XwOaHo4u4Ilg
    czLraIL-6L0XtmRiG3Gqx8EeRligZciEH1_Q-h1Hp-TC5_x7Jp1>
X-ME-Received: <xmr:jAAQa-8o3dWYBIk7Ru1Dfk3i_PidUfsZpxJv0fDHnP3AAlYCzFn0oyn5hgbIQ-b0anxJzKuWCGFmp_VpMzQVR_wj>
X-ME-Proxy-Cause: dmFkZTEqPXKna4z5G7SCtc7lEy51JxmIgmd25N7nfy/T2Ud+Pf6SFKOuJBQqPXX9g08kip
    0T9eW/oCfxyPwBbZrAxlLz9KE0Wj8Xi5yQLbdB5Ff9W3dk4oINT8Hd7y4RDrBmPcioJSv9
    ZDIrMzYXJvGxCjWKvtAKXVX7lypZEjt8xxX1EPUHYZ0q5Db/XL99GdkgZZ6Mku/irmNEc0
    fMcEW87nwTRCGC2rwpUtlCxlwFr3iMXK2sz2m8VWU+nD+zgttzC55YVfQPSNoma166JYfq
    KlD9FLfAonScNu6X0WU2Kp87BvnmAc0GOR1DlxkyVr8aMeOzUNgHSAf/2f9x9lrwH0c0j0
    kv6C2VLY7wS7JyypVFCtpqg8L/LtldkfcOn7tbCBUCZ4PhKDZbSztYrKT11moXkJMG5cMx
    3FLDE7mcI+wx3QCDZdA0W1MXBFn4yNk7giiAjOqLd/TXBbMP8pSmqCrEF/tTA9/d2mvaas
    OHDI3PiZ45fAQktdC6ysRGSa95583mMARzbdia6IawCMzoIpYiuFHG7muFHlxYnruwotmh
    BibaYK/V2Mqcely7vIdlq9wXeFCxLqhb4R08Y0hsV6DsLEKAWQHLa4FzKCXnUQFcnzKMua
    9M7Q05Mq2XidhHJ7RPP0I3Fv+XkCEqrFx1LQY3YEU5hVWiiEQuM7oXNusEbg
X-ME-Proxy: <xmx:jAAQa0SH-HPaJ21SE8tyqdRJMPR_pUJ0Ofcp-aZXBKdgnjfh_sN_mA>
    <xmx:jAAQa9k3Wmk1G7gAaAiS0IeclS1xJSbh8fpIK7Rhq9Oi-M4Uh6sX-w>
    <xmx:jAAQa3X7KHNmNl_VW9XsfKrvIJe6Lwc8R2Jdi_qsic-4wup6toGjKQ>
    <xmx:jAAQa6dKNpZ8xl83RMPiN1RjMNakt6z4vYxO1fcCkEfRDckiazkPqg>
    <xmx:jAAQa-JIPrgPYSMW2ZG1BStHD6U6hvCFFh6Xin2k7QDnPo7eh6lI_TLe>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 06:27:04 -0500 (EST)
Date: Wed, 02 Dec 2026 20:27:02 +0900 (JST)
Message-Id: <20261202.202702.1454196968303324239.tomo@flapping.org>
To: yusq77@gmail.com
Cc: a.hindborg@kernel.org, lyude@redhat.com, ojeda@kernel.org,
 aliceryhl@google.com, fujita.tomonori@gmail.com, boqun@kernel.org,
 dakr@kernel.org, rust-for-linux@vger.kernel.org, tglx@kernel.org,
 jstultz@google.com, sboyd@kernel.org, frederic@kernel.org,
 anna-maria@linutronix.de, georgeandrout13@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] rust: time: keep Instant invariant when
 adding/subtracting Delta
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261202080227.898512-1-yusq77@gmail.com>
References: <20261202080227.898512-1-yusq77@gmail.com>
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

On Wed,  2 Dec 2026 16:02:27 +0800
Franklin-Qi <yusq77@gmail.com> wrote:

>  impl<T: ClockId> ops::Add<Delta> for Instant<T> {
>      type Output = Self;
>  
> +    /// # Panics
> +    ///
> +    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and the result is negative or greater
> +    /// than `KTIME_MAX`.
> +    ///
> +    /// Otherwise, the result is clamped to the range from 0 to `KTIME_MAX` and a warning is
> +    /// printed once.
>      #[inline]
>      fn add(self, rhs: Delta) -> Self::Output {
> -        // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
> -        // (e.g. go above `KTIME_MAX`)
> -        let res = self.inner + rhs.value;
> -
> -        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
> +        // With overflow checks enabled, this panics if we overflow (e.g. go above `KTIME_MAX`).
>          #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
> -        assert!(res >= 0);
> +        let res = self.inner + rhs.value;
> +        #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
> +        let res = self.inner.saturating_add(rhs.value);

The doc says a warning is printed when the result is clamped, but
saturating_add() and saturating_sub() saturate to KTIME_MAX without a
warning. Only a negative result prints the warning.

With overflow checks, both cases panic. So without overflow checks, I
think both cases should print the warning.

> base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753

This conflicts with timekeeping-next. Instant has changed there.
