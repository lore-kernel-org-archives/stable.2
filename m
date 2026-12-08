Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727172;
	b=3xH8GWtKzFEiGtLyx4abcp0AA6P+a7vBDCu8ILU0qqszNXsWnMz/Zh0qWqyro/DQ/t5E
	 kT8nXAXpYnbVjcdZ/Gbo1GINj0bp9h7hwb1oxZ/fR8+hT5V0FdVg+EIDCq6oIAidzh0Ar
	 wArR+XIudiOP0z7mCW/w9kvv7XtQsqZTgTRyJQCz3BkUVcNTuf5SBfYiIGoNobAj+dUKB
	 wvMtM070laZzqXk25Rm+yT850Ewp0bnID3u/0EWyvULAbYpspDI7GXCll0xmOyn+6B08G
	 zuO38lEP3WPGkQZrioGVa06gzKpr+mnfKlrZ9J44fVmXjqQyWySikDzwDIpVPQSDb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=qZ19fDrzRSGj8vxWg9HXL5Lu4h8vB9rspqNhtpg0h3c=;
	b=PIqk9WnB6OzIF605ft/1YEUnp0E+GqErjmGHc6+hF9iQ357gH/gnY5ATda3auBn4+jK5
	 luOxY1iLbrDa4rbiCpgdl4V4Smc3UbuU7NvT1IzfzPI+W9cuY34xDGCfBpJz4JmmapQIu
	 YYpLKJQCHviaf5cIbON4W+owhmx2SnCoJIpD2Pac+n4weXciLK/9nSldYnQ70nDZHZDE+
	 nB1p1qzXVD6YhpgSfVDAU9VskBATCAJ4ajbpNle7vdcqEjcu6Ty+zK7gznhcMoZM7Ib6Q
	 acctN0e4nWG4J0t1S2w5KAljPExxT6nfFaWyMZnww4XoiSLiUIWEsnzX81nXne/D/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4+xmGz4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1434606A31D;
	Tue,  8 Dec 2026 10:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4+xmGz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B71F1F0092B;
	Tue,  8 Dec 2026 10:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727172;
	bh=qZ19fDrzRSGj8vxWg9HXL5Lu4h8vB9rspqNhtpg0h3c=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=G4+xmGz4XIbH4cbz9oOSlXu19Rek0RRRz78M/mvs9IFRPnmUwEmvRXBF3kUEi2yZi
	 YrREOyDY6ax38lNM4QMQD1YBLLZbrTgXSyjnAPWtStzzzO91c9qUE6pZg10/wMCsbU
	 Uqhy0IaBwFP5XBXEQMlv9UcLNxlpwpJBN4WuEZwjqtBrPp09ITroesXz4pTLVivFBf
	 JbRKf3P3yM6/c8+CP6WRc6I9W/PzU0byuTccVCWFjZrWUvQl+HCBHffU3/9miisUrT
	 KRfc0AM4PqeoHHFov3jIxy9uD7cjjYh8CkMSuDoVS6D1vhfVXe6jmHptzCMNqRyu2M
	 liANhVRpoph1w==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Shuoqi Yu <yusq77@gmail.com>, Lyude Paul <lyude@redhat.com>, Miguel
 Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Boqun Feng
 <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 rust-for-linux@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, John
 Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, Anna-Maria Behnsen
 <anna-maria@linutronix.de>, Georgios Androutsopoulos
 <georgeandrout13@gmail.com>, stable@vger.kernel.org, Shuoqi Yu
 <yusq77@gmail.com>
Subject: Re: [PATCH v5 0/2] rust: time: keep Instant invariant when
 adding/subtracting Delta
In-Reply-To: <20261208075225.10280-1-yusq77@gmail.com>
References: <XF1ne1EGeOgLZkAdCO5jGSL-G11YoKn5uuaYGkvi56qrAyG4Rpn8r5H4xHao19VwP422LRFrT2vzbE_86J6U7A==@protonmail.internalid>
 <20261208075225.10280-1-yusq77@gmail.com>
Date: Tue, 08 Dec 2026 11:52:41 +0100
Message-ID: <878q2059ja.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Shuoqi Yu" <yusq77@gmail.com> writes:

> Hi Andreas, Miguel, Tomonori,
>
> This is v5 of the Instant + Delta invariant series.

Looks like something broke your series apart. I got all the pieces, but
in the future, please make sure you use the "In-Reply-To" header so that
patches get threaded with the cover letter.

I can recommend using the `b4` tool [1] to send patches, it handles this
for you.

Best regards,
Andreas

[1] https://b4.docs.kernel.org/en/latest/

