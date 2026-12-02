Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221107;
	b=RIg60tiQLulTv/LYo59dAYwUwPfTPfpm48HY044r3VoOjOBftGhxBpKFOf5z+uuse8OG
	 Kyz8YxlE8kbml7bxKkKUamrkP+rF2AYvaynC0Lih2Hvo/5XwrYMWQJAoBcHf0ytAr53bj
	 YPCjSuPx4MPeQHS3ptYs5gIJpBN/NMp48Z2y103TRDMUD6cmulXWqSOy+12jT0NrkdhgV
	 JvfLIqNI1M598+duwKSBrc9/nxOk+sUkSz4SUkdj4IehAnpYrTBuZQOGDBItkibtsLAoy
	 81QHJupFQ9Ig8B8txftwwAzlaJdu2NJfrNnACEkhf+lt/4ojApKuEgLY8Vzznkv4pnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221107;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kNPDvo2FgypHDHMzxYJ2rjSLwqCkv2apNPeSG40EuB8=;
	b=w9wR7glumRlmYrstI19XLlJxgEa/AsCqUe8V2lT6TKVnTzAIU4lgu7ShSOHewhZIsCTH
	 5yzVxxCgw1N3lX3apYgmUQfRaBI+486A2zguVfW3pSVSe4F7cUBP9LRP8t1C9KB2lGX/z
	 l4A4YvQEI/+v/1zGFSqAKAbzMpjyo+j4pljaOFJ2EKFdwnyJbt0YZzJfsKo9znsAVnc4n
	 1Ui+hc3ooRcTriYErn/RWTqk5k5AJ8VCzwvjyoxytGqu493VQmir7va5A1JEyWX2Ry+va
	 xW6aVjduHmPXd1APkH17STzvkYQePQ0ZMvepspF4DMsGea/JkFTaxjnqF+Ski0NIFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgApk5+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29BC606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hgApk5+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6B871F00929;
	Wed,  2 Dec 2026 14:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221107;
	bh=kNPDvo2FgypHDHMzxYJ2rjSLwqCkv2apNPeSG40EuB8=;
	h=Subject:To:Cc:From:Date;
	b=hgApk5+luqdJgl9j4KdyQJfz7RiX8JAnfoHMbnYY6+S83eE2PP5PNXcGHPgF48D+Q
	 aKEsR3WulOQYPie/GwhNzJin2zMMvQBLgiY2b17ZociqNWsbs4oXRu5lxkBgGc/pKG
	 m930HgZU+yOSyzJDCwE1yR0p9eBmLBxvKItfUUJ0=
Subject: FAILED: patch "[PATCH] gpiolib: don't overwrite the entire flags field in" failed to apply to 6.18-stable tree
To: bartosz.golaszewski@oss.qualcomm.com,warthog618@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:06:34 +0100
Message-ID: <2026120234-vividness-simplify-5093@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 63d7aedf6add8a24415af4c010588f63fa7296ab
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120234-vividness-simplify-5093@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 63d7aedf6add8a24415af4c010588f63fa7296ab Mon Sep 17 00:00:00 2001
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 10 Nov 2026 14:47:04 +0100
Subject: [PATCH] gpiolib: don't overwrite the entire flags field in
 gpiod_free_commit()

Use set_mask_bits() to clear all request-related flags in one go
instead of risking racing with concurrent users and overwriting any
changes they could have done between READ_ONCE() and WRITE_ONCE().

Cc: stable@vger.kernel.org
Fixes: 35b545332b80 ("gpio: remove gpio_lock")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-4-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index dc0f21f1fd3e..a26ea4bfb99f 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2710,24 +2710,23 @@ void gpiod_free_commit(struct gpio_desc *desc)
 #ifdef CONFIG_GPIO_CDEV
 		WRITE_ONCE(desc->debounce_period_us, 0);
 #endif
-
-		clear_bit(GPIOD_FLAG_ACTIVE_LOW, &flags);
-		clear_bit(GPIOD_FLAG_REQUESTED, &flags);
-		clear_bit(GPIOD_FLAG_OPEN_DRAIN, &flags);
-		clear_bit(GPIOD_FLAG_OPEN_SOURCE, &flags);
-		clear_bit(GPIOD_FLAG_PULL_UP, &flags);
-		clear_bit(GPIOD_FLAG_PULL_DOWN, &flags);
-		clear_bit(GPIOD_FLAG_BIAS_DISABLE, &flags);
-		clear_bit(GPIOD_FLAG_EDGE_RISING, &flags);
-		clear_bit(GPIOD_FLAG_EDGE_FALLING, &flags);
-		clear_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &flags);
-		clear_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &flags);
-		clear_bit(GPIOD_FLAG_IS_HOGGED, &flags);
 #ifdef CONFIG_OF_DYNAMIC
 		WRITE_ONCE(desc->hog, NULL);
 #endif
 		desc_set_label(desc, NULL);
-		WRITE_ONCE(desc->flags, flags);
+		set_mask_bits(&desc->flags,
+			      BIT(GPIOD_FLAG_ACTIVE_LOW) |
+			      BIT(GPIOD_FLAG_REQUESTED) |
+			      BIT(GPIOD_FLAG_OPEN_DRAIN) |
+			      BIT(GPIOD_FLAG_OPEN_SOURCE) |
+			      BIT(GPIOD_FLAG_PULL_UP) |
+			      BIT(GPIOD_FLAG_PULL_DOWN) |
+			      BIT(GPIOD_FLAG_BIAS_DISABLE) |
+			      BIT(GPIOD_FLAG_EDGE_RISING) |
+			      BIT(GPIOD_FLAG_EDGE_FALLING) |
+			      BIT(GPIOD_FLAG_EVENT_CLOCK_REALTIME) |
+			      BIT(GPIOD_FLAG_EVENT_CLOCK_HTE) |
+			      BIT(GPIOD_FLAG_IS_HOGGED), 0);
 		gpiod_line_state_notify(desc, GPIO_V2_LINE_CHANGED_RELEASED);
 	}
 }

