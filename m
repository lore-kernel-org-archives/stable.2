Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578502;
	b=shwCTvTvGlsjX6jLyvGmnZXz3TCknII7LzAvktIMCv0ZkvdHor8E6C76t1Ydk+Wshzxt
	 YQGDSY+FtB6YI/VIRCpSMMYNbbuGBxw9YzNXgrlV8K5eS/qY5Uv2F5g9EqH75CAQWi+4a
	 yNDsPaVxjaLtGfqsOvarlMGGNGb/sgMgvGUNH54ea8+wm2NGZTRgfQ3bUuaoTh/8t4Tp2
	 Q6oN6iO6zxJ3DQUz+nMmCYkAJAdYOxwJ2p1WlrKg6IIaoMX6HNyPOY/4HWX2k5IJ5SyC7
	 MOIA+X9/d4FBrAL5tineU7oF869iX8hXdIk+OjqB9m8KreiUbwAKj+m9yjOPdaZRboQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
	b=5niF6c+G8Zm2jigFnvEuNTyePfBom0Kq7n8oZjuybixEY+GZdFxJR5O2r/jo7amRPT8H
	 ZzlPldxmyUFiMSnl6mYxM5k7xE7a5+GGyksPhavps9gaEnRBDVRPNxSzQVHlgNj9VcyOE
	 3QFxI6B6nmEHE5AamKoq5ngC8hcii4pQGLNstQYC2Hrn5y4ZlwQiKlq3pZboMoyrOt0bL
	 uapFWpTFwGb021Cchw0U+CyvYjUnaWnaGSau+VxaDFNblyL0i/4bTBFqrIgRlcYFGPxbN
	 cPlt+fDvXmBDey9PREH383JNA9uSukWn8pRl78Rl/P9rNcYU0//hxT7JmxpHj9ECtgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B49B606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 17:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B49B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so404837266b.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 09:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578500; cv=none;
        d=google.com; s=arc-20260327;
        b=L+IxzQ/C8x4vPhR0wiih/fbQpxQDllf87V7eFDeQ39VHQ9SflPBn0bRm0qd5MYHCOD
         2w2V7ndRN0oUnT3lN7o+gTBmiDd5cManaxUTAKqhQCr825mMq0n9um/RNR50mU5wqQfA
         abU+TtmrCt5RFf4wmTP4CB8czvr22YLfkBLAkBRepaYxpRMYaaNsn0JZx+YUkZPfHeFg
         A4Gkt8bWmcr1Xqd60y+ZQEBTZHVhxSRAMhlS9OKcYDIoYJ5yphbKNUU18rYW8/InvOIb
         ZZNf6AVK8p7Ocy7z9v8ZmkqziHH0/9kB1jBx0aKEhuTLkmzzwtXTo6njBrRTS672ej+y
         XQBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        fh=oUd36TlhfYiuBguZzrE9Z7QYCZ8iNQ8D2HTW0tjFIp8=;
        b=dLacYdc6gL+CcEEU5DtexFHLgYb3L2fz8hEWuWvQp1jFtx7m7PRRIiaivFldqk574f
         VjhgPWNAW3tbSQY5LnBRs1KVOQ0jThV53NP7qGiG1nnrKP8GU4bbzBTAcFXZPXzB7Eqr
         qc014wT2N39Aaw5nhClIJ8fD3LN8pbw795lO/iINJ4F+9cT/Jjs4Sf3CdAJxGUS/H8Kg
         K4Qaq/UaVc+A9Mfz14efgaMaxfALYje8C4IlUHr9uqZTE61kFqLzMwBALyiA7xr8k55F
         M27tyfZ0vm2htogDsNGm1ftcfNnH96HugDWMuaQ6XBYOc8bVhzZrkF7jQDU+YgDQIrIA
         TBUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578500; x=1797183300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=Hhotz72BA1Y8k6iqMp/l4LA6A9hOPrGtJWdz1kgHfdi8FC4kIKE2xmowmO/ZIw2GM1
         FMfSOUfCkQL8JV8fuSGwb3MuPvGZr2luhIN8/xzCHrMUf1USn+kLxsDJtxeFJGxNLDCi
         VUHYYbOkiTq5s/7zw6o05zheRmHgFW0DNleIOgNdx9eBblZnvWlols4GwfXcL3PQpoX6
         /LpMvxkoJ25oiuts9Z3VmwD+z43j6JZY1Cus18E7uSpm++2zG+AJERFRZ6eVsAtDEk22
         m+uaJ1wvmYDGk0uZMJCdGVfPUIHJaW3MjZ4kjKROuLWw5FzK9j0EF/58daTXyHLHDObL
         gsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578500; x=1797183300;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=zf3i/xTCl6DcUi/t9097CbZVERsgpkq+Tzgwq2TDUZyz0dPSGP7rRFsaDi5Zt2GH+m
         6O+JEuOf7MMqeVEvhHx8cVqBDwH7HRwrNi1lFwndI3CzB7eqSpKxoWhdrVfzs56wijZ2
         1h/5sVvcLYccu1zL2QE4ZWz07jNbvO5mv1tPH6+sWhTMukw9bQWCzFccrlPOLnVUAynd
         RWRid4v6mMLIA0osETloW0HZK/QuAzN7a3AkRXXFM2u37QpFraPqqyfoiLsJk2i+HEZ2
         7eN+PkYt70QbkxLKChk2IdLe8yBVC9gzyhipKJMJVwDibwZpfViU5ue+RQSdFBzmJdLC
         NSkg==
