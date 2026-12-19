Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688422;
	b=h/LgACRU9ZJNhcHdwXWPO/IIB+lh4mApvkpKU/jbg6TRsxffV9XZdsbEbS0X9lzfNhor
	 QJ/iLWwwyZMzYOCm8JpD/LmYmTg0aVJHrr3jVqWBoODIMhNEDjh77xA1fAPUbAOm3CLpq
	 q8lwTARUE1pI+5FGIhc4zH8McP/k1OjsjAM9DuTJ+JNdqFm73rNaKNRx+6aSDqLFPY1kk
	 Xd9deB6tEk3w+Owucc8w3rqQr5QW7MqeIUrkM65k+i1WdSsfrzHyx8nDnS8a6H2lB8ITn
	 2SnJ6n9TZSR9vBpUJkzFpqKfRXW99Artg/ezbMEWNbCaYk0jekDZ0dAEzd2WdT2r7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688422;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cXY5aJHMUiGdXQBbZgQRRRmLPbiu1R7wwP7Xz9rlosY=;
	b=XrTqf/LvgquD5pF2OfbyoGucUkYosRGNg6rTKPUrpLIwwAIG/GVkgOw3WmaaZZ0YU8Om
	 DcWwaTuSxQHIr6QgH31acXlZzJ4kaA8hOOOp9VfrM7mpk5L35zBZ8ZD/Muv0cIrn1R5YI
	 0QUUQpl3IX8AP5ep5aa2rlipjw92fP91yQc98CBRaSKx8L07fO88LhiD8/H8Yc91me+vv
	 w0gf5FKZJg4WS9tVpl6viZgQxDjHIdo5WVHVMXIESbmTAPUemWx2wu1DSysvvuaeo3ShZ
	 +9WneU0YPinRluS8Dvq/kpN7dY+OReO8GWigfdzVNfAywpXXuNWpsOaaZkVzq6LROqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V4veTZeZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D0A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V4veTZeZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC041F000D9;
	Sat, 19 Dec 2026 13:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688422;
	bh=cXY5aJHMUiGdXQBbZgQRRRmLPbiu1R7wwP7Xz9rlosY=;
	h=Subject:To:Cc:From:Date;
	b=V4veTZeZPsphPgMrqyaYjoRrsuSCW+lETUWoGuyTykuoTaBbUqMThsUbwbpKTmWxX
	 Fmh/SwyLC5brj4+lwxuoFRibrRfP/wUbb6GwaiSMss+y4FN92K+91elbrbujpYr/Z2
	 7FwzeyD1z7HKK54/n90H7nJvz4U9i6zwrOUT+dIQ=
Subject: FAILED: patch "[PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names" failed to apply to 6.1-stable tree
To: bvanassche@acm.org,linux@roeck-us.net,tmaimon77@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:42:09 +0100
Message-ID: <2026121909-driver-geologist-7ec3@gregkh>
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
git cherry-pick -x d6353831588bdc225e0657a2c7b39e540c36dfa1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121909-driver-geologist-7ec3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d6353831588bdc225e0657a2c7b39e540c36dfa1 Mon Sep 17 00:00:00 2001
From: Bart Van Assche <bvanassche@acm.org>
Date: Mon, 14 Dec 2026 14:33:42 -0800
Subject: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index f41fe7587f81..c8686bbd10f2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	}
 
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret)

