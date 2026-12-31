Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676325;
	b=Y5a08BbhUMuxRX+AQvcvP7gp53fMBH8mSRXqIelHH/Fi/WXjgBn3AfFY3DCuleKEl0Cj
	 7kN8yehEXWiBEtQUHHfTM9GPAUD2BP9JN0MtBB2QYdEnTLGkhAMewgWxcOtp5ADlVEWC6
	 CVyt7qH/phTTKpBRw7m6TXIhkgcb1t/Q4jBPn2boyXwLIwyPeG1jQxForuPW3Sw5Uqu9y
	 XOQU1PTqIyKI37tbGxp3gc/L09j+h47JkpAlT3xCujkwupQGDqujvCMNTIOVm+KRaTso1
	 5+vXkUFtB/E3We2fp/zDsb51pIChIT2/yWUGrc4h0Gy39+dtM0JSeiHMChL84x+RZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676325;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tKYufAuAsNCDq2VIe+HsWCn/Q2zqYAnfZz7NIznZDls=;
	b=YhO0qfR5xe7VngxpDnyaulZ8LVa7e5Mtb0tISP4CKDNkGwIXqcGPOxv+/ZAXE6T1E4RN
	 OEj2rQIGgnHNCGT6TmZ0FJEw7QQ2c+HNX0d9Lw7Ik0RxvupklBq/chyJl9tYXWg5jbgBf
	 AAHlbsAhXTRj5TLL9J/XhuV7PrlHGIECallMVV2Ifsd7663CPhIOn/x98c3iV2JJi3Btw
	 3IkeH3pSzCCOe9wf74FV3/BUmFg2Ey0JNtbm6RwB7/lFKtJYSt5maeHjFwf/qXUVqLLWw
	 OGcq4RccjI9GDnzKcDSOLMXGOXh9MkTSzDSfu9EeQexzQYl5GZCXii7G+ixaJTfSSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daMIsFU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8BA606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daMIsFU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB971F000DC
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676325;
	bh=tKYufAuAsNCDq2VIe+HsWCn/Q2zqYAnfZz7NIznZDls=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=daMIsFU49rDTus718AlxVOmhUecyRu1YEmvefMuMGE+Wj3WwBxBCp53yUZYfbf3CG
	 T1oBmfEQ1+x1pxtGcy6rL6CYL7XMTc6K9E847+i7GlCXriEozZcibysKdR+MnqSq1o
	 +RiX25LZZNdJ2D40h7dCkBeS6DlOguV0CksGmrceJiwuGTWeB//odbYYsB8bfO8B8J
	 zoxrZaLaD3zA/HdxUD/ixuPRTHsd9ftdk97Ay2jwIhjKDrjPoSb5fxsrdFUrjFbAPp
	 FLOjFGa1LW3CWeHVdkmHlR2zLMPLv2jDfBBAi/EugnIlLHskjl18y4qipCU2xAtgws
	 NLVliTbIBl8pA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso239113866b.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:18:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLA84aQTt4w6f/WWrkcWvSt0ZvUvmkFUGJTu6Xn4UOxDOQJ1R5FH0j9dafKUmw6CIbwxJeELg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO9mIetm9GMhP7mz3U03fykgVx7iUd5GxHFeTrZDUGnR0B7kPp
	IoQ5olFZR2EQZVJhrzrCVTqcWn/Kd0R89xNtE8cyIRS1ivk5cZKcgOPLlWhT/E9Rn8IE048I6+s
	u+1yNlolFXefP0Yh9vHzGXh9meWv4XvI=
X-Received: by 2002:a17:907:3f28:b0:c55:49ea:20e3 with SMTP id
 a640c23a62f3a-c59ea81621emr1608180466b.25.1798676324432; Wed, 30 Dec 2026
 16:18:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230170317.787647-1-icb@fastmail.org>
In-Reply-To: <20261230170317.787647-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:18:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_C=1yn4hxWT=ZVKzEcT-pyfYvbdzaxYtEo5B63w0_UdA@mail.gmail.com>
X-Gm-Features: Aa3M54r_ylK--qDvWNL5Tp1NlaazIk59J0i9dQlopFiHEFGB7_4ANmq8xCUikeU
Message-ID: <CAKYAXd_C=1yn4hxWT=ZVKzEcT-pyfYvbdzaxYtEo5B63w0_UdA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: fix the position after a read of a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 2:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> ksmbd keeps the current position of a handle to a named stream in
> fp->stream.pos. A client can query it as CurrentByteOffset, with
> FilePositionInformation or FileAllInformation.
>
> ksmbd_vfs_stream_read() sets the position to the size of the stream,
> whatever part of it was read. After a read of the first 4 bytes of a stre=
am
> of 10 bytes, the client gets 10 as the position instead of 4.
>
> The position has to be the offset after the last byte that was read
> (MS-FSA 2.1.5.3). Set it to that, as ksmbd_vfs_read() already does for th=
e
> data of the file.
>
> Fixes: 4ea0bb8aaedf ("ksmbd: handle set/get info file for streamed file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
