Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295001;
	b=yKQwyExuURxuCWZhcT/9LWqldEJT65yWcrhC5Deh0bXxh1gBfrOhyMsgc2FogV7oaH1y
	 x0E1EFFgLJ1y2OAMUxNwq6vrocEA0V/0UEo3wPbmVk4eRIENP13I3g4Tdwo/GGBZRewG9
	 baYVh81V8cNbIRWdjF8Ub/C/eyktgXN90WG/FwlvR6udqkOJSNxJf3X1mpWybUBdz1WG1
	 KayQtnTmwk7oJCt3UnZ3/3ANUy4KvHjjvLDmPSSRooMhSX4nOt7F8TR7Pm0G/qpuC+sSX
	 w5ArkLqCHSeaZ1WK+V/wchs1AOZcuGkzxhRtym0Wn9YXm+NsyABkFmDtUjYShuVEyTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
	b=c0Edg9ImyJ2Ff0XzrCK/zFzJvjeSiURC+rMtHe0m1KUTRxt8zRr5fHQuwV2rrCS4YxRq
	 YbpqIMV3gDGODctYGvr4/45Y4LHnjLhDli/bDydsxX46I4yzq6j5rpPa9hQ9RXbD9kej4
	 9FytrbQhSMslk/RUtiWBEPvqY2Sq29kQGFexD+nm5NmVjW/HTXptfM78yDNQ14h7Ww7E8
	 4R0bIZWExeVjT2nolqkTT5xsYgBfxlDwl95fzKpvuZ64N1I90b6Sq/CVZWw6mAXaCD/7A
	 eyOV4Z07yTO0AA2CHl3OW4xMcSvlUYksp+Njvxh7vDWliTSPNMwmZIRMrNPuSlF2fwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EE2606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1220905e87.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:50:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294999; cv=none;
        d=google.com; s=arc-20260327;
        b=XMcnKVOABLRDLnQ00NGEsfNLT9Eu6Qafm7BBlB7z1keKKyqRrWfWwBW6CiJDI6hYMQ
         cKJgqd/lD0biyY5JbkhbLRkRgLa4jIQG7JEBw2VECbmId/QVhBE9uDbfaItDl34rWNPn
         60l/7AKezT9HpwyCtEC+nHE8pX5Y7oF1HgKzAkBNcQTeiHSmODkJzRq8fj7qgm27tjs0
         AiDk1tCwMxEKhvI3HbjB8k2yhh6kBY1bbW6+7ZAILLAf3ySsPVKYQiMu57tL/zGTtQH/
         pwD2vdtvrGWBStu1Ur+iwaGpOCE4ycQiYnvGmneCq5kWLGWCEhfwL/XFwepx0w6NfqtT
         2iVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        fh=BrgBjYNziHX0edZd9qndcZHT7IlpeAAmYQt+9HBrBPc=;
        b=ADQaZO6RrA2qW/ZVyQRMbkuuIwgJ9ZL/ytx08pj37GIuK9pEn85zscoPKAISIrhidd
         GapNABGelCK6s7Ls9z95ypoy5n86R7cdGSrn39mBZ6RLfpqW5a1OuhgIfuuPOKQwIRk6
         UvTYCBPbeU0Y2ddaipFmaJH5IeGAASrFJxdkKM+G++L1TLpeL2u5Yn0HLRxNmZO15LO6
         eGmfrn4LDAOtHDHSCNmXUW/tArhQW1FJwmnXg9/mcGaAjtYBqZel1nHc+96I7xREWnTY
         v3iAZBwiJnbSPiy8nkdec+D3fIiSKzWGUuYEBgQlB72Lg2q3/h1S2b/fVcLjwLxcsRrq
         dwBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294999; x=1796899799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=ND2yDU9JgrAWBDkEy5IXZLSUMILvMn6auvzp5PAXj1wPwZhrq7Q/cLOyXDjg9yQDvd
         7WvBChHPkc+wNymQbrnHP9Nv/Y2hOBNEtzh1I84GgcXWwBI29Usn9dtFKOetBpdi3djj
         0IFdWc8DQhju7Q3P+r92E7uPA8C1SHwcdpx+b/LGqla3QnAWBowdMbzERmsvIzcWja+S
         RZec7XbYA2quAlDGDaubOppqkYcG+YU1+rdtE/opKc3j+XxrfAcIVIRY6yGVJWAWo6KS
         xHnBGmP3sVpWEmqGlwslskigSRJNNaQxmXHCiwczbYHwqzezdv7CQtxQxBGCItml/8Zs
         tvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294999; x=1796899799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=LDPasCZVIZULxXLho2mBBAYk4TnfhMndbwjVH721LWVzSmLBH1mez7t7eWabx4ZBIp
         QElC/g0I+7wgOKHDfD3Zm4C3KPw7Tznqut+aIC76pqCx99Q55hUDqEaZVvFsE80jXbwM
         JZxoMYBkza6GtciOG24T+xiUvTV5Y0g6AW3Du5Ecj3PyC3vDQPU5hfK93FAScSSol0j1
         pFIxAlMFdrf85JTDrlUD9c/EBgHk9YmLdJNAKa5W2nVVPuDD6CnrCgZuB38T3NDo6Rk6
         DbUr3lfSCTvEQfzFXRo5I3qpCVn7YDFmaLX9LivxPPPcvbKorpGFLnJEEA4NTRw3uDLy
         ubRA==
