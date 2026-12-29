Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.14.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563042;
	b=OS6lu/pDXp7WWdB+vAVGuglO47TiRzN6CyJeBunKYsJluBUPYBSqJSTyJbUj7qZPqo8a
	 BmlPwlPES5882sb6om4D34b5LwEbz8UnGyHxTC/JO9efnx9O/aLEAbju20bmljmYCCK+S
	 zy9eare/islKBRF0/367McG13GFcNsUdHv9B69RzGSupg+K2O+9dWGCOq6GhPRl4jH1kT
	 WK0ialUNJ+kkeLppaBbPBc/Aj7NbZ8UD/fIEcHsh9ypHMd5pUyT6HXv5gcAhSClAWT5Ov
	 0Ju+HXmIxgCgROSu9iFbWsT742mG1EXRiMQa/f8LElt3dOT/Za8cx7wAXYpX86mASnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563042;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Reply-To:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=aes+GhO3KMjfumTDOrRiZp7amY18hqK1bX86y1IxRK0=;
	b=DTFi8WqHFt9tKsbOizp8/zmRR2VHUqoht7jN/+sXB5ACmPJxtyD06uW4qh8b9icZdwkY
	 QSSZCLH9br1RfttuBa9OToldDi8t2PEPXhAmqIQ0ThgYxM75S2BeKFVwe59ADUTR3PYJ7
	 5iWBNHHaKUxOuEyKjg1PLWBc8vV6KvQW0l6LcFa0QQTjnsrJHJI/vKIEJN5grxRrQmYy4
	 0YJciPq4rPBN+Wnfsit3hhWzj9u95GkBQyC8Vl2lDIz4gBTuQmHZPkhl4W7ogV0BP27hQ
	 CTheOoS9VIKZl4JFhFyq/gZM/r/xskyOxXZccjH7cY9A26acTZ8nN9bLx9VJL+/wVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nicolasfalesy.com;
	spf=pass smtp.mailfrom=send.nicolasfalesy.com;
	dkim=pass header.d=nicolasfalesy.com header.i=@nicolasfalesy.com header.a=rsa-sha256 header.s=resend header.b=l1FybubQ;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rcbEkqpL;
	arc=none smtp.remote-ip=54.240.14.55
