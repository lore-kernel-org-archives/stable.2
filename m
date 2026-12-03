Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299239;
	b=SKLpSM2QfMGdjS5WqWBk/BvW0/EAXK1XXsKJJRyxlrmoytOjDVxDzy2EqIMrIhkTvlo2
	 46s9HA4HXDT4Fg26H71B781B9iCTcvIhNeCN3INtevS9newh37vp4HD+4riWZZmLSbfdR
	 OOA3ZpgzGFBybk1gHeoGGbCSscErYUr95OD+pgp1F/4jeVG4vMFKXvlHN3JN7RsKaauYF
	 uYoCOLw0R+r8NaWYkee2ttgEUv1MnvqJHXCAaIOXkobmlk9PQskjidncFJm6vor4a2yOH
	 wsKPAVTwYw3PbrKhbKxrZlPB5q4QEOPSt0X+DNMyuJwgMcd97hNBc4LxtaDOZpxIRpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
	b=b/3y6dLSbV21zykavgzbO9WsFNKV6iE8voTYnfNOnUcZmMHk4I+of243Xhh8eropp5aB
	 1rA6IOc1a68LTy1dOf2oQLBGMDmmccLguf3mTcRMvnXHXKYaiCIsmLMTe1xaLxLt/K2p1
	 Qb+f6HMQMlwlQMsvQyE9Zi8O9783dufXlu9TrwTtxCNm4Y601doonLhxajoeX1+nPs3kn
	 84uaGSXhIQYqTz3+h82ydOfvb3qq9flv1tTAEbFKq5dfw5nAlUKdhZ30qXTzZnOihK1F+
	 H682k2JomwbamHk1YWOudoPvfnikfUzdd7Xs9xwZ7idf7n5giFbgLm0YmLGBRSey6KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B49606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d6deecef6so141196991cf.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 04:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299238; cv=none;
        d=google.com; s=arc-20260327;
        b=GtFSIsleRo/ECKtvUVDMPoonrjJs4T4Do/MtX6BQq3OAa2lkU71YszonayvWGW4ZFQ
         D1xcirrxmOqLaFtTVRsE/aQLVh6uGxSrMFBUdMZLGqoHJNtT9lcHnWt26bFCGUjQHN0v
         WjFdCAIBGdWuEV3r4oyonFKDrFIk0AUFg+UvwRiozRT06TLscttSmyeX9cHbJQmrvT4K
         1lMMa01ZBaW81VwaXVRmnWkZ4HIfzPnoaKQ7ugWl8KGYLU/jBgwjRg6YDEi4uP2zb5/8
         0++tgur7yjBf6hYqclrvkypvbB9VDvZeEka6jP0z8ROn+dygeMAhfpnQIhlmR/RyQngR
         UiYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        fh=GdETOcn4f7XEbmuZvMPsCJfMyvyfYCdUZR0kugcw10I=;
        b=ZUqTfhdmLuEfSej/txv+H/Ev9kxdIjbjns21HiZpRg7EtIntAXegJ3g/NOluElvuC7
         ZBBnxNqj06SDxbb273vf/pyFoGHl2FtSbpknBt2GwWhuU3uL9eYh6l5vqF5w2wP9uWfd
         9fn238as4dsCXyAH/U7BB2qlJfFsT9JiJWQwrNbNKTI38bIfqz+sXi5VCARiPQDNytr2
         RgZ2b9Z+xAUinK8lI/rA3WsIyFVBbDGg3Jg8ks3fEOBipyhO8740S6hhRu8DxixFgWKb
         536rNpQYKtuT/ltN/nnFQKadAHQ771MPe4/cqLngBa7UFqm1VLmovD/v2cdLeJ6qOhRG
         E14w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299238; x=1796904038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=cRGmr9hBZTu/7ebOrQpBSE1NUjOedEpUAnA0AYCu5PftM08Nn08F6MG2OUMCiExfjo
         XEnQIzAMPdvfq1I4EQnXRKkwNUsnuoyrpnjZyjKzsq/6bK813YERvngdeuwvitz+pES2
         pVMwaNGBhofHBK3so/T7mjVANJ0J6KZjlBh3G57f66CaYIFlvo95kfTxKc+6M7pjxgT3
         UPm2ZjpSplCl0xTuXQPNmTJlbawCWSiKuhH13EQ9lSmQueyesUjuYrZssKDhIAp8c5vT
         P03YBH2TuTcQy+zH5gWEFUUAMALe18aVn+AogYVTUm4wjV9FDyURbgtZdH1DSmBi2gCc
         PEFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299238; x=1796904038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=W7s+2RapDiIcncOCOkQ7l+umSr+P/rgzDV9erG9kWXv+/xzrdB46mMzJRHlqNZ38VM
         nIossTWTnM1+CIu3702prpH2AHcLiZTFWMJR7ngwD1fCDBo8tstLOc/TvZ7Q1m/82DV2
         b9IF1jKKxJbbPIQ3tqYrLMQbWTbjPchsQqJ71sl7muY47X9v6PagCJ7vdbbjF0EQ3C1w
         tqQabRPXzwdWmsbYS3xF3sQ2Q7GANSBYiOY6Cf3E711piQ7dLMwbVxskwKf1DtdDvaqL
         JIXIN16unp/biaKf5NsR6Wwf8rzCoNRX4scr3zFbxclChyiru/065jmq8rdTAYy60faF
         Xmnw==