X-Forwarded-Encrypted: i=1; AL+hErEv2wB2k1HgoXeHG5a7rM9bCwzNsmpdr7XZ5pJTopAFM5/16XQJrfH1ycePStT0pRZy9uUYrbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z944ujSKozGVu2xjPSyB/ZG8GDGGlM+w660u5FTf1c9OoiUqN4A
	VGrEJGJh61WwM89UqqbUV/YhD45xrWAdP7umMPW7lBOvppx7/KcnVQbUofWoMmsx5b3xtjqW7Lk
	u4vndNP7gwx0H7FUSb2OlljVLZVdTH48=
X-Gm-Gg: AZFdTZdeG91zIrfP0LWbs5PbDpA9kZcE5kwS7LCKhKVE6hG8ZtWQ2VoVL9uzNQsb2wx
	ucUOwYXibFFyvY2x7cDiEqjWvu5LbLu3gtPtzWqj2bArxLRyCRuvRD6iUrR4cI8l8TNLLDwoD/C
	PeH72M2+ZcMytAKpujmwdAT4DGPcYIDaF2nb1+ntodYMgY+fqU5hWNNDyKMTi2iOL4RG0Z11o8W
	RQkwkw9tA8XtXagyq52zL08rfh5xMyCRFErDiTBWxUjyIeHxpa0xii4VjuDMY4JPC+Ne6fsUTF7
	N9PQ05eioFKSQGeQ+0j6J2i14wwo966Cax0zzFY8YMaEBG/2ew5BEGNrH88EFqTu4FFgI3aAq8X
	jr8phEt4cKcddhzKGCo35cEQgAkgF4NNqDD8jSzsx4ODg9DPiI7v0w6HpFnI=
X-Received: by 2002:a17:907:c0b:b0:c52:4d8f:a22e with SMTP id
 a640c23a62f3a-c5262538a4amr456524466b.47.1796578500129; Sun, 06 Dec 2026
 09:35:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206122013.496614-1-r772577952@gmail.com> <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
In-Reply-To: <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 01:34:21 +0800
X-Gm-Features: Aa3M54oIEQmG06y3dEML5WVwout8Ybd7oL5Fu1-LxQDGIYnO-XX873HMpFWU3D4
Message-ID: <CANypQFZp34AcwmjDq8L+0MQ8XLBSCAVtMKS+87=H1_JxybuDSA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Filipe Manana <fdmanana@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=
=97=A5=E5=91=A8=E6=97=A5 23:28=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 6, 2026 at 12:20=E2=80=AFPM Jiaming Zhang <r772577952@gmail.c=
om> wrote:
> >
> > To prevent early transaction aborts under low memory, Btrfs allocates
> > extent buffers in btrfs_init_eb_prealloc() and inserts their folios int=
o
> > the btree mapping using __GFP_NOFAIL whenever blocking allocation is
> > allowed, assuming the caller is not running memory reclaim:
> >
> >         gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
> >
> > Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
> > abort"), extent buffer allocation and page-cache attachment have passed
> > __GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim task=
s
> > run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list=
().
> >
> > When dcache reclaim evicts an unlinked inode (i_nlink =3D=3D 0),
> > btrfs_evict_inode() truncates its B-tree items, triggering copy-on-writ=
e
> > via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
> > btrfs_init_new_buffer() sets supports_nowait to false, both
> > btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOF=
AIL.
> >
> > A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
> > memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
> > hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
> > if reserves run out.  Triggering this requires memory pressure while
> > reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).
>
> I'm not sure what that observation inside the parenthesis means.
> Are you saying the problem is reproduced with an fs image you have?

Yes, I reproduced this by mounting a crafted btrfs image, and mounting
this image requires root privileges.

> If so, given the technical explanation, that detail is irrelevant and
> just adds confusion and noise.
>

Sorry for the confusion, I will remove it in v2.

> >
> > Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
> > and propagate non--EEXIST errors from filemap_add_folio().  Callers
> > already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanl=
y
> > so mount-time orphan cleanup handles the inode later.
> >
> > Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
> > Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD=
2vfg2Si5gb4_W2eCg@mail.gmail.com/
>
> Please don't spam the mailing list.
> You sent an email to report this bug and then sent this patch a few
> minutes later to fix it, and you did this with at least one other bug,
> not just this one.
> There's no need for both; sending a patch counts as a report too. You
> certainly don't see developers and other people do that.
>

Apologies for the noise.  In the future I will only send the patch if
I already have a fix.

> Include the stack trace you got in the changelog.
>

Got it, I will include the stack trace in v2.
