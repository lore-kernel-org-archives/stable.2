Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420603;
	b=cX/mKQstGiO31PAkKseY/NiAqsTBiPi0m1msSdz/DoRWM1cS3DQusFkGieNwwkIDltvg
	 iEcB/Rh1aS18x9i2OnEosXbXawvfqrM+W+zDgmxHpxQhbpciNjfMzUa+dRAZvIUkyE+2M
	 bhY9ugAlBGbaWV7US+FvkcNQjrjPIgHQJhj/nw1SgyaO9DmGGfJNtLnQUrahAoxJ1/eiX
	 OfPX42tnwMEWtUvdMNnAhkmN3SG155xqytGZAffykY+VBHOHOi9vt3ybbSYJEWIBGTHDF
	 cUQ9aCGcP2zksVkZHF98V8i8i+E0EVMi9gihZuvZdT4maerBapqCFuK5ppe5aNgv9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420603;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=02Ndk2PMe1p459zYt7G3Ue4YEdmFregvWfwhQEL9wgM=;
	b=equGmKHdLAk/OpNlyIAIDbiXBGhDuLeNCJC7vAQkm74m6G50prR5RU0boWdD8gMwyzJs
	 /oMA19JeK2cwy9Sac5Y0HYhxFkC+2uxJVBCg+ybQuAbpTk8fmuDYG5gyxxl4MOnWj4Vd6
	 /uBo/ezNDgKwerTpt4XUuenGUSN4pGVQy5nLmbtexPlh+HrnlVwfglfe0HJsJ10kBhhpm
	 7+H3m7R+z1pu2wIBQRzjlW3RsB6+x74oK0te7JT2ZBHDxdXAgID9RDj/FooajFfpx4IKh
	 z/5/0oPvF1A0EtHh5PRpG7CDZo48+28CZ7OdPmrxOprE3XTOahZqygn5A56JtJlHYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MzJzJeoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB75606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MzJzJeoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058511F00936;
	Wed, 16 Dec 2026 11:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420603;
	bh=02Ndk2PMe1p459zYt7G3Ue4YEdmFregvWfwhQEL9wgM=;
	h=Subject:To:Cc:From:Date;
	b=MzJzJeoyVZfDS0ZHwZLN5jldnjjuo59dCpcMOTpxRrLapr9xxavuUlIYfpJcJhskB
	 dJzLu3nXHmI4Uq0rlzNHfRNqo7d38OpF4OfzBw3JBf9zLwcj6VyNneGvGMzZm+QeVL
	 rD0M+EtCPShKNHJKqu3wOcJfG72KBLMGfwE+pSuM=
Subject: FAILED: patch "[PATCH] watchdog: sbsa_gwdt: restore WOR on resume" failed to apply to 6.1-stable tree
To: jbuck2005+linux@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:48:20 +0100
Message-ID: <2026121620-enzyme-length-a023@gregkh>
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
git cherry-pick -x 2c79eb9cc6b64bf7085c59290037adbc90336f94
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121620-enzyme-length-a023@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2c79eb9cc6b64bf7085c59290037adbc90336f94 Mon Sep 17 00:00:00 2001
From: James Buck <jbuck2005+linux@gmail.com>
Date: Tue, 8 Dec 2026 12:59:19 -0500
Subject: [PATCH] watchdog: sbsa_gwdt: restore WOR on resume

The driver programs the watchdog offset register (WOR) at probe and
when the timeout changes, and only toggles WCS.EN across system sleep.
It assumes that WOR keeps its value while the system is suspended.

The SBSA does not require firmware to preserve WOR across a system
suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
after resuming from deep suspend (S3), both WCS and WOR read back as 0.
The watchdog is disabled at that point, so nothing happens until it is
next enabled. When systemd then opens /dev/watchdog to arm it for the
reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
expires immediately and resets the system before the kernel has shut
down its devices. On this board that happens about 0.2 s after
reboot.target is reached, and the NVMe drive records an unsafe
shutdown for every reboot that follows a suspend.

Program WOR from the current timeout at resume, before the watchdog
can be enabled again. Writing WOR also refreshes the watchdog, so this
is safe whether or not it is running.

Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
of two deep suspends followed by a warm reboot. Before this change the
board was reset 0.2 s after reboot.target; with it, every reboot shuts
the NVMe drive down and restarts normally, and the drive's unsafe
shutdown count stays the same.

Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
Link: https://patch.msgid.link/20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index 82ffeeadb871..b91f4c372783 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -433,11 +433,18 @@ static int __maybe_unused sbsa_gwdt_suspend(struct device *dev)
 	return 0;
 }
 
-/* Enable watchdog if necessary */
+/* Restore the timeout and enable watchdog if necessary */
 static int __maybe_unused sbsa_gwdt_resume(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
+	/*
+	 * Firmware is not required to preserve WOR across system sleep, and
+	 * some clear it. Enabling the watchdog with WOR = 0 makes it expire
+	 * at once, so program it again before it can be enabled.
+	 */
+	sbsa_gwdt_set_timeout(&gwdt->wdd, gwdt->wdd.timeout);
+
 	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_start(&gwdt->wdd);
 

