Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797663469;
	b=KypBObHEjopMgxoTyDMl+/NtnT5pAuuH3LtRHOWwt9LFFHuWdPP8ZzaokV3b7gTzSMHZ
	 tbHchThjM87RyP/AsKGwhuXqCoMyacPUaiRTO6nSlqRT2/mzanuRoB4XekOPNgWBSZZmG
	 7dLjif6ODM6GO2qWJGoJ1naOhGLghvmhknU8XeMnI+FPpUaowiUydtQDJhwZVBn5h3Iut
	 OAzCaftT+T6d3NPRLC2prlRgszHUa9+cnC9rpwrS+WQa4lUc22jd0nMRUlXJwa/Q40/m9
	 FddwsimH/cUrO3pAfu+16kF/td4rW5W0kwe40vQ//Rg1QgDjnmfTMHX9OSbiTyZXEKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
	b=vqcYO6TrHz48TVm/MD/vSouK5iinS8bNHHL4ougE/8nUW/YBV73JE0yoWEOv/P5cBE+S
	 mfZN6zf9rM37/hCgzWpjSo6wzAKGRpqzzbfYCpyu4LMsc+PSp6yX1W3UXbxk6+kjGJyaZ
	 uHeHiYmslFvT996YCbtzpSX/dKSad5YkSz+fnm3p8wGaYhlUdMyQvRyK6WXO92meQPhQu
	 IAveLfvgcjUY9lzvQOMm/UXYR1ay+9dbczWHYNDVx7iKh35LkVxEqZpO2DO+S3I1yo1oM
	 2IfRXEbeI+lhNsciqKYnmLjWuUI8uZtYbWxV6YsY9IuZl27uC0ZeBsZ3KyXFqfxGN9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDBF606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDBF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh1lczvR
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so7761447b3.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:57:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797663467; cv=none;
        d=google.com; s=arc-20260327;
        b=ndVvOctX8t3O+iEiMib5RWE0j26ONkmSwCFSur8PKcqTTs4nn5p4sKFnYIfseRHyef
         G/86xYHXxZKg44Q0VSfbPZjPUYA5XLLL7mccc3KNuAIUuxAFyzJ9s7Me+ulzhQvX9cp9
         3hc7WK2o2b746AhBHMdQ07ZFr0P8VPBwx/YFOwk9+QsLRNifMn/Fwr3bTv6MAig8ROM6
         F9O+S11GQGMWosjp4iPiV1UGRlIr/OSujOBu0Rq11jMq1ykM3+u4IJ8YuKwMbN/Xm13G
         xCOwJp9lbNi8xE7UCnM1BXLaaUxY7jpgqd1XB/qfDXr5AKTGDVqYHMLG4YpvSOT82z7P
         O+Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        fh=jxSPTq68XPdScul3WrzTVmT9msOdSraDXw0q+kdx7Z0=;
        b=nFgRtHyCaqbwTYqzgU+1wfXAlbnJrl6qxuRCwTC6j1k1+h3YrmI2e3Ha9jnNWU3DJy
         iUQ3mVtwyH+IERpI0Gf4FvsZn6TgU0L+DB4e3jERfj0ft/O6ifg9mAV91LS1iRJkSaW+
         cNZqV/mgD6OwlRY87i6QJz9DftdK2onGnvE/m5uxshI+++hVXplyu67F49Tz+F7AtE7c
         x0UmZDY4gkkJxnMUpAsjtNZKskux7cGo4qrVqP/MSBlNOlLfIURVLoyASGnhyLYtVUEi
         8P+cKk/S9+liNbIJ6eUojNvhAs454AHkqpfx7aJ1+Xtwxlkd8MseeeH/O/hXAirBQyMe
         ikkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663467; x=1798268267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=yh1lczvRDQ/5TQkEWDITwsyEPAgfZL0PxnEOMX2GKHny2xEu8j/Hjwy4tIj38teuxX
         FBktCUgIUyeJJ26Chk6kcGYlv6ZfSk1KkkWRXpHmOyGgSUsvpaAmtmvPw3oufCFV9YXN
         /XIm7wEeVW7CndsJeE79Q5scqmVzX5SKReHJ3yjaLlTXgzZ9mG0NAE1bckfySpTxyEoF
         t/BQGxoTf9Pp5Ck0RJ0a+Wj7oBIbRQ78gFfWBTZytZ1X1sK/SiHJeEEeLuTV3+vJ/70B
         Pm5AFMjmEotN1Wd/S+mBWoNpo+AIAz+oWcwAdUdTvMejrY4pU4dbWWD4iYK0UG5dcxRB
         fiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663467; x=1798268267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C593eB/7i8VbmmLZNfZ70u+ePMUrzDGlcgl3p3eSg2Q=;
        b=a+ETfHpzVUQ2o3WrpvRBfVtZof9SwHJS1b0lWF5bZjiodwKgFqVL4AtVeA0/vv8jmz
         6JsY9lojzo9loAXPGxRpWwKyFfvM1SGO+H+m5K5u7ZZmzNd8aZsPZSo4yNMKiCyBNQWa
         kAFMr9ltUeuNVcv+aZae+qPosMIIcVh+exRwIMcNxsnwUu3sS5DHx7WJt2JZWyQWjDMV
         0s5ZLQ4saGpmeYxlGSjOvj37ehrWEpsvEoCPnhHFcCgy5SInlzLHUKNRXaPfZ1Yg8VYd
         h1eCU0H1YHCMVhi+If+d7V8mhZIuyKkjULkVz/y1SRXSFkws/8cGoEFQ6ude5rybeJIh
         vKdg==
