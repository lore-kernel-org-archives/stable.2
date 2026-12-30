Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610437;
	b=hkedmSczb8uJNoWXMQNPut9S3hDLRdzn90NZk70s4G5m7nMdTngFLveDQ09lFeR3XZsn
	 ahJt5iPPjzhz9/s8bzxEsXqyxmNrUCtagN3gaXv5IqWQXjGvnZmCToFgfsyAo9MXO9QHA
	 UK1JbWhEzP0yRWjsIHJLUfXH7ypVoeTHdwFCiHm6w4DV9zptazvNxY09+Q2CgqFzu6n6T
	 0Mx4LC/slQ6Jlz1r2izifsYrqXpgs0vbivaKO9Y51mjrm1Hzmzv1zvgMP+mPn1L8zknAN
	 TSTX+CT06X6VilGc8vnQcR0Uwgs1yiD+zgQ86e/RdPJ70RnIp0XXt/oEloYTChIMk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610437;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Y+4TNXWY8dm0P5wRvR1irKGxuJ2BUNtngD1w3VBMAQ=;
	b=k8smYLUrhosG4xY1IDrxPiSr2L4iWv4avoo/tnFj61ihusKBCDnFtHuwWv34758LrF/x
	 KHbD6iYxkcm29KFVwvdBEAMWTBef2AaCwGqqtpoQqIYUUslZkmm3lrw2WDovmpDxsRq8R
	 wv6T0KCOsKJukcnsY9PW1jvcxWj/0+17uMpvJs8MNJGRpQvzrBAzS+g+XIgr74RVCoE7V
	 AlESxHrsJj/yTjeTgxEAwHzcDaXUhl/bronPL2BiRVeW8qcDHrMDg9q/AbBrH7bS7iwbe
	 X7a6acto+R5j5VretJW8oJ8Qb7sXSDD9+M27RRcLhvPO4TYa9t4dlNmj6KbYHyTRCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHhoetUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE809606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHhoetUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762001F000DA
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610437;
	bh=1Y+4TNXWY8dm0P5wRvR1irKGxuJ2BUNtngD1w3VBMAQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mHhoetUuMDhDfJRSx0xbeo/B4KdkikpTJYyIt3SDxRQ6cn+aSVmG3NgzHBzsce2A5
	 DnIAP9hldeLSiilgyH7FmiWAeDCeYSDTFZCvH+oFhGwUUzz+2gx2eYHjyOT6FNmmug
	 W2OdDZ/ZZn/3QmPekgymlY1K+M2dbdfiukOOOjYRZV3EHm8q4oniu738z0dp8RPJlu
	 SbuxHPsAxRY8u05TZnw4hUee0+ty4fy57ADv8CCQMsJjRXjJqmQEcj/uWt91ukJ3My
	 yajBW4HZeYf0IyEkd082AHB8dLO40KN1RjKqX04xKQpzzQvihgx6/xq9YVbzs7t77j
	 kBQEvf32zT+CA==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5588e01920so1063538166b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:00:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGJHLsNaF1zcpKJNCWlyatVHmdJHSD/rL3RqV0LuE1OGZV2u+s8V0+Fp/Wa2nac3gW9r6xTag=@vger.kernel.org
X-Gm-Message-State: AB4q+uElCjbXOuzHn37psXmFnGumlBWXpf0vH3534sqlILMqGURUCYcN
	2ATvjRd1sVLDipoqKubj4ldsu1IChImFQbQMnIe7DTOhHvfp4gjYm5pX8V+6YgV4LjfQ2BMS7+C
	wU8SPM0yld3dL5HKnEaeVevjDJPRm4Ng=
X-Received: by 2002:a17:907:b410:b0:c59:eed7:309a with SMTP id
 a640c23a62f3a-c59eed734b8mr1372643066b.30.1798610436179; Tue, 29 Dec 2026
 22:00:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228105907.465-1-choam2426@78researchlab.com>
In-Reply-To: <20261228105907.465-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 15:00:23 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8mPS91+oMN2ZM08RgF6GXjULnAxFHB8gZ_sRqDKkfQmQ@mail.gmail.com>
X-Gm-Features: Aa3M54qqetITsg-7ky-s38KgnYTU3ebVpEkdEK_JqsT1dD9KlsT8Pr6OsZs2tH4
Message-ID: <CAKYAXd8mPS91+oMN2ZM08RgF6GXjULnAxFHB8gZ_sRqDKkfQmQ@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:59=E2=80=AFPM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> An SMB2 WRITE sent over an SMB Direct RDMA channel can make the server
> allocate up to the SMB Direct read/write size (8 MiB by default) while
> being charged a single credit. A client can keep many such writes in
> flight and run the server out of memory.
>
> For an RDMA write the client sets Length to 0 and puts the size of the
> data that the server reads from its buffer in RemainingBytes.
> smb2_validate_credit_charge() computes the required credits from
> Length, so any CreditCharge is accepted. smb2_write_rdma() then
> allocates a buffer of RemainingBytes bytes before it waits for the
> RDMA read, so the memory pinned by a connection is not bounded by the
> credits it was granted.
>
> Refuse an RDMA write in smb2_write() when RemainingBytes is larger
> than its CreditCharge covers, next to the max_write_size check and
> before smb2_write_rdma() allocates the buffer. work->credit_charge
> holds the charge accepted by smb2_validate_credit_charge(), which is
> at least 1, until the handler returns. The refused write fails with
> STATUS_INVALID_PARAMETER like any other failed write: its MessageId is
> consumed, its response grants credits and is signed on a signed
> session, and the rest of a compound is still processed. Writes that
> carry their data inline are not affected.
>
> MS-SMB2 3.3.5.13 tells the server to validate CreditCharge based on
> Length, which is 0 for an RDMA write, so this check is stricter than
> the spec. The Linux SMB client sets CreditCharge from the size of the
> write and is not affected. A client that sends CreditCharge 1 for an
> RDMA write larger than 64 KiB now gets STATUS_INVALID_PARAMETER. I
> could not check what Windows clients send.
>
> Tested with KASAN on ksmbd-for-next at commit 5e79ab209b4b ("smb:
> smbdirect: size send queues for RDMA I/O without MRs"), in QEMU guests
> connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
> writes of 8 MiB with CreditCharge 1 on a single connection drove a
> 2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
> with STATUS_INVALID_PARAMETER before the server starts any RDMA read
> (3 of 3), RDMA writes whose CreditCharge covers RemainingBytes succeed
> (up to 8 MiB with CreditCharge 128), and CIFS mounts with vers=3D3.1.1
> over TCP and RDMA work as before.
>
> The issue was found with an AI-assisted code review, and the analysis,
> fix and testing were done with an AI coding assistant.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Suggested-by: Ian Bridges <icb@fastmail.org>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
Please check Sashiko's review comments.

https://sashiko.dev/#/patchset/20261228105907.465-1-choam2426%4078researchl=
ab.com

Thanks!
