Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688415;
	b=NCDFOQsvgI2hhZvWNe13pjC9v03axB6iZ+T77EjgD4uGsKpj/GgdWKbJDO2QZx3jEffG
	 j44JLMM6OB/O/mO+0WWYprWhgWEIOtxlOY195xev/YVo6r8NFiruGs1ePaxJGgYdxpbPi
	 1/SdvcyFNeb6pImyXOnUGBzTUevfJ/515BOtbHazARgFL5qVu7Nm1sjKYDAvEhBi3X1RZ
	 WywtE6u6Tb+GIe4772TXdaSx0CYClC0msUtYJnxuixgFJRDHabt7wZrlmX4kShpZS+JGe
	 jSrVlT462PWh9+szsPj/0ZP8/roP0yf5TifpzvCAUIPv9gAPQ/SFDWKZShuaAyZJQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688415;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TEQ3jCOPlOe6MWlNIgmDhOeeR2D+b7/S1I9jFou4hHA=;
	b=hDfIV17TthgxqPX243XSbp8VqR8TIiQ8YpmL/7KuAroLPT45e8yCLETKSPvmbQLqaFHA
	 T8flbhBUHAPomzCQhosn4El/a7KaFJdzziVEZivNaTjKXM1mYeBmCLOHMKJvabWpSIQRe
	 3rktLtQsAKURkYRTY098FrX5CAhydVatAmY/9Af9murGgMZ5IhXAtlX3mg46pkeYdmJ9v
	 9OYIPs6dTStQR+bE8pZvLQACTHQiw9UsDwxrUKLGSkuQdYcntS0/NnbOCoZqHbiSPQ1np
	 mTsUXmAFjbUc4olvruQdt+ndFDdUzLRtimKcMV98qEN6uTK8eyXhT/SvbPXJE3cVDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NA5Z8bvZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0E3606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NA5Z8bvZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4711F000DA;
	Sat, 19 Dec 2026 13:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688414;
	bh=TEQ3jCOPlOe6MWlNIgmDhOeeR2D+b7/S1I9jFou4hHA=;
	h=Subject:To:Cc:From:Date;
	b=NA5Z8bvZSeIBWHUy2qg7t/E/HgKHNYoDwNUgxGtRh0pe8ppyRYj9fe5lLsIwo5POB
	 0Ij7L/twyr6JFcXms/cmeqMafANi+glf1y9Gtr6SxzyOAMXaALQLFCrRy8fmEHlzfx
	 mq/7Rt0Do4+q381tvHYCBNJoeceKyH07QnmOs83I=
Subject: FAILED: patch "[PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names" failed to apply to 6.12-stable tree
To: bvanassche@acm.org,linux@roeck-us.net,tmaimon77@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:41:43 +0100
Message-ID: <2026121943-gumming-crease-ea57@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x d6353831588bdc225e0657a2c7b39e540c36dfa1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121943-gumming-crease-ea57@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

