Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736690;
	b=I8BPwCutXdX/Sr0pI7T8tHdm+1f1lgHcYat9Z5z6Zp6xYLjyiJFRomdJDIezNZSAOKjd
	 vtCoPEXKCYa6uaUUbZfslNut569ZKM8Ic2+L1J29u5iWZssWCYD2asmr/bmFQufm1rs7O
	 mjaJVMbS7vYWl9nbEnT7WEGLoQlT44YgERjbiKa1Jx+PyWnsUY7AhpBSfo/8iGaIG+wCL
	 0lzeFA7VfWhCc6RPZiKZ52QgBK2JPouJdHploiuwFGfwmQVck2hlLslg5Hne86x9VJfXd
	 9xSOJs+LqCw09yqVgdUE8UH3VyfjKzrUrG75zJitQtRRJjXkLz/EdaEthS0byBvN/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736690;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hIX1SJbecwjULHtr6zQP5yjiJccMhD6mwavRKkrDS3k=;
	b=E4dyDWfBp0QFqRNyUPJLNl/fFS0rYd0sNqOenJWmJHKq1gYxYjt4RVch5lHEbIIIiQda
	 zxlaqprEx9X7Kz0FOXrekUVmBdOgog5WnIg34wuyQknRTJyVEpG8EbGDbscsRQLxKQQGq
	 v9Dr1FCzaaYh5e/U12Pfo1T9LIfhFho7CrQR1wQnL1F9a3W70FiWPE+Ngju+dpFKT9KsL
	 RV2cNH8iEPtbNmDUq3XoQS0IuhcjSCAzvdKGbUNhKoOgO8FF/Q+olJ0tfqh8wjgKTf6VY
	 W6Kbra5ytpBJ1UmntlF6sc96B+fYXW8x/QaulBh5GjlHKtpfHtn78am+nK1RK//jN6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbCRmwJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33709606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbCRmwJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0DAF1F00A07
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736689;
	bh=hIX1SJbecwjULHtr6zQP5yjiJccMhD6mwavRKkrDS3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gbCRmwJpFMvgN77NhQyOWkkJ8hsS4u21vMrb8rs2u0J6yHY1bFxXm8lLMjbssJJpg
	 AXxU0oIXjtJeeetZNAwO6LieKk3Zybni1LPf6x1LUoc91SwQ2jCulRQlvtfF6UYLLK
	 0NZSsC2YBzAvQbqCEEtLbFlRZzOOqRKHneZa1YFHDEMR9j0XIoomo6ZgeMd4R5jwud
	 2B1Q+I1WNxxs0SwiDUUWxNjoId8slU1TBts39JSmN3/2/YEUsef/MRp7srro+m/lMY
	 3AF37WBIWYbASLi0qoFFt2jFE47NU1qrsNe+sxP/T34qVIeEc8nSN7Orz305wDL/+9
	 dYxAG9vWIzVpQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so39020991fa.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:31:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFg6vmQvashZ34PvLeeJ0Pe+6WsnQFdYWA3XpeEOh0M95pXRhJf3ZYd+8DDaPdT+R0pLTNCtB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG04eJ2B8BHPwR5QKdEg9CeDC+xkftbK2TJzamQu8e/OVO5pZNB
	HCAFY88pwwlmcqskjawm1sprT5lcX7vc6bg7rOwChvkIp83Hs6B4nstZvME9s0YW6rithzi2NBL
	sSgS9+zUtHKegeFeSoqMtrW+odBFgGWI=
X-Received: by 2002:a05:6512:2312:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c3a0f10d3bmr1400466e87.50.1796736688172; Tue, 08 Dec 2026
 05:31:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com> <20261207221953.212882-1-acaringi@redhat.com>
In-Reply-To: <20261207221953.212882-1-acaringi@redhat.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 14:31:15 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0goJ=AYe915R1kp0Bm012NA3oEO028n+ADU-6R+yRik3w@mail.gmail.com>
X-Gm-Features: Aa3M54oJNRuBAa6GmxAfByQw5YIbVzg7IY62YgSzvCUO5vfl4bmik8IoRQ4Vxdw
Message-ID: <CAJZ5v0goJ=AYe915R1kp0Bm012NA3oEO028n+ADU-6R+yRik3w@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: christian.poetzsch@kernkonzept.com, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, rafael@kernel.org, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:20=E2=80=AFPM Augusto Caringi <acaringi@redhat.co=
m> wrote:
>
> On Mon, Dec 07, 2026 at 09:43:41PM +0100, Christian P=C3=B6tzsch wrote:
> > since 6.12.119 the USB-A ports of my ThinkPad T480 [...] lose their 5V
> > supply. [...] Reverting these two commits on top of 6.12.121 restores
> > the 6.12.118 state:
> >
> >   5b9a6f177d60 ACPI: PM: Avoid initializing power management for absent=
 devices
> >                (upstream b91ad39f29ce)
> >   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
> >                (upstream 2f4ddf2bd1ba)
>
> We have a related report in Fedora that appears to be the same class of
> regression, but on a different subsystem and stable tree:
>
>   https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640
>
> Machine:  NERPA ALOSO I342-14MB165202G (Intel Core i3-1215U, Alder Lake)
> Device:   SYNA3602:00 (Synaptics I2C HID touchpad, 36B6:C001)
> Driver:   i2c_hid_acpi + i2c_designware
> Kernel:   7.3.8-300.fc45.x86_64
>
> The touchpad fails to probe on 3 out of 4 boots with:
>
>   i2c_designware i2c_designware.0: controller timed out
>   i2c_hid_acpi i2c-SYNA3602:00: reading report descriptor failed
>   i2c_hid_acpi i2c-SYNA3602:00: can't add hid device: -110
>
> The relevant power resource is \_SB_.PC00.I2C0.PXTC.  Manually
> rebinding the driver via sysfs after boot restores the touchpad until
> the next reboot.
>
> In the 7.3.y stable tree the commit that introduced the regression is:
>
>   29f3bb41bb31 ACPI: PM: Avoid initializing power management for
>                absent devices
>                [ Upstream commit b91ad39f29ce ]

Has this been actually confirmed?

It isn't very likely that this is the case because commit b91ad39f29ce
effectively restores behavior already present before 2f4ddf2bd1ba.

Can you please ask the reporter to simply revert 29f3bb41bb31 and retest?

> One key difference from Christian's report: 2f4ddf2bd1ba ("ACPI: scan:
> Stop calling acpi_bus_init_power() early") has been in the 7.3.y tree
> since v7.3-rc2.  Kernel 7.3.6 =E2=80=94 which carries 2f4ddf2bd1ba but no=
t
> b91ad39f29ce =E2=80=94 works correctly on the NERPA machine.

Exactly, which is rather key.

> Happy to ask the Fedora reporter to collect the dyndbg boot log you
> requested (dyndbg=3D"file device_pm.c +p; file glue.c +p") if that would
> help diagnose the 7.3.y case.

The problem there is that the I2C controller (\_SB_.PC00.I2C0.TPD0)
times out after being put into D0 (from D3hot), not the touchpad
(\_SB_.PC00.I2C0.TPD0) itself that is the user of the power resource
(\_SB_.PC00.I2C0.PXTC).

At this point it is unlikely to be the same issue.
