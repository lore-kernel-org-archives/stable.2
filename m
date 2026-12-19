Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672257;
	b=fzqolwbIgTklaIz2W8kDV9NyidBElVYqSQ7C9U/+lXVflJQbXRND42WoCE75347qPgmu
	 WnnyobUmYaCI9bqsKrk7xg20SiBNcNX8c9F2E+t9sB7doYRSpz83wfPKXOeamVZbD0eC+
	 LSiJfzUwwEG9tU1/4B9sEnTTYzBnlUzwLzCgJUZ21Ynm0U25FKvbuW/cCleTHKkL0yT3p
	 8jCDuSxdGNE9x2gf67wXmY2MYh3VIveTZ+l7kXjTkhu5YpreQ/ain//m+by/vRjGIZBwt
	 PcNEuJzzLpPGJPcmgLB0CmJ0rHZTMs4lNQUx2hmFeMiitiv8xfdUHRNDZ0H4xGhQwGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672257;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=shXAbjL3IhsndeNlkmARx2P6LaKEfRzXS738uPCuLKc=;
	b=FxMTRurFu5JMnELjMXOgxN8cR5C9QvyK1alMcLjhmf/YUQ6XGdJ7oXAzV3gv38jQpR16
	 O1bdtsK8zm8F+0rX2O6MfuHz7R8d3cKymWrZa+d+/FpzfzUsD4blSk0SD7SL1zQDURXHu
	 CeDoK8Rtoh13jDMVlFkf5sR5VmDgw7gc0SvwiGXNhyrsFcBtGur3E7I+BidzO5ugQ+Odu
	 k+oLUv4hwlrDIpyTlNb1QRejPESQAG3J/5MVig4pgbjtn4TcnNDnKREEenzOlo2zxHtQq
	 5GMqyeDU14vrlQMCQW5ODEAEfLbQhlOBtUQeHmpiHzDLDFvXzSuldYuChvcZOdbB7UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gso6dVtW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NxuTaJc+;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB9D606A32F;
	Sat, 19 Dec 2026 09:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB9D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gso6dVtW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NxuTaJc+
Date: Sat, 19 Dec 2026 10:24:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797672253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=shXAbjL3IhsndeNlkmARx2P6LaKEfRzXS738uPCuLKc=;
	b=gso6dVtW1r66p9zfT2XLsXN510vzMZQiugX+jQHy8WWmfCWem0i6zf97w09FCG1KfBiZ6J
	zRED7JrfaEmp8yxTizu5r8XfRXkvaUTqaDv/vBOA2yqQ/V7OWY9Et7uJalTwa0xBYvGlqC
	UoCs0BNHzptP5HMTX1/9BqN5oM3RfKEsrnsEjiy4OLhD6zc9OaaYPeomI+YFfHrIouLcgt
	bA4rUDprQyOtN9eK6/jK6ZwD7RAO2RmvurOtEn1+fktKKigm8PjdBe9+uDFsUNNDIgoYAt
	h5t8cUd8g4ExadBlEsv6AcdePDs3Y1b6b5v9MLfxyj/qyHhe6CnxZ87+Bt6weA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797672253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=shXAbjL3IhsndeNlkmARx2P6LaKEfRzXS738uPCuLKc=;
	b=NxuTaJc+JnOWpBfPCJRSB4qvAq7F4K7ScOgkiuIB0NGZN8FJS5lrb5JG5vtc1nl3b/mlPA
	XkM8zbZRMD//h1CA==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Avi Weiss <thnkslprpt@gmail.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] timekeeping: Validate the offset for auxiliary clocks as
 timespec64
Message-ID: <20261219102345-ae170b7c-213f-427b-afcd-20ad1455e948@linutronix.de>
References: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
 <CAGEkeHe7R9kD6pDKX4pEEhGbER6BSbBz0wyo9UOskhCYoRG91A@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGEkeHe7R9kD6pDKX4pEEhGbER6BSbBz0wyo9UOskhCYoRG91A@mail.gmail.com>

On Fri, Dec 18, 2026 at 02:37:02PM -0800, Hungyu Lin wrote:
> On Fri, Dec 18, 2026 at 3:38 AM Thomas Weißschuh
> <thomas.weissschuh@linutronix.de> wrote:
> [...]
> > +               if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
> > +                   !timespec64_valid_settod(&tmp)) {
> 
> I tried phc2sys syncing a freshly enabled CLOCK_AUX0 to a PHC that
> was created after it, and the first step back now gets EINVAL. Since
> timespec64_valid_settod() already rejects a negative tmp, could the
> compare be dropped, or am I missing something?

You are right, thanks, I'll drop that for v2.


Thomas
