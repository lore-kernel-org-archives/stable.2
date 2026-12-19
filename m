Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671865;
	b=2PV07QGYTougOZdGuVb88XPzG55yhwbaAN2HyOBihXDlyOAfw1mgIhkmsVQNGtpjoYhu
	 C4yrwA3bumzwFPeTTW/FuU674S6jID+u5z06pEIeqvDAnI8z5V+RdqyX/LuZKqIiDPphk
	 y2qcLGV79LmWan2J3580TeNkJv7E7yABC7UtzcDe5z2ktRAnZNXntUMd0nMqqn+aO8gwl
	 Gcq2m9FBYw0agV858G7xDpknLUnkRD5iYS2dvF7tSPZHfbpu/XoPY17ShAMVlStHjsBsz
	 h/3BMm7mmffLXoiqoGLwrxpvp1lewIj31jBcYtc6CGy4KtetUnYYZ4nEdM8+teWpoGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
	b=12l1O3i4k+lYvZKRcxQB/Xz/YzLkxgvhg5Rp3MMy3z4A0unDkHgJ9m4aAA/KpEEeXJU8
	 mMig43ZbOfjaJUS14Z72YWNHEi0glGnJi0sTHfaBwL5FIbf7qjj4ysWyekrjvaSp9jdlB
	 NZM1wfyDW1VhhmDm6qNBs7HYOeVjEoFMHvNrw5rZBqgBRh5ciHUoh+YqMiMkFu5w7OhFd
	 wYWO73A3ZPmwISuMmf0rL7jGu3Opy2aBInLp9c9lVhqEc3bv+aGxPrFeruQruFP2PH6zZ
	 xmlf0K19eXjGQtY99arsAkK5Hl612/2aBaegfNsUmTsz4P6fy+X9YiAA/a3ZbpbWPrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211AE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ljFQdv0
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-680a868fa49so130746d50.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:17:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671864; cv=none;
        d=google.com; s=arc-20260327;
        b=hlbxkj82iycjfqRPTfOpfpsfA1x/2nakRxOEX2Gvr+lHIkHP6or6waDll9a9Skb6/a
         Q2prjWbQ0Lb5t0HJ7vEZfCD27lEQbR2NqmZFHHnJ6WBOm5bnqrFJQgAfzUNq37dyxiqR
         1rutruzLTiwXN64p0BZoFNnVBsfhC51fe2Lq854OzwLP3IcToQBad4B7sgLV15uraeJm
         l615NaNMtMgxfhAqHF8NQ2clqsgcaf6oCYOy4P66LxJYavrhfr9UApxwfdTtfoGpBoNB
         dQsAhEw21ljZhRz9jf7f46IZr2mPcdU2q8KvlTpAEJmlCS9Dwf00V+XNn10wHJJSrfer
         WQvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        fh=kcZu31Z/ACzqnlRjdtW1fdhgJyBmpO1fOSesEv5I7Fo=;
        b=AN7S0pgTpaRZ9M2er13Fj/MxSPQrWxQjehDIMlViu/5s7qxJlhQKIQDpXKESU0V4eQ
         tIKFCL21bAATX+63m+A8eoDlAxg9au+hTYuawDcnUJvTEQDFqr6tCjXxSxZBH62git6o
         lvVODyTvZJov/HOGQ7F3kESGjBVMp/cpelhHJxKDNASaMnswIhkaZq2eZpDqW9c/m0/y
         VwH1vCZvhomk8VTL0lYRqjKryjEjnt2nvyWe0m07SOd6zOPxpjxckDh2DFc69HtATWaC
         gRNpdW6Jus9SMAyzX9dztSCz+x4URcsSn436+yn9VByWrzfiZkL73f5KtVxinCdn+kbH
         pCRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671864; x=1798276664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=0ljFQdv0dLYVqHLHysXJiahkTnkn2mWORB1o4/62PnP76GgmrOZxORyTneBYTQ0qpX
         KIyqZEnVcRdZDY3Ii8Xlgh/Ws27E37udfghR3/LxUuo7z53sIvtiXJTKtq7QMCUtKq61
         wOXe+850Mjdan68ZLGxn1pyeN2lENns7brVL+FPmMxymAfIQJjMaw5eJypWaciWN3Vqs
         TlPbtLApSIoTQrTuBPVy3mDc5reyEpxaj6gWXwSUT6+tl5wuFFhMBjLqytBdnJlzRdcy
         hwXmcl1x+U880g/f7soX1po62R7ptSIdLRnZTFzHTW8e5Z35CmvkTEdVd11vN5VZk19G
         wbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671864; x=1798276664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkp4oC+aw4agAfZaN+cs8/vYipSkCUFztPQOBK+WOww=;
        b=jkhupLBVWWWAEtR/ARlPClVIK8bGkoVoHLiybVympmsyLBTymRnzpwjWq8bbNY5xbL
         Z1D8iY0iPIE1mnYxg4IvCeKKNTs4v9eOWIEB4H5E8IW2J1acr0+JfFNmMr9V5BgGg4Du
         EpkhSRrtax9waTUJlxUK3dJSnYY584aleA2ZtsRgHKZ2fj1reRO6zgIRzw8wSD0B8P3d
         Vzy8fv+aBXRDmiXXpNeRNF29MtM/XMM852uL71lAAXwBt/7Bf3jkSeFBnwtVptrBEeun
         WYyxezdfafoCItdzWBTc/TqA89ApNVcou1iokOBMikHkyFbcdC4sanIzKaoyZ1DXJGq/
         zw5g==
