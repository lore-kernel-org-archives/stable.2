Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798118924;
	b=5YxfA8uggJ378hvsJBoInoFsr08UYbnCo5vA5tIwc2zAz4uSkBlwHpt4KILt1RezKlsz
	 bzG6Yne5TFVyc20iuyy8GNiYn4lWLhazY9lH+i30jMBaWBAEJZqtZRGyC2vG8EoTHjdvg
	 IgvMHIUOT15IPMW2bj6pcEDbH8ahlmFK6LW6epOguDxkBA1DhbihXRZcsX2km3+6Kdk0P
	 t281RRnv3Kej5ay7V9RlN/Svu9dwW1m2Deti84XqV5eYMgS/PeojmHVox2m+7OHFEJmZ5
	 0yrM6+jvEJm/ZLcZrGs0C85LSgUS1AchwOg5fxW85LpFBefEeso+q7Enpb+C09OWcnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118924;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=sfQma5UE4c2MMVgpJe6MraW/mWnXR5BydhvQIOeinYo=;
	b=VLMPC+POJrqidl/I8Lb1CCvCRQvXyTki0fdFEtIgxDh97v6OVK5lfJZH3NFCuUXKt3Fi
	 lBltwiHdecLERo1NSYtR1XNKTANdc2OWWqMpC2divElHeb3VRTzAB1SmCTdhlFVT9fggf
	 iRfSaj3kieRa4p5c8o5/Jl8jDo1JgyGxxmhx1nbXD2oW+0Ns0adaeFmu8UoNcYOk2y0w+
	 Diw3HFp5JdQT91k5NsncjMxFq5KggRq8k0bfpxqtvqa0nZ564w/7/lzuVLZlDItpNA4Sr
	 KMutJdkq98t1X27LM1LHaQfjMcRrEr7MkpB0uQXYg619HnNfv3iiAkupAHzudCJXF2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=e1rkd0VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B710606A31A;
	Thu, 24 Dec 2026 13:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B710606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=e1rkd0VL
ARC-Seal: i=1; a=rsa-sha256; t=1798118889; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=baeUOZvAoCDujVq4EcSV5aay852DVuzEhPov8awG8ujSZOFAMkvVSaQEJffQkEJuQSloUHOQusrXCu7WcmIGOu7Q4A5tsBDJu3cSFypnZ4QTEqWFsyBp9Ibu8AttyNrz/mjdurldHAdWYjiBu2Ni6JyPgkpAqW9mrD0E0fBppaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798118889; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=sfQma5UE4c2MMVgpJe6MraW/mWnXR5BydhvQIOeinYo=; 
	b=Kc4ogrVfPq/B/6NCA9URpzFHdqS4X4rzRjYhX4epSbWp6c59aSdh/hEoEru0cOwmUFSxPZFRjwkPl7C//bHXhpE2PgkgwbBKWx3AFRr0PyaG1VHdGl6SbMaOY/HC0mRKfI7KB3840PNy9FhLz4DHzG8UrzFVqvithFQ5e7FmfIA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=e1rkd0VL3PmIxcTWIr+uaWLaNq3F3eQGr0njnZzqFhJJKXojqGpyTm1jzlC51efvq5V9YJn9y8auUnmTJUcZuCnmMZmCxQXr3T2ut6vDO5mA9fjfzh1JOIsSdpl9vSuDhkcc50pOoQN6n4+Z8Z0p4sZ+0oRmSlK0sSirjjlkZKeD5omVv63lXle5NDzU50T4BpvdE0MGh9m6+x+fBFavE5yFt/Ax7CJ+I1atn5e9huPcWZQ5QuBX12t+meDvHrkPCjL0G5OhSLlO8hO1HCmnNQJk6JO9oIkTznODaZXK/PCoESbGs6lNCOu09LVD2C4ts44MYxpBd4681jk8Bff3yg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=sfQma5UE4c2MMVgpJe6MraW/mWnXR5BydhvQIOeinYo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798118887886107.14115801966398;
	Thu, 24 Dec 2026 05:28:07 -0800 (PST)
