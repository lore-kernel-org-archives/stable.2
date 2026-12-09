Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797236;
	b=qtokQFdRXSu0hC0mN0i5EstkqjWewHalbLaL1YYxTex7dZQS/1CrNfi8sX4oPrVw++U9
	 KEGpW7VwMxa9uv+gVmndbS7uiU6St9Sdod62S7x215BzRNeZpTe+pfwqjKSODu2jTCUWv
	 zoOlJBGnSHmwy3mX67Azjvskr5J1Maeihj3y65/q+SnSQknyRZmMhtomYryMduWlNPJ34
	 RBnLPVanGqp8ee1A3gJJT6BFg11etiEql0X85IE5nBXDRtUOfRDgdpxLNMUNE/bqq/+gc
	 lQFErhxkrikXTin/XO/eg0oNj4V8cymc0bYPWpQ2EAcCpaI7+yStWSoJ3G1uOblXzIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797236;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xoNPY9O3iDKPYcnpW6TxjXyzPw2sSNHbojmTAYBlDgE=;
	b=P+OAYk0fb35BU68pePsjXR9bse+oAsxUa6hpRLp7Zndrx8ePHFfJbKoNfdzkW3SWzuAa
	 2kVgYXbFsm9pBMqnRJ3vHwM6ckY30WLIe9pY245q+ffnx4/EhRuyTSVIlVdXmGgkSwseN
	 Vt20GM6yM0CkJyhL8ddWAIXr/KVFxabVmRiJDKTuvsJtHWObz+1AQOU9MPPpHIiledV5P
	 HxwJhTwl0qTszZnHl5cPb4m5RmscjDWf9bW/p3b/MjrBXoFqHPIx28v/0ytusPGigjJB+
	 PhFd4BkrwrK2L9Wd5idIbPnKfvZitqDhwnMu+FisR+ZM3jg7J8VO6oZCvCLrFGVP/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ww/DWnwI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C984606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww/DWnwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35E61F00A14
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797235;
	bh=xoNPY9O3iDKPYcnpW6TxjXyzPw2sSNHbojmTAYBlDgE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ww/DWnwIIBMPCVvw3AP5ZjjcJb0lX5ljI2EFXQwV9uBw7JhVFYpxlJZ8kS5kLhEEQ
	 C+X2RpRm9Ukceis5rcWwF89XKaOXdzXHiEdvirg9sVIV6zzvglgDeMazZ0bxAbLAtK
	 BIe7fNEO7BL1ZMVyOgzI4eEM3enWfS9OKyXg8LX67D/vEcIL+SnKUOsErhiCDfRPCB
	 RfZiw5/NPj3RfcSpM8hqaTGVO5b9cQChbMSZuA/BttzWg+7Dk8kLPh52gwOilGsMc7
	 54LjFeBLsZxBmDxOLOngUm41xLQLpf/Lk7TP3TbRELE0B7L3nAits3UbHb5+m/Wlp9
	 rUgC7oDZ1GQcQ==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so930272a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 22:20:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFUEB15R+YyVwfgecfDf+m8nVE5WLPY0E4aCZ8SvZOxT38P2UApZ69f4M7NwcUlGX3Jb2cwX34=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIG2KflVaGx+JvUzchdB5JMXA9XMeoYAasax/AE93g5R5oPxhK
	FPJ83krLMsXCks6w/xxcGCvK2c5W9ZuvUg1i33DWzLcrDhn2D0+/tg48n86iAnEV0M1wfkGd4kp
	sFQJDvS5JDK3FEsOYs4UP2EpvZ17NfMg=
X-Received: by 2002:a05:6402:c4db:10b0:6bd:6aa2:9f94 with SMTP id
 4fb4d7f45d1cf-6bd6aa2a54fmr2146141a12.16.1796797234425; Tue, 08 Dec 2026
 22:20:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207170958.3058447-1-icb@fastmail.org> <20261207234003.5659-1-mike.michalo@gmail.com>
 <20261208152022.17338-1-icb@fastmail.org>
In-Reply-To: <20261208152022.17338-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 15:20:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9POMMmukzhMSTpSo8HbyKL4ChQdw9-dCju6w50QR8EEA@mail.gmail.com>
X-Gm-Features: Aa3M54o1rJHPvGkAUHx1a_OsIt1v8rWJ3z6K4pmjMB56xeOpFpCSkzVjDC_TvoM
Message-ID: <CAKYAXd9POMMmukzhMSTpSo8HbyKL4ChQdw9-dCju6w50QR8EEA@mail.gmail.com>
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Gael Blivet <gael.blivet@gmail.com>, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:20=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> On Tue, Dec 08, 2026 at 12:40:03AM +0100, Michail Andreas Michalopoulos w=
rote:
> > Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
>
> Thank you for testing it.
>
> > I can send a fix on top of v4 that does the rename under
> > m_stream_lock, or you can fold it into your series if you prefer.
> > Let me know which works better.
>
> I'll leave this decision to Namjae. The rename bug is older than this
> patch, so any fix should have its own Fixes tag. I will review it when
> it is on the list.
Agreed, Michail, Please send it as a separate patch to the list.
Thanks!