X-Forwarded-Encrypted: i=1; AL+hErF0sIEi+W25Jv3hoq42mUlpzyH04FJ99swcQZq+9YZqaUS1eXf3otqjqvAKEy3nsynzoIbuTiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG9BJQDft+Yv3NGZta5KsROSS1p0aKorGFvX+Ugqtz0yLCMcQm
	VbQAaNSN7HClqVK9V3bQctujyTKiowDDiV10IlPJBVCu0fag29osB+RJcfFer01NAGrUALKPYfb
	2fZ/bg59EemWv4qgZvOyKdoLRDWgzI8I=
X-Gm-Gg: AZFdTZcmqH1RhKICp1uamyWkE6D7ov+CdwO9iQkkcTO3UuPLF9yNqef4GZWKaRQ+zPE
	tM9/Ap3CPgDLxmOkV6bDh7WnLMgfXEjY+eODRhBqGle8wLr5DmqhE1B5guY7OPmo28/txUhwuIC
	0GwPD23BIwxT0BEhU4AlJZl7ZGvnFrqBhcu2TEV9hT4+aVm8ctQSbNXBoJ+CLaUWlGLYF/KKa6l
	GQNoLTMErK5qY9p0KKX/nWMBgLYcZu88TJwckXOUdrcyA0aBqyeQwOU9ZAOc4twdYZuR9t9cY9r
	quwceXqASg/veG/nnFgEThccHID90RIBe0hVKJBHwB6LYhjETPkWlIaMcp3veFsEljiEsBfpSNj
	Yu8fNJv4q2iZXE24Senwv5anMfcle4nzavc6OsuG3qGfSX5L7/EsTan0dTGg=
X-Received: by 2002:a05:690c:4992:b0:8b7:c59f:3b41 with SMTP id
 00721157ae682-8b8e33a5572mr4988027b3.11.1797671864286; Sat, 19 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179765548534.382735.11766589879776284597@kernel.org>
In-Reply-To: <179765548534.382735.11766589879776284597@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:31 +0800
X-Gm-Features: Aa3M54oIywXt08Hn2fa5Fqzth-x7G8mGcOdgij0o_4v9ump08q07RlQbfsDtQPk
Message-ID: <CAAwbnpfZA6x5J0JuzBJOkQW-YeLOyNWGHG7WHv7YMX-NVDoQhw@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: netdev-bot+sinfo@kernel.org
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:44=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
