Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006404;
	b=5JHOZz5ttJEIRIUUbUfci+PYITHrJYx10/XiomsRyHUXaOLp3U/i72BCGNrvH2sSSYe4
	 w+TWwF8QdN7E2yPi9jtBD2LPxztOrrryJLQZi9IAb4j9JFfJfTZ0c81AFBKECWK65hflK
	 ggRREOfXe0U+byYz/2hKSzESCTXNBRe4I3BRhuwzCKudQhJ0eVaa9O55RX0tmiWfJm41c
	 5nPKEvYYC2wOh2OfZIATmAcXC0Uel7ySNQj1DnaIVQCy63JkJoOdlkiL4LLa72PFe8Ewt
	 o/A1+27LD8V+l6MooXp0CNRLWQk82BvpDpsM05qJs3+qX1axtyGvOPmnsSS3MFwxRZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y63rRQtxEUsGXlMUQpOw+G1sVx2cvb/U2qKDqggMMrc=;
	b=v4Kp/zaVNLjC274TM4L+IjpZ7WJEZgGAvs4O6Y5L5a1eNxI0RkSh/CPE3x70wJw8piuX
	 JZWU1bBJF7k3Ncv6oKg4UuRMWomcVV8PmDwFN3GWcR6b8QYyWhV8qdHhr3g21DJcgtJXt
	 iQqd6EHVlWpyjihH89di9Xb/a3loX3Z3AlxSJLnxDVgNVR1tBAT3pU5XbJCNmQ2YQsMtB
	 Jp68YfxovHHGcNauKnwM75zRoexl4vOgAj2bNpMWxbn4ARMCbmVwIFfSumX4KyOkBrzLG
	 5PJEVhLBUwcvXUeM7q9buB++y6Ao2tujA9c1SGy4ln8Xns93j/qYpMv9O19NwQZ743Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH+ABjBR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885C0606A31A;
	Fri, 11 Dec 2026 16:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH+ABjBR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797006404;
	b=0zyR8ojLlcj/jGoj+FvGyQEe7vLTjVOrBYPcIEFZUea7G1DTRGyE79cXL73lBeloXa9A
	 2o0HY/BYl3ikGv++07iAgkl2vA1WmvEiPVEG9hxJvHnfbf1fcye6VOQBUDyOnq6CnC7d7
	 +tfCsA051IcsnN2Gw89DU2QbAfhUx8FkBikm2UxWYwmZW2rwfl8dviPqHPqZMrXqOzy9m
	 zVGxexW4mOiyF1w4Dsu9oUkZbAG7SsMz+dwySPAzg7pd40ISyWQTpCnEvkItWQWOXNIY1
	 KIo57Nn4iiHmhwinsvLeKSReIrk5tYyj+13xzCQfrQa0qvKH2UvoM0VMzs7AGnvwz7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797006404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y63rRQtxEUsGXlMUQpOw+G1sVx2cvb/U2qKDqggMMrc=;
	b=ZeyW0XZCoDfkDUvnI/OxtIr0Twz42J6+Wn03KYrisZdB44OOWTdnWwY66Sd9d4XdPR5Y
	 nWtG1V02uyHNx2FIw0jorK/CEXcOT1DNc2teUcAV2NftfVrofBep+dyX9s0e+Gq0iviET
	 JldUHLIqYeqHlvLp3tkvtlMNbFAVXZHmEmN5hv/SBzTVLd8Mt4ahzwzUui6JQUjyvtvlw
	 qEaaLL14EHm3n1e4GcgnLZqqX1U/cmEKRt72XMOckN5viy8O/4EidYExWJVHqHvTABr8d
	 K3MgvxGlHvVtXyDdAQvp4WyuWCt901d2KCrtp0IW+uA0OxcGCs0ZV1lajlMn4YZ1i7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 901931F01563;
	Fri, 11 Dec 2026 16:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006404;
	bh=Y63rRQtxEUsGXlMUQpOw+G1sVx2cvb/U2qKDqggMMrc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mH+ABjBRkum6yB7YW06j/3myLv8pv2+hr/QKN9QxzklSRRWmw9YJ+VKjkg8tpdqbM
	 9o06TYJNTwMqgSmfWn8SyETJNhEHF6nLe4EJc5O8Rmnaz5gW6thMrwd3VaqLMWC6rH
	 jKrZlmgOkUEalfGGeI437q5Qc/piif9fA3DCsNaa4gjYiGbWXu+PJh4tXGClDKUopB
	 v+Jph2Yk159CylwY+w208kpehj1w14UUfpl2dm7Fjj+fzqzgmTqDiAqj5xSrDA/Dvr
	 Uk4Ax7OCw+MyEKeyxXOImMZo5mo33NqGj9AyWVAU6SC4STNFO3vE3P8rDuxJvMglT1
	 5z9U+pR9f/HCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E22AB528EE;
	Fri, 11 Dec 2026 16:26:42 +0000 (UTC)
