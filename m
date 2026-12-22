Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959435;
	b=MRje3wkktMTqqczl/NurfpgTeM9W2vty0uH5xaE/WNyFlEWQBjyqhjCLLrz1r+FBgnRK
	 gIh/iPYCfmKFbLTjEXKXj5doOpds9dsFF1QVkChWwx5O/Xgi1gk7EGyKLQfIVNjFU8Wya
	 wJsHzxf7lxgvOqktXrcKx+hvZ5oRLZ1yelqLzcgyUGDYQaHpaAdJex6NsNLav/2gQaAFu
	 XHcrP7rPAO8CamDUy+Jkld/bZPs5fsJOTyBHJRn9BHflxUPhhhsNEUF1C52MxjvhL2axb
	 jJONXSyAiLJY+gZOytsfhow3NBSDUkqosTXSPvIox8vmC/VCd526DKUGcj44bQG5ArA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
	b=OGaVjU0Lg2rAnwov+XaUitXqx2N0j1ugPQQ1EtoeHzgIyN7ZwE6Im2LEWHxYAKKRb6Ur
	 fjhnH9lgPXVA5n7/yOolBxx5MU32gr49BX7ABUY2JDmIrnlC1Zf1F82vSRY0OqfgmRQot
	 G5DOrH5jyvTU++WxokJrJHucAnEjjfiWQngFMX+eljL5rJYFAGsEPIdcLtwjtrl60xp8B
	 VT+SF3yHXHKQpdj1QrAwq+NvZzm8d5r91KPMDyQC8cjWh+MeVYQEuDeL4RFb0zpzb39N3
	 sbGhyOzCE8ZyL7nI/DpBYIjjsz+hEgJSWVQRSCWbzJX8923K/YGdVPWYgm9tAiXeKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1mJVJyG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A820606A33B
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A820606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1mJVJyG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so164992266b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:10:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797959434; cv=none;
        d=google.com; s=arc-20260327;
        b=XiYr7Ss8/g+Jq5ujRFR+hftMEzsSln8sD8VH7I2CQOUazAqytUhswSpWvn6nfAG6Tw
         HU5kMwLHvCpcLNyV1p5xsx7YZOokSeLZrcJOoOlCDlDNb23mo4ttQwo+fXWXQFsz5eI5
         J/nGHEoHtIQR60sTwrd4VpGuVT8yMIgiqOirab6nBD1vgHG8r1pec9k1wf5RFf/ouNbN
         NuY90nXa3I+0bsCe5e/e/o16ywj2OCj4v53oNFgF85ESXz6LUD7mH9dMmi/x/GWbLhSL
         Z+IFdKPnd1CSrjSo/RuK1lOyRl9U2aQTn7OsR3UcM7iOkFdlPChDgKbFAdFO3vBBf0qP
         NVAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        fh=GE2lYGKteh4Mb8h2WXfAeAomSgMDcSj3bWqTvT3LX+0=;
        b=TdH2qFIai7KvK5k5n7tPT7dNOWFxku6ZMleRBDkblZaWh5aFN9ft+AGMpxxX60BF4t
         NNjDcmM13ObsECD6ICZGL/FLztB0cp7qT8UlzvqbJcyBGZ005S4V1vPqOtCPRrPuRrGs
         YlTNLj12VaZliu+t+YWSRWU7Gf0b2ZWQIK84vgZOiCBZ3O00PgQ0LbU3rtYRqG0pAu9O
         I0jhBKE0qmSQbD4ofe/BulDSFxeAvlIpEN4o/JAEgVUmrkup88sHEigGcCX7jLlURt2c
         pSTCvhWmYaaZBbqBa1cerrq1mq/u32RUvZel5DiusBnJD+rIrHJ5otLqkm9CXNYnCOgn
         AcuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959434; x=1798564234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        b=h1mJVJyGN7Jv9+yopc/u1VXiEa+NwVRopXxYyv82wFClRYDUAYIMjC7uiZv0gs4/aj
         tObps5eys/B5G+HIDP4x4sXzD43SUZdeJEfsCpzdKG1csK4ytu/oN7VMqyX54zhKf0KH
         edbks2ouqGqS6/bJEMPMjL+ku3J8zaFJaBFeCwVSddYIoIZ3/UxeysLRGe2oPKeqmUm1
         E7RMOUxWdjWPYVb1oppbHfKENyiA490LaYG3rW7SzemDnQenu788k3APejlQzFjJWmK+
         GafX7aP0AWZZ89spawI11P34jgSeboK25y1dnrBa1fTUqU4GM7YoZu0m4tWQ42Tzp7Of
         VQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959434; x=1798564234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVQS9KmaAka9JepfinFr2UUOCJUXt54wRkOIGsvkPlU=;
        b=nVrrRfNDlsBW1TwOQRhluT61iuQvuoZTiELjq8uZtXknrIAiUr2e1ntIyv/uC5gH/g
         kHkgndWv99caExC9FHEtGKl5jHXrE5SmsV4VxUW/WPptm6sWYGhUBWqHt2E5lBvRmVV7
         aKQ1/SFXbe//3jE5V6UHR75AYkL2f50g0GSEoJwbVO9U43SHTCQDCZu4pAx6/uGFmdqX
         5UKA4p56YZgd1yxJDOVKrZYZr901DNycIWwMVlH32wzphANE/CHe0WFNmhLF8hs1gRw5
         cbj9+GxkdTAvXOjAQFE/LGpSXw+f17wqNmsMTwAwn0dkgNxTydwRwYbYdJLLELdszF9K
         CvLg==
