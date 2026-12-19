Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708725;
	b=RUetQQP6Re/M055x/t8UV2kYxnb2lz1xL0zWm7AQn1uEtdWe7sUB43U3zH2ISpVzUycW
	 fl/HQOdQSOHKJnMfJ1jlio8G6/eCXKET/XfT3d7iUyHkZ2lE09d69ctIncL9M328qiRaO
	 pjLHpjSy4FovOaXPJx/TBUQwN9aPirj+0NjkKv1jcTe5jZogQd3fS2fT58wUqVrPjsEBk
	 lVGuwFq8CJQOd2Rp/1Re3JaPyjgb+M9KaeUyk6Vjk7TDFvRPGrTu9WZ54E3pcS6czgQ9D
	 pK5Trh77vZvKKW29DxRJ3w0LsKEsoS5F5a7cTnvg1ZnnRq62xKnprJjmVP9iWa2vCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hQk/ryXtaXIpskNOnepk8xs3qmcJaP8NxuNDR4jKAWM=;
	b=lgbZMzGrsMjfzRVyK6vDJa/uWN2WD8EdpThREAiMP0IXB/3gLRgxEQFaZde3zg9jxWov
	 OulISUrYZ7n5B7T4VmEKjPG6a5ETgFR3aFIkFtIuN6e7t6vgFw8/lwkfGj5Iiv1Sm9INd
	 RHhFoPDY7AoGwJc7lGyQSK8ixRX0/xK7rFJs2ssgT7JLa/ObQvsTT12YcmMAOgaALumhg
	 TUYtm8EKDt6yWt/oCS0wQWVXiZw/jLJ8t06mp1BiyCkwdaw5SQvAJF7mla0i7QmXG9wU1
	 kYv1vZB2m4Jhbj/UyE/LtOzvbLzqnPTLVjg3MaIwwxmisuLPYjcVVT/a1keSkUXGAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7uG81qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA88B606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7uG81qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD73A1F000D9;
	Sat, 19 Dec 2026 19:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708725;
	bh=hQk/ryXtaXIpskNOnepk8xs3qmcJaP8NxuNDR4jKAWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A7uG81qrdq9R60HCIwuXCXg5YZhpmeqrRhgD9NTJWnB/MwaF8dA+wzuJKxcPb/mP1
	 wZG5FyNPfW/mMfYXq0WYGhs1Yyy6xvx8EPmf/1QUhdLwbf4+kxgiHMAreMzR/QyWLv
	 kxLdaEWxM2UelGRYtpGa1YbCCaYl25O4Au6zOIOktoJEFkBIpYmrEgqCleUc9JQgxY
	 M+u40CfpFq5n2l/Cn9vHurSr3sKDJUOs5BC0jEF3XtXf47foGntGC5frNMYU77/NWQ
	 wxXMw6bO0Wjeeqt7pB+CHOe87Jf/bB1gRXlXHnjazVNDSgI1hx9KLHIaa8K6KoD86p
	 BSs4xqXH/A/Jg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Sat, 19 Dec 2026 14:32:03 -0500
Message-ID: <20261219193151.1572250-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121930-clay-confess-e109@gregkh>
References: <2026121930-clay-confess-e109@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 90c87ac3faf17ce336bc6cde1da63409877113a3 ]

gpiod_set_array_value_complex() passes the caller's value_bitmap
directly to gpiochip_set_multiple() whenever array_size <=
array_info->size.  When the GPIO chip spans more unsigned long words
than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
read past the end of value_bitmap.

Extract the fastpath validation into a shared
gpio_array_fastpath_valid() helper that checks all five conditions,
including BITS_TO_LONGS(array_info->gdev->ngpio) <=
BITS_TO_LONGS(array_size), and use it in both
gpiod_get_array_value_complex() and gpiod_set_array_value_complex().

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0725
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-6-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for the missing gpio_device_chip_cmp() and the setter's local gdev variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 46 ++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8bd75dea223d8..6903cca2af493 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2899,6 +2899,33 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 	return -EIO;
 }
 
+/*
+ * Validate array_info against desc_array and its size.
+ * It should immediately follow desc_array if both
+ * have been obtained from the same gpiod_get_array() call.
+ */
+static bool gpio_array_fastpath_valid(unsigned int array_size,
+				      struct gpio_desc **desc_array,
+				      struct gpio_array *array_info)
+{
+	if (!array_info)
+		return false;
+
+	if (array_info->desc != desc_array)
+		return false;
+
+	if (array_size > array_info->size)
+		return false;
+
+	if ((void *)array_info != desc_array + array_info->size)
+		return false;
+
+	if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
+		return false;
+
+	return true;
+}
+
 int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 				  unsigned int array_size,
 				  struct gpio_desc **desc_array,
@@ -2908,15 +2935,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	struct gpio_chip *gc;
 	int ret, i = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
@@ -3219,14 +3238,7 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 	struct gpio_chip *gc;
 	int i = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		struct gpio_device *gdev = array_info->gdev;
 
 		if (!can_sleep)
-- 
2.53.0

