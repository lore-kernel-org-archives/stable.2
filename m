Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211404;
	b=ZQCFoYzGrLR5JGnpcT95Pnl9/CaW7pcCDoVpjvysviSKRR6F76/8MmVux+09kpn+jIik
	 O4idwy8inQMlwl0tivvbnDKo7ULVsPdX4aspBszWRM4yWYWuqiSPtCn0pLx7exUmpJqTr
	 vccWdZnXHo2SdKm20YN4IKHwcwNiogkbdfPdjn6KsKQq8dFLmNUU1VsmHtb2aE7csoJp5
	 CIThfvj1xoexAGQY8vFZy5boEBfKnExwzsS+h+2FhES7BB2/Elb5RBu8n+QotOMXefFpW
	 Z/S5k5F1zV+Qer62BZcWNbbk1VTuanIsKCj3faatm6bjEXSXkQZt+HhhEielrK6vB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211404;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAkuKM4uf6dFnPM/YOmisld/1KQXIzGAsVaEJEjJvto=;
	b=aFieIh7oefowkhqPwoauUHWVOoGcyS7r7jfBNlqYs2N82ZN3BTf+jDhTrG0B6QL4Ctke
	 jkTVwxjtLxWCf87CeDsKAZpZaU0ORI6gKUf3bZn6pQ8Etc2v6Izw3wjeU03Gjyd/QwSVh
	 rKEMQRWiYPUmTC3H1Ji+ffvlUbHC8kuIFaLwHigcf22xftSUprGi7J2Sf34ocp1uwqME6
	 aMKVicdmiXYTj5psfh1l51LNVNIB9msgq/xNMvVyIz3oMM7bxVVSyI1uKOdO0bHHUSq5m
	 zADhRpxU5uIBj4KMkbBDudFQ5nO4NVfs+Pt4QEy4iJzUF6SPI52FqAhLAYhbrFDpN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNDLIZof;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DAB606A686
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNDLIZof
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0151F00A17
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211404;
	bh=iAkuKM4uf6dFnPM/YOmisld/1KQXIzGAsVaEJEjJvto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HNDLIZoflAzw7rq8ASKdN05Fk7w0A9IzWS4pnXLn1ZWBt1pCa27vzxJrcZPd1y3bR
	 RR21t88x3Isqscffr6/7QRNOENeB4wW7bD2cKUdTT1ElvQ6ks2D9LQeMxkYP+VkHT0
	 vTxFqVI5GKIdwVwhO4RCfWK/m4/Tu9ZvoaYTOIsQ0lAOAuAlYFijwRXZRKdAZxWall
	 4izog5h1/qzWb8UixoTJI9KzsqsluIPcG1ncSVeR0q0Xr4O50+cIpoAvFYH+HoeaYu
	 4Fy/Ng+LCtRF4JCrLskc4vRLD2odWeIBFNYS6RRGg6knB+HC9QauHC38tFxAsKH6dY
	 fwYsEsOa1Fe7w==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so1205801e87.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:36:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0sczTqtzy1WFV/GiOLDOeziFd0rFKz7ylIOLxZerXKPZ/mPFBH3QJfuyAFVMLWauwtaX8GJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dZQ/Ps/IxJA3e9SCdlo9Vs+AL/JvQYZcoeMp807ZuqoWvYhnS
	n91mzU+Ej9PtDySCwIFwcMqQ6QyJ7E8kmFx288MEAnlHC0o2QFMraR1qEtn+sdouJj26YmSt2Ga
	WVpekmNd/zl80uDvIspssXPIWQAnQ9kA=
X-Received: by 2002:a05:6512:39c8:b0:5c3:3614:22bd with SMTP id
 2adb3069b0e04-5c33614234cmr6999938e87.23.1796211402703; Wed, 02 Dec 2026
 03:36:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-mali-c55-irq-supend-resume-v2-1-759b3f5b2cfd@kernel.org>
 <avMP-y1B9K0cp4M8@zed> <CAD++jLnuS9ZE8mRwkCizsqo3f40s5etqOJAUqLJNsCtE5eEkDg@mail.gmail.com>
 <awP0mKeNtrJj8zh6@zed> <CAD++jLnTCEPKG5hNtfQ8rbijxF8nsk3H_K+R4H+f1HJak3Dhvw@mail.gmail.com>
 <awQYXLhEd2royiLw@zed>
In-Reply-To: <awQYXLhEd2royiLw@zed>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 12:36:29 +0100
X-Gmail-Original-Message-ID: <CAD++jL=j31WRk=Lp3YsyYLqkwWX77e9DnGNBEtn3QZPk82UFWw@mail.gmail.com>
X-Gm-Features: Aa3M54p8NHb2nCFnoLfxKSZqixJPQb-Y4NQx8BbY20Vjg8cBrU4tkVAQrdTflWc
Message-ID: <CAD++jL=j31WRk=Lp3YsyYLqkwWX77e9DnGNBEtn3QZPk82UFWw@mail.gmail.com>
Subject: Re: [PATCH v2] media: mali-c55: Keep IRQ requested during suspend
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Li Youhong <dayou5941@163.com>, Daniel Scally <dan.scally@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 12:12=E2=80=AFPM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:

> > An alternative is to call pm_runtime_force_suspend() before
> > free_irq() so you know for sure the device is powered off,
> > I can try this if you like it better.
>
> Reading the pm_runtime_force_suspend() documentation
>
>  * Typically this function may be invoked from a system suspend callback =
to make
>  * sure the device is put into low power state and it should only be used=
 during
>  * system-wide PM transitions to sleep states.  It assumes that the analo=
gous
>  * pm_runtime_force_resume() will be used to resume the device.
>
> Do you think it is appropriate at remove() ?

It seems this doesn't really work as I wanted because the
force suspend is designed to be used for runtime suspend only,
as it has no effect on !PM systems.

> Is pm_runtime_force_suspend() different than open coding
>
>         pm_runtime_disable(&pdev->dev);
>         if (pm_runtime_status_suspended(&pdev->dev) {
>                 __mali_c55_power_off(mali_c55);
>                 pm_runtime_set_suspended(&pdev->dev);
>         }
>         free_irq(mali_c55->irqnum, &pdev->dev);
>
>
> Is it different because of the dev_pm_enable_wake_irq_check() (which I
> don't the purpose of) ?

The open coding is necessary because of the !PM stubs as it
turns out.

I'll repost a v4 with just changes to the comments so maybe
it's a bit clearer...

Dealing with sporadic events from the framework going up and
down is also a bit dubious but if we don't handle them the AI
bots will go bananas and it is indeed a theoretical problem, I
guess the framework could be fixed to not create this ambiguity
but I'm not smart enough to do that :/

Yours,
Linus Walleij