Received: from a14-55.smtp-out.amazonses.com (a14-55.smtp-out.amazonses.com [54.240.14.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B2C606A31F;
	Tue, 29 Dec 2026 16:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nicolasfalesy.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.nicolasfalesy.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nicolasfalesy.com header.i=@nicolasfalesy.com header.a=rsa-sha256 header.s=resend header.b=l1FybubQ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rcbEkqpL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=nicolasfalesy.com; t=1798563040;
	h=From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JJP7w5JF4Q7cWqqCwuv1YFa/wGYcbFM92NDXc2l1BAY=;
	b=l1FybubQUT7dViKvahYNlLf0dNQDJgcsj9LkQPdtu4xKqqHWFlhZVLYpq5tGQubl
	hZbB8oaddyehnSL3iS0meEqfZcBUggqvZeFIpgkpSxMyajIXqDIhKCp0olsRN+ziS3x
	XDUUZsqf/dLzS2Jzdwlr1jCae8J8fXCj5qFH23+8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798563040;
	h=From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JJP7w5JF4Q7cWqqCwuv1YFa/wGYcbFM92NDXc2l1BAY=;
	b=rcbEkqpL0dIq9NiD72o4+90Zavi0wwgOz9yPPtZh/nX27wjUH8YXukz+VSY6wW6C
	h17ThGwp5r7Jd76bse4FQazokR/3icIW+Nn14hGLktzZF64tDsXmOt3jJD0G2+VSfc0
	xogE5sAAGEATS60rzXU+iTVPN7oEPpRxMVG+Ea/Y=
From: Nicolas Falesy <contact@nicolasfalesy.com>
To: miguel.vadillo@intel.com, sakari.ailus@linux.intel.com
Cc: antti.laakso@linux.intel.com, mchehab@kernel.org, 
	linux-media@vger.kernel.org, stable@vger.kernel.org, 
	contact@nicolasfalesy.com
Reply-To: contact@nicolasfalesy.com
Subject: [PATCH] media: i2c: cvs: Don't fail runtime suspend over a missed
 hand-back
Message-ID: <010001a2c2b60dad-0a5a146f-32df-443c-abb1-71c8f39460d3-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 16:50:40 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.ab+1BOhI2G8lKXniYmrQtu8hqInlQv0hMf7S3fw6DdXZuhPmWRop4As2nYC+PvMCg/MeYgni+TDnIGoO6UR5+695Ups99kH4xr2cW/T33RKlxcJfmzZvDG+/D2zFM008PnQSMHraaQXnsyHltCPK4i0yAdm73tum8YqlC4670Nc=:1.us-east-1.QSNtDRXSTq9sAuvRl56h5mypgasnQ5yDLNpVzTnziu0=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.14.55

cvs_runtime_suspend() returns an error when the CVS device has not taken
the CSI-2 link back after 100 ms. The runtime PM core keeps that error in
power.runtime_error, and from then on every resume of the device fails.
The IPU is its consumer, so it cannot resume either, and no camera works
until the next reboot.

Seen on a Dell XPS 16 with a Synaptics SVP7xxx =
(06cb:0701, firmware
1.34.129). The same chip feeds the human presence =
sensor behind the HID
sensor hub (the "prox" IIO device). After that =
sensor's buffer was read,
the chip missed 7 of 7 hand-backs, against 0 of =
11 before it. With the
driver as it is, the webcam then gives no frames and=
 the infrared camera
fails to open with -EBUSY.

Log the failure and let =
the suspend succeed. The request line stays at
CVS, so the firmware can =
still take the link, and the next resume asks for
it again as usual.

Tested on the laptop with 7.3.8, as part of a larger change that also
polled the response line for up to 1 s: the 7 missed hand-backs were only
logged, and both cameras kept opening. This version was compile-tested on
mainline (a79543c10b20) and run against a simulated device in userspace,
not on the laptop.

Claude, an AI assistant by Anthropic, traced the bug, =
ran the tests on my
laptop, and wrote the fix and this message.

Fixes: 8e2b43d2c10b ("media: i2c: cvs: Add driver of Intel Computer Vision =
Sensing Controller(CVS)")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Falesy <contact@nicolasfalesy.com>
---
 drivers/media/i2c/cvs/core.c | 14 ++++++++++++--
 1 file changed, 12 =
insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/cvs/core.c =
b/drivers/media/i2c/cvs/core.c
index 991b26656..ab47f6826 100644
--- a/drivers/media/i2c/cvs/core.c
+++ b/drivers/media/i2c/cvs/core.c
@@ -1413,13 +1413,23 @@ static int __maybe_unused cvs_runtime_resume(struct=
 device *dev)
  * Called when the streaming reference is dropped by =
cvs_csi_disable_streams
  * via pm_runtime_put_autosuspend. Returns CSI-2 =
link ownership to CVS firmware.
  *
- * Return: 0 on success or negative =
errno.
+ * A failure is only logged. Returning it would make the runtime PM=
 core store
+ * it as runtime_error, after which neither this device nor =
the IPU, its
+ * consumer, could be resumed again. The request line stays =
at CVS, so the
+ * firmware can still take the link later.
+ *
+ * Return: 0.
  */
 static int __maybe_unused cvs_runtime_suspend(struct =
device *dev)
 {
 	struct icvs *ctx =3D dev_get_drvdata(dev);
+	int ret;
=20
-	return cvs_set_link_owner(ctx, ICVS_CSI_LINK_CVS);
+	ret =3D cvs_set_link_owner(ctx, ICVS_CSI_LINK_CVS);
+	if (ret)
+		dev_warn(dev, "failed to return the CSI-2 link: %d\n", ret);
+
+	return 0;
 }
=20
 static const struct dev_pm_ops __maybe_unused =
cvs_pm_ops =3D {
