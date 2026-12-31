Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676296;
	b=jGr8v+VSBY483+zyMz6wUaO01DcEEewuimj32+unqVlRqxbgOT3DfnYpMw5Ih8tHYW/x
	 IT/bq3TrdqJ6B4MkhDEMUkyUfJIWig3q7Gj1lkX8a0XjPoBZd76VbEe0n5nLNzDM5FLO/
	 kojWm6eIt+1y+7v5mIaKj6/xLpsS8PR2ipOwHQh/z5s6TkI4vYlzz9PyA3dleQ89LHJiD
	 R0mKzkDLi7xuZcZhKWne7iOsBsdbHsH6vAgwQV8nWKr/Y2UCYkPAbxM0odLlBVq9SNCqV
	 n2DamoHZW7mCwA46oTCH75EYsKGwBgrsHElZ9gl0t8mwLxE5fuQHCbgdLWjTiiodA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676296;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ClQOhN1+WDaFdicnXSiZihf0/WLzkB8OOWDMLRxdUSk=;
	b=jlnFVp+bKXWq7dEH50N8tRysoRDOJ/T5+X0Sy7OaW9/d481ZNl3aixYTLOL2AYT/dNwS
	 C5Pqsd8A92TzTcRq4go7FnQMUwSlM61JZ4uQg3oWkXz3xtQcvPP401oEH/dgHXdpgerLZ
	 c95mg9C1EWShY/RTg9B1G31J6YlLnFK/tBD6kJ9GzGih5yvPzt9TPx1YLh8qoJhm3tmK5
	 1OmvL7i0Ci/uSMhDu4bRYdBubaXKbF8zmNUZoUDLT0w+hpHxKm+ziQBPj3w4J+JBfFmVB
	 SaY/XHh82zHYBYntEkW1CIJrsZspRsikLFoOPpmW2hTMy/+IzOs0Y1hqcx8BMcvrAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpELftfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BA5606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpELftfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840991F000DD
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676295;
	bh=ClQOhN1+WDaFdicnXSiZihf0/WLzkB8OOWDMLRxdUSk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DpELftfERxAMUEm2iIVm1mN2EX1894vSztNgPUFxuu/gaEEQ3LWLjpOZoEst5lXsY
	 AVsHwqdFqc/OhUqwWQQObU9xSNIHPRZNtgj5zdWtXVwCuhIcIq7ee5hYw5iVpbNwJ1
	 icIWKU7gB0M86MVnVPit05byihlyUXnY9nm/n+F8YlmerTkxiXzJVaevk8MIgHoMKy
	 KBYfAE3GZm7PY6tIILCOmjprnAcmLsIaeyTk8BJXwACToHws6YVw/SPV3tqhoy4DlC
	 cbwIBCs8e1GGnpcMWJNb8QCMBcKegsXjtOrLeNXpAsKPJKfMoIv0ADk3QB+t4l56xJ
	 Y067gyEQmXTvQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so11899383a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:18:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRfpJIl+nZUVMTZ4lF9XGxeSAqFus+ouUQgS+MD+5PWMOoaBt2SOHxu7s39oh1jyApbPfVF7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1J3zTVHHEQP4so0vI5yaTEhDqxo2yx+S0UI8FYFX5b0Ppu3fk
	z2s21812t6BcJbNfYtOap2JSrMcYOXbc1JvUzelGLo+ZUR10Gbr6BPDe5NTicH2qWiBrQmvGRER
	V3fIyAAmGPYB+9zv3qo7FWu6Uu7BtCm4=
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id
 4fb4d7f45d1cf-6d2ffda36e6mr13419593a12.35.1798676294208; Wed, 30 Dec 2026
 16:18:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230160306.733316-1-icb@fastmail.org>
In-Reply-To: <20261230160306.733316-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:17:59 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-9EhpDROeuuMDHnWYLQ=reOLkofPhYSHsjo7TRvsBTBQ@mail.gmail.com>
X-Gm-Features: Aa3M54q7xfsOzR-13jF0dcu6C4gcmHnOq_xSYNsfa2RMLSrA_dhVmNbzRnfSi0s
Message-ID: <CAKYAXd-9EhpDROeuuMDHnWYLQ=reOLkofPhYSHsjo7TRvsBTBQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not use the length of an xattr that was not read
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> ksmbd_vfs_getxattr() gets the length of an xattr, allocates a buffer, and
> reads the xattr with that length as the size of the buffer. If the xattr
> is empty, the size is 0. For some file systems, such as btrfs and XFS, th=
is
> asks for the length only. If the xattr has changed between the two calls,
> the function returns the new length together with a buffer of one byte th=
at
> was never written to.
>
> The callers trust the length and access memory past the end of the buffer=
:
>
>   BUG: KASAN: slab-out-of-bounds in ksmbd_vfs_write+0x6a1/0xb30
>   Write of size 14 at addr ffff888001a74e80 by task kworker/0:2/68
>   Call Trace:
>    __asan_memcpy+0x3c/0x60
>    ksmbd_vfs_write+0x6a1/0xb30
>    smb2_write+0xc94/0x1b50
>
> Return early if the xattr is empty, as nfsd_getxattr() does. There is
> nothing to read then, and the size of the second call is never 0.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
