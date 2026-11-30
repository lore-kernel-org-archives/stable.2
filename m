Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082520;
	b=wJX2FoAFS/2wfrDqLcqYk1wrQMoCoVTXnQmhpwZKoBJV4napz04Vj+XhI4ub+H+1SEFg
	 VRu740Oy/05vlGAbBbQJT0VeDJLtDiJuOcAjSZSrx6DP8DknQQI0t2928GYpnipNWRAAf
	 eSyCiV2Cm1uUnh30zwNbyWrLk2eVA+0oSLwSbEaNjOukgw2raX8aKgx4v+PcVUveY3t0v
	 DW0IDW5484oQGU1dAJNDTdiO/qJlbzCz3erUBEcu6LHamUZymFSoazoYeL3DgJobCrctJ
	 ZJCU9MEg/O/SOuxLumbW6qwGI8rvlU6N4WJvEPRR1UoDDoDdCt3CAWSGjWCCJLLLCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
	b=UTcWtUqyNQCG8682iX1jeGELAxYieZekTn/Cb6bJAHUp3mK+I7LHrTuZw91lEErknI9n
	 zLCx2ypEqoHUtV6UMAJ0ZDCE5F4LSO5DeOsdB0/ykMfabBtqINDOTi2OZQNdy/G1zCggx
	 mTllEcOonhAymIf3I9Vgv5AZQYPNEw7AwveBomyuNvpdGTHANQcoo2rGZhPPDJKvM0Crf
	 ggVf+AQusNaJJMVJ7y0xwC7rFl4zARNK8al6YpdIr6r8zaHQceioOliwQVTiTEqEwf+Zo
	 X3h8/zgFZXg+PDz6qQHLz7eL+XyIJ2qX7o13hi4/8TzEa8xe4Je7ZoVTSfndqbG/tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XiqGzZI7;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD54606A31A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XiqGzZI7
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1705554666b.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796082518; x=1796687318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
        b=XiqGzZI7EfBEwS+lb4x3ODIiZV+HxH54qY+U9PHVGCKyBvfeUymnrvlt6EA1H83hl8
         CifsFu0gHEkEVjKPHqzTAUFEasuiR95WhNvz9u2xIRJaIiw+Iw1LZVaeBCrkb+XUIMCy
         YmiEVmkfVbC8IRc4yxThmFxKZAhQdKKLOx22w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082518; x=1796687318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
        b=wTHpOWKLNDIbWEFFKpcnX6tXMYbOJhjqnw2+Y67G6veDIK+47ukyZH5IAZGblkmjli
         F6Pgk/HQerVvm4cEwq2MVaSWvljnzrJ2YVnf7DOzYE6X7AA0IPMNe/USCc8P/HUnKRbX
         JbmehwDzCSuDw+EBJvFnZc1kP6/VnN0A7+lVc6bySOJLmHzCvGJeRzDdhpvfVQQjKXGI
         JnFvG3iYqlZFf4Sh5Wu3qtHMI2JgEB3hhUtxlTRz0E/0z1gCnIijEymfYEWLjEa/5adE
         kUlBEgkpbJ6YeiBef7CJnzurGnJt64V/deAjDPWdSApocJzs+U3m1nLPB2iTqjgIXl6p
         Jrbw==
X-Forwarded-Encrypted: i=1; AL+hErERb3msUojfHFpcwtROaC0bihBzLhbWwNLuNRSrZmnB40BiXRTYxCTNsMjQ7HYPv0wZZCmUUwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VwRhmbVhDkNNB49Au8f9D9tQ6Vci9B5JxF13MWXPavjTnZSFY
	25N0d/fnfHfA8i3hQU03MvMarxW2YzCzbGFQqZ3Bd/RtViocfY0KLIZqYdNWOBFStkliEU7dtFP
	aRky6FwtB
