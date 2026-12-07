Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670352;
	b=jSz3YaqekibufzufJF8/J1jQ0M3t2c+Gaf9hKum9pgYufNq3f8YvmKcooRrnj0cLAkD0
	 WclVYJIjKtm6DU1M38lJ2x5ATH0JITWfwuooJ3nm6j2uPL8f2kq+umwhC4YLQ0pJzzjUQ
	 PR+Ybp+9XqCMQLqOcgAxSorgartzqKshtIMN/ntQNshdpnIS4tjlZpm8EB1Vvt+jnHxZK
	 9KRThiVgidIPH+JzFz5TjPOdo/c0GNtt22Ep/1rD4J+hn2DtKM0YcB4Jf00HuYMYecChn
	 +CVQa2u8a4BDdM5X+Yzo7xyfcN9Ei468CUyIaRPJB3e/ofDUdnd1LY1OprslLKp5sCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
	b=F90z+u2WBb52GYDS94z7aw336Eq/r9sVywAuAVo4PcElm3nGdwhVteLiqPE4wkkRkpwt
	 5hw02bhvGYSCNaQfkDkcWOEBcug1G8GJsmnOcXOHALIXn6yeoJ1lkRDHoQhcgWCOuBX6O
	 nexTMoZZztKi43v+6lCj714ktOZjZ1k0ew8QXznNxXXMHgkWThHjXfSwneRqTxOooMVIP
	 Nw4zAbyB0LPaFdQpDnoEe9Vh0Z2HoW5GLpThvlPIXqVtbm2ar8u1ts1lbJLJFu5ovVt/L
	 JfY2Gv5uwV3VDoIKm+HEhKEj2ptNMzSG4JIMTb2vVeeY3QXRjyV8HVp6OOe4rg4kQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900A9606A32F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3126223f8f.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796670350; x=1797275150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=rvyvYzjum4l6wFPrz+Zbr9wPThzvp1bCdNJnL5Ljmi0j/fJlG3bhDGbCNs6/RJcfss
         gXl1HTYOYyQu+RI+eBKKBVejMF7XWaOiua233lQqlswK400s68n3SUygECr6j4Z1sAg4
         oU4cvDEgFVKs6RK8TPinFxcVwVrkNZZiIrqOXm95W57tMM/7xRH4BgBk8k4gTMbPeiSe
         wCT09Y8J2sOintKl6zjazsrF9T3Cg0TB8Kv437Tue+8zQyeSs4mFD2XrR0iTD9pVIPJJ
         XxY0fBp9Q2KO88PboEqD3XTSDCMcX+0SptGmK53qN6j+KXboM23T6OSOLNZYpSm78vGy
         Eq/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670350; x=1797275150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=nMaz2BPeUxY4k5cX0eutAAaOS0/etrMUrJtazvNztyjEm7dOg2TEy8qFpSRgUVOMnI
         f/kxmUe+yXdpwErJcykUmawMyrIzaW5cdMkslDARv83I0+2YvTQ8SZ4KgertxjDydssf
         sRUX052VVL/OQboOrPsk92rJx8gEF4qx3BTUwbsngA/jtCZRKOEOKBznBzrHDAux4AvB
         xdO9Fa0ucS/PLVPDphI/+gU5B54mN0n9RR1qYdBa+8Xbt3zoUg2sxxlNgz+Zzq4G5RWO
         +/rxFRsNqN7PUHDO1XALM4vJzqaKNEpj4Yiu6l5GgzmdtXNFR/DEjk4jR2T8s/H19Q7W
         lf+A==
X-Forwarded-Encrypted: i=1; AL+hErEF6xCUwlBntFafeLkSzBN8ZW+AJ8CWknxN5ZQiWVh1bbP5uEDHFQnDwQBFGgX18MgqHyqZ5bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb7gLQtyrKuIf5w7cR+vHQ4cMkn0NL2+CdbG81ONkXrXVXaDFv
	ZzayrTOsDvUe6KsvTREOoyugCVRqWclPiep/2Y2H79dRUOipwkPplJKxjLnrkSIGI8Y=
