Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653105;
	b=ByUkD1A/DyxwB7kmz+HpwYZ/N8jffRZxkGkv0MYLRPQfGeNQaMYKUupglIj2OnN71iBP
	 otb6f4omAeMpzkcbPh5UAIlsuA70rFKi02HfGFY9OIPPaFdSlL9L1QjmcYRoT7wjgWydZ
	 l4cpCwVpB+mu2dnEyOat3L3PsiW26d2HaE49/GzXAyVEhYSqfnTlErDGwIcvxAKch+i8d
	 DdAIoKyNdBTqd/o1S2mzdhCBCk9IIWd+M2L3r6VxsJlZjwVn9sd1VP4NFC3uRE5OrVeNQ
	 nHJzqrMuNVVmT3c+w74BzprrGy88X6VGipq+x2zSLq4E+CS0UjCAnOf4Ldp4ZKMsF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653105;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=1BWo4GUQffeahuD8USL7RyE0kCyjqXiJOc+dwXDUcXc=;
	b=2XeClDIu3DFlDIvvc08BURETwc3utJ/1c5Xpay9khQW1zBEhLf5PdW8S/UeIxwMzdOGk
	 k2jINvJhsQhcDguAleqmb6XIuOG3EV77W/h3bakS2VaqN0zehZLde/jBMMlOwXSdBqPZz
	 pVH/Obb+rthHzzI+92hpvVtjbFpaFq7q7ytJdx5RcYn+yCyf4US23IfIkVKxTl7wgqP3x
	 L6POxoIQOBoizrpqcjRwbWHNlGLxiJnt6O0IZj110sgeAb8ycJgOsXRZGv6O3Fz8tckUL
	 RAg2PozJJul3AJxfxoLxCanrrXn7u3+VQmrLJs/msexnRKvWZoGsCF8aRf8DqB6Fn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Q7mH7xEB;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E91606A31D;
	Mon,  7 Dec 2026 14:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=Q7mH7xEB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796653095; bh=1BWo4GUQffeahuD8USL7RyE0kCyjqXiJOc+dwXDUcXc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Q7mH7xEBJHQVHD5TYqonvTEVwF2xlBZuDxJlS50vcedEu6Q2lZXVbk8YEbdM9XUCj
	 8GaTS26J9MczR3aFFvxZ8POa08CKAiYniY5udPHG5nqnVT9nej+HkdZ3Is0it4SeQr
	 a/w8+vuQigt6a8gt0i/pUvW03HCCm23nsCuXLHzT1SCqEDnXshDJhlMM8Y3i3L/vMt
	 1NbiX7eI2sQgnDCh/Wl6wDuMQwJYNUKuB3pIWmlNRA6BmHVWrNaCFoyz5CpweIIn9y
	 RbyuwjIC8SmzddwdilxPkIUxHr6Pi0TWw/QrB+2ThsxzgA/VkZ2eRP8tZjO2JZ0NYm
	 k97E0EwDG17Pg==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Mehmet Fide <mehmet.fide@gmail.com>, Dmitry Antipov <dmantipov@yandex.ru>
Cc: Kalle Valo <kvalo@kernel.org>, Navid Emamdoost
 <navid.emamdoost@gmail.com>, Qiujun Huang <hqjagain@gmail.com>,
 linux-wireless@vger.kernel.org, lvc-project@linuxtesting.org,
 stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
In-Reply-To: <20261207140955.3570885-1-mehmet.fide@gmail.com>
References: <20261207140955.3570885-1-mehmet.fide@gmail.com>
Date: Mon, 07 Dec 2026 15:18:14 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <871p7tuqc9.fsf@toke.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mehmet Fide <mehmet.fide@gmail.com> writes:

> Tested on an AR9271 with WMI commands sent to the bulk TX pipe, as a
> device can request in its connect response: hif_usb_send_tx() drops
> them without sending or freeing, and kmemleak reports the skbs from
> ath9k_wmi_cmd(). With your change both are gone, and the real device
> (AP, station, power save, CSA, scan, unbind) behaves as before.
>
> Tested-by: Mehmet Fide <mehmet.fide@gmail.com>

So this was the second patch, right? In which case, please resend as a
proper patch.

pw-bot: cr
