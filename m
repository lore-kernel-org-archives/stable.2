Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180148;
	b=Sl74G/+skOEcSS8obYvzWRTJoAErea8j/ESkSed5jtUt9FZlzDa3sV7BZpInQ4Y7ldMX
	 5EYxDKAYcWW8QignHCuZwcHo1nLMEE4CUcT715JUIz7TjwTHGBwI/E5DK3phQzJ85EvHi
	 fABWkjzdnXLHXjHdarWFLXqzi+W5l0kS0U6JD58+W9rpphKTIEA5G5jxep8oUOdOkp44M
	 7ve3yGnIj/BofndcaA2wIFYwj31fjRY4zONRzcpARK4xEIF9V6PngkqUJJJOtmj3jVloL
	 CPbZRZCkAIbcw4YkrwXQ4qWSYCWIrqhVfTlawx+8WUMNM/cx9myLTdc1s3ocXvoieWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PAH7di4e6mtqHlGSC4A4os3x8G0qcijNf4xNJOCOOQs=;
	b=4I64ANfSsypNfPCvzyjBdk1s44XuvvX2HjuHbRwoP2g20sPHtvFAxm/paXQ7R+ke76hC
	 gGYeqEcJ41RAF+R1WB5eqwNuTwoO7pgGTzigVJBhZkC0GD81IuyCKsVhwsUNo54389sXM
	 W84etg+vDinvw8RasXp0ZvuWTNv+qJSqeks9ABm6bwvc3FExmjDXMP+oIUcvB3tXnVkbC
	 MsqtRtUEp2rpJmk1rjW7/qT1zx6YZ6+HBtA/om/u+z1A8h66Wywce2MyrvJQy1rgFpVUx
	 dA3ILMVhR2QtoF+rFBgB1oNMB7U9cIXqac+BpapSRqOE0mp7HyhCn529t5SybfNo7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSqB5P9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF82F606A32F;
	Sun, 13 Dec 2026 16:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSqB5P9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C0F1F01563;
	Sun, 13 Dec 2026 16:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180148;
	bh=PAH7di4e6mtqHlGSC4A4os3x8G0qcijNf4xNJOCOOQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CSqB5P9sFD4t9LsfL6DgzKU9+LbOyeBB2syvy8eB4O692iJM1OwNYrr/BXW2MKmoh
	 lHrTtr4mmQo6UsypqIgLagJ5f8D1BW8HQJ87XbCecg9jWlykfAol0I8FZQwP2+m0T0
	 yl6xRtvqQiMRWRTTrLc1l4MZX3EGm3LyV2mk94goHjsG8fr3CAIAgJc9le2xjwlXfo
	 TJVoInNsn1/cDg4n2JfL6fLzvBHqVAPlBiYyqt693hPpIbpNdbHhD0Gr4FMy66+8zQ
	 utnx29S3f64rGPoO87cIvJcerz1a8Iv5a636S0RjdCRaVT+63+6+VzJPenuSiS5U0L
	 gDMidXCJkLp/A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Sun, 13 Dec 2026 16:40:32 +0000
Message-ID: <20261213164134.3360665-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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

Extract the fastpath validation into a shared
gpio_array_fastpath_valid() helper that checks all five conditions,
including BITS_TO_LONGS(array_info->gdev->ngpio) <=
BITS_TO_LONGS(array_size), and use it in both
gpiod_get_array_value_complex() and gpiod_set_array_value_complex().

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0725
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Extract fastpath validation into a shared gpio_array_fastpath_valid()
   helper used by both gpiod_get_array_value_complex() and
   gpiod_set_array_value_complex(), as suggested by Bartosz Golaszewski

 drivers/gpio/gpiolib.c | 46 ++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 972d1efd36af..c05a9e9b8d84 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3565,6 +3565,33 @@ static bool gpio_device_chip_cmp(struct gpio_device *gdev, struct gpio_chip *gc)
 	return gc == srcu_dereference(gdev->chip, &gdev->srcu);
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
@@ -3574,15 +3601,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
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
 
@@ -3914,14 +3933,7 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 	struct gpio_chip *gc;
 	int i = 0, ret = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
-- 
2.56.1.987.g2ec0ab4260-goog