X-Gm-Gg: AZFdTZcM5xvtP3W2Txpa2pM0I6jiyDRr+Q5y5+GZiUh5cuRenjMEglDybZVzSclHnhg
	665huhMhvl5gPEoiTPu1e96vlKx2dkVRZRu4QfPQfuZxx1Ro/KYxj8hDK+/AINIZXcOIPe2apIW
	viO/1qDbqkF8JinLbfSR7YBJg8/27yG2tfgeb6HiotLRF5du3hoonL/NaPw/aChpdmrtmBG5d8A
	dT7H3svKIaeb/1BP2sbJw/k3lnZQz56E7CVfTNI/3qaUEAn2Ng2JLZlF6ipEJkzybsreIuR1B8G
	RgjdzQKEcv5UBZYAwb0bKDesHDUkATGdtI57WIEH6TWOVaQ5J3SPWAaC3W4zxt69O4McxFSJS8M
	ZafMaVRH8PrVd9Xt31TNDjrdHTk5BAVTPzCNKV6W7tFaeyn+Uou41cJfC0QSr+EM8bu2/w9AJLY
	Xz3BEz7vtX3E0INqC3i8pVfeX7+goeSNqAXqoUNzzxoKxGuHbmIjoxJR+mKlivXW3jWp8PgDD/1
	9WwuZdKen3tSHVZG8UAMjZIYEBKOaplgZDWBSSQ7zF3khDCS0jVK+kSF0UL0/aABI0NgocGphuj
	JbXHAJng7Mq1WX1L0Hed6eDNgDFSWOgxOWX5yVjPEDSW2EPqQJAbbq8WpqggHs0oPaOs2TY6oRv
	nhcZMKJVPYWvpKw==
X-Received: by 2002:a17:907:9111:b0:c4d:31c5:cda with SMTP id a640c23a62f3a-c513a8140bdmr2077810766b.21.1796082518457;
        Mon, 30 Nov 2026 15:48:38 -0800 (PST)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com. [209.85.221.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1216188666b.79.2026.11.30.15.48.36
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:48:37 -0800 (PST)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5725045f8f.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2s+iFEFc+1r9g7j3ScIFih0QcMXLrgG7iWHSCexdwYBLRAYkNO0TREffVnRifU8ysYT7D2xE=@vger.kernel.org
X-Received: by 2002:a5d:59c4:0:b0:4c7:d25a:640f with SMTP id
 ffacd0b85a97d-4c7d269a71bmr6384023f8f.17.1796082516081; Mon, 30 Nov 2026
 15:48:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127183624.3341010-1-lee@kernel.org> <20261127183624.3341010-2-lee@kernel.org>
In-Reply-To: <20261127183624.3341010-2-lee@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 15:48:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VH3ZDiPkWDEgXcwJzFha_PFs6Od_Q1LyfvggiTBcSntg@mail.gmail.com>
X-Gm-Features: Aa3M54oCnzsrm-Q4yvvqj-uQhkMn_ditEhm2qX5QpLn4MNyLpW0TGBK1nh7pxik
Message-ID: <CAD=FV=VH3ZDiPkWDEgXcwJzFha_PFs6Od_Q1LyfvggiTBcSntg@mail.gmail.com>
Subject: Re: [PATCH 1/8] regulator: core: Defer supply cleanup and unregister
 event forwarding on error
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Nov 27, 2026 at 10:36=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> When enabling rdev->supply fails in set_machine_constraints(), the error
> path calls _regulator_put(rdev->supply) without holding
> regulator_list_mutex and clears rdev->supply to NULL.  Neither
> regulator_register() nor regulator_resolve_supply() holds
> regulator_list_mutex here, and when called from
> regulator_resolve_supply() under regulator_lock_dependent(), clearing
> rdev->supply prevents regulator_unlock_dependent() from unlocking the
> supply chain and skips unregister_regulator_event_forwarding().
>
> In addition, the wash error label in regulator_register() releases
> rdev->supply and drops the device reference without calling
> unregister_regulator_event_forwarding(), leaving a dangling notifier on
> the supply chain after rdev is freed.

Are these two fixes somehow related to each other? As far as I can
tell, these are two independent fixes and really shouldn't be in the
same patch.

My AI seems to agree. It suggests:

> Splitting into two commits (first fixing wash: with Fixes: 433e294c3c5b, =
then fixing set_machine_constraints() with Fixes: 05f224ca6693 and Fixes: 8=
d38423d9dea) would let each fix target its relevant stable branches cleanly=
 without introducing an intermediate regression.

I'll also note that as of 05f224ca6693, the code looked pretty
different. I guess that commit still contained a bug, but the fix will
look different from the fix on ToT.


FWIW, my AI also noted a nit:

After removing the call in set_machine_constraints(), regulator_put()
(:2696) is the sole remaining caller of _regulator_put() (:2665), so
static void _regulator_put(struct regulator *regulator); at :118 is
now unused. Fine to leave as-is to keep a stable fix minimal, or drop
if doing a cleanup.


-Doug
