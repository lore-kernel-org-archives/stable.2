Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591983;
	b=DnCHlxtd3vgYSLwVG0VeG5ZyACOBIMNTsN6IjneDNX2jXBHSEFBJeWubdRkOvPGPO/xb
	 uoLqfCROifuSp5pJsVv8CDReWGfaQ/maHHXB2Alow3SqbwPRf+4B4Ine0PTxl2Do74Qgo
	 CvN5MzZduhl2aFDraS3eSzX4dUZISJYIL71CcUDqSH3WtFqVtqfRNCayHbWWkN+r0XCQg
	 oaltNFbHQit894GEBSAanR68/16Q3hXM6MDmGzc8+2IYg39SDeZYndMPU8iHtWYtsYOKH
	 ekTibepFSWd1UBwCK42+3rUsr8rgkceYwytpybX5O1hFIyFstY5OHUKkEt5F8QZY5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
	b=E9UO8xuNHSdAbhgHlQq5c/WQe8sYLBKLocn6NwGZ3ihRM6lHXs+raqzuZxN75B+VvbGn
	 1LSd42GPlHN5VrHV0ZwRuEEGjphMlrvXpQx4gYajkMcARpB7roKSSK7ljbixqcDXKlCew
	 FXh2icyi05wK1xlTsxZ0K1Ot+nwPZRYwPjZqy4n9KXP+yqViTzn/9jEYgF53a+k95Lw9h
	 NEqaUwYW0CakhMcsOmiSzI4F8nSDBBhc+KBp/YKfBiSVXmhqHNFqC4Fk2+a2dLk45ZkKx
	 L2tScV0aEN/61PhckniZ1vy+CZ6VzWKF0wtYG2UFeu4jUCbOCx25mXZhWylVzfp1NIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6FD606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6FD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2580275eec.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797591982; x=1798196782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=SjFPb1y5a4cr62Rp0sIpoL0MtPdu6uHTXBG7ZIrYKsDyxsmxBqSRTbg8/DSSb7Zh2p
         TynrnQno1tmLE0KXdT66tAt41YaOO4K4U7Y7nvqBfhkQSIS4GyDL2NFiMauDtCW53lkl
         /Uzj8phmFhJGhK424/TG4jvtH6KHht20ZShs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591982; x=1798196782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=rc1HzNrSgeosyVemG31CXKHsan8KcIIVBNY3RaUXOx5lJzJWD1pOpH3JZB2sL4ReES
         sNmTT70IzrKkkAmqmlnCnCi54RaPsHye+wXbY9ctcd+J6lrc6VWsjSJbmpWS48iE/PlI
         Dyt5hvmRRE8x5v9mHaSBbHhjmqIB5Fw92bJyZkdfL7je5kjRBW6i6RoYkcRj9uOuXwwo
         x6zOqmAwWRoy5Ywi8iH0SpuE7eVLDaGnKYbM24mxs0QB1/75QL7nbsg8YYBlM3CoNtIs
         P4ZGcOzyfutjFhJc7/nWJloK2vzDYfvqx2G/wBP6WlutR8KWgblncDl1cY4uDjyVIZlK
         pMow==
X-Forwarded-Encrypted: i=1; AL+hErHdZ/gkXzA69ii3/O5ISI2y32FRQWtUJ2A+3d0CwyeMh48uH12PNDGupw+uiaQKNMfcA5kWLVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtJlpMhikggY4YgeLyLX4MD/7hWZNkIX4cIQbIF6jjEbWy4aem
	9333/NJd0bYEq93k5XYn7ebZO8VhbEv9L10P4RGtSiB21064FbMPXIvQ4BAOKiBTXA==
X-Gm-Gg: AZFdTZdduybQ2fDB8CvxNi4xDHxqxccRYiBGfn+XInNAiLn7kKHjEmItrTlgNR2eNVU
	a2UymhnDZrJYLy6VGDcPQksodwTF7LlthKVZeiR3+3/1rZQtqnAco1yTuYwz5l7Iji1QkCivlN5
	S3nb9Y1vYAmRAQrCGNzBZCHC2vAGBSqix/qj6CRPoG2VgjrtkVpzFiW7aKDW9w0INaUCPIbGXmj
	9bZjC6BhCPDHciRfFEbz0m8/GI/QYEFAkoxC0urkccETXN3JMtKdT/60PT6Ir+vIelt0CAz635y
	dkCdb4d8eFTCpliKWJ9NEN3fzaf8scSpcwSWkgHu/jXZWbW7+BR9IopuI+DMlK8NSGQsn3eqro4
	U2J0oPiCQ0mRpfisDzjsPonngE9derPVSs6vlmx7dK3N1woXiXH35Kbimedl3MJkTLvUrwMBuBd
	SYJlbJv1+tkyB2K6ANASRHKgr1ATT/KTQG6Bp2mK3GPXRwe9QNV48V1IFf9aeg6ZUyVeM51XA2e
	gfaecID87QyFIFGWYl5Gyh6w3romkOMKYoXnJocMQLiGqPMH/oqLNsAmVQ57g8kPT0RLhkQVuju
	UiBhMbVJI0N3VJrdA/MQ7g/O/TYejhjH6p6S6SxT+NuR3EsSYNjH5scWw8Ukf3JhxG9iMK9hupN
	d2u6jfpMjny9giJJON/b5X4TdUQ==
X-Received: by 2002:a05:7300:748e:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a84d4fabbmr2358983eec.5.1797591982052;
        Fri, 18 Dec 2026 03:06:22 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a41a682d0sm30879382eec.27.2026.12.18.03.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:06:21 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device lock is interrupted
Date: Fri, 18 Dec 2026 11:06:15 +0000
Message-ID: <20261218110615.3324913-1-shivakumarmar@chromium.org>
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

USB sysfs attribute callbacks that acquire the device lock via
usb_lock_device_interruptible() or device_lock_interruptible()
currently return -EINTR when interrupted.

When a userspace process (such as usbguard-daemon) is blocked waiting
for the device lock while another thread (such as hub_event()) holds
it, entering suspend freezes userspace and interrupts
mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
restarting the syscall after resume, causing userspace to fail with
EINTR instead of transparently retrying on thaw.

Return -ERESTARTSYS so interrupted sysfs reads and writes can be
restarted automatically on resume (or converted to -EINTR on syscall
exit if an un-restarted user signal is pending).

Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
Cc: stable@vger.kernel.org

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/usb/core/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index cf4ef7fccbe18..9afea42726fe0 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	rc = usb_lock_device_interruptible(udev);			\
 	if (rc < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	actconfig = udev->actconfig;					\
 	if (actconfig)							\
 		rc = sysfs_emit(buf, format_string,			\
@@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	retval = usb_lock_device_interruptible(udev);			\
 	if (retval < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	retval = sysfs_emit(buf, "%s\n", udev->name);			\
 	usb_unlock_device(udev);					\
 	return retval;							\
-- 
2.98.0.rc1.299.g237ac43ce3-goog

