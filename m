Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999604;
	b=CkpMyWTU3hvqA1B9gWwQvY06hU4I8Ma2M8wWZHsDVcOHjS35PMh8S8t7w/XrHMCYefob
	 OtsgL2p0h5C9877qAdhPW4BXwFhwnSK9BOkY3Jsz7DOLveRBzgPiJ4NlD7CbP6eC+Hgj6
	 aVtDr6YjvkjUx57Od/rxtjl+BWEPg35T+ALvDfHwS48wCG84+KcSWdlI3CnMJ4upRTL+1
	 xad3phG9g3j44K969yTtprWR86bJ/BSP69J1AOuKC3OKA2syts5CnEf8X3IDOfFblxhrc
	 52Qblay967aFNhpdU9XEIfMPdYj4T2H4wfwZ2xSO4SB7tf2NQdDk+UqI9kCDO3fMcqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XnSMtZWVotE+hBY17zOTN/vr5ejTf5MtmwVQ7cOeUgE=;
	b=K5wNwp16lxlIwobvrT/E9Id6eeRWDRHJd+hqR2YsnGQ4t5wLHxU0AdTQpZNy3RwBJL7c
	 LgdZ1pYWy4GOG+LhrKNnIZMSq82lpN7DxoyAG+Nme/PWQqlbXanKxJmMyG0RXwqUo2G+9
	 PllPdRa1UrQXmUXTG96yhe2CJ0Q55FaNBHFb/LTt/EhwHfKlnByZG+Lt55PorIu6DWze8
	 /kOJ8Gd61WHA0zcsO7qIbB72c1kdKuBld4y7wnxSCuOxuaRj9l0GZUuMUrhI+6s9TtK7K
	 /Rj24GXgqFhZMEI79RvwnO76ncAUCC0oPKGfnIk1QfZ2nFa+rkplsE4vMCNb9lL7yvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwmPoNdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C80606A31A;
	Fri, 11 Dec 2026 14:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwmPoNdq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796999604;
	b=iTUuqcf6ZDOIhct0PP32eMGXL2vAkg7PvKzV9orsLzyxyAwLqCkt1FYix10uEg9M0igh
	 PJE+dhN/cq5qmE1L6cSsVmtAr7z0IXzBPgBBHApM6IpQI+V7dcNq2Bn4MhUoT4IbcSQvA
	 mL5z1y/s+lp76cck2whtBno6lbzJACaCAbaCq3SumFVf15s65jLgVrXp9BHvYpPV2oKOi
	 u67jrVd6Vygwd1yywJ5RtxxPnXNRHl8NNuR6GZU5ZH2svD8YB8U5YdcAdH1wj9NR4a7DL
	 ucG040PE9jbBjzAHsA26Hqu0Uk8teGEFcjkkgPKZyBD4ectwTSg1VvSXQlx5qDLOyUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796999604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XnSMtZWVotE+hBY17zOTN/vr5ejTf5MtmwVQ7cOeUgE=;
	b=EZBF4F8UXNpEAZgmiiqDxMjddXPUfTgT3x/90Yubd6ySp6IbXqcUyx3Mh2nui1zZiAid
	 tsICCWxM1aO/mLpx4D1c92thH4HE1MYl8+8KwdXo7dPzQfuCRxueb473CVSDp29bpri3l
	 QwXAeg4V2d48zTkgSxj7mizDlM4abBvNFlXFBuPqotlTnPNpd5320dYaJS2xtdQ+9RgQC
	 MLM3Kv/6Ir/kWusVNs+rq8HvBmwUgnbWuvw62PtikUoSSyGILchnLv942lSFNckbQHMmA
	 T76DV/8OddPQAFOiZ84SlYXYLCB+NsqlfnQrR2kqe7NyNiDm0OeOfZVh4xAJHDxhWHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBF4A1F01563;
	Fri, 11 Dec 2026 14:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999604;
	bh=XnSMtZWVotE+hBY17zOTN/vr5ejTf5MtmwVQ7cOeUgE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FwmPoNdq+kFOXil9inqaocIMl96STlMkS1251kKhlON6vn8rQJPF3xbAjiiXE1H+/
	 bhyUJOmpmOPhoYpgClZWz5Cd4OkZ5x82KMkXghM6YkmkWVtH7sRMQ8X5Fix9OaU7Q3
	 LYQrMwCpAKB2ecw688R/QngKe6rGRe9NwgjA7mLVn/bxnaXIb1h7+TdE0+mupM2mlS
	 V5QMGjdJWFFMBlhXOVqqBUKsEMwcZHHFbk4D9Mr831IN9xEBW8+G4wZQUSvwfoyZw/
	 DTl/Sjo+2Rz6Pcvdm+EJa+FUtcIgrKWfi+gOIOkHLMvoWllItX71ER6j07QEI30Lg4
	 yr5SNttMAIZjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40C4D52846;
	Fri, 11 Dec 2026 14:33:23 +0000 (UTC)
