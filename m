Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844497;
	b=H6KnWGHNDClHqR9GLdqW72eOsUGCSTrSbqZtOjVQP0ZmrDUf4xqsTPqga80QlxAPOUe/
	 F9+FnLATxDA0iF6Xn0daZHmV7fUA9sHyuDtz5+zJfG7hfrLEPJgy8NCruDBMNYHKaHzF3
	 tIPioDpC8Fzm9sr8JyiLOspFmj2ty6dQn24rIpPZa7alW2Rw2NXWyabb7HenJTxjATFSi
	 S5oWWLgcVpj4vnCIg1PZq14yZOsXRZfjfCo8UtiqUrMvuFZuGbOmy8E/BZRLbvOOzqje2
	 MppmnZyre8gEEpeuYHArmuUs0k4CUZUn3C9dLoW5HsHux2j5PAJxMayTeDdWG7F/ZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
	b=oOZqa+RCfKITQAiNxiV4B/vBmO64kf1wyVAs0YgId9T2MTmnVRkTfqLXGym+0+EiiGI6
	 V7hNJd27Bv6dJ3RR6EO/oE+QSoV39P+drMbW8fCG/JPBhTYB/QlWYNpvZ/naJEC/TFsU/
	 0sjwbqox6afC2ffAzpP0BMLV6ygp3wsRVqdy8u+ouS6jEIfSVj3ybWV23M4ynVnCITrAI
	 YZx9EEMuQcuY7RqnsAwVZL3nurm7blKb1Fj/WFSYxXvBrMqt+rmRFA1kTUKsxKKHSN+vU
	 ErgdpMzKzBICzOlo2OJEggYng5zoxD6r4lm3gFtYsZh5MGBngdHCbOVWaSva18tVsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56F3606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56F3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so8526834eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=KS7yK9oClkDCi+42NMD1++7BQeoJmqyHzh4hAjQ+ADWwrUAbfpAxv4n5zNy3c/uepX
         BznOtB00n0lvibpGu9PpnRaxD/Tx3/gE/JjQQrb+gTCmTxqyPrWSvJGzjYQnWlBd4+8J
         0ULmkAX8zEv8KhzNa6oYjSWBSgr6VLblb9AbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=gmgINLdueCsOKhueotKRnc7aw8HJcgUDt1GLAzTOTjBsYZGnRvsJ/uXEZJQZkRV3oV
         GJKKH7Y1ET8p++vIVXniwurSL4KRGBi3TQPjz8lglXs+h7hJl0chHgoXFyZNiJQ8OOS2
         p/tvcD4idB/sLsxlpKxHu/PqZSxKLAeg0qJRKAMFJu6Ucc3emoKsDHd2U47u5Nk9qzwo
         zmXBy3So1Eutg3yHPCWNnLiBiuREIMwsGTx1Q2rTtqa/BfRCaCA5Db0eWysZxz9+k7J4
         qXNmwmKf2A9qOe4B8ly8v8Q7WFKd4MR57pcuXYx8qOmpnyLT+jJW3DxzfpK/rbUSg8jk
         1YxQ==
X-Forwarded-Encrypted: i=1; AL+hErFXgg30MseZhUGGThAgLnutzpWmkAbnKsVqt7L5Za+iDbq2Cs2CzlA3WT8gyed2pV3byIp3Bgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQAbH6ZuWjUBYt5hic1iOocsYcfiykb3bbQn6uf6bRgIhDybhX
	DEThLJhrdyoe7yFWXW20uuOzy8JZ3UbtNlzhoPt88L+b21IEw/V2aspLPLzHvQ/65Q==
X-Gm-Gg: AZFdTZeo4qJCA87CZcfjj9MiUZDc8rMsatnltFmgXRFxbVWzHJE9WtGUU9tFgcedL/u
	ncF6MECkHSraIex1MCJCW111LOSE5ErfvJZ4DL30IpsjvLBBBZrSMluu3srvFrQxUnLtulPaY9B
	gSH147eufGlT+n6+54VV47NjlM3PL3AKIvQIdSVYQ7q8MagErWlHJIk/2HXq+DTuI2TP4nFEx5D
	YsilRJem4o0nIhYDnRM410tNQ7QxOmw2lGDUTeOQuuacJJWc1iIkQQYqak8WteX1Rh/f0+D5MNh
	SINo5heOcP/Dm9NEWF4svwW0qCT9CZRVHTvfivB8f97IQGLcvxCr88LM/8I+TvHtOg8Dlcl7axU
	gts+7zsnhaRELNFsWu/2aK1LhcVZq4aBXibkBLstfB+ZA2fhhXLoMF5JDpLifB7YHCXCIYb2PM1
	AXIscfYXci+4zSdgRRwiq4Q8bX1lMLBsa7bd92YMkrjyug2MbgzeGddKP9qT9wQXBSq5JICUUmO
	3wzK/be7MFB9Z0sE24M4P9fUfh7u6sU8TfckBBbNbpSjhskZIbYmowU2Mdxf4Cs44pCaCW7zMSn
	dhTE+l0Adfwp77KwahKeb3WTTZ6SjvfWIi21pOyJ1mIoI9WFzIkpd1FrfGJOImy7oO9Wl8ZhyIc
	yIXkAMj7DEWlwFdYOERo/i6k+
X-Received: by 2002:a05:7300:5415:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38a9cfa8874mr9712777eec.23.1797844495537;
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a392856sm22009766eec.23.2026.12.21.01.14.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Mon, 21 Dec 2026 09:14:49 +0000
Message-ID: <20261221091449.3574914-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
v1 -> v2:
- Removed blank line between Cc: and Signed-off-by. 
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
2.98.0.rc2.307.g244b56dba8-goog

