Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687495;
	b=GfjyGOZwc6mi50pM2VNFqLYbcM9Uz8lKy30j9FJfG9p3wt4RHWivzRhkdeB48FqcdMqO
	 vGU7Ix6+3cRJ7nkCd8YovTnSTVxpEnGe3HDLr6sBQorl7+Ld7ss+C7iTPCFBoRuaVKRX4
	 a7EQGiO7qWkddjNbL/GRWdHkJL2SLJzmx6EJhr7OzC+p/4v+ReyI0rnEmpqjRUIZj9kuY
	 uiecX2Z/RHpRsQtDJhDUbk0JcMMT2u6uL9Wj1s8IZIGn710Geq3oYukLm0hTMBl0It42y
	 WvYUwDOqoQaVVP5nbfvDPRU2N3A0bhHSBghNKklhgIZ0tEtJe9qVjmbdHWb7EB5GADg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687495;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c+b0coMuXBF8V+duJoaItomexYlB3HmpE89KetWYi1A=;
	b=gXzJuLvg3UJXcwyfHi5irH6ma6X0o1sEnfbb+XN70E6k94E+lDVh7rNBw6tX/F/eCQNH
	 JkVFzr5uVurBdwL+4Muk4Kuln9rYXlJEMnJ6gyxEIXU6LNWiodhKTPFBMJVlG72fcKG3m
	 3eH4uKjwnVkA3Mbl9xDjOi7FvEPPPrzpJvzK3fkoGZ0hRjNENTa/jQM1dTBoy1mPfPcV2
	 3sJ9pnuylUVAYav07lU6/X5CWzUOpfGMwduqO2ESa0NsNRCE7tK7xqAGKmPDHPB5FvaEE
	 GI4Vrmu+LWh0hqtXEzfe3sb00JzyE47U5w53un66zdq0xPhoXflwKXnoR+lL5YnZ7dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yArU3fDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFA6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yArU3fDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088DB1F000DD;
	Sat, 19 Dec 2026 13:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687494;
	bh=c+b0coMuXBF8V+duJoaItomexYlB3HmpE89KetWYi1A=;
	h=Subject:To:Cc:From:Date;
	b=yArU3fDzMsG+2UIin/ux2wKFONQWsz6xeR5iiWoudPqsvYxeQ5uwTIOpnnYG2ZVqQ
	 PDjyWcItUCtO6xRGQOFsQdNWHG3+nQseW0efrMwONquS6la0KcR3R8B50CkwSvgRz7
	 79IzKCzb4px4CH3Ve9rO8aPW8xg24hQLsI4Yr470=
Subject: FAILED: patch "[PATCH] gpiolib: Avoid undersized array bitmap in set fastpath" failed to apply to 6.1-stable tree
To: lee@kernel.org,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:33:43 +0100
Message-ID: <2026121943-elite-erased-07ed@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 90c87ac3faf17ce336bc6cde1da63409877113a3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121943-elite-erased-07ed@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 90c87ac3faf17ce336bc6cde1da63409877113a3 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Sun, 13 Dec 2026 16:40:32 +0000
Subject: [PATCH] gpiolib: Avoid undersized array bitmap in set fastpath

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

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 0bf0989e64a7..2ac8996ff009 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3566,6 +3566,33 @@ static bool gpio_device_chip_cmp(struct gpio_device *gdev, struct gpio_chip *gc)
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
@@ -3575,15 +3602,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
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
 
@@ -3915,14 +3934,7 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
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
 

