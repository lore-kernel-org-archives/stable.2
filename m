Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454438;
	b=e5m0zYmZoTlbgRCiSj8AoZXWsDTTtYEHSjNh8iw2+34UujtMkSBIaDY+RW7wohgr4X96
	 4H80z/9Dh6Kzhy9FmHlsdTFR0JsYAdZN+MoICNturMWPtcuqqkYT4HlOPNzZtpaHf47vi
	 O56hemL7L9BSAQxFFstlPnb/+Jaf/4JEjtPHcmvjV45cI9OzoJ/8TbBHUzb2QhoKfuhiC
	 4e117M+rsBxx1+kdnBRTq8esRg9pOHggXTEHkeUQ+XTGIbowMD1H9mB1h8CGg3VgBLSuh
	 fiKuleZTfkigDiZfxVoT311Omlgj+jljKMLYFUQHXsTI74KJuFJ4uKTYvQESohordNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454438;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=mC/xcHuLexK/AnTJZPyEFKJI+LUWk3G7Ax07R57JT4A=;
	b=KYQ+bSu8S2k/rRomLaDSQy2q5w52Aj/1YOHisUeYxgXLqRivSdbw2xVHQm5jxbLhoauk
	 FGzm+FCfV677K/mk/ju5R9YxD2pb7isZYgZ+RVEMxK9QceQ30JHWdMuCUr/xhhcJXQrfX
	 OQIQxqF822cq0oK5O7rx8vScJ3DvubEgFUwjBl5qFnXoGtyXoVQit/CW14yqfWintM6KZ
	 P+aj0257S9PWoqa+XKGKyOxU/pJmC1U2NsvwQQHU07I3UOa7sJe9bnmcKBk6e/pKOpb8H
	 Ft2mlSC9gjy2AlVluXJyJLfL2hninFa0h8zFX+pmex79UClDri3QaTxqXmrYuvoQccQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hmQSqK7c;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB74E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB74E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hmQSqK7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798454393;
	bh=mC/xcHuLexK/AnTJZPyEFKJI+LUWk3G7Ax07R57JT4A=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=hmQSqK7cjLNz4qG+iFT2/VArfmps6DJ9NKVEAHEksgqzxWoUPrtYaOgJ290VbIWub
	 Zn9VqgSxcmBAQ/ZddLTUvRa5PylmDvqwCxYAVPKgbyKZrbu1WlwZ4YkZzUD3mc+C6e
	 6J7vpev2wj7xET6LzoepNj/tdm9GyYhO4JD+qu/g=
X-QQ-mid: zesmtpgz6t1798454387t1f86dfb3
X-QQ-Originating-IP: XWjSmrDUMa1UWWHhQqeePJ7nu0xHNrpxI5bwZOjGEHI=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 28 Dec 2026 18:39:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 560270878055003452
EX-QQ-RecipientCnt: 8
From: Wentao Guan <guanwentao@uniontech.com>
To: intel-gfx@lists.freedesktop.org
Cc: jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com,
	rodrigo.vivi@intel.com,
	tvrtko.ursulin@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	Wentao Guan <guanwentao@uniontech.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/i915: Run i915_gem_suspend() before disabling interrupts on shutdown
