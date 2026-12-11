Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948808;
	b=HqI2lAJmRLhxdsWQlfnO8aUJgMpzeq0iXKZDpLomDv916a0MlKfaK9U1j1C4OLl+B0Dz
	 +napgk9ZxvnDk/mgXqPkAC0PBon1s/PkHN7LzBkJG4BbmkoB8xMxJ5V8pN9BQuFsd0csf
	 Wa5rLnHwhZv2ReVH8rT5PtVhkoIMLKn4vFi1y6YvYpPUffE+AX+iQ20xi/s672lLd8Jza
	 heUu7wLZOP9N7yIn+davrWFOpQkjVSdqgn3rrWmQdNGuT4n5Zzhmd+ycG4auZgAZv8e0m
	 Ae19pEdDGhm1EfBK/BuyqEnfXLwX2Scihd2W0SpdYpMg07dER7iqgR0aMVwZR2Z//6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948808;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mwP/tdIkTZeCzw8a+fp+w92YpsCw0BB9YrmGZpiPe2k=;
	b=kGgRs1nlX7N8l0bQU7Ey4/vxV2uGe945bde6aW/+Fxp7+6bpkhzzff2Z9Li4vHzeL+TM
	 0zqm/I21u/I1x3DaFpV4rGnVqmwMhA+7ADBPJUCcOJ7XU4E62Y9F2Wm+JwNdZP7nnvVJ/
	 TGFvaBR0ddSraS9xWvK9WQX9/SFBj7jUzhbxsB6Cr9yx+Tq1DUQ00dEqwJyEIxDnEB9Qx
	 p2YwZTQIaneLYliLk502E5fyLlwEKj12CYWoP0pd/GzcotJUZFC/PtyGkIYySPDJzOmNA
	 1nIyX7EG5+fBfCuNrYVCYgQqH5uRUyUcq98Z3hV9gRQhY+cvBn03KJ5bkjZHTexXO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxsw.ie;
	spf=pass smtp.mailfrom=nxsw.ie;
	dkim=pass header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b=rUxHTPE8;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE772606A32F;
	Fri, 11 Dec 2026 00:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE772606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b=rUxHTPE8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxsw.ie;
	s=protonmail2; t=1796948804; x=1797208004;
	bh=mwP/tdIkTZeCzw8a+fp+w92YpsCw0BB9YrmGZpiPe2k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rUxHTPE8lKdTrfEZgIiTdIkr2bbGhL90XC2GKdzaCes63WxdG49Xc56mLWZPe60Fa
	 fZS06Dw74csseFjF38qrIsEuxrQojOsGBfoN0YACLqgxAFgoUMtrFiWNFvELZNGC9R
	 4SrP7ncku9RwVfhSKFiK3Z29fSzeV6mYM465DzO/49KceLSXJwOQ20WKoqCUGoHxTX
	 MuPjvG9WLAsgkD7e/VI5N39LaV4GkyLk390IWj+H1Xx5MtAN8I+KsX5qihTW8xbwTP
	 mkkcjKDtdTAgGpynjC7V1GXldVcfYVM1cwvxjxEKinS7TS4Fa0tLCSt+sJ8kbIQY9I
	 RYgQk37f16XNQ==
Date: Fri, 11 Dec 2026 00:26:36 +0000
To: Bryan O'Donoghue <bod@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Gourav Kumar <gourav.kumar@oss.qualcomm.com>, Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, Stefan Schmidt <stefan.schmidt@linaro.org>, Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@nxsw.ie>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware does not become ready
Message-ID: <cbb2db67-457d-4c38-b200-b45c810d79f0@nxsw.ie>
In-Reply-To: <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com> <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com> <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
Feedback-ID: 54899767:user:proton
X-Pm-Message-ID: ae9505a9cc386cfbd72cac29347b0d1dfe9f884e
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 11/12/2026 00:18, Bryan O'Donoghue wrote:
> On 11/12/2026 00:13, Bryan O'Donoghue wrote:
>> BTW it looks extremely dodgy to unlock the mutex resume and get lock the
>> mutex and then deinit.
>=20
> Ah I mean this has to be wrong
>=20
> {
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int ret;
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D pm_runtime_resume_and=
_get(core->dev);
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mutex_lock(&core->lock);
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (core->state !=3D IRIS_COR=
E_DEINIT) {
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 iris_fw_unload(core);
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 if (!ret)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 iris_=
vpu_power_off(core);
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 iris_hfi_queues_deinit(core);
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 core->state =3D IRIS_CORE_DEINIT;
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mutex_unlock(&core->lock);
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!ret)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 pm_runtime_put_sync(core->dev);
> }
>=20
> static int iris_wait_for_system_response(struct iris_core *core)
> {
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int ret;
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (core->state =3D=3D IRIS_C=
ORE_ERROR)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 return -EIO;
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D wait_for_completion_t=
imeout(&core->core_init_done,
>=20
> msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!ret) {
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 core->state =3D IRIS_CORE_ERROR;
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 return -ETIMEDOUT;
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> }
>=20
> struct iris_core {
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 enum iris_core_state=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 state;
> <snip>
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mutex=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 lock; /* lock for core=20
> related operations */
> };
>=20
> So... is core->state, the literal state variable for the whole core=20
> protected by this mutex or not ?
>=20
> This code looks pretty racy to me right now.
>=20
> ---
> bod

There should be _one_ state transition function whose job it is in life=20
is to own the state transition and it should _require_ holding the lock.

I realising I'm ranting but nonetheless we have

- mutex_unlock(&core->mutex);
- wait_for_system_response()
   modifies the state for the system, no locking
- deinit();
   Takes the lock again, modifies the state

?

I realise its not specifically the bug you're fixing but it highlights=20
some pretty broken locking here, your patch highlights it.

---
bod