X-Forwarded-Encrypted: i=1; AL+hErFqSVCKaEFqZMG+f18102y/qySa/jl+nDqz9KZQlp9aGv1d7d+/HfBLSsfzx37MBK9JbFIyQfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXofOMpZ/FdIQV50SwBojf+/2G2xBsor+ohzBSR35kVIm3IjVH
	OXI/j8KPIzaQ4e6iaFnaE4CYPHDBw4WXmy/v6YqHNNJSXDrj5DHq+LWcQx7bYR7NU7gp7OSlAOL
	0m1cezOhoLCcz6DP7EwIiPF3afOesos0=
X-Gm-Gg: AZFdTZfMXLuz87REJnygUI+GKYZykMY2NZoEZ4HeOp2CBeJnY+hYncdkXarZTp4j5sc
	D/myEW5dEtdS0+OE+u7/PEYP5HZB/JU3Ph8Uu9L5EwJy6r3382YMm3Bma/A9U21o3I5YB27Fzsn
	A5noooYJSfvCldNHCXCLVCZTg2lUDAyX4p0hwjBcyHfkq6BlwBCicA+MjSj3kg8rYYCtUzJkEqn
	y3GJBlGEQvyAI9sVBCC13bvY7RQL1W+hJDnKoLtCFhoUlD7akBTLc0GrjJa2BWx9P20zxoGeLQj
	KyVeB5jhZiv8YOTwu8SPf1vhAiCxrJlXBcnkzQFChp1/87/TV7l5H2Rgm3WnMSEVA7XzS6Auy/S
	Ks/ke4b2nu69RkHxVD3ZT7lYSxi25eLF96BudCYMCFKv4g9zQHQrgMvsF/S7qpgWwUW0wzsippW
	0=
X-Received: by 2002:a17:907:180a:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c59ea81b8admr187762666b.28.1797959433406; Tue, 22 Dec 2026
 09:10:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222085857.14297-1-d0b34y@gmail.com> <179793035098.3287.14667147183056545177@kernel.org>
 <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
In-Reply-To: <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
From: DeeBumG <d0b34y@gmail.com>
Date: Tue, 22 Dec 2026 09:10:22 -0800
X-Gm-Features: Aa3M54pUSsurJ_aWpK7ij-GRbR3B2ls_Tm9CULp7eQsh4s2O2woEgaoMyjdZNbo
Message-ID: <CAJ56KKi8sCb+=6Qo5+aC4BfTri6v0FBfjZEbuY_u+GjohKXEjw@mail.gmail.com>
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: Alex Elder <elder@ieee.org>
Cc: netdev-bot+sinfo@kernel.org, elder@kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/22/26, Alex Elder wrote:
> Do you have no other (Western) name?  The e-mail "d0b34y"
> and the name "deebumg" aren't really similar and neither really
> identifies who you are.

[Resending in plain text, apologies for the duplicate.]

Hi Alex,

Thank you for the review!

If possible, I would prefer to keep using "deebumg", as it is my
public identity across my open-source and security work. My GitHub
profile has been public for a few years, and I just made this e-mail
address public there so the two can be matched:

https://github.com/deebumg

Best,
deebumg


On Tue, Dec 22, 2026 at 5:36=E2=80=AFAM Alex Elder <elder@ieee.org> wrote:
>
> On 12/22/26 3:05 AM, netdev-bot+sinfo@kernel.org wrote:
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >   - Whether the issue was actually triggered, or is only theoretical
> >     (e.g. found by LLM and not proven at runtime). If it was triggered
> >     please include the symptoms, like the stack trace or kernel message=
s.
>
> This is not a fully correct report.  The original message says this:
>
>  > The bug was found while reviewing output of a static analysis tool.
>  > An AI assistant was used to verify the bug and format the report.
>
> It was not proven at runtime, but reviewing the "Fixes" tag
> commit shows (by inspection) that the error was introduced there.
>
>                                         -Alex
>
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
>
