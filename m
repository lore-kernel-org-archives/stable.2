Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647284;
	b=X8h9ceOPGDiP4OCdzt3uWffn2V0sCzATQOq1xacIog3aZQ08nP+NQt3y8gDCokYv2InP
	 6AOjJz09Y7CeBuZ3zCUMIGW7GTbRYlde7aP9iLX4pYyf/klat0MqRUF5Kz7XN2296cHVa
	 8yh7jVa7scH20bRcchgFdZz6eZYq4F1l3iPvWxxclIl6CYJ+s5TpsPLp+JiLcJq24Ob5J
	 5Z7quu4pl+V4cLGheKvBUX0zCEY+Y/bg19snx4kCQiuLdtqHlJdhBh8uKXwEfdleUjfB0
	 vQHe1qy/Bl4M/vx94DYa/5jBP3ZhDg7gOmzRHQ7dwng4JQtJP/5T5L3K1Iq+YyRPugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vp/JyFVwbgzxZgFhiQLpgiS9eyNV1bOlr16pGhuOM5A=;
	b=42V0oBC7GXvRWM5eD5HTaJsZuNppSvxWJ84p5uKLG908qNCV8v/mjNcj1pV4rW1WWoLx
	 Xw6+0Nb+iDGm7OJeH+GSqwYIHYFdDTpDrjwrYqD97z8uWzU0yZEF3WV7VLQQ4W7RWcZw/
	 +sM20jBoSt16/Bw0R5nVRq7ShWPZln4PUHH1k/hWwel9jC0Z0uE22Lfm1lKJi2J1ilS6X
	 pE/SRQ03duvZnCKeS2UlZzQBqaB8obuM8frzKgovsZpgN5J50Izok99c8+LwtBST13GZZ
	 OOvqs5IPv+RE19rEVh9TVnZUjvb8tUZcRKjb7g+wVHXOgU00xWT5sGII9x0d12/lJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJtcfGUe;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0CB606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJtcfGUe
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so12559896eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647283; x=1799252083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vp/JyFVwbgzxZgFhiQLpgiS9eyNV1bOlr16pGhuOM5A=;
        b=iJtcfGUezBkpwdKAGaZ3Dwp1pusr8rSOs42rMfh+L5bxq+gXUPop+eAsPSq0nhHvp2
         QSGg01BM/CAkVnp6dkMtDogSFj/e6OOFiNH5WL0WTGTryobu/8d6ZzzbyriBZt/IdGRb
         FzB5BaZna3QZ0iaw0OfEFMRX0hTdFjoy2C5MTJppzbqoWi3LIJZkP1CDPjOaaHnp6+VO
         RI4hpTCfXBkEkh+s0rik2CGc1AsdoCT9LQe6JunDCaF0dfpjOTjW64ueealSq93N/Ndy
         68qHPXHEEDS2gqHe8Q+wnsHuyxQxcJpcA7xS+b9V8xNLZzOu+WU/m4wuqh6GoZ8EC4pY
         WA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647283; x=1799252083;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vp/JyFVwbgzxZgFhiQLpgiS9eyNV1bOlr16pGhuOM5A=;
        b=tEeRnI6e5JMW87VlH2cYTa1YmF8heMZYzs/Vr5E9LhW4h47SL21R+Rzip1Xb1FMbH6
         4DvTnjccFRe7WdBF07ziPkKiK0iBNSfuxMYYY/3ulffuQltBRmLRT/qDBDpXrSBx3uql
         0EjPzWtGV95J/1wyeomUJ8jlFwS0iEGASbJEnfnkczGEbqp3x20CWNwHZilmff0J+pc8
         SOt8iu10cb2iMx3mFTgxgBpxzptNJlJO35Zl26jgunJnp0/lG18S2yA5sY7QWdB+J7Ax
         QWMfQve5P1IS/8qqS/e0iuJ3G5hQxV/bKF3rQusl1l9KqDRywOSG6KAI2/xhorT6rEi0
         bk/g==
X-Forwarded-Encrypted: i=1; AL+hErGxtHsieoKHKBuTmbwH21vvYVOb0+eOruVHm+fgqIw2Tl0UzIkFUmo3MQ51QAE2yJ8UgkfEnII=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjcELEhCOcxwsHrwcNRHtD5YRd50gMGSjiAkiEZ6icnoyGodxl
	8yK2D65AN0iH9wm7Ryggn5uT3EFH3yn6tUrpqUVwFCO/GzJAjs94Kr7C
