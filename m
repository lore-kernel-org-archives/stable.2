Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331420;
	b=xqP1xD8hNiLAKZL5Sfuv4KoQoA0R05eKRHHu4USWDW7hfWA7zSGoSAL8+Pi/UlO7w7Fx
	 kS2XdWN3PfvHM73kR7AlpYJcA2cVTMk4uhTZqKih4lfDI9MOMqX4svz03Y03IzTTCwVLW
	 JumA0mieADTD7VW6PbcLaxK8nKpx+1p5l4FefuHka6EHfO5viR1jKkusl5k68pZzFVAdG
	 1C7kJ78y4+7izjKGYH1G4k9i4SE2WlrheupvmPvMkTz/UvInn0wlSArqgomDqKUtMemzr
	 GeRvn3mav77fRwDkB1AjrvSrRMm0OTaVNGNLLCAaSiABUjbMEJW/6ZGKOZSVlkZpDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jobOMiSXVHtMvWtC4ralVNT5N6MbAQyliScvf+Zhb0w=;
	b=THLmcrfftLG/oyLnEC/5eze3+pC51CWD/RkaFCFnFh46+yFSnmJJ+Pv1hVxEJojlfJXi
	 A3ac7D44S+vU/+rrbZt7zmYf251+JbGyKX8eLJwuHWNapPH7eXcHm3e8v+2vRtq7W6G6F
	 W1ZClFoI42aTWoEMeuB5FD5ZVSAx5N4IMTaBPrq4RjGMd1yP7CRbI+r1mEpYAuS3sUk5P
	 DFkgGaXb534BYPcu7Q/tqsURkh2G3CFQuspFUO792y1ntFE2h3sH0gRqK+NW4H5uKruns
	 MZtq7fi9e86QWXZd76ZZdQIyZ53D6NAlCrwWBR9YwQX1LMVORxl8rJF3KvVpR/SO/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHSuprWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E8606A322;
	Thu,  3 Dec 2026 20:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHSuprWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3A271F0092B;
	Thu,  3 Dec 2026 20:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331420;
	bh=jobOMiSXVHtMvWtC4ralVNT5N6MbAQyliScvf+Zhb0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lHSuprWt6kWovLPBBAIiM/FYHdGDnYZnUeZV+27guzxPUBHSj1MOATf5QZDAPYQp0
	 VsQDDtwNITGrap0UwXYpgFG9Imo5IEegI2N/YOnqOYqkwF69UJIkKsZu19Ka8t37HH
	 Lkj2bBd2+/Wq1Afl5G1/zVV1Lkxd40YWgKW5D5NtoxGb/PoYjPeeGkMFVtOJzq17Ii
	 157zOOusJItEAvzj42tMp0bGo1dcurhmhSIuzj7/Wx4wuWZjcVbFU6fCYSgSVQ3ky2
	 2+0yufDyJu+NFiVt0RPuj3JjjLkLs0WNqvHTldeYvlMSI0jypjuUowa8FonAoEA8By
	 1SETSkUi3p85g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Thu,  3 Dec 2026 20:55:03 +0000
Message-ID: <20261203205606.3905705-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

gpiod_set_array_value_complex() passes the caller's value_bitmap
directly to gpiochip_set_multiple() whenever array_size <=
array_info->size.  When the GPIO chip spans more unsigned long words
than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
read past the end of value_bitmap.

Require BITS_TO_LONGS(array_info->gdev->ngpio) <=
BITS_TO_LONGS(array_size) before taking the fastpath, mirroring the
corresponding check in the get fastpath.

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0725
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpiolib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8843b2175caf..7785be3e2de9 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3922,7 +3922,8 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	    (void *)array_info == desc_array + array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
-- 
2.56.1.911.g883d8bcb20-goog