From: Timur Mirzoev via B4 Relay <devnull+timurholcim.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 18:33:23 +0400
Subject: [PATCH v2] pinctrl: intel: Request the IRQ after registering the
 GPIO chip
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
Message-Id: <20261211-pinctrl-intel-mask-before-irq-v2-1-e5bce16d4c98@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr2K6dgwtQqMr72FYtHWQUSg4rURDu
 LutXsDl+//n5S8iIBMGcdwsgnGmQKNPoLYb4Trjrwh0SSxUoWqppISJvIvcA/mIPQwm3MFiO3I
 a8gMutdZGF7osVCWSY2Js6fX1n5sfh6e9oYtZmhfWBATLxrsuR0kYkXPRUYgjv7/PZpkF/56YJ
 Ugoa1XudVu11cGeroOhfufGQTTrun4AenPh/fUAAAA=
X-Change-ID: 20261211-pinctrl-intel-mask-before-irq-d677a7073025
To: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org, stable@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Timur Mirzoev <timurholcim@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796999602; l=4401;
 i=timurholcim@gmail.com; s=20261211; h=from:subject:message-id;
 bh=2PI+vr+LZkZx+tjcnZUr9BtoxkQnnN0edLebQYEykX8=;
 b=dIzRfm02hPlz28fWbxZClTgg0b1WOZFDZrsLj8KvKLoUHgB2E3zqzCp8DQClnGKcpa/uPkLKK
 1sadGOgCpZHDCo2kCcqCzV2agje4UzLV3hR/ZbY2Kxx4GgSzw18hOc5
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

Request the parent interrupt after the GPIO chip is registered. By
then the IRQ domain exists and ->init_hw() has masked and cleared all
pad interrupts, so stale ones from firmware are gone and any enabled
later are dispatched to the right IRQ. With devm, the interrupt is now
also released before the GPIO chip and its IRQ domain on unbind.

This was tested only on the Meteor Lake machine above. The change
does not add or remove any register writes, it only moves the
request_irq() call, so the other platforms using this driver see the
same initialization sequence.

Tested with a boot-time kprobe on generic_handle_domain_irq():
- without this patch, every boot had 19-95 calls with a NULL domain
  (hwirq 130) during pinctrl probe;
- with this patch there were none, in 1 idle reboot and 1 warm reboot
  after 10 minutes of dGPU load, and there were no hangs. The touchpad
  also works after an s2idle suspend/resume cycle.

Fixes: 193b40c8258f ("pinctrl: intel: Add support for multiple GPIO chips sharing the interrupt")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com/
Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Timur Mirzoev <timurholcim@gmail.com>
---
Changes in v2:
- Request the IRQ after registering the GPIO chip instead of masking the
  pad interrupts before requesting it (Andy)
- Link to v1: https://patch.msgid.link/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
---
 drivers/pinctrl/intel/pinctrl-intel.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 51a86975909c..c27a2086a659 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1406,16 +1406,6 @@ static int intel_gpio_probe(struct intel_pinctrl *pctrl, int irq)
 	pctrl->chip.add_pin_ranges = intel_gpio_add_pin_ranges;
 	pctrl->irq = irq;
 
-	/*
-	 * On some platforms several GPIO controllers share the same interrupt
-	 * line.
-	 */
-	ret = devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
-			       IRQF_SHARED | IRQF_NO_THREAD,
-			       dev_name(pctrl->dev), pctrl);
-	if (ret)
-		return ret;
-
 	/* Setup IRQ chip */
 	girq = &pctrl->chip.irq;
 	gpio_irq_chip_set_chip(girq, &intel_gpio_irq_chip);
@@ -1430,7 +1420,17 @@ static int intel_gpio_probe(struct intel_pinctrl *pctrl, int irq)
 	if (ret)
 		return dev_err_probe(pctrl->dev, ret, "failed to register gpiochip\n");
 
-	return 0;
+	/*
+	 * Request the interrupt only now, when the IRQ domain exists and
+	 * ->init_hw() has masked and cleared any pad interrupts left enabled
+	 * by firmware.
+	 *
+	 * On some platforms several GPIO controllers share the same interrupt
+	 * line.
+	 */
+	return devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
+				IRQF_SHARED | IRQF_NO_THREAD,
+				dev_name(pctrl->dev), pctrl);
 }
 
 static int intel_pinctrl_add_padgroups_by_gpps(struct intel_pinctrl *pctrl,

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-pinctrl-intel-mask-before-irq-d677a7073025

Best regards,
--  
Timur Mirzoev <timurholcim@gmail.com>