X-Gm-Gg: AZFdTZfFo4BAIVU1N88r484Xo9oulNA58RIfe3Xwg6d2Bg55ul7Rnlr2gL2WG//zMGj
	Gpi2aYgsdhM6z7PB3JpQ8k57sLZpjSGRWmfVDpqSnMGYdau4b+VJjEdvF04ljNeM7RuLH9umAZk
	VbSzO61j/bEHRv6acSxFcm8M0To9TnuNYjss9QVknvCoQO5pM3gcZjHNMs7eS/B9APl+HXBQCut
	uAhCu0GGSKqqY7ro0mEgq/7gJxTUMb4SRXlIv0Oj56rDQ3cJDVIQYmBlMZ1gqUs93wAFCQ+8+Ut
	IJL3qj3ygyiVL1VrnxbQ4J08/0ou55p6/fPRSqQrViVkp5+pMFxAWQ3LmqXbMke/AH7ebiKeY7A
	fQcRBjuZsaNhTUZHnjjL6gf55BadyG+qQs7/jbXHpwgDJJQIcL6R9GHWarPCR4GpfOJtoGcbx+f
	QShtU/+mQ45ivL3H9XGEE9hOm2sNh3/kc9TaI9c4XnwHY6WOvIW2DwbfC+4fH3naeaPDwP5cCIj
	StL93wy865RtUy9hpcxwHQeJE8EomuoNax0ywu2k1F9zxE3SrGTAxuy1N6aat47b1ixHyOEtpJn
	JeuBftiTs7FdiUi734zQY++vJ0Mwwpphee/YOWk1ED8Xl5OU3sdeKZOQ51Rp43d49xKswvclIkb
	vZswHRRTXlTd0CoPC1ID2+kZuwVMCShauTXsC2Wa9H0us
X-Received: by 2002:a05:7300:7c18:b0:38d:6507:30ee with SMTP id 5a478bee46e88-38d650733d4mr10512605eec.29.1798647282434;
        Wed, 30 Dec 2026 08:14:42 -0800 (PST)
Received: from ehlo.thunderbird.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm71041985eec.29.2026.12.30.08.14.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:14:41 -0800 (PST)
Date: Wed, 30 Dec 2026 08:14:39 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>, Hans de Goede <hansg@kernel.org>,
 =?ISO-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
CC: Mark Pearson <mpearson-lenovo@squebb.ca>, Rong Zhang <i@rong.moe>,
 Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_platform/x86=3A_lenovo-wmi-?=
 =?US-ASCII?Q?gamezone=3A_Keep_the_selected_mode_on_events?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-1-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com> <20261230-lwmi-gz-selected-mode-v1-1-e51df87e7bf9@gmail.com>
Message-ID: <FDD76F92-410B-49B7-92D4-23794100ADBB@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 30, 2026 7:42:56 AM PST, Punnay Sharma <punnaysharma805@gmail=
=2Ecom> wrote:
>A thermal mode event has the mode that the firmware is running, and that
>is not always the selected one=2E On my LOQ 15IRX10 with custom selected,=
 it
>runs balanced on battery=2E So after I unplug the charger, the driver sav=
es
>balanced, and every write to a power limit gives -EBUSY until something
>reads the platform profile=2E tuned-ppd and power-profiles-daemon do that
>after an event, so they usually hide it=2E Selecting custom on battery ha=
s
>the same problem=2E

Hi Punnay,

The wording on this is very confusing, especially for anyone not familiar =
with Lenovo having identical names/mode levels for two distinct but linked =
mode switches=2E Can you reword the commit description to better emphasize =
the difference between thermal mode (fan speed) and power profile (TDP cont=
rol)=2E Most Lenovo devices historically kept these synced, so the divergen=
ce is what matters, and you should emphasize that BIOS is handling the ther=
mal mode setting directly, which isn't exposed by this driver to the sysfs =
in any way=2E

Please also indicate if you tested the fn+q profile cycling with both AC a=
nd DC power sources with this change=2E The notifier exists so that cycling=
 through the different profiles reflects properly in userspace=2E We need t=
o avoid breakage there=2E

Thanks,=20
Derek

