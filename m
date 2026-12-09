Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855553;
	b=o6hCTTwve7p8MDxvdX/HXR5xVMpbID8RWdl+4Pfm+vSrdPlkYhNTkm6q31agWwMsQxC7
	 Tr4fKOx7J7oHDD2JtytB9GJ01DBdmWmqu/4tOEPQmjgmTGVdvMPLBduXg1g6G7o7Ou/t+
	 1R5MwGCJNaA6hWVWKMgpY5rTRWgaO3xkJCm9YgdCYfKCBAkOeWDrHHzCASqIua0RN6/KW
	 ZzHgKDMQMtlwix2vs1CvlbHgKfDP9qrdronRs1s0oHvZcaSq9Fj6OHFNMuKShNTVjp0IS
	 efVhA2RHsVfyTGmjJdSuzWx8q+Az1WHXeDAHQvzXkdVbdLIDTQ+xWE36t5NtjWie4Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855553;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Od3TtGRpBzBjyU3SLZ/L1UppiiYeM7PYtNvy80joBTc=;
	b=Zf5qfn9ezvmy3chbjWnD2ziyFA7vxlvUi8fqldoCgCBEuYvu4ZVdzRZSvf3io12ggsMb
	 xDG/dZPSFGi7gxrOEO+G0xaCg1ePxWjjDDBdgIynRObf0K+bi4L9GQR0qTfbCzs6bhW8c
	 izF1Dt5bnxfgK8HLm+Kedy0XanQFBhGVlDVxnUBFKy2Esn47dyLa6qKxPzXLK2jQ4aRVV
	 cx3aV7pZw4R1u5QOgNhqZcu5e1XgPbmqwQ/RJsR7VX3Vm4k8jAn1hgHF/F/cjPBLIATaA
	 lta5sFbr5ZnFufXpuFIuornVIv415wtKbGQq5Zy5jxKyPsJ7mw69lVky2eJ7/GFCvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvt0R8M6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C607606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvt0R8M6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699011F00A14
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855553;
	bh=Od3TtGRpBzBjyU3SLZ/L1UppiiYeM7PYtNvy80joBTc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Wvt0R8M6ZHGU1kq7SD2a96M75+U/RZ/tuypm9Iw65U2mXPCC0uxVdInYNGCIaT+dX
	 ygk9XJLxbkRv8vsGG+HH42jYyyLcNU+djEMkASZDg8YTKQrRBPnk1pN55BebrUJxwv
	 tXRtvgZSYTNoCX1Zui9L39GrQNgR7G4bvU1mZlL7jKjtvyUSQ9jfnwa+0h+QnZRf/M
	 SCT6zCt6dLH2FTHey6NaZnJAKByjA8Pkm2tPaF/qXvKoL3n0iOhn590373RWlwcQ2t
	 lZ0kJNgkWRRG2UDXXUrkUR2okGkdvx/rRcQ5kaXHiYBo4U1Jbk9fM7LRNRTB5D5JLX
	 nkUE4AuAuaOOw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c54f99933e8so8617266b.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:32:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGd+PjWSolcMSPFbCHRa5T9Dn9Ox0l0HAL2948CV0xDQAI3kKkyjjRQc0lkvDlRE0k2LSiRZY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl1tihIZInyA54zj96+jn1jMa4BjHUlxXYl41CojKy+Ng7RoZw
	5XUflYr28WZ4QsdwAUXrHK/W/kdB7dVKdeOvYoBkRY/cOai8tNMKsPuYyaEIlgFP4pbuB/ljItT
	VY4nJ1txHJqDejgWzJS07d3W91qy6fgE=
X-Received: by 2002:a17:906:d1d0:b0:c55:8349:bceb with SMTP id
 a640c23a62f3a-c55960f5b77mr261261866b.12.1796855551981; Wed, 09 Dec 2026
 14:32:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796819475.git.metze@samba.org> <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
In-Reply-To: <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 10 Dec 2026 07:32:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
X-Gm-Features: Aa3M54pyfsjWZ19g2mE2gBYEDrkYw7xvmCb6CKQeo14URoontCY_oDG7MsbsNHU
Message-ID: <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and umount
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Eduard Zateev <hackerowskiy@gmail.com>, 
	Aurelien Aptel <aaptel@nvidia.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:06=E2=80=AFPM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae,
Hi Metze,
>
> could you bring ksmbd-for-next up to v7.4-rc6? A rebase is as good
> as a merge of v7.4-rc6 for me, whatever you prefer.
Okay, Done.
>
> This series needs smbdirect_socket_set_status() from ksmbd-for-next
> and is based on the client fixes from cifs-fixes-7.4-rc6.
>
> ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> public tree the series applies to completely: on ksmbd-for-next only
> patches 1-12 apply, patch 13 conflicts in SMB2_open() with
>
>    d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file w=
ithout O_EXCL")
>
> That's also the reason Sashiko is not able to apply the patches,
> so there's no Sashiko review of this series yet.
>
> The following smbdirect series depend on the same combination, so
> having ksmbd-for-next on v7.4-rc6 would help for them as well.
I will send a PR for smbdirect patches(20) this weekend.
Thanks.
