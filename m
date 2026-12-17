Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536341;
	b=QKdodBkqCZ1Hfm7F7o/FrgPV0IOa30tyUPjQ+boqjNomD1WOQ+vtH7/0yzrSJfRv/JOk
	 /AjT8wNkmLq9StnX1R3Lt924sujqnV6q8GzoWuQ4vDQc2CPUv4oSa+H2w8avnL2Vymglo
	 gJSlzOfrpATS8MPt9hML1aeiTE4nodi3546aStZdDCRkukqTyuq8Itqr3c/yVSlCs+44b
	 wZnIh9aaa7xLRqnyP8tmFOyfZ6AQ2l7TtvL2KX1jqjVP7+A/5ebwqLliUaT18J/yhFJe8
	 o5NN3ciom/RyLYcMFPfs5HqnGGAit3hRObD4Wqt/iOMqN5JFjjfWpRxaRhlT0OG6U8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6MLvS7J2h44nZDXb4Q9locUiqWlmjlKOpnGM7EcwSNw=;
	b=kxhP5+nUEjebS8KDnhddIWVkOW7mTB4+Qze8P8pcc/oRlNQtTuRYtFwgZYHgXWoisRHt
	 OZn6514H0Jqnk4jc2kXsWinTombZcXgwVHBHGC8qnd1DWXRKi9FFb/x+m5Cm2sCR0pfPw
	 IuCMnI1UbQ6DerDFhmaUpQfpCRuRua1UVeTdyuFjJI68UzDvItDqP/wIiZzB8y8gAMaU1
	 g4sVu/QpxAaE9SaK+Yp/qSx7BAcx3WA8USTkSyvts77xS8bDeWvsYv7uRQmCzg3VsDRRn
	 oZTVn1kYkv+asx/IVQRPY7nx64uAvaZOB6UNCWhhp6JZxb0nXapUwCaX9LoiPsFNRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsyw7oUJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349CC606A31D;
	Thu, 17 Dec 2026 19:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsyw7oUJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5C41F000DA;
	Thu, 17 Dec 2026 19:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536340;
	bh=6MLvS7J2h44nZDXb4Q9locUiqWlmjlKOpnGM7EcwSNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gsyw7oUJWDrKedyLsRraj3zZ86Y8BjaCcM9/qKCmj7Zf4MmaGjk7LQYLeLPqjJ2uD
	 etmoQDLLh0djN1G9NNVnePdDLFXBv5gONmNzSO45KlO6L4pgXbv4FEISENKzr9YxWk
	 KJHePidrf3EQfk9PWtHwDuVd2m92ldmgIyhllRt6DVPjvhRdr1NUuWjMeKLikXvRLK
	 oOcUete7hcgp1c/ryrDujtsEFxhjjeZ4UHrRX/WVHiBWkHf5QcHjW7yKSl5OY1Lev8
	 WCW+p4DDprFf2y83n5SkmavCIvtq9eWzx4LTIDnoRGBqV4TQmDqDy5W284x3BgBtxG
	 RlCCVkKzTWuxg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	David Fries <David@Fries.net>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 1/6] w1: Free slave structure in w1_slave_release()
Date: Thu, 17 Dec 2026 19:37:42 +0000
Message-ID: <20261217193849.3686613-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>
References: <20261217193849.3686613-1-lee@kernel.org>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/w1.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index 8b33d933a582..90f2860dee3b 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

