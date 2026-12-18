Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797564507;
	b=YFDG7uQordT27AZ+Alh4FbHd0L0CU8qkZkam23XFs2OYEFXmLzfryvLqbxdTui+UtvuG
	 +Ro8dBYLgVxo6o1M5ZZ9lcF9zmYaDSXn4lYAi+08BXCBgK+dhYmhqqD7xkixGaCfsl+6o
	 f6vKf7CaN+7rckQcNvwkhhy2z3NB5wtAY7FMfPFWdrlNk5142ZPpOCUe9re/7cosRwrX7
	 S7254v23+Vq6PdFV+Wsj2df91nHIGNk0uWfDiGkpRDg2lM9nGDJqRJ1sox3FibE7W2523
	 WsERg+Lj67VBxTe/XyLREvimovfWr2me/ajcpVCof0UrAey7y+QFuqBj+hGhcEAP0UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
	b=OUqflj1fabItSitfWMlE6YIYidR+fgkQUrDvFszBYCGXsapgXxiPw43IA4WhabScujGQ
	 TwpeIu1eAafqbzJAjfKvdbK1Bxe7xngt4cdF97bZSShkoM3hOy1xRa1lmoJY/yhtvRyPl
	 SZar27XZYlj8vajghLFUVXYpYFJsA8HIZrHQbaUxfYlODD2fl3DFordh90uL/t4hQ/jp1
	 B/D0rOixA3N9hvPk1cwcJW3CQaDJr9ZDih7DirXQap9Tr3O0dIV0HZLBKDvaj7J79Q9+8
	 3Zlb30EDU6nU6WPBfC+MbXUejDkPTuAMa5Yp4OA4+cEIAqcu1cH0eIC4BvSS6LBG5jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt;
	arc=fail smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D5E606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D5E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso950009fac.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564506; cv=none;
        d=google.com; s=arc-20260327;
        b=ciZ5KAtyz0kIC4EwzkrJGQc79WC/0XJMDVAy0p8eIOB0STzkvaLMlw8uP6aG3Ag977
         abfWOZc1fu7+AAKaBlKUOpKX3rwt6Jdexqh0pQ7tvGnyTblgtW/cG2QfDWIt2jSBU3t4
         b0RjQ4X8y5Ez81DLpmdD8veTv3gvFA/33n4c0M894gy/0l+vgv70U8y7fXyqWLdxWRZU
         hDZwq7P1M4tN6krd/OFa8kiZH1Gv6LV91f8AzwjCR+sakC98umL0AhqtleLKX3FAd9VG
         mPcWAfP3M4vwnVLTadFb91+BXX9nk1mi42hHZXo/GVl5hQa5M6RN+sVZCFXv9WZg7tXW
         rFrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        fh=YvDzNPJvch3lfyW5h60NOIcXmJa0tmnQA1f29p5Z/Xc=;
        b=cNoiyGfdPLJLabwLcj4P4Frbg6vPwsG5xhi3EqvTJILHnjhQY9Z4qTkNB5gh2moamo
         C/uy8Md+X6IuOiEIjF9WJMlMnm4LDRTA7GHvqLlOxGjCWF5xzmzbycyv3fJfdoMGMWyz
         liQK3jx46muLEGhBjD6t9+NSW6Ku0MJXVbzWPCW+vAssRrl4BfYHHHFrDtdbIj9/sUMr
         L5iy4+OO2oZ8mqX4aCrz4d1r0YXbJS6E5crxee4/SDGXsTPRDX2U+LkrssBuLf/6mSvd
         ewlDrRCBIyi+8LIcUe17fy/ddYuqPtdY0tH8KmwJKYuMoY5TQnl33Nec5Wrw3pPKLh+e
         bKfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564506; x=1798169306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=HlmqLwBtrwrpp5aHIqBm+RUa4Ke4aoK8HD+V44N0EsUkNX/BOnO6JkZzWY8W9+YKpn
         7TTg91zJCXaXSIRLt21Kmr8g/f5+fQfcaldVctGkAFsU3O/XRfoKG0FAVG0ud2Zzd2W2
         33mawKEP3QIAsJcArPmIxe0cm51Xs7FVfZZGDHy890usZ42oNFSrMfhm97LX9VbL3tN1
         DRTQoVeX/hS5ADejEoOv9X/5uzxdL8mF8js9Uv4zujpwvOQ6K0BCBaio0AG5IDLBH/sG
         IwK9VqMF5mu0+BTIF+J48KN7Y4EA9F3E/9FT+zIT/AL2YQXQn4+E1XYUo252mMZv+ETc
         M1ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564506; x=1798169306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=VH38OAwaMeyeHy79bzLkZrHiD8m10/dFzRMGnBcuV388xPfu5LZdRaZ4m+VEn11qIk
         hild/l//hOzCjc1nXCZ86gx6A6hYWvxikEuEGQ0MMlFyYxHKU/5wcnxjopi6EMVc4vsu
         vuhUagQJq/lzf+ZothvciWERBDxmYZg9Qt5/6TPNgxm7g4ctm/CWJ93aoUDcC3HlqT6I
         ocFJQLs133tQSHaT4TifS21HRu8H9citxxlmJ8ZzPoQmOK+219GS4sm9IoYEfLAbc82W
         hUCYDd2uu7mqSA82cu1nGcILsbraeLcUJHGiieCu1V616l1EmybO8IUaiBt8R76GFsCv
         KoVQ==
