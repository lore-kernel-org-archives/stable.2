Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457123;
	b=lQSTEGshxBtmFeaDRGypv9rZ5+1tS8dxQH2L7ToWO52mxRxt2vvR2QFXQbqzNzojH+GK
	 D0kZ4wV0wbYaWUZc31LPQYa3rEVA143bnKwsReVddYKqsrImsgRWGqhOi+E52mycNH1tm
	 c5LI6r9hWaRintRorse5Fc3T7uEyBD3HPDyDDUWeqtV/KdyYBfFNj9m0sKF1d9G9AX3gy
	 kd6vVAsrG3yJFn1mUVPxBeSPE5P/Yf5+ju+YK14B+t+UKaXkd4DQGnlklAPgDvaVGBG9i
	 YtoZXYmqC9Kkt/FFYbSUzgiixsf1HUX1D5xYRq0VSux8ohpyEVww/8kd/6uPFGcNVnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457123;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ESklzUcbPPdoJbzFowOFuOvKIusBztQ19v6oDFlb++U=;
	b=WmQ/Ak2TwllyudEZgXPw/2SZyEJAIBi/1itJrYuJ4vqtjVJVs7QvAxHg03VIg8CrgzAW
	 F4DBVHFXJdUpCsKstJPb0zgAEsuwmqXDgGY7INxhkfpk2bKwBACKMR6F4E1uaNeNOoDvM
	 SLjXt+932x97A52n2yw+gmU4HBbwPW0uPM40pLt6PKUb+BfF93aNYOijxj9MYUErz0Z2H
	 QjNFrNBs1xe+ZgjKnfXWgCuy7EN5ltk9oKzPwJfThvRNo8Z+SA23izlQbauRoxoIvpFGt
	 vcPwPCxLgxnOUFEWL7bQhFNXT7fAbuJJRovwDDvDl1Cx5fKTbXyWKEuq5YLJHVVRl2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPc1EPn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A420606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPc1EPn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40FE1F000E7
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457123;
	bh=ESklzUcbPPdoJbzFowOFuOvKIusBztQ19v6oDFlb++U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OPc1EPn+uQdNcfvZXrwg2gztPerox1/AWx2y0Qn56eguBWri4MHx119jKVOE3G0Pf
	 P4u0GfP5Ntcdx5VWiobSDuIpRMfw6Kj8oZZJ25/tsaK6TA6gxh6jxzVcqxmWa3oXKm
	 Vao2GTgIKwf407OksmIA3L80tuhInycwhNZtkq5HJeY0dcO4aPVqPcEH5sNb7EHDbU
	 G9GyjYoafAl9WxMor3vl5Zh57KtCBcfMrpsBgbTjAFQof6Z9+mDBPfALkQ3Qr1vOmL
	 kuzvPdQuetMbbfa29jm7oN0R5FcCA5uUOEwxet8f4j5oxRl5e9QRsMVhnjk8J2bdgC
	 tC0LVW1XOysaA==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso5429736a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 03:25:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeEsnvc8Nu5smBpddtzVMzOG+uhJOh8MWz0s7Fd6IjuEm69yi83p/jAV8MQw9Ys1FYOKHUFyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0CCmxJ9f8eEw8ROYaVTYuLOgFwN8/fNGsuzZmJbJuk+qk2uk4
	dssAibyFwZUc8rhWVtKgZJpv3UN8Sup93zeUNmfW/01/JKao5FIBsdr5NrZLuXo9dyy7reLeEih
	n6Nmj1VR7msVZMyNHJxknYltkUdqZ2VY=
X-Received: by 2002:a05:6402:5114:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6d2ff9c7583mr8574836a12.20.1798457121639; Mon, 28 Dec 2026
 03:25:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227111009.78925-1-mike.michalo@gmail.com>
In-Reply-To: <20261227111009.78925-1-mike.michalo@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 20:25:08 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_pXQScR_VKB1p9e+TnyBs7Y+0UbJRzg0fyV2KYGVexTw@mail.gmail.com>
X-Gm-Features: Aa3M54rTsMzxrClN3TGZoyTQovU4_r8Pr98lvZ0zXrSZfwY1JspQfp-KOBEQnV8
Message-ID: <CAKYAXd_pXQScR_VKB1p9e+TnyBs7Y+0UbJRzg0fyV2KYGVexTw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: clear the cancel callback under request_lock
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	icb@fastmail.org, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:10=E2=80=AFPM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> release_async_work() unlinks the work from conn->async_requests under
> request_lock, but then clears cancel_fn and frees cancel_argv after
> dropping the lock. A blocked lock is still on conn->requests at that poin=
t,
> and stays there until the request is finished.
>
> An SMB2_CANCEL without SMB2_FLAGS_ASYNC_COMMAND looks the request up by
> MessageId on conn->requests. smb2_cancel() holds request_lock while it
> runs the callback, but nothing stops release_async_work() from freeing
> cancel_argv, and smb2_lock() from freeing the file_lock it points to,
> in the meantime. When a blocked lock is granted while the client
> cancels it, the callback uses freed memory:
>
>   BUG: KASAN: slab-use-after-free in smb2_remove_blocked_lock+0xaf/0xc0 [=
ksmbd]
>   Read of size 8 by task kworker/u17:0/41
>   Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
>   Call Trace:
>    smb2_remove_blocked_lock+0xaf/0xc0 [ksmbd]
>    smb2_cancel+0x5f0/0xa50 [ksmbd]
>    handle_ksmbd_work+0xaba/0x21e0 [ksmbd]
>    process_one_work+0x8f9/0x1880
>
> setup_async_work() has the matching problem. It sets cancel_fn and
> cancel_argv without the lock, so a cancel by MessageId can see the
> callback before its argument.
>
> Set and clear both fields under request_lock, and free the argument
> after they were cleared. A cancel then either finds no callback, or
> finishes running it before release_async_work() returns.
>
> The report is from a test kernel in which the two paths were made to
> overlap.
>
> Fixes: 3a9b557f44ea ("ksmbd: delete asynchronous work from list")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
