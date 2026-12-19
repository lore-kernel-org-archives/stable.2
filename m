Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702187;
	b=vfKYPmgj1cauYVc6yUjsh3MEgGNOhXrcCgvk+d00k5NPAaHfZ0H/eamgwC2BU2kTaJOx
	 wOTZCdgRosvWW5Z+ibtr7DtiZeFIQfZAjjX0b2Nzio1ZaGkpcvxNHl0RDpoZTU6fH41MX
	 CWBkb02yW9sdR4YW5KJApFaqPOIi3UY9c3fXGzpmWJCslBwKEVKaGLhuTOQwwN83GKtQF
	 TP1aCUY1uFqS0OrKWsu+zEi2tu0/rFg+LCQAQsN8+hrlBoD32cPr2zUCfsM4MjoCihdz0
	 TCwQLSq/RjC4qEPAMhRL4D56Qt8wIYHD4YeS04sWAdDcmskw6PDqUnTIYVeTUcemVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
	b=vvvbRpZy75CACtHB5JUG7A3C62dOQJqVL+BTPyOzq5vfQFryYT8jR/ksRpZj5dQCrQ8w
	 Q3GkXOGgF5bSIVSueMhOokCFLvSp6hwQAJizH2DWfmgVwtqPfSxn9cVcUmy9wI5vXHIPw
	 98/cEQqNNGKXOw3yVBvPnmwIO3Fw/BcAVlnvq95qFrsmomYlSaLXksoXIyCmUKHYwvB01
	 2QugRNiIG2j6hJE/WdmGWKd0xGkh8UEpi+UWs6bQeMVPwT39C7mzDGo3plPXfqZE5sL3o
	 uBFS5IABDb+oQb1xnksXIOY5aBgJQUZGbs4Q1SQp/B31ELta+A1ezAQ6XAAdHcasHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmq0ahnb;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0380A606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0380A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmq0ahnb
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5216005eec.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702186; x=1798306986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
        b=pmq0ahnbXAZF4yZjT35QeAs7zFGSHOeDahSy8XwRDKXvopTZOmRbJC+vrFWPZCZqMu
         IlmChCp57oBfMwj4n+zaHNnAUh1f5or8Tc9gjM0wXoYW2mTJ7i/QxaVQXV6yyS3jPdd+
         G/xwG7T3AMehj4EddjpUJNoZwI39LVCqcqZFpw4d+R1Yctm2uIm8JGBR/h3PhELboZqh
         MdYg8lBdp6psKbI3fcpfzvGB0FYipjaJRD0fIJjLE73z3vO1pArhr4xXjcg81i/8z7hK
         PykEKP3GLb1QcBhAh+vMeUs/0Xlfakd16k2eKP2pv3Dv6wAIPfbxk8BM59GM6Snl3F+F
         AvLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702186; x=1798306986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHf93peeHVXGVjh+0ZJuQTTCouo/eiJ3fQ/4sibBFPE=;
        b=RH/wtfe0tmLqj2R60TBOOafRrZzwbjhULemNst93S0si5h3Yec/pMxHgRDyxEtAIME
         pF06/e/uDhQCoGduPTAXdOydoJrKATNOVIZuF9ywuxZ76a8e9WdaE+ZpX8RGAVEYGir1
         PCWpM3mHqg9NDU190dXTX8YFyOWYH70nzVJpWaDoQjKIGTObvAtUiCJsYR5fCrsZHMqB
         EmDyPBoJkP2eh/LA6ZcFMxAW6xU2xayph3EXlHOf+5lMiHmKsQgYAx6Os0B5qQVdpL3Q
         s3981hREcmgsJpK5NhEjzlGuloIsk1rdqtHAvSmZdyc0wHfMp9BGf+r++qjYXx/sbIyz
         LHQQ==
X-Forwarded-Encrypted: i=1; AL+hErEnPCrR0aYnpYV45ZWRu6W7Drf2IKcKoRZBQJgo7Cb+u/30SoHvoWdOqX/A8HBx6x7Ssbr0vyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT0LSRQSX179OfkrL+G2kwyUsGEFxrZctHscujy/7fieRkJKeo
	r9gvwaDUbUxFbObeh+o2X6Sdov1Rd+G3n8ZlLMcc9paNb6V8YykqgZpC
X-Gm-Gg: AZFdTZcVlTAxGODuPSEO3EOC7QOraQCdDl1V2EQUSlXGhsiiBTSv9kB5M+rqv8R8JzY
	uOkX0yGwlJpkpx4Mqf4qupgnXBnuVP2S2g9UalEmFRQEDZFWGcLTRXxXTOuNGtzMt5DTUafTFw3
	bi2thcGjilBdEyHUadd6UprkAPDfXM32IDEIJJEI3jbxLLIuvNHGnjGHKeeas/Xe4K0+nQ+agU4
	0fqjjtWXP1WfMo/Cn3ZaA3LI4iui7pIKz7w0X95gQhZ/j+2IBPWqNScQuJwD1E1zo0ymps3qqbw
	XtNz0J4CLdpaQTMcCpFjRc6JXuph2LqibsMScn+eKtj4HIQszEwnGAZluuI1GLeTACsK8nTlzWe
	o/tDVUytQ1StsIQwnfAP84e5M4KykxvjxbUv0+8VgshbBRl0oZJH6xP9KO/b61uaqrR5xRqrhjs
	RXRBhUYEOxuoy0GMyfBy6GjiKOEmWuUjM79sao2uLVxB1I3kbbmRLB5qnVExpvs7/Tfi05y1EDO
	CeIm9bggFrZy3/+BzpkfJKj76rqrdv787u99rRB9YuMbotAp1uBl9tExHYjZPPukTPF+Y5ko+Bq
	C2ixMB2wNe/95pC1ORzI4ACYc+so0H30VES3CbvSjqPra6OF1AsCsDVhnq9SVno=
