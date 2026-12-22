Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797964352;
	b=pxme0nNxOBVzlmmzbG3GLBwzQXYoFMrJxZPk/TFJsdD4ea3xZTbNJgW+mw3PhR8ipUOj
	 CAKugBzRN24yHg7c/hZSD0bsIsnrrdpf0NY2iXxzuFpak5S1q/cf6kVdmlu+aP4OVqOOO
	 5/wEQskfxvalex9lqV6d1U5s8Xo54SfMqytiwkvB6fxmz4pLK1tA/InmqzGcfHbjZqrF/
	 dCj5qv2YU6FC9k6Tg91NqoJVZfWW6rZa6gFOF7J+QKOlZYRC2zuPGoEgxh8mms54NTiZ0
	 Ca88uDAPifWEK59VK3fVQ+ycpIJ/PqPEr5lAe46tHca1yClStCZiPvld/OwFrZfXyPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ywz+Ka+k+7d+TbDAcLJORorSNY4RN3LCol21ijR4vpI=;
	b=N7nsvUz/2bCluniQuL1Hpm0y01shdX0/5TnnWOuuY0kXXiT8BCzpbxg+n75UVzVfkBfj
	 P2OXaA9wosR5E7GxXgv4TA/v+Rg48rHtlzkwB8c3rtzFqGUPAnqWBmGVYUHy2Kq+msnEX
	 cy9dsCpJU6SW0LO4ipj7IViaPMn9bKk+RmzjhTS7GRvkhNcpBwbGeBo+wa6IfcAMcvF6q
	 ekG64iI8NNqA/9YjV1t4R5hUsOot1vjEs5sLr9LP+wNGWnoDkZ4YzEfJe6MxWm3vdtQTx
	 phlJV7TCQUMXx2ZC1YYWNKgAeRNfGIcICCGsrvLI2nLrmrovizYK74E6EmGkGT11vSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiZLo4Eu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4A606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiZLo4Eu
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso290534241.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797964350; cv=none;
        d=google.com; s=arc-20260327;
        b=omHn3XA1BAhBpxLzVQiRi2N7AFIOtviEfOF53/U08B9SASZxnx6EMvB2LTPiHAKXPU
         Vt59/jjNox9mWF4uSuddnpP6+VTHX5jKB0Fb2pDD+3KWRYJX+bKEaBP+Emjr3GyPFOj4
         TwzIV+Ixb7skYO28sYytxYTEIJgCe8pOk1mbI1PdnL7gRHkJN+jO5w31FPmoKFLQp/QU
         ybBYqyQK3S0LqVTARZ/u5wFL0eZ9bG22xn6BVNocue7Np/7NpiX2ZgGoeSIvGonHaqIO
         5XS1S/LQ+cKhHWmSajcwibjyWqtLkAhRbsDGn1oROPZ/howL4pDpru06WaNaQ0t1Sf+l
         n+kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ywz+Ka+k+7d+TbDAcLJORorSNY4RN3LCol21ijR4vpI=;
        fh=ydz54lYsxZ34f0u0fDF+RRV9xratzc5DrjYyz2DY6cs=;
        b=HYdFu97t7cK3nhHWekYEZfCVEunZTw0fJ0pN4kH5FRyhy6cPXzyiRouriWrITAYFns
         AjaKEoV4c9wzD3nBXz2UDkM03EJYEi/B6lnCVCY0FhsTT6b0QaeGLP3QTFwPyfmg0/es
         hlG5Na8xXHVdOMJsHGFJWchVdaLSEtRyEyurougNT8F/sLp5Cn+2HqeWeZqJimIP4vWC
         taAS2h5+LcDwibUwRZ2L7eldOhHfwT1Aw7ILozEHaSHe/4oRqMlFp8ghztg634d05lD4
         l9cBf6iCvvVSfHTUxMvNzWraOhuJ3Rcci72aNUpEYCYKxSvdfVDUTu3nFjePqCnNTpou
         NbSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964350; x=1798569150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ywz+Ka+k+7d+TbDAcLJORorSNY4RN3LCol21ijR4vpI=;
        b=KiZLo4Eu+Gxt0FAopE7XbBxnk0Cf35sutneAS720AvyD/ZD/M+ghGW59sDkCLeUsh7
         nHoAd0kVLt2Pr634mNan00dUn+WDKygaAN9spfFVJTfWY3rNHEyxmPc4HDqCpMH892tK
         gsHyscvOKs57dUXzvpNmvqLryXQDGS6xbUo+EkFYE6PLxZfxH5iNVbgDnRHPbqlZby0n
         bdOLpXw/ZQhr9WbMq0iaDr6ej8mclnZku3PwPFOPEGS0K0bKi4YQHQq11m20oZ27pufS
         bEHFsMtFSjwwF8vowiZbJ6nuRWgWhaklCKxA9QjI75C7fEf/j14AfakHT20dhY1WLy+K
         WAdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964350; x=1798569150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ywz+Ka+k+7d+TbDAcLJORorSNY4RN3LCol21ijR4vpI=;
        b=NMPoc+EmRMuWEI3z33gFNEVFmM8TJXEkCALjvbGr4eoBmUadA0PCpdnFgv9iMLiNnW
         WNnVdN9PutkVSCnIux2Qzr8UDGlNpYclnIynfBTuUJclZ/ADGpJw6hWoKuUmQ8Nl3jCe
         PgYjvnsPw4MnWAhNs3Wtg+JWQY6Uzx2DODkTiiHRm8OXrBYgMaXqnKb2oVcYWyt6vVJf
         pT9Vh7l6G06eIKnUPnEpaGjKvX5LASEKwic/1T6/zEV1FKQdm527dFmbM/KH+Yal1C2u
         b+FvxN7VOL9BjzfIhH0FmJrluxpXFmgpom4oOxWK+iFxeNZ5c/ZZFkzIUOVSzTY6D5FK
         6fxg==
