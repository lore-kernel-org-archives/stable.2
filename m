Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710485;
	b=A357BULiOD1CbEkZUJJ0+JCSQcK+x02+4e9kRT5OyojDn54JfU289J+5lyZzfX9gzec8
	 0NoCwU0n2gC3bJ0or2FO42ojW10xulmUUOcb87mQi3ngFXRD1TSUfxt0QfdPvO7Z5bUYX
	 hMwYgeNK1NkViuNir6935m+jWuCsLoIjqjd5IlfF/fKcSB1SWmM16YkWrHFTdHfqwa3/e
	 i71FMlLPQl3JeLI0+LyFjPsW1fJHxxhVBfXAXwBVHxU5NvLbZdoi7C1Ka/M/jV5KxrZFn
	 9oADwB4dE60jFJ63k+trv/6Ot8ke2hqzSKbROsQMvZF8aVBag9oo+TQ/7J/CRRoU8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h2S8k4OlS2gJKCa0IxWgFsR/1kZCevrmOhgbsu8ZJTk=;
	b=3Uckf6bd7oiQzaFIeJZD58eg8BwyUG/UFh84iLYt6bln9utghkpOxw2zK1ONaDA7SHR3
	 chkNELJxI+pNB3W7dfZromvNffCeg0N4HerYTKkv1V2mdVTAakhMfQPFgAgbKO0vON9tb
	 orlc3cf7RN0t0jPVdXNR/MfYmOLnzTxoxTURtpxMyB1AKi+V0ivHkwhqo9GkSQuWDLYf4
	 LWXdSx5mdUbmv4+wbc991G5BWnTAD5wDyxbFLrwW4Vl76pYfhxxTKHXc0vPbydcM6l6WX
	 CxYdAerJeyULStyx0oexrlnzLPx9kaUkvR+DhwlRjCtUAsM5XZgzmoQ1DHuSZzYLluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo9aI24V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE0F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo9aI24V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB501F000D9;
	Sat, 19 Dec 2026 20:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710485;
	bh=h2S8k4OlS2gJKCa0IxWgFsR/1kZCevrmOhgbsu8ZJTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qo9aI24Vh5qcEZmNgazb9HcKXDj9kFrLWRnv4MkQos1iJCxu84y5zNoqV87YArYSZ
	 OWjgc98Zg/eBWb/eBVSckff41oEs5MnsFKClZ0x+Od1uPzWuRqBJ9oQko5gZnGfWMi
	 +kYU3iYWoVzGtEvAVC5Zo0mI0/UYBJxkOvhlLHjdRydiTTXZqssvCSH99lNX5X6kJp
	 PFQkOwq5cE/KF8NWfw1KWeJE7rF70uEL5yLJyk8UDzoXSfO3OzT9VU/2DhCTjbmyi2
	 BpbcJrEnlmlGitNsMcjNyYS2JYZpSqUrdXevNk1ZovtqzlbjI6bvfhMeNZIvkUnq/G
	 ZmQm4gkFk6Scw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Sat, 19 Dec 2026 15:01:23 -0500
Message-ID: <20261219200112.1737503-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121943-elite-erased-07ed@gregkh>
References: <2026121943-elite-erased-07ed@gregkh>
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
[ sashal: Replaced array_info->gdev->ngpio with array_info->chip->ngpio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 46 ++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index aa215a872243f..0045662f8bf2d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2678,6 +2678,33 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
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
+	if (BITS_TO_LONGS(array_info->chip->ngpio) > BITS_TO_LONGS(array_size))
+		return false;
+
+	return true;
+}
+
 int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 				  unsigned int array_size,
 				  struct gpio_desc **desc_array,
@@ -2686,15 +2713,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 {
 	int ret, i = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    BITS_TO_LONGS(array_info->chip->ngpio) <= BITS_TO_LONGS(array_size) &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->chip->can_sleep);
 
@@ -2984,14 +3003,7 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 {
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
 		if (!can_sleep)
 			WARN_ON(array_info->chip->can_sleep);
 
-- 
2.53.0

