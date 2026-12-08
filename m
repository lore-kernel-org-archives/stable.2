Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740704;
	b=jtVKwRUFXuV2fodcXKp3eWm+riOdsHPzZQwLILkMLRNIp0j+uTH4iFQX33HsLL2+C9wS
	 DUMc/x8sOyMWU3xr64j3CAWh5oEuOiaxTu85UuuEAyUooEe3ZQuwvh6wqTa/BPWnylwFr
	 W01ycuF8flTsYi1y2BSrRZMN1cULdi9zH2SBcePbMOC0tSFbl8vNTGSKbvQiswhc1jBHx
	 efTEYasdMpxrRRnRF+5TarOhTXtlJL071Hvz+Fb7ZbhhkbanpnPQL3q6LMnnu7SxS1M3D
	 6n/exAAFKxy1zuV29NxlCS3uRPidORc4ya2Rq9poqByv7jpniMfoJrTg55+vmMB9Z4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=48irscbh4+Ef5xirYoxF6ZyhXDjrKNI5jbzMOEpzcvM=;
	b=2CMIKeqdaxIrh3t7pwEcEMoHX98XmhjpB9VS2cT4G4bcxVHVjWAqDhHINrwNFprmKKhE
	 AzFurHQuyG3pBt+/0QcNKHPTyIKofwOAcA7eSzO327MxFESmw7GkoctsqDEuKowD7NeAO
	 CjPCcpMe0mDDJHDuLREqVhjeMvmZDgUrR0+9t++7GsjNlEKVzA8XH9axMpCTE+vCEYEVO
	 a+OhGfd+X8/Mqz4lS9xKukhgSxN0H43ixHs2chQRh7IXg0K1W41wfcrGkrSjkZOTe11TK
	 BZlwtqn3Tpf2K+YXVcJ80mBZchHoVo2/FFGh8PlMdgiU3odamaBV3Y9PjJy7eeR6xpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eChs8g8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0311606A334;
	Tue,  8 Dec 2026 14:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eChs8g8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145081F0092B;
	Tue,  8 Dec 2026 14:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740704;
	bh=48irscbh4+Ef5xirYoxF6ZyhXDjrKNI5jbzMOEpzcvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eChs8g8MYmF/I781ZMwtZphiMdLr1/vmYLCpLYVj8pdzxE2rVOu1RskKQ7zVhjIFN
	 ldgSF/XXtznMsaA7pvDEKMNW1P5AAT0miD+Y+TxJHFMa8YZIeRFHUJTUDRgfTqJ3bb
	 No0X68UgZ6pLLg5xEGgioTR4I23gt51q7DQEWMy0WRezhaW4C4/nhonnpOr7N23YnQ
	 9BTjze/Cuvnm7xV41XfUBy7sDTlOKp8H0CO16nQcdHvR8UbqZEdaq0gCyk1e1rnvt6
	 u5ulG+2kM/1yrRjgzqdYmpfAWJCSJcMSvTtAwbI60UUz9YI2oEEBipsYAY0rOefyTN
	 5vKuezXwIwHyA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Tue,  8 Dec 2026 14:36:25 +0000
Message-ID: <20261208143729.732005-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/gpio/gpiolib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 972d1efd36af..c4462d9eed4a 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3921,7 +3921,8 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	    (void *)array_info == desc_array + array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
-- 
2.56.1.987.g2ec0ab4260-goog

