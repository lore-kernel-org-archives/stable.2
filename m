Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977805;
	b=2ukSAnZaC3GlYZAAmd4zUSfWMobA/xRxt+tWHAx4p6buDAqnFC1SkOGGHKQfmLySJqSB
	 pDevAWcVLVvbvaG9G9nDpwjxGn3ZJW4+QIvpphYuIoWQALRlQmJdRFpmNa4feFmgcBmZG
	 ixRcd02muUDhb0jPgHkTbhzo+rfFd1YY0Umcae5+1DqUVwCGXlg2K9gLxiiGWUY3bJ82E
	 rLFtjHWpdLelCRpMXkIXVEjWMD0C/kNB0FYH2OipysSiVhAHoqKWk1PcAarW+jVDCCv54
	 X+Rwl7eVQi3r9PkzdznDQnedLN0GEZbOMETvUOvnZhBmN/JmOWLhVoQX1FyyldLNCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977805;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8lIPxHlSZ6/gT1gjEaeXrwKEJYyhe/bHKLhO8oFdQQM=;
	b=wBgvi5z+UGMPf/Lmsw/RUKiFRLBPVpRDXm6Wy6UH/sOh5iW52AQjbfl89xijj4gRBXrn
	 dP4OvMc5n5hKnCOrHXti35Jf8hGmFM4MR+3CVFonl4GqIixMQXRbmM1epVuFDX8bXc921
	 KPWSFqoMQ16UHGJPNItHuDOx90bhaFVKBVqVwMaEmHCnzedVTmoCAYYRW35G+b5J08jS0
	 ldl1aMotTuVrkH+EB4NHFjbdnMycygrne/fZsxENJXqKdIMR6NHpx63It7rvwsnTrhjxH
	 kcuTJOaQg7RfscYztAoyHEiP09K2j9IKfmJFwrodLICOqoi2bQLteKsgZgLFuzClYcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKgXaS0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4791D606A327;
	Fri, 11 Dec 2026 08:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKgXaS0o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796977804;
	b=aSmnqAgPPAQ+gQzyjMfd0xdx0QPtnDHJpvrR3ontXJbA5uxCdCcJnQNvcEN1GBzXU3Wr
	 h6Oq7WQJFo8whKEPAAiUf2zxCVTQ3WE6eGgFmssp4kKUZQpEeQA2ux2GerdbOJdPMNR7E
	 hsjzV1Q/7ZlSwNeH9+5SDjJCGq/V/8/n0WiASluohn/ZRRij4HzlQf6479sbSECkD4IkB
	 Bzxa1wMYkCDiiHq+3F8hGb4ISVuYMkSIE9ZHJwCJIYqUAn59JVbq02IhXlRa+Gbevq+91
	 qiuB1MrM2aDMfbUUsP8eb/HD/8FQAlH3Xn2v6hQ6kTsMEU58YpXXOjI19k0N5AU0sng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8lIPxHlSZ6/gT1gjEaeXrwKEJYyhe/bHKLhO8oFdQQM=;
	b=qr58py+1K67guw8wt6iY18hBqEZxzO1T7IJSXvkpm74uuIpUEX3q5H6CNCikwhwccL0O
	 PGCM4bKBG+5Hv8GfJR0fxKmOAPyRx0aWwn+NYBMG2coAp3SDeEUMROxjhuID4i2Uywl/P
	 fpI4RFVGD2f21wu3yIPRxfwB8az6+BG4WgamajLT8o08AJQukD+L/WhIXIKUWseb7ljhS
	 54sJcLCs7L1il0elKcoJ1a40MyoVDvdPWpn1y3WqDiIVRky+MrE5qfZ4k0odPjG4MEXTY
	 ogzViBiXAspvJtphtqEM2a4s7Mz64MWOUIZVnU/gpjIsmDR1lHIH8U9abhEVWvqv4Nw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 072721F0092B;
	Fri, 11 Dec 2026 08:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977804;
	bh=8lIPxHlSZ6/gT1gjEaeXrwKEJYyhe/bHKLhO8oFdQQM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IKgXaS0onLLVN9hw75Rtspy43SthHKfnAW9sEiKEQSc7NDDx8H6Wrfcig+CZ7k/cz
	 xZII3wZEUL+Up7fpoox/aADNQ131UYi97wkf8LQQmJu5nsozaQQhiPoHe+qlyrq93n
	 MWAbjcQMGBJRWJSr4id12fOi/jbpBNvGHn6Po2dSkPzFDSrfpr3hCcFinKfY8jWFec
	 raJ5sjCBxffMa0XwrMPFe+WUUQeYmsI2K+n8c9Y8ErEWKHnV7vQHkKG3Hx+TE9tUy5
	 ERNkJjVTdfa6XyoD8U0pxNqOoberr1bDArWYg+MnvrDdgDy+lx+0yq85qxpvMqh89q
	 SVEG75hCPh45Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D1B2526B7;
	Fri, 11 Dec 2026 08:30:03 +0000 (UTC)