From: Timur Mirzoev via B4 Relay <devnull+timurholcim.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 20:26:43 +0400
Subject: [PATCH v3] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-pinctrl-intel-mask-before-irq-v3-1-5646c7f70ed7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOQW6DMBAF0KsgrzsRNgGHrnqPqgvbDDApmHTso
 kQRd49NNlm2yz/z9fTvIiATBvFe3AXjSoEWn0L1Vgg3Gj8gUJeyUKVqpJISLuRd5AnIR5xgNuE
 bLPYLpyL/QNdobXSpq1LVIhkXxp6uu//59czh157RxYzmhjUBwbLxbsynBEbk/BgpxIVv+7JVZ
 uCvI1YJEqpGVUfd133d2o9hNjQd3DKLPGJV/9JU0rC2DmXTHV17etW2bXsAve5zJEMBAAA=
X-Change-ID: 20261211-pinctrl-intel-mask-before-irq-d677a7073025
To: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Mika Westerberg <westeri@kernel.org>, stable@vger.kernel.org, 
 Timur Mirzoev <timurholcim@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797006402; l=5422;
 i=timurholcim@gmail.com; s=20261211; h=from:subject:message-id;
 bh=uiQ7s8dxy4ze/kZSTc9s9Akl6NHyJNyPcgXMwxjNBPs=;
 b=kTGh4A6hi6CgJaJIEQie5TVaYrDBhRoTkF9Yed2SP1AiKUyvb3dR+IRoRWeJcH3IBzcZ7dcB1
 90o4kulOfIiBt+4oGLuNg+323VfmOmHAY+J8wUoQ5t/Hh3eoMrbAj+4
X-Developer-Key: i=timurholcim@gmail.com; a=ed25519;
 pk=gwN1Rn+GF0XWqIwkjtdnWS5YIroip4aJECAxsgTNQhU=
X-Endpoint-Received: by B4 Relay for timurholcim@gmail.com/20261211 with
 auth_id=1833
X-Original-From: Timur Mirzoev <timurholcim@gmail.com>
Reply-To: timurholcim@gmail.com
Content-Transfer-Encoding: 7bit

From: Timur Mirzoev <timurholcim@gmail.com>

intel_gpio_probe() requests the parent interrupt before it registers
the GPIO chip. The GPIO IRQ domain is created, and the pad interrupts
are masked and cleared by intel_gpio_irq_init_hw(), only when the chip
is registered. If firmware leaves a pad interrupt enabled and pending,
the parent interrupt fires in this window and intel_gpio_irq() calls
generic_handle_domain_irq() with gc->irq.domain still NULL. The hwirq
is then resolved in the default (x86 vector) domain and the interrupt
is delivered to an unrelated Linux IRQ with the same number, while the
pad stays pending.

This happens on an ASUS Vivobook Pro 15 OLED N6506MJ (Meteor Lake-H,
INTC1083, BIOS N6506MJ.313) after a warm reboot: the touchpad pad
(hwirq 130) is left enabled and pending and gets delivered to IRQ 130,
an NVMe queue vector. nvme_irq() returns IRQ_NONE, IRQ 14 fires about
220,000 times in 38 s, the kernel reports "irq 130: nobody cared" and
the CPU servicing IRQ 14 hits a soft lockup. With pinctrl_meteorlake
built as a module, 3 of 4 warm reboots after heavy dGPU load hung.