X-Forwarded-Encrypted: i=1; AL+hErHgh/ddNu1G2WjwsvmbonsyLk4rYbhl6tkDUXUdQD5y3/jwczxtLthK/NTuCGJOObi4SADWKhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+20kfe8b6APr42gtEgj6O891PRfbUdFoZaZuKEfuwKHR7IxrDF
	CfejKyIdBPMLi1wVP/5NHCUEjFDwwWUZIcNhMpgbJCDo6WmLkE76X6Y0Q8aecw0HmRcsHgvQSuK
	8F5OSkc4sQ20jbKxBevVUaR2Y9InN8vM=
X-Gm-Gg: AZFdTZfrnIRdagnsTzVnz4qMth2BPz1V9zXrjlX1elVJQNBjTnl+Oznlg9Vy5rrGdrn
	2XB3lzGVCC0qIAKMu7Z65Jos5KynXnsnvPsXSFj1Wq9hel1JovaTD5MSuLtcUmSDAI9LQUFImTQ
	f8W107i7pQASbuzWUEZ7+y3+zcKNL1bbJ+CqhsQ4Ag9b3/47yaz5eZhcefHMoOuTcG0VV/ZB6NN
	RJKk75mwMBoZmBfdJk7TciDAvryc9pClfZMsOBmSIQbHeyk3BZa/VkImlyZPsJZ6JgRU+SxQPaj
	67CiOSWijsuLeC6KhUEK0/9cZpV/3ZpNepjCf0YNpzTswzOeEp+0JdCSQZEC2CqtlX27FZ3rXLv
	TrB9+1+AxMvrdMejPJuUXTtupEKE/l/iMduOU7d98qY1OHgjucp+6BE5cqhAJRoEYDTEk+SmBDA
	O0UdaeRxyXXcRFhZYHEfzfx0koJ28Sfbj68TKcScQrDZDs0ONUF3MPWIbExPDbOhzeYoyQZUQi4
	69eSEt6n3N7JC6p9WkAZJLpx3OKLXoVqItpPNQEoT+U/kr7jHhnvoylIkkRQ9L52/U4rUEW
X-Received: by 2002:a05:6512:608c:b0:5c3:2506:4c1 with SMTP id
 2adb3069b0e04-5c37b31a6c3mr391925e87.4.1796294999172; Thu, 03 Dec 2026
 02:49:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
In-Reply-To: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 11:49:47 +0100
X-Gm-Features: Aa3M54qnDIKihrkskEsusZ2RfDZ72DBIpBwWyUq8zh-RlELQG6taddMopIpNzM0
Message-ID: <CANiq72=+Y02RQXgxSSm2T_TqHYdE7r=TWVnhbxQgTY5GLsk73A@mail.gmail.com>
Subject: Re: [PATCH v3] rust: bindgen: Preserve sched_statistics alignment
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Jules Mercier <jules@les-mercier.fr>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 5:43=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
> still cache-line aligned. Bindgen omits the alignment of the empty
> type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
> fields, so fields following stats can be misplaced in the generated
> task_struct. On the reported arm64 build, Rust Binder reads the wrong
> pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.
>
> Make sched_statistics opaque so bindgen uses the C size and alignment.
> Rust has no callers that access the fields of this type.
>
> Reported-by: Jules Mercier <jules@les-mercier.fr>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1269
> Link: https://github.com/rust-lang/rust-bindgen/issues/3549
> Tested-by: Jules Mercier <jules@les-mercier.fr>
> Cc: stable@vger.kernel.org # 6.12.x
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied (it has been a couple days in -next) to `rust-fixes` -- thanks ever=
yone!

Cheers,
Miguel
