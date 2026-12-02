Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204269;
	b=SjhQzUyOUX0Rld9/EIvbuU9k1Ov+uqVyVDFRk2Jrm3BWtS2v1GtJNHI9ITTo0meGBcUu
	 2ujhbS77FPlmklrqCPB7iQXjY0tCcHPDjMMX4/PTNy0duQjnXuHXkKGMTJpZWSxn3zdRS
	 M7sWoBKs8eGAWHzTJDkBAU2w4JxfI5CUz5OKeUO1GkiJQE00AYOxRn5aulqZyIeYzIL5Q
	 qvkW3YCxRvTkLXOHsA/4EfWYZ86QTEuwF0rPpJK2SRJYE998zUttH8fR7CEGxfnggzy9Q
	 fybk/ruIMW+wOkv8m3XKcUBTeVbODZwRMmKwuFqgCVIykolc4DKwUSn5QzxDPLMxp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s+/2aWRWf9uTRkZnz4IW59/wz4cvueBuT88NVCcLENc=;
	b=CmTx6DgK3kMjyho/qmSVGH8D78eQdC1w+DlO3b6tsDrr6y58N9MXJnVp7VDZN+ia0oCE
	 XvDKuNoOQABtFn7ffYbMwAmO7xbE/hHIBgz0f8NbssziroWNsmSR96wXSezbZpgOmpWmU
	 +q9tzCctt/B9lY7GxxXds7oKuGEpphVPQAzU1nMr+GZawO3QqxqLeOAu65SwCh1qI2jhu
	 Ltr9rW0X6C6HTv4f99nNrGoUH3k92C8ZZ6qlhcy35bQALx4naZsZCFOf16D8FR03dIhjG
	 DJkGlBpwxkNw+twrHmCR1rUV70FdPpnPJHPHK4iV5RWiuamoll/4zvnPI1LKNuH75FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1dbyg7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7707606A31A;
	Wed,  2 Dec 2026 09:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1dbyg7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352F01F00897;
	Wed,  2 Dec 2026 09:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204269;
	bh=s+/2aWRWf9uTRkZnz4IW59/wz4cvueBuT88NVCcLENc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1dbyg7VQemH4CiqFplkJ2I4l99Kfv3LA/S3Ee/QVpEX5Zjow3trm8H6Cel4pOk8q
	 sCM2bjM0N7+FvJGFVs2FPxNQFTxSGqDZFIPZ8qNuvgV3lEhEEX+myvirrsHu+jLdxs
	 +qXLEcSEZJxoufMn4qEEZ4eHhO5wvm0QOFVvjwtqI3QPbQIk/IANGdgiaUfk7MvOrh
	 7IRcwmsfn4NXfKOLjr3hiuH/O3McjXq5FJr+PZfR6zOs4xtiMAkoXDxDkM67+9SjrZ
	 BGi2hZFJKgHA+LBEQuTfJpHMMHkO2ljyUi+sRWRu3+iyjyjZjeTGflCBmK7vEuLJzI
	 lfBzyUR1IhEAg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	David Fries <David@Fries.net>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 1/6] w1: Free slave structure in w1_slave_release()
Date: Wed,  2 Dec 2026 09:36:43 +0000
Message-ID: <04fc999ac2352c9b97aaa284983a2a44bd0c12e4.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796204137.git.lee@kernel.org>
References: <cover.1796204137.git.lee@kernel.org>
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

w1_unref_slave() calls kfree(sl) immediately after device_unregister(),
violating the driver model lifetime rules.  If another thread holds a
reference on sl->dev (such as via sysfs or device iteration), the
embedded struct device is freed while still in use, causing a
use-after-free when w1_slave_release() later runs.  Similarly,
__w1_attach_slave_device() calls put_device(&sl->dev) on registration
failure, so freeing sl in w1_slave_release() means
w1_attach_slave_device() must not touch or free sl afterwards.

Move kfree(sl) and the final atomic_dec(&master->refcnt) into
w1_slave_release() so both the slave and its master remain valid until
the final device reference is released.  Adjust w1_unref_slave() to
decrement dev->refcnt only when refcnt remains non-zero, and update the
error path in w1_attach_slave_device() accordingly.

Fixes: 9fcbbac5ded4 ("w1: process w1 netlink commands in w1_process thread")
Closes: https://sashiko.dev/#/bug/linux-8d066669-dde3-4c3f-a842-12383edebc99
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/w1.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index 4eb785c643c9..048cf8cb7f6b 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -75,11 +75,17 @@ static void w1_master_release(struct device *dev)
 static void w1_slave_release(struct device *dev)
 {
 	struct w1_slave *sl = dev_to_w1_slave(dev);
+	struct w1_master *master = sl->master;
 
 	dev_dbg(dev, "%s: Releasing %s [%p]\n", __func__, sl->name, sl);
 
 	w1_family_put(sl->family);
-	sl->master->slave_count--;
+	master->slave_count--;
+#ifdef DEBUG
+	memset(sl, 0, sizeof(*sl));
+#endif
+	kfree(sl);
+	atomic_dec(&master->refcnt);
 }
 
 static ssize_t name_show(struct device *dev, struct device_attribute *attr, char *buf)
@@ -761,10 +767,8 @@ int w1_attach_slave_device(struct w1_master *dev, struct w1_reg_num *rn)
 
 	err = __w1_attach_slave_device(sl);
 	if (err < 0) {
-		dev_err(&dev->dev, "%s: Attaching %s failed.\n", __func__,
-			 sl->name);
-		atomic_dec(&sl->master->refcnt);
-		kfree(sl);
+		dev_err(&dev->dev, "%s: Attaching %02x-%012llx failed.\n",
+			__func__, rn->family, (unsigned long long)rn->id);
 		return err;
 	}
 
@@ -806,12 +810,9 @@ int w1_unref_slave(struct w1_slave *sl)
 
 		w1_family_notify(BUS_NOTIFY_DEL_DEVICE, sl);
 		device_unregister(&sl->dev);
-		#ifdef DEBUG
-		memset(sl, 0, sizeof(*sl));
-		#endif
-		kfree(sl);
+	} else {
+		atomic_dec(&dev->refcnt);
 	}
-	atomic_dec(&dev->refcnt);
 	return refcnt;
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

