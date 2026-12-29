Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534543;
	b=BjKRBaIrfw5/bI7oCOSDBfL2u1kQ7TVFR4HnuVGH8VWz7+3pKJ8AQuJEj2ZvGTR63gvM
	 T/8SQ9Ifh2g6Zkr1eI1Kao/46eU9POBQX3vqp9bbRYqujZ9R3Zk070f2Nzg7fZhBJUafB
	 hqEIRgS4mv3ao0eThGSSoaLR1itxBBfYQjkjkIBOnEeZ86kIKWEUFomg0DGMmDlJGn3Ic
	 7Ie2nMK5T0krIleJw8KTY4rFMul8LAUzukX/36htg7GInTxWI26xT+Ra41X9Xj/s7oEx3
	 sT9y4JiFtD69JiDO3jZXArROgQnJpNoCKlyzNeYCHhbKyd0bb6cBlGn88+qsUzTsqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534543;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rqRZHYWgRflHdmj6LhNF6pc+BXumC0AZUmi2nZYx9Mw=;
	b=EyW/u7udrNp3ANKrqBSgFB+A2qAIuW8JELt72e40QKbQCevhkOpOvxARKNqx1EMcT/oZ
	 ta3zdcOo3BpaQH2vdRuhC31vMJ2/DQtATmkVvRsnxoBjUuR3JLLj+FEugwkZZw/6pTNCL
	 LgzBudYKbqAO2DLBOXvl45ZxQlsGw9K82uO3RWJzPajcL3CLPm0+w9rrx2nDw+l0r8PgR
	 M45u2Amu4e2i5x1yMLGkWeMAqLyrcq/Zb4bdEwb5MmOIu8i4qg/cix9Qc/QzL/DQVGLM0
	 nyiNesHgn7JDacE4iLIlzCUFnmqoOXkfEiNv4BoqU6zhjktBYHv86mR00TAcfnBiCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9zwzAoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC58606A697
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9zwzAoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F3A1F000E4
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534543;
	bh=rqRZHYWgRflHdmj6LhNF6pc+BXumC0AZUmi2nZYx9Mw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d9zwzAojOT8G0FPNjDBwMJDcO0rw2ji9Iy5OT2xfAf0W6ffkAsfSKkt9TFHq2yPux
	 sZ7ElQpMxuGot9otJ0HdX08FOFzfMoW4QmB+IegUdrC6ztr2Ds6tBwnYIBGgPVfy/S
	 lfgWu4pxwsumepn+pY76wbcOXOiQDbU+F8v97QAAI5KWYyVjoMCMRHlU2kcjtkgJ10
	 9kq71ytFbj8uxA54DjchILY91eTLxHFh8R8m5M3EhtlqC2QWOS3Wf2QJHYm7x29r2F
	 xNslLHPT18qST2sITsmihedB8WLhxB8ENx/rD2mWM96ZOznTboODiDufFOcqydvGcY
	 YH6e+1/btxAsg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so772652866b.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:55:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlofjWaqVqe5VT4d87jJxXSW56JFl9r+oY3vHmaSllzBeAvd07EWxeYtdipQw5oV5wkEc+KFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYchMRWteD30xqR065n4I6e0od5xf5ypa8GBL2sLFLoh1ZJ63Z
	YVV6t47t+b0peTogtQ5KurwXJz0NGhdpvaasH9QqL7EY5PYhV96+Dz2EfMTGd6p+gYBK6mLt397
	Lf9bk4Fy87E79AP9bzDn4e2d7lVbV9cQ=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c59ea82e680mr1260400666b.38.1798534541737; Tue, 29 Dec 2026
 00:55:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228234707.4104440-1-icb@fastmail.org>
In-Reply-To: <20261228234707.4104440-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:55:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9n72GTfDy-bnMX1AD2HjwgLZt2XvBPtgsOvAAnLUxy+A@mail.gmail.com>
X-Gm-Features: Aa3M54r7N2wZb8B1I4cpZ50FKrZtQAzrtsRKJDWSTZWj_N8vWOSSQrzyPPJz5sg
Message-ID: <CAKYAXd9n72GTfDy-bnMX1AD2HjwgLZt2XvBPtgsOvAAnLUxy+A@mail.gmail.com>
Subject: Re: [PATCH 0/3] smb: smbdirect: fix the error paths after ib_post_send()
To: Ian Bridges <icb@fastmail.org>
Cc: Stefan Metzmacher <metze@samba.org>, Paulo Alcantara <pc@manguebit.org>, Tom Talpey <tom@talpey.com>, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 8:47=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> This series fixes what happens after ib_post_send() fails. Namjae asked
> for it in the review of the send queue sizing patch [1].
>
> Patch 1 stops ksmbd from posting RDMA READs that siw can't start, as the
> client accepts none. These led to an error for work requests that were
> queued.
>
> Patch 2 waits for the device before the memory of a chain is freed, as
> ib_post_send() can fail after it queued a part of it. It also refuses
> RDMA transfers without data, which older kernels can request.
>
> Patch 3 fixes a small race in the negotiation of the client that turned
> up in the same code.
>
> Two cases stay as they are. siw can also return an error for queued work
> requests if no CPU is left for its TX thread. And ocrdma refuses the work
> request that ib_drain_sq() posts, so nothing is drained there.
>
> This series was developed with LLM assistance.
>
> It was tested on ksmbd-for-next at 07903b99249a with KASAN, with ksmbd
> and cifs.ko in one VM. Errors were forced with test changes in rxe and
> siw, at the first work request and in the middle of a chain. The
> connection is closed then and the client reconnects. Without the series
> KASAN reports use-after-frees in the middle of a chain, and with siw for
> a client that accepts no RDMA READs. With it there are none. Writes over
> RDMA still work with siw for a client that uses MPA v1 and sends no
> depth, and with rxe for a client that sends a depth of 0. A transfer
> without data was tested on v7.2 with the new helper. The race of patch 3
> was shown with an added delay and two VMs. Parallel reads and writes
> without errors work with rxe and siw.
>
> Nothing was tested on RDMA hardware.
>
> [1] https://lore.kernel.org/linux-cifs/CAKYAXd_iVKD4nrV=3Dky6=3DTAsE4YzL3=
quG8D3KjkwukO0Vxe=3DxaA@mail.gmail.com/
>
> Ian Bridges (3):
>   smb: smbdirect: don't post RDMA READs that siw can't start
>   smb: smbdirect: drain the send queue if ib_post_send() fails
>   smb: smbdirect: arm the negotiate timer before the receive is posted
Applied it to #ksmbd-for-next.
Thanks!
