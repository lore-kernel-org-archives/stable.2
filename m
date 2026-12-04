Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418153;
	b=s6dg68aKjzmw2jsG3hN+OCBzAQq473/a8OpqjqZ8N9pOGoFUyx0GxXzFrEZnbl2gmkAW
	 5Aw4rk9yGoad0uOtDP/yTMHrw7ZoHri3AZugJrTy0MtCKDF4xUGVVQk4qCyHZtzKHh+PD
	 AMx58VjhcLNsbOHGUWHbw74NVP11sr3S4odLt7cwXvFC14DJDx+/k+Pnrzg389smUi1sG
	 gly3f35VPKOo7zrcsAF9T2D1K35k8Rt/Zpku+dGeGyfD4SxMSgztLDm43TuwrLXsTkXGW
	 ZdrUG+k1qoi90i0gamXH956cZG4EIrRA7Gp2z9vfrtPKT14enM+LWUgznNdg/ZMS1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=AM+QD5s4z2KNSiW6YtCuQ0V1f5Z5vkYI5od4geEmTYE=;
	b=jIFbA5wBxk9edWdnCGaI6N603oHoLVEQBQI+XnK/1J1PtZeQOmZykxebuIAB+5K51wFx
	 olZWM98wYR0nMmRoVVYYxemiUZXMB14hfXrKFF49evoUgjIfTHJMZDGtQzeE/gLUjnhva
	 fZ/fC9oG37jFR+7TDOF2f9X84OjTnroE4uAqpdryJlAvK5r5+1qYN0c4vI6n1WLOBHYme
	 MbTSsU9EetFt7ywt/zGmWO6M9NNtFlWc7Vdy0lArVeJo5W8fNcIm5lTivBY45AXWu1G5n
	 NOhKxW4HsOR9qBC/dy5/13eUG3f/vTybWQKQ6IjbVGJPSuTBtugyqQV8GLTMWttvaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/OPvSu+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44D6606A322;
	Fri,  4 Dec 2026 21:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/OPvSu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B001F00936;
	Fri,  4 Dec 2026 21:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418153;
	bh=AM+QD5s4z2KNSiW6YtCuQ0V1f5Z5vkYI5od4geEmTYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e/OPvSu+fCjiVj7TuhRsySwSu8KOQm8xwrCnT/vN6PbbXeHrGGs25Qlv4Lt/alEvL
	 PhKGmqraoPE95yOGnd4MVByNzerdJ/gMH4Tl92XMIwHpBquKt+S/YmKaCm04u3yiTn
	 jto+Gcph5MZgpr1K9lXzWzRxBs2vZaJWEfxqOGkBU4mPNXvx+0uraTOVUPs+77RDJy
	 K5We6I53xEKPlqz3NeVlW7NmKGlV6XmLld8rSNM57xuOwZczlJ8WPHr9imlc7OlHTo
	 jfgyiH4lGP+eYA0UU1fP69jpvU+6jpvtabQCSzMe0QKgbV3VoULUrzLiZg3icR0mTW
	 ztgk0NybEBueg==
From: William Breathitt Gray <wbg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Michael Walle <michael@walle.cc>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 10/10] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Fri,  4 Dec 2026 16:02:26 -0500
Message-ID: <20261204210228.678798-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203205606.3905705-11-lee@kernel.org>
References: <20261203205606.3905705-11-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=689; i=wbg@kernel.org; h=from:subject; bh=fv3CEFFLc/xPIGpEqB4eJOZZ1gWjnk92NDffiQ/LZf0=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnCWuFXLuz60piRsmT+hxrt/BK3HeLfw7/snuu1T8t8w 1+HHW7PO0pZGMS4GGTFFFl6zc/efXBJVePHi/nbYOawMoEMYeDiFICJFF9iZPjicyzGO6Irt/Kd 2N6cG/0TturdvMBd9ZRfofP1BeO2E0sZGdZqfV+eMaPo07nWdIZD/YdDeNUm3OEskVkgy/R6bXP 7V04A
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 08:55:08PM +0000, Lee Jones wrote:
> IDIO_24_COS_ENABLE uses bits 0 through 3 for rising-edge IRQ enable
> and bits 4 through 7 for falling-edge IRQ enable.  COS_ENABLE_RISING
> was mistakenly defined as BIT(1) instead of BIT(0), shifting rising
> masks onto bits 1 through 4 and colliding with bank 0's falling-edge
> enable bit.
> 
> Define COS_ENABLE_RISING as BIT(0).
> 
> Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
> Closes: https://sashiko.dev/#/bug/linux-edc9fc3f-4844-4c16-94ba-28edaaa120c9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: William Breathitt Gray <wbg@kernel.org>
