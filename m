Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278501;
	b=p0RVEddnI6+miCGtwQD92qr094/QP9i8AfNNxWYgrBQkkd4d7D9GTraXxykATe7ilzuc
	 gSfm/VmIUwC7elsI7oDRLfKub6W73yMuyN86v1B1l+XbOf9ZgXM6niyQxkfZlwSd4rhG9
	 0NZPszeHPQl4KfkBy3BHrHlpQU1+7b3IUbQmVo2OfBag6EjKmHdbuuUolXnkpzbFAxy+z
	 UGKj39rtQaMfxe2wlqHm7Ep93fSkfrC1//eMANc7wVgrlpnef5lLduxA1n2qWhQC/nI4k
	 gdBXmInwqX3H9GoBdQtdYhzzPWtk40qAafo2trYYmOI4f0qcXJgVGfjC4yftLADylow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278501;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bVQtDPdDjt2zgzktUHLnuUHIpdNlSRPZQFZ1E9O/kVM=;
	b=qnHdVk3gD3+s7wv0Im7VKbGi+R8r+TWXv9flAonGP3/cbrkQlay66OXFRo9olMXhLe6M
	 QgEo5cWjXwaucT/opLXrAoUhCSOpPSFPDfZSBSwc/3739zn/u/+41o7oNw9Wwzu9FKx0+
	 IVrzi84fKrS8DFvtN6Qw821UWyYgWUeYFT8g0wzjJv8LZxG5E2c1tyLWz6RSmx1wSabIA
	 nmXEEqKQkvt5JL3RA0KlhasS9J/S2OgqTYSgiFkEQcPXwyjsbmMi1ZxTCu7RVLhgq2E8+
	 4mxO+0YR3SETY1O5s5ijadXIYDzRhOaEMw8FqfHlOUFNwJI0hrrPrYpwvjfdYpNbYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q55SOXc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEFB606A335
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q55SOXc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956F41F000C1
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796278500;
	bh=bVQtDPdDjt2zgzktUHLnuUHIpdNlSRPZQFZ1E9O/kVM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q55SOXc0l6aVbbRep9DX63veX+7k1vq7W5KYzxyQp22htuG5fXhy2H2Ua4isqGAbS
	 Cf5+E/IV+ziwhuNh0hCETAWNkQve9nD+I7zyplRlFmlIl7p4IfXwu8dAmAw7oGEEYR
	 CvrYBqmSxi9DS9fmGU1moOuvv/VwtP63GyIrOZzvS4/0TklD8NNaRZ/kEuEy0buJ3h
	 Qju3cS7i9l4hc1BPeYF4FxBxArUk7vEBiQy/N5+MBuC895PP4KuMAEDnfX2pYG5X98
	 k/rgC7ayk7iB5Z4kIDHdjFkDlRnraLkycE8oavFpS4YGMOUFf+1EM0w2fJJIACaEhh
	 BS7Suv/FuMPMQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2219505366b.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:15:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWeobEiXYyELKO+A+XxpfcSwBoEsvOVT9FcJA1C7Ik3yesQutZZ/HVBAFOpOjQDv4xafO0JCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dVMQ9Xp+fNyFUl8MBaT2SJV22C0buq40TnrqIfJeqF4LAVAL4
	VRMAgHRx3FwpDoGS0cAJULC37fozdoEXuDRfsLPt83PWKqsNZX0YzZfGWPpKp4j8X60053okesA
	oupDdjOESxu0maKrpsF+52yjZzmTCBvk=
X-Received: by 2002:a17:906:5908:b0:c3f:d8f2:f08e with SMTP id
 a640c23a62f3a-c513aad1aa7mr2550082366b.44.1796278499310; Wed, 02 Dec 2026
 22:14:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202012941.2332340-1-icb@fastmail.org> <20261202012941.2332340-2-icb@fastmail.org>
In-Reply-To: <20261202012941.2332340-2-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 15:14:46 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8Z90HksbnP3SZnOPq3b5WJWdd-keATQp5DcHophkTs2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qm_Vd48Yja02flFOBjmpoXwjPC2Znem5Rr5BBuyuIFB_ry1TeGSpsQvo4
Message-ID: <CAKYAXd8Z90HksbnP3SZnOPq3b5WJWdd-keATQp5DcHophkTs2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ksmbd: share one stream object between the handles
 of a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>                 /*
>                  * Attach the stream only on success, so that a failed lookup
>                  * or creation cannot delete a stream when fp is closed.
>                  */
> -               fp->stream = stream;
> +               rc = ksmbd_stream_get(fp, xattr_name, xattr_size);
If ksmbd_stream_get() fails with -ENOMEM, the xattr is left behind.
Please allocate the stream object before storing the xattr.

> +               if (rc)
> +                       goto err_out;
>                 file_info = FILE_CREATED;
>         }
