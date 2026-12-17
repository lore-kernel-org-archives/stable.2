Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535474;
	b=Pq98nu2NqUMNDvz8sORFJTeOEMYtfK7cV8vylneVqPe9zHjwl/wclAt6gzWyDIT7VNOe
	 ZVdnE53XQDjEKMSIP4RTowkPd8F1qewfeJxS43WYTrNctl32F46HM1d0SAKZxGWdDT3Fy
	 4wTECFYz+pNLn0pq7gYyQuI+H9F8yiouZ+d6J2ELtBJRi8co9uZ1Ger/hCr0Mbr19jG39
	 gol99t8Cs06oI1e7nryey7bwLwWum6XiPfxGlkAjbi5BmDLDYwpDT6wV0Ni+P21fN0coX
	 iNc5HYfAVrnt3Ao3FLXiwIN2Xj9qD/WZl0vjJKPKaURdRp6Ku2x1egxp5Mi6boy2iKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535474;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IjujnWmP00qF51NvF4yMOCBKrb+3TKn5XcgptVBc3lQ=;
	b=Tvks4vZkWhQF8VLDJBFfKMSmGz0W0aRoZ4nVLgPl7Mmg+4Rk4zY5Z0NV5CzgTlG3oqgu
	 olicagJGq5lJv3zlWb4eXT8H632Ir3z6eU9bLpawiKVhWb0OF1jHqxqpydCLAmR1hg9uF
	 oWBCCK+mCMLAU2ppepljGqPG3YC5ZxAJZw9+t2aIk6QOsPvMeHIfJg9X2V4cfwPDpajVW
	 KWoS13zIKNjZzCZg5nYCiRROcosMyO61KuKXikcCJzSktH41HlM4j4F5btjel9rwdGWUZ
	 XwLmwo+H+FPJHgtcSxFgYD24GlpymuIKACCivMA8SltnLMFoMSa4toJAlwWWL84r/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITFqOeeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79E0606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITFqOeeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531D01F000D9
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535474;
	bh=IjujnWmP00qF51NvF4yMOCBKrb+3TKn5XcgptVBc3lQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ITFqOeeOLFm6gZZf9j6zMlVOS2Didj64vy7jPZyiiom+3aFwIlPsw2Sj7xMQeOwDA
	 EnkiS7oivW1dt/QvEnGiZAgm1Oag3NKHtL/Wz1DlYNiao4PspFCjNN92DvyoJI8GBd
	 vfinthZGg7ucSCuS6Y07ix3ZcXw3w3QIgRt5f5kBHITEQJqc7/8kExVcsb61arBwUW
	 04zFkVtqr0EGZMzA5i8r39jwcQlGGx9/BTUOlMoiOPNj+RCNcpNDot8WLe55qeQn/A
	 w0GuP+5eqjSm/uLEO/mKZOgof/dYoxrt2dLSMLu7JwMbQmyBwoshIDoepgioDkCp6U
	 /TI9wki5Lt6QQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b22635df33so10759751fa.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:24:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwcz6Gn9+7zbRsx78HWxndUCPfHkw+FbLvq2IjODHOvt94LNWFVAVfcNonaD22UkRhyF3d0Fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uETPIyr9b9fedjdsjUCgDZl7qO1bZuoRASWhJvbUOB6kUy2yAlX
	QK1mMidU5gcQAYytKWs6vQ4r2KR0HLl7GvXUFoMW/wWSFF6bvInV2mgZl6bgPFsg8Bz/v4lQmtx
	asGIOOEKvkGSMiyZ4cmdXls3nPoK3A3M=
X-Received: by 2002:a05:6512:31cf:b0:5c5:5249:1807 with SMTP id
 2adb3069b0e04-5c55af17aafmr739682e87.38.1797535472793; Thu, 17 Dec 2026
 11:24:32 -0800 (PST)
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
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com> <ayQyh-CFDAVJEjTz@black.igk.intel.com>
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 20:24:20 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
X-Gm-Features: Aa3M54rDJpNnQZ0uqhfyVI2PxkKillcFJtkFtrrx_ZpAmuZnBSbshFCDwRO9Hl8
Message-ID: <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, linux-pm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Brian Norris <briannorris@chromium.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Andi Shyti <andi.shyti@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:05=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Wed, Dec 16, 2026 at 8:33=E2=80=AFPM Rafael J. Wysocki (Intel)
> > <rafael@kernel.org> wrote:
> > >
> > > On Wed, Dec 16, 2026 at 5:48=E2=80=AFPM Rafael J. Wysocki (Intel)
> > > <rafael@kernel.org> wrote:
> > > >
> > > > On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
> > > > <rafael@kernel.org> wrote:
> > > > >
> > > > > On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi=
@redhat.com> wrote:
> > > > > >
> > > > > > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > > > > > Can you please ask the reporter to simply revert 29f3bb41bb31=
 and retest?
