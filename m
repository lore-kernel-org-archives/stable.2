Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589026;
	b=G1yxudMqFrpjGNbuoMysu8Tdl2JvaiNpn8aFkJXry+mC2g9x5bZ8WIftFMF3WxJ8DkIJ
	 a86BLy8qHsoQOWo+iK0G9C0gfFH4/O88i07X/J2yvE7KjWbCbNo0uDJnXuHrp0q6MQ4tK
	 DNYsLzYN6AHkoWypEfVdzIXHdGUb+gM6rUywa7wQoXHD5dqKM7boZqxjvdw96yTieBC1K
	 ZGE+fsZXXl7XzAbwtvA/MAl7/pRNsrv0+EyRITMwiIg9c6GSstLKKSf366eUqSnfo2ILZ
	 MTQzGZUY/KugQ1ywoym9wCvWzSWahfnu2U1zhU4mnjWySiPlEjHHdUhZy7MmCvhFEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
	b=psjU+tqb8//MSZTR7TqfpUGAQlWDwixp+znZwUtWT7A+LEx4LOBYqbiOtJ/koxQ2aWV7
	 A5kJMmzTJRRs8j8Z3p8OkbPuB45Vs0wxIAWHrHUw5chrQZQ889VMueSFCd7ErG/Cc7dtC
	 udkqbRTdY3Jv6rKGQ5HIZHuUpjklT7whabiVxRqek2V1/VNIJMG/DWLrC2sJRFd1giIO9
	 V5QWxb2cOTiRnxrpHAMBbDqIWeeD0xDh46rchhed4B/RfjtshibA8mnFcO9qQU/aidDx+
	 OqzhOdirIH8Pj9NVjXwULFI/oPSpVe7BSbp0ERzri8+AqK+jcvWYARMbrYQ+lhxrRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB50606A336
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB50606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2527408eec.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797589025; x=1798193825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=hKXHrVAfxh9Rwb3Jm1jlE5mHTDc613KXfxcqdDZFJLUVTD3N0x38HgBKfLa5FJ+7Cp
         qE6GW+OzalQZACqFMeMJzpi2Cq6tWGLTp67Wd/pHToxeAU5/VRHAj6N9/tf3h271JKaY
         fFdRkSfOSzY97GCe+kZf87kEOrKhx+JNmsYIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589025; x=1798193825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=I1AV9WfMvRhl0CQSXe7Zxi2WcDWMdCwZTMaGgrlgWRC4tNWI4o6zOHdADgkgBeH2+C
         9YdThUt9v6kTHsZfIRaIIr8bHf41KW4QqOo0FuDSTPL9Vc92MEBQOaNXHP5Nbvg2S/YD
         Rw1jhOvok4Uo8GQmHuUsO2+oKHQxGihHuHMhnz1JvM3j5RSqq1dXv1AIFRDkqCtdqqoX
         8X7bVmBOdXP5NV+LVRmT8jmHsFunPXS3dMgLfS3PXBFHhMYOyoPbvf1JcRatfc+Oalmr
         mciD42ca8QlzjgDnI2KPN2shvieCOVmhvMTjDLK+KQM8mULh4Stq0WEEzh+KWNQhBiG7
         Diiw==
X-Forwarded-Encrypted: i=1; AL+hErE0racxaNQhptEarPT0RYhCdWO0w+NbxMKWFHgwpRL3EdTWow0cPpZeklDuc63drgdAOPoTqdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0J5Mbfa7T7dIo/flp85rLMcZ8qFpeUIFB9GhuArITReGD55zR
	I1VH8qpgiAE5wJgPkGUHkMarmGffHy0ADPuyBnMTaTUVHdkc9gppgHRxu3E0TRWfuQ==
X-Gm-Gg: AZFdTZeHRgTvkYILewDuNhBgPq9qt7IJFXl4vg6tYLbJrgEhQfTyDjBX/sbJlk+OfYM
	xsK43RKJ5vBxdLRXvCOXY0PmKtTkTrCYtZs4YwAivOT/JxSzjbgv/oS9N6G1nJubAEWbxYdkmvS
	klvzmMYEQvNBmSFyyCvi/VW+QTUOkAaxWlNpqC6zEOL7JXsvgVGOEnZuWtFrG2Zxa40mYygUGBs
	OkQHRGN3auO+ZCD6zSRZxb2LhQ7m89FFwm32drI2Ge5fT/qjIzZkdA8ZueLaQSmnMOoesfylpmn
	x2VSWz7p93Oyit4zQUeGhOamy60UB2ZHmN6zs3VmG0aIeQ+lip7dWdk1jLy6WfVvZ8zy+BX0t/n
	28nIpew/Ute9vTZblM9OPPBjjlCOufug+yU/SsQefXtmEetmYkwiLY4AYf1yyIxFVR+nN5UCd48
	vzulbQsre82y+qxKj5VsrgF4GRVEn6oWTV4faa36a4bCHGi1BJmuvHTKzdt4CJN+xKFh0ZIwX/t
	6uMS3rQPf2R2VMakWW7NRUZSmv18jVoaG+KDHOkpBU3eERtdxwl9UL2JsCEFJVnPj3qrwZu/Cdn
	m3bs01Mjpum0fhceltOEy4JIoYoX70PomZViHEsHKf5Ia1gEJ6iJubzb7hYiRpMZ6ZV70DmKK7J
	Pj1zIui03LSLOkwovlxZIMg==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr2033489eec.7.1797589024819;
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419cb30dsm27120165eec.5.2026.12.18.02.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Fri, 18 Dec 2026 10:16:41 +0000
Message-ID: <20261218101641.3284611-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

Writing to the "remove" sysfs attribute on a root hub is supposed to be
rejected by usb_remove_device() with -EINVAL because root hubs cannot be
removed. However, remove_store() calls usb_set_configuration(udev, -1)
before calling usb_remove_device(udev).

As a result, writing to a root hub's "remove" attribute (for example,
when userspace such as usbguard rejects a root hub after an -EINTR read
error during suspend/resume) unconfigures the root hub, unbinds the hub
driver, sets maxchild to 0, and disconnects all downstream devices on
that bus before usb_remove_device() finally returns -EINVAL. Because the
root hub remains authorized, subsequent re-authorization attempts are
no-ops and the bus stays unusable until reboot.

Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
so root-hub removal fails immediately with -EINVAL without altering its
configuration.

Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
Cc: stable@vger.kernel.org

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/usb/core/sysfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index d22dc78457d79..ebd9521794b78 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -763,8 +763,10 @@ static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
 	int rc = 0;
 
 	usb_lock_device(udev);
-	if (udev->state != USB_STATE_NOTATTACHED) {
-
+	if (is_root_hub(udev)) {
+		/* Can't remove a root hub */
+		rc = -EINVAL;
+	} else if (udev->state != USB_STATE_NOTATTACHED) {
 		/* To avoid races, first unconfigure and then remove */
 		usb_set_configuration(udev, -1);
 		rc = usb_remove_device(udev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

