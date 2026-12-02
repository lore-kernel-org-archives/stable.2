Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221101;
	b=P95IRVfyyRSBR1DmMpaMavOyHduaHD+RMftgSzE6zUkYN9LkMyeNwiJqUvZtznbFNSRw
	 PHO/VtYtotNv5hmWHcv20sC7r5tIYkDLFwG46TYToVtCC2XhHfn9NYzwsank4pcJVXeZT
	 afZE8le44WW93+Tf0rmxnUBJd402iSpJWCge/ni2kOw73XULN8NjRMBI/HmsBkEld2Wrw
	 fxXl1ujT/qXWKmkshSA4kvfsPfpPOHoN1601p6TDMyzLGb50vgs9SWgyk4ECgDbAAWiAi
	 pX/ZK5QaGSjYIbkkslnmTXzyCOkOO0KXnBbanDfNdoS0PgNKbjg3JcNisZxD/6lbUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221101;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FMuokznK2lvvo/Io05qTof7mhDbnL+h+MxUhELa2Gs0=;
	b=IDFDOOJ8WeRjDmsSKLMjTFqmun/SHFROnM7Ype+NDJJwyGI7Uf5DiKqeqj5UbWtXos98
	 WYdmTy5zZjK4oYT2KMkEImTlZLiNu92gYP/KFL8yRDXM5YQ4DTVruNNksUOQpCoTOfRay
	 WcHFvS9nsSI2Ps556SmFkqGS4f0Rl6ojZn54himKTv9fEXKrb+xUmJyWk5Dbx0v2fxrEG
	 BMmfYiZSpTovPZaRr6ey4aR+/XlN1WF6koNWZU37OnAV2yigc97X/Bii9EqHdpYhG9JID
	 Q8EXYB6Cki7gFh356VHKJNhRNr7CpwORjIkSJk2O1S2FiHZjm050blLeXe6nqjZJscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bl2xOjlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A9F606A331
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bl2xOjlc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01BC21F000C1;
	Wed,  2 Dec 2026 14:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221100;
	bh=FMuokznK2lvvo/Io05qTof7mhDbnL+h+MxUhELa2Gs0=;
	h=Subject:To:Cc:From:Date;
	b=Bl2xOjlcWb0qYt8Rah/yZNsEwWLknxJnweYcBK4zZ+EMGJ7iVgWgODzHzR4LAh/bs
	 GjvN1/+66DQB/aX6BqZU8GuacxtPBRQrnmZreIWBtAfdchfZAuKw2xwfdY4jhslYHJ
	 v5kbO4NoeXGwR/qqWbuXHHtHkrKu9oBvawnDO/To=
Subject: FAILED: patch "[PATCH] gpiolib: don't overwrite the entire flags field in" failed to apply to 7.3-stable tree
To: bartosz.golaszewski@oss.qualcomm.com,warthog618@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:06:33 +0100
Message-ID: <2026120233-apron-masculine-33d6@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 63d7aedf6add8a24415af4c010588f63fa7296ab
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120233-apron-masculine-33d6@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