> > > > > >
> > > > > > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> > > > > >
> > > > > > The revert of 29f3bb41bb31 did not fix the issue as you expecte=
d.
> > > > > > Further testing identified the actual culprit:
> > > > > >
> > > > > >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() fo=
r active devices
> > > > > >                [ Upstream commit 55b2b8af704f ]
> > > > > >
> > > > > > A revert of this commit on 7.3.8 was tested by the reporter acr=
oss
> > > > > > 4 consecutive boots, with the touchpad working correctly every =
time and
> > > > > > no "irq 27: nobody cared" events in any of the logs.
> > > > > >
> > > > > > Our analysis suggests the i2c_designware controller (LPSS I2C0)=
 goes
> > > > > > through a D3cold transition during initialization after this co=
mmit,
> > > > > > at a point where i2c_dw_isr is already registered.
> > > > >
> > > > > So have you figured out why it did not happen before commit 55b2b=
8af704f?
> > > > >
> > > > > It is unclear to me why updating last_busy would cause an unwante=
d
> > > > > suspend to occur.
> > > > >
> > > > > > The D3cold=E2=86=92D0 resume appears to generate a spurious int=
errupt that the driver cannot
> > > > > > handle,
> > > > >
> > > > > Which indicates a driver problem.
> > > > >
> > > > > > resulting in IRQ 27 being permanently disabled and the
> > > > > > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > > > > > autosuspend delay set by the driver and the ~1 second gap obser=
ved
> > > > > > between LPSS initialization and the "nobody cared" event in the=
 boot
> > > > > > logs are consistent with this theory.
> > > >
> > > > Is the i2c_designware controller a platform device or a PCI device?
> > >
> > > I gather from the logs attached to
> > > https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640 that it is a
> > > platform device.
> > >
> > > In that case, the reason why it works without commit bb77d679bdf6 is
> > > probably because dw_i2c_plat_probe() doesn't update last_busy (and th=
e
> > > driver never updates last_busy directly at all AFAICS).  Since
> > > last_busy is zero and the device is active to start with, the
> > > PM_RUNTIME_ACQUIRE() in i2c_dw_probe() doesn't cause an autosuspend
> > > timer to be started and the device remains active till the first
> > > transfer.
> > >
> > > With that commit in place, PM_RUNTIME_ACQUIRE() itself updates
> > > last_busy which allows an autosuspend timer to start, so the device
> > > gets suspended and receives an interrupt while suspended.
> > >
> > > If I'm not mistaken, the attached (untested) patch should make the
> > > symptom go away.
> > >
> > > The expectation in the driver seems to be that the device will not be
> > > suspended if it was active to start with and last_busy was never
> > > updated, but if user space flips power/control auto -> on -> auto in
> > > the meantime, it will cause the device to suspend, so the expectation
> > > has never been actually correct.
> > >
> > > If the driver wants the device to never suspend before the first
> > > transfer, it needs to ensure that explicitly.
> >
> > AFAICS, there's no proper synchronization between i2c_dw_isr_master()
> > (in particular) and i2c_dw_runtime_suspend().  The
> > pm_runtime_suspended() check in i2c_dw_isr_master() is racy and the
> > driver uses autosuspend, which means that an autosuspend timer may
> > trigger when interrupt processing is in progress.
> >
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
>
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
>
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Indeed, reverting commit beec6b0a30da would address the observed
symptom if I'm not mistaken, although replacing it with

guard(pm_runtime_noresume)(dev->dev);

would be even better.

However, it would not address the general interrupt handler vs runtime
suspend callback synchronization issue, which might still occur if
events did not line up properly.