>Don't save the mode from the event, read the selected one instead=2E
>
>Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
>Cc: stable@vger=2Ekernel=2Eorg
>Signed-off-by: Punnay Sharma <punnaysharma805@gmail=2Ecom>
>---
>If the read fails, the old mode stays and the error is logged=2E
>
>This is one more read per event, also when tuned-ppd or
>power-profiles-daemon already reads the profile=2E I think that's fine, b=
ut
>on the LOQ 15APH8 (82XT) every read also notifies the NVIDIA GPU [1], and
>maybe on the Legion Slim 7 16APH8 [2] too=2E
>
>Limit reads use the saved mode too, so with custom selected on battery
>they now ask for the custom value=2E On my laptop the numbers were the sa=
me=2E
>
>On battery my firmware probably uses a new CPU limit right away, I didn't
>try that=2E The Legion Slim 7 16APH8 [2] just ignores it there=2E And the
>Legion Pro 7 16IRX8H [3] sends custom in the event when extreme is
>selected, so limit writes in extreme now give -EBUSY, which is right
>anyway=2E
>
>[1] https://github=2Ecom/NVIDIA/open-gpu-kernel-modules/issues/1549#issue=
comment-7183994592
>[2] https://github=2Ecom/hhd-dev/hwinfo/tree/master/devices/Legion_Slim_7=
_16APH8
>[3] https://github=2Ecom/linuxhw/ACPI/blob/master/Notebook/Lenovo/Legion/=
Legion%20Pro%207%2016IRX8H%2082WQ/AD748CA8B13D
>
> drivers/platform/x86/lenovo/wmi-gamezone=2Ec | 23 ++++++++++++++--------=
-
> 1 file changed, 14 insertions(+), 9 deletions(-)
>
>diff --git a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec b/drivers/platf=
orm/x86/lenovo/wmi-gamezone=2Ec
>index c2d64f5265d8=2E=2E644410ce279a 100644
>--- a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>+++ b/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>@@ -47,6 +47,9 @@ static struct quirk_entry quirk_no_extreme_bug =3D {
> 	=2Eextreme_supported =3D false,
> };
>=20
>+static int lwmi_gz_profile_get(struct device *dev,
>+			       enum platform_profile_option *profile);
>+
> /**
>  * lwmi_gz_mode_call() - Call method for lenovo-wmi-other driver notifie=
r=2E
>  *
>@@ -82,28 +85,29 @@ static int lwmi_gz_mode_call(struct notifier_block *n=
b, unsigned long cmd,
>  * block call chain=2E
>  * @nb: The notifier_block registered to lenovo-wmi-events driver=2E
>  * @cmd: The event type=2E
>- * @data: The data to be updated by the event=2E
>+ * @data: The event data, not used=2E
>  *
>- * For LWMI_EVENT_THERMAL_MODE, set current_mode and notify platform_pro=
file
>- * of a change=2E
>+ * For LWMI_EVENT_THERMAL_MODE, read the selected thermal mode into curr=
ent_mode
>+ * and notify platform_profile of a change=2E The event has the mode the=
 firmware
>+ * is running, which can differ from the selected one=2E
>  *
>  * Return: notifier_block status=2E
>  */
> static int lwmi_gz_event_call(struct notifier_block *nb, unsigned long c=
md,
> 			      void *data)
> {
>-	enum thermal_mode *mode =3D data;
>+	enum platform_profile_option profile;
> 	struct lwmi_gz_priv *priv;
>+	int ret;
>=20
> 	priv =3D container_of(nb, struct lwmi_gz_priv, event_nb);
>=20
> 	switch (cmd) {
> 	case LWMI_EVENT_THERMAL_MODE:
>-		scoped_guard(spinlock, &priv->gz_mode_lock) {
>-			priv->current_mode =3D *mode;
>-		}
>+		/* Called only to update current_mode=2E */
>+		ret =3D lwmi_gz_profile_get(priv->ppdev, &profile);
> 		platform_profile_notify(priv->ppdev);
>-		return NOTIFY_STOP;
>+		return ret ? NOTIFY_BAD : NOTIFY_STOP;
> 	default:
> 		return NOTIFY_DONE;
> 	}
>@@ -144,7 +148,8 @@ static int lwmi_gz_thermal_mode_get(struct wmi_device=
 *wdev,
>  * @profile: Pointer to provide the current platform profile with=2E
>  *
>  * Call lwmi_gz_thermal_mode_get and convert the thermal mode into a pla=
tform
>- * profile based on the support level of the interface=2E
>+ * profile based on the support level of the interface=2E Then save the =
thermal
>+ * mode in current_mode=2E
>  *
>  * Return: 0 on success, or an error code=2E
>  */
>