X-Forwarded-Encrypted: i=1; AL+hErFgNvwFbW944OrJRv/2Kg6pO3duwqJQFdkgGImTmlGnSaotyGu3dRDziGJp/R/zx6sBhVG+aAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+idviT4+lC3mh77f6UQY5TuuVA2Lr+RRy+JbfeVITKIHBgs1Yw
	1URdllQrbNr7sO+Rm4H5K2pDFCfahtGX/EZUjrc6NqLEO+p+npy0dFjkT45qktmAg/XQ+fozQvc
	OzlkEceVTzfgC1/iMRMGnbhi8l7SAO4s=
X-Gm-Gg: AZFdTZePhSDxrT0VtKcowcxI2j509Wv2o1LCxV4b0rLbI8nUV9qjMemmjR1nGdecv+m
	/A4LcgMn/FvElYA9+fxCzHs00LcZrrCvfKC7sC2m/eeFocVk/gluBWGMqw9Vfon+Mzfgi38aq/A
	UhYnspUCC3Jnxo6ecDbqVojF/H2BYi9CJsYFT0f8IjMnIffHnjh1eBXUAfiBcMk2gyNJNFvcaEU
	8x+3tPDhJQYDGg0cJkHjLIaHNACEouI89fDfyEItwVplIw+NRZL0Rz+Z+OCLiysPfwGxWbKbmK5
	Ulo+N3PmOZD2DnmWUXYI7ZVYK9a5UfAQQClnESx6G+muOuiNmGqzPUfXp22t8RvxgTGqoC6xX0k
	tJW+/C16QBmjsBsQe7C42Q/kqlgoHyoQc61MhqUOfnu5P1DM=
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id
 d75a77b69052e-55d76ac6dc1mr845094321cf.67.1796299237809; Thu, 03 Dec 2026
 04:00:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe> <179613667111.15932.13185881523363199742.b4-ty@b4>
In-Reply-To: <179613667111.15932.13185881523363199742.b4-ty@b4>
From: Mahir Faisal <mahirfaisalantiq33@gmail.com>
Date: Thu, 3 Dec 2026 18:00:26 +0600
X-Gm-Features: Aa3M54oIPjxTrl9wXix7JcdhueZRWhmzDJMJ1DZ65NDhJlcU5Idf8qrcs9kHZnU
Message-ID: <CAGAHqH7ZwT4ymjLnYFM+2YqXDVWbgDV_kSbWQFYL0wHMydTNbA@mail.gmail.com>
Subject: Re: [PATCH v3 0/8] platform/x86: ideapad-laptop: Trigger the EC on
 YMC events following Windows behavior
To: Rong Zhang <i@rong.moe>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, Gergo Koteles <soyer@irl.hu>, Ike Panhc <ikepanhc@gmail.com>, 
	Andrew Kallmeyer <kallmeyeras@gmail.com>, Eduard Aliman <edialiman20@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rong and Ilpo,
I tested the v3 series (patches 1-8/8) on my Lenovo Yoga 7 14IRL8
(82YL, BIOS LHCN30WW), built as modules on top of Fedora 45's 7.3.6
kernel, with my userspace workaround disabled and without
ymc_ec_trigger=3D1 (relying on the DMI quirk added in patch 7/8).

- Folding into tablet, tent and stand modes turns off the keyboard
backlight and disables the keyboard and touchpad; unfolding to laptop
mode restores all three.
- Changing the posture during suspend is picked up correctly on
resume, in both directions (folded during sleep, and unfolded during
sleep).

Thanks a lot for working on this!

Tested-by: Mahir Faisal <mahirfaisalantiq33@gmail.com>

Best regards,
Mahir

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Thu, 26 Nov 2026 02:08:18 +0800, Rong Zhang wrote:
>
> > Currently, the ideapad-laptop driver triggers the EC with YMC command
> > 0x01, which is necessary for existing devices in the DMI quirk table to
> > clear the pending event to allow further events to be emitted.
> >
> > Newer models do not require command 0x01 anymore (writing it is a
> > no-op), but some of them require other commands to properly synchronize
> > and set the hardware state.
> >
> > [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/8] platform/x86: lenovo-ymc: Use enumeration to represent device postu=
re
>       commit: c1075fdb1fa1d78f7658f753cdcc168acfdd15b7
> [2/8] platform/x86: lenovo-ymc: Serialize WMI event handling
>       commit: 8a09da0490129ca685e2e6098d2c3372bae3bb8d
> [3/8] platform/x86: lenovo-wmi-events: Modernize WMI event handling
>       commit: 65ad5ca4fe497cab6768f2ae3f3b10b6820b1921
> [4/8] platform/x86: lenovo-ymc: Modernize WMI driver and factor out event=
s
>       commit: 421a6666611a4ec778585ec16bc2b00a0ea08acc
> [5/8] platform/x86: lenovo-ymc: Refresh posture on resume
>       commit: c4ae0f20a3f050d5599a5de5ec11ff4caab1b689
> [6/8] platform/x86: ideapad-laptop: Trigger the EC on YMC events followin=
g Windows behavior
>       commit: 538a23992110791865e060ba4dcfc515fc612797
> [7/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14IRL8
>       commit: c221c3b17288b96bed8bf04ddff753acf7d4094a
> [8/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14ARP8
>       commit: 802a116f3ff7ae26b4ce79758e15b9ee7322ddc5
>
> --
>  i.
>