Date: Mon, 28 Dec 2026 18:39:24 +0800
Message-ID: <5D2F0AB26DD88E42+20261228103923.520279-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OADVVhSDkkzQMHzHbMGSFb3JlXAY8o0AiwGuzErpxLNtTG7DJ0EjXHTU
	j0eKd13TvGFDp3knYaRJzdVTGC/15/EjLOxOku0R46PV6tKVtWmbIIOqtM6eHHaDjiQ2DnM
	9hGyVfHoTHTVF6EN8WqS0iXNWjIAQOYlqyyvZ82Islktb6pmDHMSHP7GjNKTFOOiljCcAuo
	RwXwWbH9zSjod50NLZO2AzFICdn0Oj52ecETNpeSCW7NzgrhxHqsipzyWdsS0F74dYal7IL
	HaY5cthrHJX3ryN1Zzm+6DMarGU0pE/190WRT777d1UiMW12eNR/FdqyF8+0T7iKIzua88P
	atIGJ5uH5v40KY7OfM0/dt8RDDt/2gMABpQweS4b9w+pQeu/cggDG3CI7M2ZDkVwNsY57oE
	tsm0HSwZkIpTEp7JFWBFGAOw16PLESofipUZcwtTw1OsomfTvKKFPnARJ+Lv+dkAlG+Emhn
	36ssI0Ph/j0qaTCiWSR8gO9HwnSrgLsg5XpWfqU/H7TNkjvwTMPePFo4MVtz1KAXBUFsCK6
	f6EUn36/E3AZPvMqTIuSTnZFhUCj8yLa1eNee6la2Nv2gfZJYfWGOcz6kD1lqhEJehYoq/Y
	8qiZyceHt8padOZiJOdYZ2Gka47SLEpv0Eb0nyeoKeW+/uVVSKckh8QM2MCdpkG9V52Ad9r
	lZR9HKbTMW9iURJDHmAy3rBOdD6f04j64gYwAAeDbTwUeJtmdS6XN0W5LqnEHMmkqLvBgH8
	shjZELCvyqh0qcj1ezf7OZu9hORFiGrcUpfLWVHZhSpdU0xj3PPbkVAn/LzcZgU/LdbZsJM
	3ISl2VdQFHzckWjj3yLzQJLOr3v0UdI4ISEaGkwHqS+U00HzXj3lXFiL3IpPzTsg9RLv5y7
	XGzyGPlne18/pxZVZrhpTdhFyVdf1uRGLLhhYJPfUrBrwOiEFldqgwyNdyacq+IU0uAblXu
	dzwF9w0RVP41QPjVOMq+TyHajqH5S9MGjSeGxED40AKvxCwNLHGs+Gx7kdiCtHoWN4u2vlr
	NPfyUhOQSHoOE7sewkr/EcxPXBVlM=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

i915_gem_suspend() drains GT wakerefs and, on timeout, cancels requests
via intel_gt_set_wedged(). Both rely on interrupt-driven completion and
GuC CT/G2H communication, but shutdown() calls it after interrupts have
been disabled. The final intel_wakeref_wait_for_idle() also requires
exclusive wakeref control, which does not hold when userspace GPU clients
were never stopped.

A direct reboot(LINUX_REBOOT_CMD_RESTART) (e.g. a forced userspace reboot
that skips stopping Xorg) can therefore leave active GuC contexts holding
wakerefs that cannot be released, stalling poweroff in i915_gem_suspend()
until an external signal breaks the killable wait.

Move i915_gem_suspend() after intel_display_driver_shutdown() (display is
already off, so display-freed GEM objects are still drained as intended)
but before intel_irq_suspend(), and reject new execbuffer ioctls during
system halt, poweroff or restart (excluding SYSTEM_SUSPEND) so no new
context pins are acquired during the drain.

Tested on an ASUS Vivobook 15 X1504VA with default GuC submission and Xorg
still running at "poweroff -f --reboot": reboot now completes promptly.
This patch was drafted with AI assistance and reviewed by the submitter.

Fixes: 421f5410965d ("drm/i915: Call i915_gem_suspend() only after display =
is turned off")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c | 4 ++++
 drivers/gpu/drm/i915/i915_driver.c             | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c b/drivers/gpu/d=
rm/i915/gem/i915_gem_execbuffer.c
index 7ed23dc392b81..f2fc4bc449f18 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
@@ -5,6 +5,7 @@
=20
 #include <linux/dma-resv.h>
 #include <linux/highmem.h>
+#include <linux/kernel.h>
 #include <linux/sync_file.h>
 #include <linux/uaccess.h>
=20
@@ -3579,6 +3580,9 @@ i915_gem_execbuffer2_ioctl(struct drm_device *dev, vo=
id *data,
 	const size_t count =3D args->buffer_count;
 	int err;
=20
+	if (system_state >=3D SYSTEM_HALT && system_state <=3D SYSTEM_RESTART)
+		return -ENODEV;
+
 	if (!check_buffer_count(count)) {
 		drm_dbg(&i915->drm, "execbuf2 with %zd buffers\n", count);
 		return -EINVAL;
diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915=
_driver.c
index aeb7b24c81c8b..6c20b9fba48c9 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -1023,12 +1023,12 @@ void i915_driver_shutdown(struct drm_i915_private *=
i915)
=20
 	intel_display_driver_shutdown(display);
=20
+	i915_gem_suspend(i915);
+
 	intel_irq_suspend(i915);
=20
 	intel_dmc_suspend(display);
=20
-	i915_gem_suspend(i915);
-
 	/*
 	 * TODO:
 	 * - unify the pci_driver::shutdown sequence here with the
--=20
2.47.3

