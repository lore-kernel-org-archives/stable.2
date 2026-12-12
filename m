Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033625;
	b=vQyf4FTdFF6mczfv87uSvKTi2CoXayNdz8ErPPOn/T6Smvt1Z1qyx4gmL8ZUpsSfPN9R
	 cBv3jVUtgsuGUI0JNsWIwmUjHLSNRvEvEF/6TLuBKX5qTzRFESJ91jHsM0wUUkfaAPgIx
	 YErYh13gdSo1mgb9GxMBwADpOarzNOAHudnJiXQMGqEqV+bu/317/1Lt9Tt5XtqXSAUAM
	 TBWdcSTnUE/L6NIG0drssSSaFMyhgB/Q/z88QEwF1Jixl2Wgdb0zgurxwbCTPoPQDHvAW
	 hLELDvSmsXlchTwOdXAsCrWs4s9QswZgF49JrCan/KoPk91iZDPa4wPbRWJXAs1StnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033625;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EtP9AFZXr8k8UAiiIusJrVRD3KdcDrTYwHhcHtJHTR4=;
	b=5lbb/5EFtsPxh6TtACNQxr1Vea1RapJxBomFOtbKW+hfsUWNG7tjbsN1aLlpuM41+Zlt
	 DGc79guIUASc2wfhCTJcAAsbsnQT+1YZwuwxDYlD/v/+x6TCS6wxoAkEG649X9EC95T03
	 2G8GTR+wNcnuAaDhG3SGJiZieaNIHnKcpxZGf0D3SxQcrZCP6fSkpYMKUp0M9sUJDzmsV
	 Lp/ZI3LGkPB4sne5sR7pyWV+h+IuPmiqQoyua9QGmH/w1LARh0SpZUtVW42tPl9E5QD3R
	 MP78SD8SyyOZJEeN6YcsufIKqyjo/cICyFF8stBGMGAL/1vElhjkRsf+jOnYd73ms9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AfkjnV/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77623606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfkjnV/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DD061F0156D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033625;
	bh=EtP9AFZXr8k8UAiiIusJrVRD3KdcDrTYwHhcHtJHTR4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AfkjnV/3TQYCFmadOiJVVhuhO4QclxB3unhLqcu30GQ6LwOYQWMbeB7wvxfJZVAZx
	 25pIROOdchPPC8Ed8BJn1NYWUZFRC7f4hhfemvLbvf9lXVh50UGjUwu6gDom6F7395
	 ei2/cX7HbRYfSXTGUpwLnBOurs50cK5nB74fyR+jEYxY2D/jkX/UwW4rsZJGGfgVRm
	 Hcd6QiV7u1Dqa58yS23ovBUUvN6QYCvLNkNe0cecgZJY6b9V7qXhvClpyIqr0FpSh9
	 5zzMXcp7rpGuAvPQOEnnm1v7HDx0chkHTmABUVxd7rb8gYXpfvp/3/Gof7QdqIm3id
	 6Sy1pHO+fD6wQ==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1025012a12.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:00:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtzb4l4eOo/XC477U+tKOmHxQceLKfDqD/u645q0zAlqLuWh6FhMqruh85z1vOx7xz85SUvPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtB73ofkHZzG5waOTXtAjfb9FclAn7qT8wT2ijOEgq3SSOgaKW
	HNJbUVPf11ZdLrj036eyjL5tXbFN3+4DG8v0EtE2NCEPqvpxIA4htr5WUCyOblJ0eyHLdpLX3MP
	7M6Zj6zxYDzfgBp8Iy+ttTBoLkueirMg=
X-Received: by 2002:a05:6402:234b:b0:6ba:6ec7:abed with SMTP id
 4fb4d7f45d1cf-6c16da328a3mr2887727a12.27.1797033623739; Fri, 11 Dec 2026
 16:00:23 -0800 (PST)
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
 <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com> <87767fca-4a33-4503-ad8d-991491b2f1e7@samba.org>
In-Reply-To: <87767fca-4a33-4503-ad8d-991491b2f1e7@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 09:00:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-1M5_sXO8ZQ=fCkC4mQSMv+HhwKRMC3ja76bASsDwNbA@mail.gmail.com>
X-Gm-Features: Aa3M54qY7CKYlb_j0nYzo9lI9l3jDdbJ6FFcj0OoAR17LUEKq4qYVONJGQjoTts
Message-ID: <CAKYAXd-1M5_sXO8ZQ=fCkC4mQSMv+HhwKRMC3ja76bASsDwNbA@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 7:21=E2=80=AFPM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae,
>
> >> could you bring ksmbd-for-next up to v7.4-rc6? A rebase is as good
> >> as a merge of v7.4-rc6 for me, whatever you prefer.
> > Okay, Done.
>
> Thanks!
>
> >>
> >> This series needs smbdirect_socket_set_status() from ksmbd-for-next
> >> and is based on the client fixes from cifs-fixes-7.4-rc6.
> >>
> >> ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> >> public tree the series applies to completely: on ksmbd-for-next only
> >> patches 1-12 apply, patch 13 conflicts in SMB2_open() with
> >>
> >>     d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only fi=
le without O_EXCL")
> >>
> >> That's also the reason Sashiko is not able to apply the patches,
> >> so there's no Sashiko review of this series yet.
> >>
> >> The following smbdirect series depend on the same combination, so
> >> having ksmbd-for-next on v7.4-rc6 would help for them as well.
> > I will send a PR for smbdirect patches(20) this weekend.
>
> Great! To be for rc7?
Yes, Done.
Thanks for the work!