Message-ID: <05c248d2cc50c62b05949e610983aed4341a1b55.camel@rong.moe>
Subject: Re: [PATCH v2 0/6] platform/x86: lenovo-wmi-other: Improve fan
 reporting and add simulated PWM control
From: Rong Zhang <i@rong.moe>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"	
 <derekjohn.clark@gmail.com>, Vladyslav Karpenko
 <karpenkovladyslav227@gmail.com>,  Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, Armin Wolf <W_Armin@gmx.de>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy
 Dunlap	 <rdunlap@infradead.org>, Gabriele <rocchiagabriele@proton.me>, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 stable@vger.kernel.org
In-Reply-To: <20261223231824.15580-1-punnaysharma805@gmail.com>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
	 <20261223231824.15580-1-punnaysharma805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 21:22:40 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Punnay,

On Thu, 2026-12-24 at 04:48 +0530, Punnay Sharma wrote:
> Hi Rong,
>=20
> On Fri, 2026-12-18 at 03:11 +0800, Rong Zhang wrote:
> > This series fixes these problems and adds simulated pwmX/pwmX_enable
> > channels, so that standard userspace fan control tools can drive the
> > fans. pwmX is linearly mapped onto the fan's RPM range, and pwmX_enable
> > provides the usual full-speed/manual/auto modes.
>=20
> I tested v2 on my Lenovo LOQ 15IRX10 (83JE, BIOS R3CN44WW), and it
> works:
>=20
> Tested-by: Punnay Sharma <punnaysharma805@gmail.com> # Lenovo LOQ 15IRX10

Thanks for testing.

>=20
> The test kernel was your v2 on its base commit, merged with v7.4, includi=
ng
> my fan curve patches, Vladyslav's Fan Full Speed patch and a few local
> test changes on top. KASAN was enabled and reported nothing. The laptop
> has two fans and Fan Test Data, and it was on AC power.
>=20
> - Patch 1: gpu_nv_cpu_boost shows up now, with a current_value of 0. It
>   is hidden on my Fedora 7.3.8 kernel.
> - Patch 2: the firmware reports a valid range, 1900-5400 RPM for both
>   fans, so the new checks didn't trigger. Writing 1800 or 5500 to
>   fanX_target returns -EINVAL.
> - Patch 3: I couldn't trigger the new check, as the firmware never
>   returned an invalid RPM.
> - Patch 4: with a local test option that ignores Fan Test Data, only
>   fanX_input and fanX_div were left for both fans + pwm1_enable from
>   Vladyslav's patch.
> - Patches 5 and 6: fanX_target =3D 3000 gives 3000 RPM, pwmX =3D 0 gives
>   1900 and pwmX =3D 128 gives 3600. pwmX_enable accepts 0, 1 and 2 and
>   works as documented.
>=20
> I noticed 2 things in the behavior of the EC:
>=20
> - pwmX_enable =3D 0 sets fanX_target to 5400, but both fans settled at
>   4600 RPM. I only tried this in balanced mode.

This should be OK. fanX_target and fanX_input are not guaranteed to be
consistent from day 1.

> - When the EC has to slow the fans down, for example after writing 2 to
>   pwmX_enable, both fans can read 0 RPM for 5 to 24 s before they reach
>   the new speed.

My device also has the same behavior. I assume setting the fans to auto
mode also resets the EC's state machine and hysteresis.

>=20
> One more thing, about suspend. In lwmi_om_fan_info_init() you wrote this
> comment:
>=20
>   Note that S0ix (s2idle) preserves the RPM target, so we don't need
>   suspend/resume callbacks. This behavior has not been tested on S3-
>   capable devices, but I doubt if such devices even have this interface.
>=20
> My laptop is one of these devices. It has this interface, and it uses S3
> for suspend by default (/sys/power/mem_sleep reads "s2idle [deep]").
>=20
> So if the EC forgets the RPM target during S3, fanX_target and
> pwmX_enable would still show the old values after resume. I can't test
> this myself: on my Fedora 44, the screen stays black after a suspend
> until I force a reboot. I suspect the NVIDIA driver, but I prefer not to
> mess with my sleep settings. Maybe someone else with S3 can try it.

