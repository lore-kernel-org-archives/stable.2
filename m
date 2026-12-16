Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439748;
	b=wIGffDJFUENlX0CKxpqunmkqoO6o/WTprXErV+pLrRjxmEWzNvrjgqo0+Cgkto+Fzp4G
	 HcVqE5QAlBG2kkarDtDZ8G7fDipERH7507svVOTBYi44bh3Y8ouL9XnlNJEP5KItSM/kC
	 wCW9zZl7GcWL03wACil3gGHfueo1oqZj55h10nbG/WzB646ickMNDikpGCWI430qHb6av
	 YD4S0aQP2LXY7ugJsZ+/MTIwdf3Biyduqgtur2bx19/QJhkdlPP4XmP3tS3NzyGNADEA4
	 7r5hrEkAQ/+YGRoGng1FwjKUTBXwVWYdPML6Kdlhz6OhQbwsjze4wGKgg8yHa4PrAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439748;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	b=Mn9Fsd32GVuFGvURa9nwQ64EfD582EfQSP6HgITAQSVzC2j3xudBUjKCzteaAlxK2XHQ
	 S/vfMtmw6DJvVhb+7uudPSzeKmsFF2tvcSx2wQXrLjPGA+3KzZcQmY1WOEAMy9+AjPuNl
	 JmSDIPPfi3UwGjj7TUKsqAc6mJffKFsQe4zccKyUD7oyFM4F9HsuG4LqlLfXA+L9Ta0cz
	 j6A9CEWOd4hv/byOE99VMJkuzoXvIx2qw++sQHiVoH2kT3gD6UereGwzYD6+KnS2VXROF
	 CMVvk1fCGAChiQjQhIhVHXkQV8ytBZ3mzfCn2//BMWxGAVcqdSlk9hLRFliMGdo325w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773B9606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536CF1F00936
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439748;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=URiH28MHPNVsOmlpXeeuGnCaC+/qSPy+RJFvu3ajAPgNNu57ltgiEc4UzhXaTCd6W
	 v/xPx2dH7oXlaFW7/DXYtMeNbpW8y7ZGjXv6NN8unwTCDqFsKOHy42qYhc1DQIzMuc
	 MzB0T7w6XyrdI+PoQUEmkHD3Ib8/RpJMawObrfdePvO0iLmx4RHQHCC3oGxDSqpnun
	 rYP6GIDcIuJqWmue5WAL9PzNHNUhJyeAXcPDOvMmb2u0vhOK10F8qIT92AQtcIJf3F
	 LwkDIHs2UW4r8okdDIUvHbZ8eGtrifKJFC/fFNt22Y7628gWA5x9w7yHUJ29cNVAW3
	 rNAtw1m/Bkeew==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1951247e87.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:49:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE49eCorqHnkaa/Tl9otFCwdpV816mkTp9fo1wUn098THXnPjVqU/QNdPnQ9nodoAqj5tWpqu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsA5gQgqDAE1QPI9RWQ7LoS3gtNBycFszADtt9KtwDptAO038z
	5rRFqdVBMODrZXMSNDrl80l0SgKpaut1uSVy4eL7Vtaaz9EEApmxjss9+FPt1Nq6mqTs7cddcNm
	XEuBoN4IcbUh5THmOpzSbUWZPk6l2E08=
X-Received: by 2002:a05:6512:31d5:b0:5bf:fd1e:1677 with SMTP id
 2adb3069b0e04-5c54bff6ed4mr947851e87.63.1797439746806; Wed, 16 Dec 2026
 08:49:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com> <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
In-Reply-To: <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 17:48:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
X-Gm-Features: Aa3M54oBpclhVGRjF9OhVUpm-kTqj6AfhbMiV6lH5FxRV3iCA8_9742XyHRQJv8
Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, christian.poetzsch@kernkonzept.com, 
	mika.westerberg@linux.intel.com, sashal@kernel.org, linux-pm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@redhat.=
com> wrote:
> >
> > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > Can you please ask the reporter to simply revert 29f3bb41bb31 and ret=
est?
> >
> > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> >
> > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > Further testing identified the actual culprit:
> >
> >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active=
 devices
> >                [ Upstream commit 55b2b8af704f ]
> >
> > A revert of this commit on 7.3.8 was tested by the reporter across
> > 4 consecutive boots, with the touchpad working correctly every time and
> > no "irq 27: nobody cared" events in any of the logs.
> >
> > Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> > through a D3cold transition during initialization after this commit,
> > at a point where i2c_dw_isr is already registered.
>
> So have you figured out why it did not happen before commit 55b2b8af704f?
>
> It is unclear to me why updating last_busy would cause an unwanted
> suspend to occur.
>
> > The D3cold=E2=86=92D0 resume appears to generate a spurious interrupt t=
hat the driver cannot
> > handle,
>
> Which indicates a driver problem.
>
> > resulting in IRQ 27 being permanently disabled and the
> > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > autosuspend delay set by the driver and the ~1 second gap observed
> > between LPSS initialization and the "nobody cared" event in the boot
> > logs are consistent with this theory.

Is the i2c_designware controller a platform device or a PCI device?