X-Forwarded-Encrypted: i=1; AL+hErHS6onNIa9ZxpWfLmWgpMVju4cM9UJwgfKxRGqO9IqBum56TjmfoWWFFVDLQ25YeAB6YJhTE8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEscs2QfJNRERiDqrCgOlx1h18a+XEm5jtHi7H+GcCOdWTRnU2u
	WBE8Wa5+KtgWQUb6u+EI2D5Swi1sHLaQPEgp1YaBksQ5CheJGWE9PW3MDL4ly23CtvvCxQkosOK
	noFecX3BaX54rXyDBjLJ9c4XIC9yZNFsI8AlG7r9j3Q==
X-Gm-Gg: AZFdTZeenZrYOwmTCjXiEIrECHPSTE54U+v5oZY6qPzsMxb7oDVwnzF7ujr6pCajxT5
	GqQWxYlzzgZCxg1emkLZF3U+h22qvFftHBwQWBuuLYoeqhurT7cFXp0B5Kq/kmG4346UcEBZ+FV
	naGYNyLGbxWNfxcasaBv49tNojFE08QKlXUs6/W862bX722w1EOOd/ERkTpvLI3ZZ/kjezAHKtU
	yVJx6mBRWpIVZd1wwvMlOlsBrtOB6WnfgSn93oU5bSL1qVMGH8cOZhH6Smfud5p52nJL9srVeG3
	x9C4EvvfNegtaG3TzkknJWGtAlYIWP5NHeHg1NsWAUSIZfwHbUw7yar3PuTddX6jc0zt7ea5oAe
	W4plJLLOArC7VC7ZL0Xcph5MjQ150ay+OWvs1RSBTZtthQvrmdjSSSLHLziHPC/ASTmSx444=
X-Received: by 2002:a05:6122:134a:b0:5f0:3894:f59d with SMTP id
 71dfb90a1353d-5f1f4bb1babmr1215905e0c.21.1797964350536; Tue, 22 Dec 2026
 10:32:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221193400.10913-1-matiux@gmail.com> <2026-12-22-1-daily-reply-0009@kernel.org>
In-Reply-To: <2026-12-22-1-daily-reply-0009@kernel.org>
From: MatiuX <matiux@gmail.com>
Date: Tue, 22 Dec 2026 19:32:18 +0100
X-Gm-Features: Aa3M54pQUm2Thjk67nSulf6QxsaWGx30RDd8HcJBjwXxVSNYzjbFIPIznBeXHyE
Message-ID: <CAM3NU6rz8Vrj+1wb-WovnkeX+oYrb-eqHAEeb3Gwfg+XZdbCeA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] wifi: mt76: mt7921: add MBSSID support
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

Thank you for taking the time to review my patch.

The issue is that MT7922 on 6.12 can already associate with a
non-transmitted 6 GHz BSSID, but reports continuous beacon loss and
disconnects during scans.

With the unpatched driver, I reproduced the following:

- MBSSID enabled: 132 beacon losses in 131 seconds.
- MBSSID disabled: no beacon losses in 92 seconds.
- MBSSID re-enabled: 59 beacon losses in 60 seconds.

The backport, combined with updated firmware, resolves these symptoms
in my testing.

Would this qualify as fixing an existing connectivity issue rather
than simply adding a new feature?

I appreciate your time and consideration.

Thanks,
Marcos


El mar, 22 dic 2026 a las 19:00, Sasha Levin (<sashal@kernel.org>) escribi=
=C3=B3:
>
> On Mon, Dec 21, 2026 at 07:34:00PM +0000, Marcos Arias wrote:
> > Enable MBSSID support for MT7921 by setting the
> > appropriate capability to the firmware.
>
> This enables a new feature rather than fixing a bug in 6.12: the upstream
> commit has no Fixes: tag and no Cc: stable. That is not stable material,
> so I'm not taking it for 6.12.
>
> --
> Thanks,
> Sasha
