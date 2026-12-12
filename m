Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078433;
	b=D6fIF4u8HuRtmUySEnVFhgtKsrt3Aymc+mLGx/mT7H379z43JNMPZuHQzRd4uIq8ZJsT
	 r6oTBD6tSQp/laWx923roWykXLI313Qve92s88RYjUV7Zqrk6CrRDLuChYJoxxpwOFrti
	 MBE8cceJlSmv+ZR6Swm4IACQzuL1JaJRw31LqAI4+jfhDFpwCwRDGS60kFmBAZvyjD3Nf
	 VuV6ToT/CAxRKJGK1ujwUnIppgyIeGNlM/OnrgUK0E3eiZlJuony5o+tI5XKrxfhaFKzX
	 E96nXGAXJ+4NiSEsMNiYoWyTA9RgbsqI57XJgHvhQ6u+6TyI+ihpgDOdRO5pW1EFf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078433;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+wCq/IR/OLjCFa4+gbmRm0AU8YisaIUEwBw92YxjD7s=;
	b=Xf+EUKe/Iy+G7FeHupDGv+CKF+7DVNfhfOdTBcvPSsGQInVLLeuUVKUxKFoYYASIhU+w
	 438jAfj/42YvF1bWzd8KRfrECBescXjMy/gIk/FxmVYuPgel7MNuBN57WzeI35SSrw+1V
	 aABjhZ7yFD81Jb3Vi6T+1LE/qwcHSNh0Mv4OoWnlj+Fp4ZX4VNmZwearljunF3eINd0uc
	 zWvpvF3+fi894U0T6RAwK6NiicNscsrIrZqRXKQxr6BscTsC2NrYsRUjtSuhcacEn2P1T
	 fYGny5KqT9XSM36u8gSlsCuqKbRWA7X6hqa+zDr7GAWt+k+z+CAuBVYOGHatJrtJA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h27d3jY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7351A606A31A;
	Sat, 12 Dec 2026 12:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h27d3jY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735E71F01566;
	Sat, 12 Dec 2026 12:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078433;
	bh=+wCq/IR/OLjCFa4+gbmRm0AU8YisaIUEwBw92YxjD7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h27d3jY0c6mH7RPHn+utOhWMCoRavcNmXU21SRdQYOKMul5RnV+iGQi2ToQN0Ro6z
	 22/CVVoEeD7Pv6za4oAsOyBOyKBlJXtsYA0NfLSDqpgMNnhsM+nrxaTed1uPcHRQKW
	 OZTM7mRT0/7Cw9VRChI4a9uNLARoWwZzxaUskdjoIFL2RpD8U5WLlOF1i3d081VkLb
	 0+Mert6eFzNfFfyNmyWIf2tAhtlhLfOpYwi/bb4xzFlsDFAJgYEHqpm03oSVjgpjte
	 dXu8TpOwOtzzYmUBP57zRUbjYDyQKlbXS7IqRtXfIk8LqOiQ79JUOCXsmcYui3EG8b
	 qlIxdY1ubIrag==
Date: Sat, 12 Dec 2026 20:27:09 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: luob87709@gmail.com
Cc: Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	chrome-platform@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Message-ID: <ax09ncfS-ptLauik@tzungbi-laptop>
References: <20261209050231.387-1-luob87709@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>

On Wed, Dec 09, 2026 at 01:02:31PM +0800, Bin Luo via B4 Relay wrote:
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[1/1] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
      commit: 03cc4634d1303edddd5d3b6aa8e9944de1c2713c

Thanks!