X-Forwarded-Encrypted: i=1; AL+hErH40fqm6nK6+V7S5Mf96gKyCN93Vs1mq7MTEcILNc0N7w7sES+PdTCOiLTkO/epHaw9zl6yatw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIzRTkS0iiIOHYPZW42x14F7rDnTwJc7Sp/DxAes2X8l3OSByM
	fzk5IOLYfmshmY2KFM3sbdVDjZZZewgtwM51yOxvhzRVvmL5cxEDVdHgM/V5/5/MMzoGEADd6m0
	EIEv1lp2SeZi20njRUFxrZ8yFLuEdots=
X-Gm-Gg: AZFdTZdhMBRPryD88xcKK5xo0JRVB+NaWOZ5KSghWg3VTQHyRicVO4ElRQe8mT9CLG8
	RXcqZmauGgCh3x8AAmAilrzb9VXMolcjxQP0GX/c8uFTxyRaXjHbfbMV2WT0UKOL5kSxru1yxSo
	vq5WeF/Ys6Kcwmd2IISxL6RBZh4/X1lV18H1EE3bnLqpubWBeiUjXagbdaOoyUAC9B/zfMPSJ02
	BmNxXO8i/1BGYsj9Q+ZAzuOcbwHSqokY1ror5nDOezeNGVt5Ha5uosPEhOZpdMXzYz+KXVKcGZk
	CfnL8/lLp57AaRjcqAjicZFvlimKmfJpaWy12SKh2cb1OCmIROOx2IsiAB2foN2neeH1Ixib7tE
	TR0hCxpIuE3qHN6zQQLNMELS42F1Wi+vk/9qkBXxhNhje1/XL0YEV6e3kofKk0DMEFQmMKulm1X
	rfNgWOKw==
X-Received: by 2002:a05:690c:348a:b0:8b7:1e3d:ae63 with SMTP id
 00721157ae682-8b8e4d9d64cmr3013527b3.15.1797663467600; Fri, 18 Dec 2026
 22:57:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218144754.3482528-1-l1za0.sec@gmail.com> <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
In-Reply-To: <SJ2PR11MB8369A9A98FF6C9748EDDFA94E15C2@SJ2PR11MB8369.namprd11.prod.outlook.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 14:57:33 +0800
X-Gm-Features: Aa3M54oiM-JEjrDVUTqAjK7TcZ51bUld-EZ1D6I45ZhEMrQO_HbmJiZl8C8L_B8
Message-ID: <CAAwbnpdMEBt5PwWSqnTB3VY2Q1-Av-9FLsUXFh64LVXOOhMCCQ@mail.gmail.com>
Subject: Re: [PATCH] scsi: smartpqi: preserve LUN count across rescans
To: Don.Brace@microchip.com
Cc: James.Bottomley@hansenpartnership.com, mkp@kernel.org, 
	Scott.Benesh@microchip.com, Kumar.Meiyappan@microchip.com, 
	storagedev@microchip.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org, 
	Mike.McGowen@microchip.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:59=E2=80=AFAM <Don.Brace@microchip.com> wrote:
>
> On Fri, Dec 18, 2026 at 08:47 AM, Haocheng Yu wrote:
> > Keep the existing countdown when updating an already known device. The
> > count is initialized from the controller when a new device is discovere=
d.
> >
> [ ... ]
> > @@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctr=
l_info *ctrl_info,
> >         existing_device->sas_address =3D new_device->sas_address;
> >         existing_device->queue_depth =3D new_device->queue_depth;
> >         existing_device->device_offline =3D false;
> > -       existing_device->lun_count =3D new_device->lun_count;
>
> NAK.
>
> Thanks for the report, the leak is real. But lun_count is the firmware's
> LUN count, not a count of bound sdevs: pqi_sdev_init() never increments
> it. With the refresh removed, deleting LUN 1 of a dual-actuator disk,
> scanning it back in with "echo '0 <target> 1' > .../scan" and then
> deleting LUN 0 takes the count to 0 and frees the device while LUN 1's
> sdev->hostdata still points at it. Before this patch a controller rescan
> would at least reset the count; after it, the count can never recover.
>
> We already have fixes for this in our out-of-box (OOB) driver. They
> count the sdevs actually bound, separately from lun_count, and replace
> the single device->sdev pointer with one per LUN. They will go through
> our internal testing first, and I'll then post them as a two-patch
> series with a later driver update next year, with Reported-by for you
> and Yihe, so there's no need for a v2.
>
> How was this found? Was it Yihe, or a tool your group runs (fuzzer,
> static analysis)? Did you hit it on hardware with a multi-actuator
> disk, or by reading the code?
>
> BTW: four smartpqi commits from 2022 misspell Mike McGowen's address
> in their Reviewed-by tags, which is how this went to mike.mcgowan@.
> I've fixed the Cc here and will send a .mailmap patch to correct it.
>
> Thanks,
> Don

Hi Don,

Thanks for the clarification and for working on the fixes.

The issue was found by a tool developed by our research group. It combines
static analysis with LLM-based analysis to identify potential bugs in Linux
kernel drivers.

Best regards,
Haocheng, Yihe