X-Forwarded-Encrypted: i=1; AL+hErHEIqxJYLGQug5O8BXtQ9Z8QqV8eMwmjtwgB1cpHrbloB4vVSJ6l4jUpoibUr7upjAjoqe0fn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCo/+i41ZSTkhOVa1gORJDTjDEuiMPRxqE3D7ZfHalhgmQXJy/
	Ewu6xgYwuitq4fpKKpkTyN8BiG2/Hze1a5QHEA08xU83GOpHCFqiCl2jQppJszamLODCE5SpNH8
	AJUEmX6y+AWzW5hknsxJh7nuOmNgqW/C2anYR6JNG
X-Gm-Gg: AZFdTZfSbIlpV79jVtp2c9mrkOH4QC20IdINkyK15MjsE1UVnKyEKHYD/ZpvX55jf9o
	fBIfpijWhv/6JnmQvFaZlZcHGkLURLNmU2b3X9J9v79mRPnXzGGtE6E1o4tSQ1czq1rG2hRwU7Y
	t3358hcDXy1aQS2WuF6NatTuX06ZNOhyuusM+yoKmQfqL5TWmDNBiW1erx50FZD9Bw7RUGzW1rQ
	BOnkn4+UvUyruiC2A/M3j4Om7s9QpvkzgNryYkKcGNq7BDQiFWa233E8kyAj+ZwHFhbJMOF+2UI
	tM/z9+FX5Uu5X4L41HMVH8q33gWU42JMiIV5dYnnSSPQPDqq57Y5W9J8yOp49oVJIFeZIJH2F63
	7Xsr8f+di9Xi39Eo9Xatxn33pLqkpANvuHEPagY9nSyjN/98wgHNLDI+sVMLBtf9E8gD2tqwWuW
	6EcLTugzGRbExX
X-Received: by 2002:a05:6808:301e:b0:567:caf2:9540 with SMTP id
 5614622812f47-583bcc3fd04mr743818b6e.1.1797564505589; Thu, 17 Dec 2026
 19:28:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215005556.1027675-2-rdbabiera@google.com> <ayJmmix8z5syh3DH@black.igk.intel.com>
In-Reply-To: <ayJmmix8z5syh3DH@black.igk.intel.com>
From: RD Babiera <rdbabiera@google.com>
Date: Thu, 17 Dec 2026 19:28:14 -0800
X-Gm-Features: Aa3M54qlinE7HnG_gzoRgkOLcmgQHI2ld5y3sh6ujcPWYnm8n_rwnHRefNmG6_k
Message-ID: <CALzBnUGgRe_Txx2kF7+ZnUYHLTR5FOt7ywmadvjbLUEE9kJLZg@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: badhri@google.com, gregkh@linuxfoundation.org, kyletso@google.com, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heikki,

On Wed, Dec 16, 2026 at 2:23=E2=80=AFAM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> Hi RD,
>
> I noticed that sashiko-bot found some issues (I hate that I have to
> always dig out the sashiko report separately), so I'll nitpick a
> little about the commit message :)
>
> Okey, so if I understood that correctly, there is a race condition
> where the VDM state machine timer is left running after a port detach
> or a hard reset, right?
>
> The fix is to introduce that helper where you cancel the timer and
> reset the state machine.
>
> I don't think all those details are necessary in the commit message,
> so please consider making it a bit more shorter. I think it's easier
> to get the details by looking at the code, at least for me.

Yeah, that was my intention with the patch. I agree that the commit
message is too verbose, I'll send out a new version with a simpler
one.

As for the Sachiko review, the stale tx_sop_type affecting
Soft Reset should be covered by Alexey's patch with message id:

20261118-tcpm-soft-reset-sop-v2-1-b6decdc95e66@flipper.net

So I think the fix can remain targeted here. I'll send out a v2
soon, thanks for the feedback!

Best,
RD