Noted. I'd prefer to ignore the case for the time being until someone
submits a bug report.

>=20
> I also checked the fan speed setter in the 47 ACPI dumps I collected
> [1], and some firmware does things that lenovo-wmi-other doesn't expect.
> I tested the 2nd point and the R3CN44WW part of the 4th point on my
> laptop, the rest is from the ACPI tables. The first 3 points are about
> code that is already in mainline, but pwmX and pwmX_enable use it as
> well.
>=20
> 1. On T2CN33WW (it has Fan Test Data), SetFeatureValue() for both fans
>    sends the command to the EC and then returns the speed field of
>    fan 1, not 0 or 1:
>=20
>        ^^PCI0.LPC0.EC0.ERCD (Local0)
>        Return (^^PCI0.LPC0.EC0.FA1S)
>=20
>    So while fan 1 is turning, lwmi_om_fan_get_set() returns -EIO
>    although the command was sent, and last_target keeps its old value.
>    No other dump with Fan Test Data returns anything but 0 or 1.

Hmm, I'd prefer to introduce a quirk table entry, as I don't want to
loosen the return value check on other models.

If your read-only fan curve series will add a quirk table for *other*
reasons, you can add one for T2CN33WW in a dedicated commit. Otherwise,
I'd prefer to defer to your write support series afterward, at which
point a quirk table seems to be essential anyway.

>=20
> 2. On R3CN44WW and R8CN25WW, writing 0 (auto) to fanX_target sends the
>    same command for fan 1 and fan 2, without a fan number. On my laptop
>    this releases both fans: with both at 3000 RPM, I wrote 0 to one of
>    them, and both went back to auto. fanX_target of the other fan still
>    read 3000, and its pwmX_enable 1.

Ditto.

>=20
> 3. Only with expose_all_fans=3D1 and relax_fan_constraint=3D1: some
>    firmware without Fan Test Data doesn't divide the RPM by 100 and
>    keeps only the low byte. 1100 arrives as 76, and 2560 as 0. I found
>    this on NSCN37WW, NMCN28WW, NMCN29WW, NZCN28WW, NRCN25WW, NXCN19WW
>    and the Legion Go S (QCCN16WW, QCCN17WW). The comment about fanY_div
>    in lwmi_om_hwmon_read() says that the WMI method divides the value.

It's OK. The comment simply describes the expected behavior on well-
implemented firmware, not a conclusion. OTOH, relax_fan_constraint=3D1
writes raw values to firmware for two reasons:

- to debug faulty firmware easily
- to stop the fan even if FAN_TEST_DATA disallows

>=20
> 4. Patch 2 says that writing 1 to 99 to fanX_target stops the fan, while
>    0 means auto. On 14 of the 16 dumps with Fan Test Data, the firmware
>    sends the same bytes to the EC for 1 as for 0. Only R3CN44WW and
>    R8CN25WW have a separate command for auto.=C2=A0
>=20

And mine.

> Today this only matters
>    with relax_fan_constraint=3D1, as no minimum in these dumps is below
>    1500 RPM.

Exactly. We only care about the default behavior, i.e., expose_all_fans=3D0
and relax_fan_constraint=3D0.=C2=A0Any other setup is only meant for debug
purposes or niche use cases, and thus unsupported. As long as the default
setup does not expose the faulty behavior, we can safely ignore it.

>=20
> I don't think any of these has to block your series.

Agreed.

Thanks,
Rong

>=20
> [1] https://punnay299.github.io/lenovo-fans/
>=20
> Thanks,
> Punnay
