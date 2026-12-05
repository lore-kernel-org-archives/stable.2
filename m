Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511654;
	b=zGfyBTjzfo6dAB0t7MmBt9B6PKGB5tr3R1C3pBhp2rhJzbOuMfVJ+VNuox2PUFbciUd6
	 n56vK1mLvV4ZDRYUkSC6rWxrDPQyfRMhMgMrHAp7LawB1jrzLlrbb4+YYLJNl+YuOgYKK
	 MgQJpMOu7ak7IavN137kIeiA+GM9RmxcOSMdCw376nYumElXMxpF4SLqwfZUcQMh3CcQE
	 LUvYcEhCaCoVWv64gA351BHzXSz3mG+2kCkmPDR1uZMXtY4aDqqmtN3o0dLE9NO3aPbWg
	 PhRt2W/FhdqdW3xaceeXglsXNk64d/xiosTFP/jmZwql0VWBXh777ZyHZPtwFp5X8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V73Wd8AgxAhIU13up9c7Xmfq3i75X824IPMtdlWxenU=;
	b=tz5w1A/faoOP5I0vfMYVOShreAfvQ57DJLJomPKiKGbbF0emLG1VyzVFyORzTTeFpfsp
	 WJ9tM6SdW/ZL36xQWU4s2lpUkdZRkuwBisY1IcIVNgyIPVWhq3nQqzNzF//3ud0Djv1fc
	 OpuB6Ti+BnR+w9p7YC4hGUPgenpruTDIjrfFvrkO4FRf3LYoCH6N33MSw1Ytb9VJ7byVp
	 DANk+GTs9EK9vPpQZT7eXhlu3+wncxJBfM2I5WKSQb5nFLsorh4ONWAbDXXPkj49bvyeB
	 XuGRZDDaYZzjk35TkWHRxe3NHO8bbGa0AKOy0av+5JEPGorA0Btwyd2rLoiRoTUpM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMYx9Ic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8C4606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMYx9Ic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201021F00A07;
	Sat,  5 Dec 2026 23:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511653;
	bh=V73Wd8AgxAhIU13up9c7Xmfq3i75X824IPMtdlWxenU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OvMYx9Icd8sFW77IANzwHBbX5wMfEQ+yxzQ8WqUEJknsItqDlePQvUIQ8LnMker4B
	 6Uh2PidM7Ah1zMOlafBaA/tz0fJiL5gkrgkF9PZtjUBX6ociWfetL9xJ4cPwFvnmI1
	 o+lf2CHkFobY4OgO+7678HxmrXbOEvQR2kL9GfLidum/JNRwwjOYpYmsCK53eZcBnO
	 kIX3mhdP9LRvETJZq240t2v5PTlPH3+XwyDbG7xwqX0yvfjIVCm0gIbG6Z5HRZb0ax
	 XAtrkk5Ef1IhJqMs4Fbat2tmXRoVwtMpY5mnCUD0REg7C2mLJT23AI9KNdZSYedG8c
	 iiepIyTPBC0Jw==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>
Cc: lyude@redhat.com,
	dakr@kernel.org,
	airlied@redhat.com,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
Date: Sun,  6 Dec 2026 00:00:49 +0100
Message-ID: <20261205230049.46732-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127234126.4539-1-habarta.ludek@gmail.com>
References: <20261127234126.4539-1-habarta.ludek@gmail.com>
X-Patch-Reply: applied
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 28 Nov 2026 00:41:26 +0100, Luděk Habarta wrote:
> [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
      commit: 55a36ac33a2c

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
