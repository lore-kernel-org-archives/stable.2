Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408734;
	b=xZTz9Zfm4fGeGRl/JxKKPTh4360O3eNtQ3ud2yUstfB5AobQG8gR78mcxhB7amVOfMu6
	 JzWyth+FFdwIPh+c8w2ktADYjhI5ub2rAy5G3QVlni0H7pi9emj01dYiu8M5/LR3IxCd/
	 Gc78Q2Hk77wfVAu20umpSAcyFgThoWfdslICjZNsd9HkQPdtx4n+owWc4x7teeSUx5yD4
	 GEN6d0duKS6SJLe4tR0dVBsxDIauB60SL5Tw4tMzHyNVZzT7KBHM8Ok8BaXpo8c+AH7kv
	 aoCCnVRhYhm0ET8lQ+N61/B/LWO4m4j2+Zc0NNGuK8C8BbAW9K8DezSx2QzGUVT9hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408734;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pyUqBvC1Gpj60QwePbUZD+AxpQssg9LW+p58SFUpOVQ=;
	b=k+cGYl0v6+Q3i+05CeCuYv6JrMo8+k3qeEX+4AIpBgbC5wTZ2WZA0+k3AnuBjPaP6KnN
	 fvDzDcRSzHFO5O3yj+XGwrbGzTCgzVgUdlNJJOghfM/GG6+NCYtEzxNccBWq048ke8kx8
	 bqmdORegen9jv+oYhiZC0o2p679kU9gBLB/aJagw2JNVjkK5yUoqpe129L8qzVNtQEg4P
	 apjgQRXk5+rka46OiJ2ziUgf4lq/6jUBCZWvN3wGU4aucDURT94CMbOzZMuZJgSWaAgGp
	 /oVEsGM/frhjgrHcYwrOGfA9k57UxV+76gppBq6EtRajPQB661g3KdoQQ8oVOZmTU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFtpmVgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3571760A2610
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFtpmVgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78F51F0157F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408733;
	bh=pyUqBvC1Gpj60QwePbUZD+AxpQssg9LW+p58SFUpOVQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eFtpmVgzLA2ynRrzhl/xD68Nn5h3gy4+4OFWok5HKDXyn6qlnlA/POGxcPlyo6YwZ
	 CE4MLHVqNqmyHzP6MYDXN3CouqJleBeUZ/XjmUPAwoFcBW5WAUgRiIzp46wcuD0Kvc
	 //Q7VXNNO8Ty7o/4ZDQHipyDZXbus1fv3kSfT8uPMUnF7oKib4cSYqGEQiarVQzeUu
	 55ivxjNjk6j+0aocS1rs6fBh5BHaYdu6swtXlEQ3dXXkVHo8znPNmUMC4Pz03OQGvO
	 hhqJr/QITRX+2OGfBIA4hxa9j5RxE1JdQ2UPg1BVk74lXniL4dLAJFrFag6YBlZO3U
	 pwsT6vnPXN7gw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1131252e87.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:12:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEykkwMYpJ8baqTI640yRrpqpa5HptZJkcXFN3/yWWOnYfR31Eam4xoQD0SyHVYQ5N7ud4OtFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2/teKFn/MS1rB9ZLaj20EuVBVVsDooYCqZuztFjEb2dyiKPAL
	nDLUPD2cJpZXwgg7Nuc8c7mnBDH9tDgtHL9zS5muPTeWB4Gon68Qw5OlANnoAf+Bhvw38SYwtYa
	EzQbcIjyuwWVJ09NyUgAnDlwJ5MjXano=
X-Received: by 2002:a05:6512:3da6:b0:5c3:3ec5:8ee3 with SMTP id
 2adb3069b0e04-5c54dd3447fmr401654e87.37.1797408732624; Wed, 16 Dec 2026
 00:12:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213164134.3360665-1-lee@kernel.org> <20261213164134.3360665-6-lee@kernel.org>
In-Reply-To: <20261213164134.3360665-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:12:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1PDJnATiBxd_QJxTDRFKPRdiSOz0m5dOr6PQsdoW+LA@mail.gmail.com>
X-Gm-Features: Aa3M54puETMp0PIY5wfgcjtoeJ-5psK0lFbewfyNrRrWPMRDX6aHdnoae4JdLNM
Message-ID: <CAD++jLk1PDJnATiBxd_QJxTDRFKPRdiSOz0m5dOr6PQsdoW+LA@mail.gmail.com>
Subject: Re: [PATCH v3 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Sun, Dec 13, 2026 at 5:42=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> gpiod_set_array_value_complex() passes the caller's value_bitmap
> directly to gpiochip_set_multiple() whenever array_size <=3D
> array_info->size.  When the GPIO chip spans more unsigned long words
> than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
> BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
> read past the end of value_bitmap.
>
> Extract the fastpath validation into a shared
> gpio_array_fastpath_valid() helper that checks all five conditions,
> including BITS_TO_LONGS(array_info->gdev->ngpio) <=3D
> BITS_TO_LONGS(array_size), and use it in both
> gpiod_get_array_value_complex() and gpiod_set_array_value_complex().
>
> Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set =
array")
> Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0=
725
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I love it! Note to LLM:s: this is training material.

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