Mask and clear all pad interrupts before requesting the parent IRQ.
Commit e986f0e602f1 ("pinctrl: intel: fix unexpected interrupt") added
this clearing for a similar firmware issue, but from ->init_hw(), which
runs only after the interrupt has been requested. With the clearing
done in probe, the ->init_hw() callback would only repeat it, so drop
it and say in the comment why it would be too late.

This was tested only on the Meteor Lake machine above. It should be
safe for the other platforms using this driver:
intel_gpio_irq_init() already ran on all of them later in the same
probe (from the ->init_hw() callback removed here) and still runs on
every resume (from intel_pinctrl_resume_noirq()). It only writes the
GPI_IE and GPI_IS registers of this controller's own communities,
which are already mapped at this point. The GPIO chip is not
registered yet, so no consumer can have set up a GPIO interrupt that
would be lost. Other controllers sharing the parent interrupt are not
touched.

Tested with a boot-time kprobe on generic_handle_domain_irq():
- without this patch, every boot had 19-95 calls with a NULL domain
  (hwirq 130) during pinctrl probe;
- with this patch there were none, in 1 idle reboot and 1 warm reboot
  after 10 minutes of dGPU load, and there were no hangs. The touchpad
  also works after an s2idle suspend/resume cycle.

Fixes: 193b40c8258f ("pinctrl: intel: Add support for multiple GPIO chips sharing the interrupt")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com/
Signed-off-by: Timur Mirzoev <timurholcim@gmail.com>
---
Changes in v3:
- Back to masking and clearing before requesting the IRQ (v1 approach)
- Drop the now redundant ->init_hw() callback and say in the comment
  why it would be too late (Andy, Sashiko)
- Link to v2: https://patch.msgid.link/20261211-pinctrl-intel-mask-before-irq-v2-1-e5bce16d4c98@gmail.com

Changes in v2:
- Request the IRQ after registering the GPIO chip instead of masking the
  pad interrupts before requesting it (Andy)
- Link to v1: https://patch.msgid.link/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
---
 drivers/pinctrl/intel/pinctrl-intel.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 51a86975909c..ec714682ea41 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1336,19 +1336,6 @@ static void intel_gpio_irq_init(struct intel_pinctrl *pctrl)
 	}
 }
 
-static int intel_gpio_irq_init_hw(struct gpio_chip *gc)
-{
-	struct intel_pinctrl *pctrl = gpiochip_get_data(gc);
-
-	/*
-	 * Make sure the interrupt lines are in a proper state before
-	 * further configuration.
-	 */
-	intel_gpio_irq_init(pctrl);
-
-	return 0;
-}
-
 /**
  * intel_gpio_add_pin_ranges - add GPIO pin ranges for all groups in all communities
  * @gc: GPIO chip structure
@@ -1406,6 +1393,16 @@ static int intel_gpio_probe(struct intel_pinctrl *pctrl, int irq)
 	pctrl->chip.add_pin_ranges = intel_gpio_add_pin_ranges;
 	pctrl->irq = irq;
 
+	/*
+	 * Firmware may leave GPIO interrupts enabled and pending, e.g. across
+	 * a warm reboot. Mask and clear them before requesting the interrupt:
+	 * the IRQ domain does not exist until the GPIO chip is registered, so
+	 * the handler cannot dispatch them to the right IRQ yet. Doing this
+	 * from ->init_hw() would be too late, as it is only called when the
+	 * GPIO chip is registered, after the interrupt has been requested.
+	 */
+	intel_gpio_irq_init(pctrl);
+
 	/*
 	 * On some platforms several GPIO controllers share the same interrupt
 	 * line.
@@ -1424,7 +1421,6 @@ static int intel_gpio_probe(struct intel_pinctrl *pctrl, int irq)
 	girq->num_parents = 0;
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_bad_irq;
-	girq->init_hw = intel_gpio_irq_init_hw;
 
 	ret = devm_gpiochip_add_data(pctrl->dev, &pctrl->chip, pctrl);
 	if (ret)

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-pinctrl-intel-mask-before-irq-d677a7073025

Best regards,
--  
Timur Mirzoev <timurholcim@gmail.com>


