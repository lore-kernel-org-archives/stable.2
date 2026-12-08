Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796741032;
	b=AcyMJlswAiU+poDcPMheCljAoP7QncvFHkGnGUX3FGmoycI5+DPCkfXQqLe+cFDmmGVi
	 YYO3elnPvQUQ+nrtclLwVFY5QzGuCQXMBgHLosVFrWX3wpf33RRs8nYzJAzO9cb3cm/Fe
	 VvYy7BM2sG0R/TS+H3rNFPLcg1fbchluprP76+10zuYhHuE7ZgPHhKS+ZBCiXMmeq47FG
	 3iKHrsXMYiV0enDYcEfNXGb25sO3w0wZPYbATcN7VBFsbVUSek/rxwk9EUdZbslzwgmyV
	 ZAgXEK6hhmRp1fbmVRDL54SBFLDzOVgLKLgZpKkRqU1DJPWvyK0pN6WpVdaiu42fReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
	b=YNHlbbQm7OrLZXM8d2JrY1o5vEn/az1K0w6e+X2LQNNYdb6muBiktFD0Jd+Ea6CREuOk
	 9YPoIjSz/HSW1L3kBuXClIlMtzjXKzwewQO5fsp9SD6hvp4O+SV8703gt5z0Ew70yBj/f
	 Y/go9r2wp47Rjbv+j/U0LM7Gsy5h3un48WdItoDe0QmCB9KwqRFtljuViytxCvMawEsSn
	 9n1Ek5JDORFlxipoFCcogIfJdKQysHVirHTjtx0tbThw0FmJsi335jutTPMg23N3afbmt
	 SDuxZW/ymcm9yectBpQQeakhAcfGZeE5rvt4A7YPTUe41vStC1BWf35ennO3bn3Bb1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tZrRr/3l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33305606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33305606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZrRr/3l
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b98b2e47so451564a34.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741031; cv=none;
        d=google.com; s=arc-20260327;
        b=VgJUFy6C9WtWLdIpanXV8ZSVc2WXK3Q1iu5JAuheGe4A2tTI6GJjT4tDpFk1/ssCgg
         ikLbVkxnpzdTd3kZMMZPhn6eF5UjGveqBXCA6o8AdbJbnfUw+7FjFaAp0NgAEhn/LGMy
         9dwmrvlY72n3VvqMtAhEoVh2xZmej1AhQ/pIg2fFwVvHNmAVi818UQzIUV9cTiq/8MJT
         rmVaBWM04Ko6iIN92X0yW9E1EjOg/S3risr+a4O4C716ouLNKr+Jy8S/NHXQHRw5GW4h
         +GSimLPGg5VfmZ6c+hHj+wuhPwaJzoatgVis40xpXfqI+auBvvIuBFQYpnZBW6g3/Z67
         1c7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        fh=RbNTTrn3124i2wk4O+bEVeYjDrJEOa0ox1Fx/s4c2Bo=;
        b=fDp3g2WvkcsLw9z8AogrNONitwetks0ptlcxK89mdPDNNVnzbca1qxFhDozh/pK+yC
         IX1rIRon3cnv8VVRekxU0dkc3jaF8XXuZXvh3I7xgOSIW/FylESy3Ue3R8Rf2VTcMASM
         nFX0iCMksP6388EurxJJW5daHzSuwYh4ekzcwTs1KozcQ23BOLEYhsQ7x7VueQby7ZnA
         3Sjr7rYpCNMF9TZDbhJHMuVfDEJQJ7J/Fscb6DpldaC+LA4/SrmF2TPZgOqPhS8ZgxoR
         NnaXzUxO4Ib48tVrK5g2T6H/EyNxAr1FwUYR3GKiBSOTpRscOFuOuqeo9n7+kzlY+rFP
         ZCyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741031; x=1797345831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=tZrRr/3lRY2XrVGisdX6Ztjoomb+S4wUbq2qpQ9dL6AmaYtm7Ci0e9/CRh6UzKi6ve
         6NFf39/mDWkxzE4EkmNcsPdxn2JQsKqS/PTTPt06J71MJL42zrUY/KOr/FwFUKedum2q
         1q0ai1nz7j53rNkSYTNFcHk5pgFeY28fY9m2Hm32D05yQBrehujOYZCgSS/lCwR0oita
         6mTw3i/kEDYIua8A6/ysw7nRvLdBpH8sArXlqjXn5MfyUgpN34jqBCTCEqrNNPRXqVSG
         h0brHILiCGA+og7lFTXth/IMcPdpMJYRTod7Xb5H3f7akLjigsNPi5660ePHAJ7YHaWR
         oi4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741031; x=1797345831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=iA7jaAu+s9rgSlJk4N2Wz7g8SvU7/ss+mx/x2CT4V52TjCuyse9on2KqpfN4s6K2O4
         6ipT69G1BCM9s/Wwg/VzSKvyhQnyojXzAVr7G//z5lx+72yI11A6xMM/Y2yL0aRiOa6H
         GusoJbxG27t2MKH8uwknQA5zz4ryicA/4OGn5Q4vAvnQ7ocpg5WNlpZgkoqsAokUpVjj
         i09zgchyp1p8mRYi/AyN204cc3GKXsMeWZUzjCDUEEBCZMWkhSBYhfUoSIAEVZZjtJC9
         lS1U9xRFZNfVp4vdY0EwoxTF2078i7mIbQhQmlI6aHK2REYhS/mUTOqFRn8stTyJ2Exv
         YkOQ==