X-Gm-Gg: AZFdTZcLa1HqtAM6SvrS2yXU/h7EZDzP8WsOcE/s/W54ITg9chyJudiaVWGgw8tbnWa
	Kr5mvKSRMmOLOwpYh1bo8dapRKyOuJRyqqdlEy7e10nkAShtnFFxIvIa/F9TH0AOFKWIMGgTIrE
	cVdbTFT2bDAgL65ouPYoowjSr7235zSKSxL5j9ZS+cWQFFzPpZ7BF3+36vae+GhTuhY//0MKoaO
	PQ7UvWzpor4Db6He7jmOYaAE+jyeyH56ds7bfDk+BKMmN1jzGzVqSKNQY35V6qF/DDwN0/pugtn
	CSrlLZ+a3byHzXQWR0bTr0sGNogM77NFpbaI6fRhnFR3RY9MHCKr9SDXsjnjp6BrAF8w6psFHG5
	iRP01/eYS8+u4XvGIEp7apa6Apoz/jGzUPS5h84pKSVyMkb3xfk3hqpnlkTgTaVXL6Bm1lOmP3D
	2dyq2YEIw3FilYrvzV0WgcYYtkyLv7VXFH8JIhrl3NHO0YiKDIRuJDyxIlpTvjud6WxVMhuB1YA
	G2y90X2wjNZGO/dyFY0CqcTV+D5r3P52krHwSRK/+BGrCg3Y/2X7UK7TE1jlgYbT4KjyTe9dJuD
	Lviop75LtAvaLV4h8KdBTTj2fcnUQS89iIiJlhqJuWLgVfvMFFF1hN+RrfciQUHUIKXAOFxleit
	OoRwj9v6ih2Pv3zHVSEzaZXtFlXZ4WXqHnbCMK6mXxpPHgDKHTNVFnQw8Dly550ip9vJ7Fgc5Nt
	TTApX9Gg==
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr19977482f8f.57.1796670349505;
        Mon, 07 Dec 2026 11:05:49 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm612437f8f.32.2026.12.07.11.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:05:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:05:47 +0000
Message-Id: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> The driver raises a continuous stream of interrupts whenever a thermal
> zone is inside its [low, high] trip window or at or above its hot trip.
> On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
> cause up to 2650 TMU interrupts, each of which makes the thermal core
> evaluate the zone again.
>
> Three properties of the hardware and the firmware cause this:
>
> 1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
>    (BIT(i + 16)) comparator of each slot i in the mask, with
>    FALL[i] =3D threshold[i] - hysteresis[i] and a default hysteresis of
>    5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
>    and FALL[1] (at high - 5 K) sit inside the window and fire
>    repeatedly while the zone operates there.
> 2. All three GS101 CPU sensor groups consist of several probes (5, 2
>    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,

>    the firmware always returned the maximum across the group's probes,

How did you find this information? Is it from ACPM spec?
Just wondering.


>    while each
>    probe has its own INTPEND register on the shared IRQ line and
>    ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
>    can therefore fire a falling interrupt at low while the reported
>    zone temperature remains above low: even in a single-slot test
>    (RISE[0] =3D high, FALL[0] =3D low), the zone read 2-10 K above low
>    (81-101 =C2=B0C) right after 32 of 35 sampled FALL[0] interrupts.
> 3. The firmware always sets BIT(8) in the interrupt enable register,
>    whatever mask is requested. BIT(8) was only seen pending around the
>    slot 7 threshold (zone readings of 98-105 =C2=B0C with the threshold a=
t
>    100 =C2=B0C), where it fires repeatedly. thermal_zone_device_update()
>    runs for any pending bit.
>
> Use slot 0 alone for the window: program RISE[0] =3D high (rounded up wit=
h
> DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
> at the truncated degree) and set hysteresis[0] =3D high via
> set_hysteresis(). The firmware then parks FALL[0] at its lowest code
> (0x0a4, roughly 10 =C2=B0C extrapolated from 30-100 =C2=B0C; behaviour wi=
th
> probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. Notify the thermal core only if RISE[0]
> (BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
> it.
>
> Consequently, .set_trips() ignores low and relies on polling to detect
> cooling below low. Zones with polling-delay =3D <0> therefore need a
> passive lowest trip with non-zero polling-delay-passive (satisfied by
> gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
> does not learn that it cooled below low.
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
> that.
>
> This does not stop the BIT(8) interrupts themselves: while a zone sits
> at its hot trip, every probe still raises BIT(8) each time it rises
> above the slot 7 threshold. With the hot trip lowered to 85 =C2=B0C and b=
oth
> Cortex-X1 cores loaded, that is about 100 interrupts per second. The
> handler clears BIT(8) and notifies the thermal core only if RISE[0] is
> pending as well.
>
> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell. Columns are TMU interrupts, peak temperature of the big cluster
> zone and the throughput of a busy loop on the two Cortex-X1 cores in
> million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.51-0=
.69
>   after   85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.50-0=
.51

This is confusing. The first column should show number of IRQs and commit
title says "fix IRQ storm". The "after" line shows higher number of IRQs,
so does it make situation worse than "IRQ storm"?

Apart from that, it seems that "after" line has higher or the same
temperatures and worse throughput. The 0.87 vs 1.18 and for
the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
throughput.
Therefore, the patch more bad things rather that "good" things?
At least all of that is confusing, please clarify. Maybe there is some
unclear trade-off somewhere.


> All eight cores loaded for 60 s under step_wise,
> after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.

And "before"?

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------=
------
>  1 file changed, 61 insertions(+), 30 deletions(-)

[..]

Best regards,
Alexey