X-Received: by 2002:a05:7300:cd9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a9cfc4f57mr2602381eec.24.1797702185930;
        Sat, 19 Dec 2026 09:43:05 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm7458332eec.23.2026.12.19.09.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:43:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sat, 19 Dec 2026 17:42:43 +0000
Message-ID: <20261219174243.288845-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

usb_driver_claim_interface() can be called on an interface that has not
been registered yet. cdc_ncm does this for the data interface from the
probe of the control interface. In that case it only sets dev->driver
and leaves the bind to the later device_add() of that interface.

device_add() ends in device_initial_probe(), which does nothing at all
when drivers_autoprobe of the bus is 0. device_bind_driver() is then
never called for the claimed interface: it has dev->driver set, but it
is not on the klist of the driver and has no sysfs links. When the
device is disconnected, cdc_ncm_unbind() releases the interface with
usb_driver_release_interface(), klist_remove() is called for a
knode_driver that was never added, and klist_put() dereferences the
NULL n_klist.

A device that already has a driver was chosen explicitly, not matched by
autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
test dev->driver in device_initial_probe() for that: it is read without
the device lock, and a concurrent manual bind through sysfs can set it
and clear it again on a failed probe before __device_attach() takes the
lock, which would autoprobe a device on a bus with drivers_autoprobe 0.

Always call __device_attach() instead, and let it apply drivers_autoprobe
under the device lock, in the branch that looks for a driver. A device
that already has a driver is only bound with device_bind_driver(), and a
device without one still honours drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (sashiko review):
     - v1 tested dev->driver in device_initial_probe() without the device
       lock. A manual bind through sysfs can set dev->driver and clear it
       again on a failed probe before __device_attach() takes the lock, and
       __device_attach() would then autoprobe the device although the bus has
       drivers_autoprobe == 0 (it is also an unlocked read of a WRITE_ONCE()
       field). __device_attach() now gets the drivers_autoprobe value and
       applies it under the device lock, in the branch that scans the drivers.
    
    v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com
    
    Testing, QEMU arm64, KASAN, lockdep, next-20261211 base:
    
    A. The race the review describes
       There is no way to hit it on stock code, the window is a few
       microseconds. So a TEST-ONLY patch (not part of this series) widens it:
       bus_probe_device() sleeps 2 s for one platform device, and a test
       platform driver has a probe that sleeps 5 s and fails with -ENODEV.
       The test writes 0 to /sys/bus/platform/drivers_autoprobe, waits for the
       device, and does "echo ptest > drivers/ptest/bind". The manual probe
       holds the device lock and has dev->driver set when the delayed
       device_initial_probe() runs, then fails and clears it. The number of
       probe calls is counted, 1 is correct.
       - base (no fix):   1 probe
       - v1:              2 probes in 3 runs out of 3, the second one is an
                          autoprobe with drivers_autoprobe == 0
       - v2:              1 probe in 3 runs out of 3
    
    B. The syzbot case, same test as in v1 (raw-gadget CDC MBIM emulation,
       drivers_autoprobe written while the data interface is claimed but not
       registered), on v2: 3 runs out of 3 without KASAN/lockdep/WARNING,
       1-1:1.1 is linked to cdc_mbim and listed by the driver, the
       disconnect is clean. Control run (autoprobe left at 1) unchanged, and
       with drivers_autoprobe = 0 before the device is connected nothing is
       bound and nothing crashes, as before.
    
    Not covered: KCSAN (not run, the unlocked read is gone by construction),
    other buses, real USB hardware.

 drivers/base/dd.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..268d947890fe1 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1099,7 +1099,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+static int __device_attach(struct device *dev, bool allow_async, bool autoprobe)
 {
 	int ret = 0;
 	bool async = false;
@@ -1119,7 +1119,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (autoprobe) {
 		struct device_attach_data data = {
 			.dev = dev,
 			.check_async = allow_async,
@@ -1175,23 +1175,23 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, false, true);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
 void device_initial_probe(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
+	bool autoprobe;
 	int ret;
 
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
-		if (ret == 2)
-			__device_attach(dev, false);
-	}
+	autoprobe = sp->drivers_autoprobe;
+	ret = __device_attach(dev, true, autoprobe);
+	if (ret == 2)
+		__device_attach(dev, false, autoprobe);
 
 	subsys_put(sp);
 }
-- 
2.43.0

