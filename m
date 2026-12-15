Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368645;
	b=X40A0eSZDvgvyjiZUx+uoDFe7H55gNvZ/XlZFtnemSZtqBmayv80NsBEZRpoig9suYmb
	 gWp97UhFLYmeMNYoiHzp2xm24LheARX4hVL6Rx9G/PkHHIlPIccFO86azSDU7YgI6OplS
	 kP9bHwG3EODPPZ7zNKbcPgaZ4C1GJAh9HUsgFlr7gr+4i1xNomhvSTqrJnegrSMC7PQ4H
	 Pfl7b9jwwgpf4sW7WL4c4nba20kIcRsZXcll9tfSm4yf55f4o4Ey1pl+BjlkEP0R5Omx/
	 ta9X/5Ju0woqt4gKlLeNPYxzleFlGIo4AF51OokGx1TKfnsR8AY7IjWcGDysRhWVtBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
	b=FajUx56CGzacuh9tidEo5ak5E1sK8dc/Qwhuhs3Vxg2/CfakizWlXhqmWX92TY0HNg8K
	 OcE+SHzogzL/f+rCj79tv1C/H0UwMXCMVYooZTbg+mRYynZ4EBX8XdJF5whuSs8bt/xhW
	 p3EaIZl25bG2N5DnCTZ0Rh/cmePmEP58iX12R9PXqAaeHS0D0LAUMXTHwPw1fL6/C7tTw
	 N2i+y2K87yHwAyXqFZO4Bey0/czof9ksS3TsYujj7lR11XYaSUrmL5e9EeR11l34SopZm
	 ydbwRksTFv2Mi/DriCGpTAwTZZ3SqHy8Kf1XBJZxj8WkcOdQEmmYQtQWmqJ8pQav2Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbt7+JMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38BD606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbt7+JMK
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso837730e87.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368643; cv=none;
        d=google.com; s=arc-20260327;
        b=k/D+wt4UZM+Zt9cmz1K6hPAyh0w4kmrptzlNeiwwbF8JQyqtGHkhxdhckPjyTlE4e4
         8T74pEbIs/NThLbQv+JCDZe/UQfIPm89Km2qmoJWyumQw95ItfeuGstKkUUGoO91+Os7
         OdGifdIjcgcVd0A5Qrf3wU19a5BxbsJkSm8JBqfKtFCY8pA+anvDPiFla6PnmEN1Zdbt
         H3D8EHhuZ/FruxPLUz0J3sQWYgvvPAC2xzdoMYbeA6ym6eGlOUZnVT83+MjBGrdthx9t
         SbeAuCMpGGNDQFoHaff7ShwlnzkME0MGxrz4yf7BgBauZ5c2pgVL96RYjsAylVi6GfaD
         6AFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        fh=863pYv/A7G7derklLZrbNE2ptnF6s4eyql1U2TAySaQ=;
        b=a2nfhawQMUYN+rG32BDYVTSz9WIyQd0L9uMxpcF4HUxphNhSrzqv5CQL9hpo3XZXy0
         kI738AZMqyB+Vy8irIDmzPuaIGiRj3w+58r/N6nifNsFgxag9W2kR86XGRV2NSNSr8aO
         kj1kV1dEw9cD4egqjX6hRIxIRqqx1perLcBtr0eTk6+xSzKrAvUnSqEvbytaErMCKMUC
         XNv/D2OlYx3Ug6J/b2wgSv7O9ZgbjpENmCVfPtqPIQj/O9WOuvHjaViCye95XjGYz2l0
         zVYNsxC5hft1QlkYn4sLBHNtybhsMllIixkuG2l9lR4mI5mTAxBtvof3ES3HVO4oUjWq
         LDyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368643; x=1797973443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=bbt7+JMK648SHln+CGbIg8luQF9fvTtUjkeKqZWqaAg2Zw9lfR/SCsJoYvVYIvOsJC
         bltHBLPkd7NZcE0XjDIvxzQhVjETZqH0tS3Zs1+Jh4dygSCW0YIjLCkC47wSTxfx4L49
         XYHL4CTtnLf9HjKo2YO1r4Uy747FFdL/WGM1SbsCDiVfiXzoEK7aNTbcAGDMcz1WAuyH
         ZXDm1QDUW3IxZ4C/2RnJRR8GY8eQMGBNipthSFWe8omn2b0nNTxicXojUG0WgoEAq3Ch
         9ZwB+kGdzh6H3qduY5Th63Xu7Q+Osyr9ElPfYQy7sxQjjTiW/0uOJy5D8bAMopbTDS3J
         MUBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368643; x=1797973443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=D8wNLcAGP7PNtXVr3Imfye8NbkNPZF8C7yq/4uTmAE8KlZOCiLCeMl4Cr0ZFdai6c8
         OV2ksIDKLfswiyhvvddMFqeoR1mOcceh/nOONDXgbAgAVnDmkzzE8DaqvNQJjLEqkOWQ
         Imsc7uqhI10U70DwtCBvgkURNXQyL7hNPsBzRXwBESscu1GaARGrlILcqarKNylxpt14
         1ulSv05oX+02dd4N91wRHGmWIOYfglhogJNVX6AgZccUxrExyI5y8NtXogQ9cAgnB8sU
         wA+C6D14quogjNglIBb9wzZTaoOoJq/ZQQBQLWllTCfIjiQsTWIKhnmQBcJ404LsGpG6
         xmoQ==