X-Forwarded-Encrypted: i=1; AL+hErFehvf+Gr/hXQW4pj4T/QJXiq/1i4u128+x/spMGZ+t0YGx0UXp6a3y4nUSLPTBaRcHH7MlRr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NqPNG7GeuqSDJmX6YS3nvTzPzjLztt5FRHH9xz9lJgLyvHAAN
	a3AVaHk0qYVkf4FlVqxI8V0fVgBTRCpj/0l2v8SHHW7nx2xPr4rFbOJJybuDnbylTEEL9JQ71Qp
	kSZEwPu89LXiqceWLn3O7a+eyhuIXeDk=
X-Gm-Gg: AZFdTZciY+xSdskknG/Or6cf+2sv+jv/cIo/Xe2ckzMoUrRkuy3RS+Q8BRcdlatfybs
	TAFj2S5QpARupZ2rZVXmsTpSVwQoo+ihmf9E8lzyseGyGYNhIEBoniMKE78QkyLbde+/52UTD/L
	oXdCnqznsTP/OWtlqKkIwNLFxq70qYVBnX+JICmIHgzX+WfReCAtnQD+6Qo7zyN76X8QRm7olkg
	IRyc4bW8E8KXBkC3bVTE0aEkkrDmXMzre5tGXqHjBpBT1bDIDjKCT7RQw8mcdEEtdvlGSiaDNyC
	dbTaDbyG8CemGnDDhBVVmrR94X0/WZOEuD8hYwsM4ROhv+GfxGW2MwbweX9kDjBlAlIOSCZOzAn
	uDVxWalBv8ljc8dBARMKMVeK5KrtuCV0RQILu
X-Received: by 2002:a05:6830:4c0c:b0:862:f05c:2fd with SMTP id
 46e09a7af769-863f891bad9mr12650284a34.3.1796741031085; Tue, 08 Dec 2026
 06:43:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com> <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <179673647489.3307.14211419385270325265@kernel.org>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 8 Dec 2026 22:43:42 +0800
X-Gm-Features: Aa3M54r8LZ1RJgz9z8tzbGEdiCKsa8mGreZ5fgJa6zpoKQxdD6lfEoAlMRVsBMU
Message-ID: <CAHGaMk9Cx39n=7Z465u7c66txmRLEU+dq+n5HaU0shXPn39VAw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:27=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was found by Sashiko but this is reachable.
On WED v3 this could be easily triggered just by issuing SER.

>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

Tested on mt7986(WEDv2).
Don't have a WEDv3 to test.

Zhi-Jun

>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