From: Timur Mirzoev via B4 Relay <devnull+timurholcim.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 12:30:04 +0400
Subject: [PATCH] pinctrl: intel: Mask and clear interrupts before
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
Message-Id: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQRGzAq4iLJJ3a0ZrWmVSE0
 rub6vJ/PL4VlIRJ4dysIPRm5SnXsIcG0hDyjZC72uCMa62zFmfOqciInAuN+Az6wEj9JPUoL+x
 a74M3/mjcCaoxC/X8+fmX6791iXdKZUf3RwxKGCXkNOxTBQsJbNsXDo6uqJoAAAA=
X-Change-ID: 20261211-pinctrl-intel-mask-before-irq-d677a7073025
To: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org, stable@vger.kernel.org, 
 Timur Mirzoev <timurholcim@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977803; l=3628;
 i=timurholcim@gmail.com; s=20261211; h=from:subject:message-id;
 bh=ziXE7iIVnFMw0bHG/latckWA6oq9k9lGml7YUfTPpUU=;
 b=P5bJw263CVtytWhjTni1n1fttDZ2z00APHCj+P3RrpQxWAV891g94goZihxhehupruknwkA3m
 7UuB8y3OLTAB49DHap6bjZKDZfmxTMIu8HxNxjlSv4+Rvgr9sKeUKLP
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
runs only after the interrupt has been requested.

This was tested only on the Meteor Lake machine above. It should be
safe for the other platforms using this driver:
intel_gpio_irq_init() already runs on all of them a few lines later
in the same probe (from ->init_hw()) and on every resume (from
intel_pinctrl_resume_noirq()). It only writes the GPI_IE and GPI_IS
registers of this controller's own communities, which are already
mapped at this point. The GPIO chip is not registered yet, so no
consumer can have set up a GPIO interrupt that would be lost. Other
controllers sharing the parent interrupt are not touched.

Tested with a boot-time kprobe on generic_handle_domain_irq():
- without this patch, every boot had 19-95 calls with a NULL domain
  (hwirq 130) during pinctrl probe;
- with this patch there were none, in 1 idle reboot and 2 warm
  reboots after 10 minutes of dGPU load, and there were no hangs.

Fixes: 193b40c8258f ("pinctrl: intel: Add support for multiple GPIO chips sharing the interrupt")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/linux-gpio/CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com/
Signed-off-by: Timur Mirzoev <timurholcim@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-intel.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 51a86975909c..28aea8722dda 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1406,6 +1406,14 @@ static int intel_gpio_probe(struct intel_pinctrl *pctrl, int irq)
 	pctrl->chip.add_pin_ranges = intel_gpio_add_pin_ranges;
 	pctrl->irq = irq;
 
+	/*
+	 * Firmware may leave GPIO interrupts enabled and pending, e.g. across
+	 * a warm reboot. Mask and clear them before requesting the interrupt:
+	 * the IRQ domain does not exist until the GPIO chip is registered, so
+	 * the handler cannot dispatch them to the right IRQ yet.
+	 */
+	intel_gpio_irq_init(pctrl);
+
 	/*
 	 * On some platforms several GPIO controllers share the same interrupt
 	 * line.

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-pinctrl-intel-mask-before-irq-d677a7073025

Best regards,
--  
Timur Mirzoev <timurholcim@gmail.com>