X-Forwarded-Encrypted: i=1; AL+hErHouACLzIoKJQq0USz6pHHfvf9ycXOtbWPppGk7iXrxJZwJP9Hv1F9I2FPVrdX4RAog/OB+ktA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiD9C7TxnIjSGHVMFaZIYgtfNGiQ/UT/s22KXnJrkpJZX3hO4t
	12q9MFO9iqP8kkg434DWFfPM+j3zwM2mRXwY9EG1d0rzRTNp3kN/PaE+Zi85C9pXzO9IHlyRiCm
	qHcKW5qqP4RJIqNa5Gz3QKPrNA13571DfbhAu3/jq
X-Gm-Gg: AZFdTZf85jDp8hGKmdVKFc3ZvzFGrKsuUu+MTJzb18Lpn8SIVPgzxw6Jxp91vcaQeO+
	RwTnAsLuzgXp5FrNm3xXE14IY+VO7dBMcf4ua9Bs5k3wxNRuA0HQ/edYRohtIRCf29Qo7J25jq7
	s0mcLuVr8NWKY8jEGI+0H8MFOs+yc+Acd48wc3PxMUcdWL8kXrnIx8nU1s6YE1gHzoHqVv6GacU
	4YPkVHt8M2UCMWTqhY8re8qIjFEt036F5n626X1jGI5m3bpUiCelvrR9HES/Dn8bDC7RD3wi79p
	9D5aIokNT5uelZSZDIsqoy37lZhXxmaa4Kv3l825Dy7nHHOpc7SHnmasuKrt86acJ9MW1r7PSmU
	dD2qop34nUyEQ6Jr/1Mmb+veXqhItiikr/47gLQ8fyVCEFOdG0v+eG1c=
X-Received: by 2002:ac2:4f09:0:b0:5c0:a65:ad2 with SMTP id 2adb3069b0e04-5c54bff6dc7mr114505e87.49.1797368642387;
 Tue, 15 Dec 2026 13:04:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211011419.3785272-1-yuzhao@google.com> <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
 <ayFnLzHvpB8I-nyc@arm.com>
In-Reply-To: <ayFnLzHvpB8I-nyc@arm.com>
From: Yu Zhao <yuzhao@google.com>
Date: Tue, 15 Dec 2026 14:03:25 -0700
X-Gm-Features: Aa3M54pakps7b5Eochw4xvlGK3sJNLQCW2etb93GAWyTsddnzLhABthVyj6gL00
Message-ID: <CAOUHufZ9Xi0G011GJ3qBZCRS5iNPYMS8W_Yw3fY8ogZoUhcQ3w@mail.gmail.com>
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Vladimir Murzin <vladimir.murzin@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	liulhong617 <liulhong617@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:13=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> > On 12/11/26 01:14, Yu Zhao wrote:
> > > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map
> > > reserved memory") rounds each memblock range inward to page boundarie=
s
> > > in map_mem(), so that a no-map reserved-memory region that isn't page
> > > aligned doesn't end up in the linear map.
> > >
> > > However, the sub-page fragments that this leaves unmapped at either e=
nd
> > > of a range are still free in memblock. An early memblock allocation c=
an
> > > then return memory that isn't in the linear map, and the kernel fault=
s
> > > on the first access to it. For example, a 128-byte no-map region at
> > > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > > unmapped but free, and the kernel crashed early in boot when it zeroe=
d
> > > memory that alloc_reserved_mem_array() got from there. The page
> > > allocator isn't affected, as memblock_free_all() only frees whole pag=
es.
> > >
> > > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > > allocate from them.
> > >
> > > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map reserved memory")
> > > Cc: stable@vger.kernel.org # v7.3+
> > > Signed-off-by: Yu Zhao <yuzhao@google.com>
> >
> > There is another issue with sub-page NOMAP still remains [1] open.
> >
> > Ard, Mike,
> >
> > It seems that conversation on [1] ended up without any conclusion, or I=
've
> > missed something?
> >
> > [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vla=
dimir.murzin@arm.com/
>
> I'd rather go with Ard's suggestion of rounding outwards in
> memblock_mark_nomap(). IIUC it fixes both this crash and the
> pfn_is_map_memory() problem. With the rounding in place, I think we
> could also revert 7ace06a01efa.

SGTM.
