Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521683;
	b=r+zgqCuavpKYXLTZGchkIf9aCvlogFe52E40EOl/1Mxvh0AWKsbTtKcy46NGhK3nJ3Sq
	 +rTPYTZBBwEO/q9A8dEcyqDKH7PSGj7EnVKUCsMiLf2i1WILWUGDU6/5E0nSne3Jv/w92
	 7zmkoQxu1dSD6ffxysYFT/UkjbxjXCjq9G10dfpAeqDMVYUZ3eIFKHQHrve8o4kQWlQ0Q
	 XYVwE0UmuKJwt1r1fnRJsl4eczZKPKvKHjq1ea547ovt+sGyPs6X07d7vHzjFXxDZo1vk
	 k9qJ6d8SMRVAXms4KBclDOgzdE+GzH/wwL9wzTDA5u3gYhvy8D6UXcOXUX++pTUkPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
	b=wH0wbnBpT6uO6bHR2XN73D0mHpZQDSDgRL/qUWddbIk+pvI7V0it0QuTJygjS/rwVdX4
	 bnNAumDSdw0wGdpZ0XLN3IM5Nnb5Tsgjz0V2tCjGu0bi3KRPrwiLS/9W2Ctr1GfgFloNu
	 JYbbFi8gRYYvmhWKoeHNcARwUzACtqfTX1Grb8Y3Juezi3dXRuNVG8YJqbFIUGwKI2UXx
	 Qk7eYVRRuElhxPtB0bpjGMjzrhVsu3vh7cCswqHcvaVCPf+dFryTKAuZhMWQDsC9JAI5h
	 wAWh8nM1z3/0bX48V3LTWx5B5aYSHe94gB6dlyl7huz7G60pASFXXOZXmK3tv18C2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eny752b7;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C42E606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C42E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eny752b7
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf160dso712660c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521682; x=1798126482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
        b=eny752b77b1nY9BuxdqmJxzmCrpTghFECSv7oyZAKLPXL0MZPCu1cUH+y19VDbTYk8
         tPXIVAx1kHQCOtdc9+c487YVJ6CMODCUv2dljo/+/yQZ65hoyc09+MiygME9ouUUZxPx
         US7q17dxQRfj1tEjUmnkilZ9taBx2DPXbMOV7uYc0fo05bKxNthFojDnTF31Jq5T+RdU
         pvYod66/nkFUNpl3jKvxlBbjLco+Awvelp0Vv2NVjOtMzqnlliZp0VJzPeKm9UW894UX
         qcRJaOCdyIl46D43E+N451vbdKXkgMGTBilrVs1MzF29Y8As9ccISOp+4AnXnSRB+7i4
         7rdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521682; x=1798126482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
        b=PnTDyAvSKuRJJ9JdmfRrsl/aTspIz/g398+/m5CKPHVZtJaSDrJcwUPpt8HkpaPHza
         HnocSWUO2PIvo0rty0RQeUfU8ciC3HdPhFho6rv+sRt9Mdt+i1r1CWF0tGMv7rTAZc09
         8aqpTkBnOMgQhHX+mBE2ypd//FFkDW7OQbJsHJlroXwJqebPZ6ynp7Kbwu685+ynSYdU
         3EgQx5/vPtuCNYzAFH1Dz9iHkIPZZTc/r0/baCixnHJB9L7uZIofr1AinwZ+qpeiylIG
         Q8SzIZYs74jcQ1SmEe5KeAhkDMi4VZv0KFHG5hgKVI+WOVz7DwDZ7HdjSVit/hnc2Vhr
         Kq5Q==
X-Forwarded-Encrypted: i=1; AL+hErER+uf7r+DZmaxlZx27HZRMriWbLBNdRlmpaeMUQzQEMgLxVFgSzv2Ktnw9Hj3m2mSqRv2dR+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uERDTcSRmrnFzRK/m30ibjOzqABwdwDdZYRjbBBJFaNMr3US6+1
	qNOQanQdKXQhVb53whK6SSgBQ92+7n+SY9Kx5RwNejLmWB7SoCOQfRuf
X-Gm-Gg: AZFdTZfu4G6xQv4D4uwp9qBnY/AJ+WWTso1wFQExWnpSo1/p1A6EnTIcgP5t8SQx2P9
	7WNC7zWG+s5mUWq+iq4MDCYP7FILzi/AQVwsk+vB6hb/QWbKnbDZDIfWt3QRdLwVD3jIWZZ92sk
	dnetYeGd5iBxlNtY+odOyfkkHWj49YRqmPsLLCsqvxEkp1rnX5knPnsPqSysdFtyAe7Eso+DA0T
	6Md7N4QqAc+8Cibi3cmAQC82Y8N8FbPDfJxup3JcxwCzVveSNcS68EyGR8BwXzxzVfaofLp2oW9
	t1TJNU4AA1PjfH0E1h5GpIqiwVi3j8q6XjFPH27Nuwf+dJoxYHZvwXfAoh5EK1jVsFH811f3lwf
	oR/Cug8GQGlEgY4jB0XBkaeHnrAUhGxuhQNvPtar1kyhFB5lessaKxhxXinMOouqmLZgcEKCW2q
	pxCJEWw1JMovwTyUEIawV1KL71jyCWUD79bwHqLO9deoanN4pXOAoGzP09YReIHGUph1Q9ndsd7
	eg9ioXBLD7K1P56lmgBSAXKrfolPBYFJZ9qVHxVgRJt9lis7N3xtM61huOxt7oQeXq4wbYy6D/W
	8DaKJpyDS9ypplhBJ7x0Dtjo+sV/fnKxSvstOwSzrEk3McL1yaF2fqkC3Ag=
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr1985879c88.17.1797521681839;
        Thu, 17 Dec 2026 07:34:41 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm17728384c88.12.2026.12.17.07.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:41 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Thu, 17 Dec 2026 23:34:34 +0800
Message-Id: <20261217153434.3949054-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

uvc_ctrl_add_event() calls uvc_pm_get() and uvc_pm_put() while holding
handle->chain->ctrl_mutex. Both acquire dev->status_lock, establishing
the lock order ctrl_mutex -> status_lock.

However, uvc_status_start() and uvc_status_stop() wait on
dev->async_ctrl.work (and uvc_status_stop() can call
uvc_ctrl_status_event() directly) while holding dev->status_lock, and
uvc_ctrl_status_event_work() acquires chain->ctrl_mutex. Subscribing to
a control event with V4L2_EVENT_SUB_FL_SEND_INITIAL while async control
status events are arriving triggers a circular locking dependency and
can deadlock:

  WARNING: possible circular locking dependency detected
  repro_20_sub/165 is trying to acquire lock:
  ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
  but task is already holding lock:
  (&dev->status_lock){+.+.}-{4:4}, at: uvc_status_put+0x1a/0x60 [uvcvideo]
  Chain exists of:
    (work_completion)(&dev->async_ctrl.work) --> &chain->ctrl_mutex --> &dev->status_lock
   -> #2 (&dev->status_lock){+.+.}-{4:4}:
          uvc_status_get+0x1c/0x60 [uvcvideo]
          uvc_pm_get+0x2b/0x50 [uvcvideo]
          uvc_ctrl_add_event+0x120/0x1d0 [uvcvideo]
   -> #1 (&chain->ctrl_mutex){+.+.}-{4:4}:
          uvc_ctrl_status_event+0x3e/0x120 [uvcvideo]
          uvc_ctrl_status_event_work+0x19/0x70 [uvcvideo]
   -> #0 ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}:
          cancel_work_sync+0x69/0x80
          uvc_status_stop+0x39/0xb0 [uvcvideo]
          uvc_status_put+0x44/0x60 [uvcvideo]

Call uvc_pm_get() before locking chain->ctrl_mutex and uvc_pm_put()
after unlocking it when V4L2_EVENT_SUB_FL_SEND_INITIAL is set, matching
uvc_v4l2_unlocked_ioctl().

Fixes: a03e32e60141 ("media: uvcvideo: Turn on the camera if V4L2_EVENT_SUB_FL_SEND_INITIAL")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/media/usb/uvc/uvc_ctrl.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_ctrl.c b/drivers/media/usb/uvc/uvc_ctrl.c
index d2f722b..e4173ea 100644
--- a/drivers/media/usb/uvc/uvc_ctrl.c
+++ b/drivers/media/usb/uvc/uvc_ctrl.c
@@ -2298,11 +2298,20 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 	struct uvc_fh *handle = container_of(sev->fh, struct uvc_fh, vfh);
 	struct uvc_control_mapping *mapping;
 	struct uvc_control *ctrl;
+	bool send_initial = sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL;
 	int ret;
 
+	if (send_initial) {
+		ret = uvc_pm_get(handle->chain->dev);
+		if (ret)
+			return ret;
+	}
+
 	ret = mutex_lock_interruptible(&handle->chain->ctrl_mutex);
-	if (ret < 0)
-		return -ERESTARTSYS;
+	if (ret < 0) {
+		ret = -ERESTARTSYS;
+		goto err_pm;
+	}
 
 	if (__uvc_query_v4l2_class(handle->chain, sev->id, 0) >= 0) {
 		ret = 0;
@@ -2315,15 +2324,11 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 		goto done;
 	}
 
-	if (sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL) {
+	if (send_initial) {
 		struct v4l2_event ev;
 		u32 changes = V4L2_EVENT_CTRL_CH_FLAGS;
 		s32 val = 0;
 
-		ret = uvc_pm_get(handle->chain->dev);
-		if (ret)
-			goto done;
-
 		if (uvc_ctrl_mapping_is_compound(mapping) ||
 		    __uvc_ctrl_get(handle->chain, ctrl, mapping, &val) == 0)
 			changes |= V4L2_EVENT_CTRL_CH_VALUE;
@@ -2331,8 +2336,6 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 		uvc_ctrl_fill_event(handle->chain, &ev, ctrl, mapping, val,
 				    changes);
 
-		uvc_pm_put(handle->chain->dev);
-
 		/*
 		 * Mark the queue as active, allowing this initial event to be
 		 * accepted.
@@ -2345,6 +2348,9 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 
 done:
 	mutex_unlock(&handle->chain->ctrl_mutex);
+err_pm:
+	if (send_initial)
+		uvc_pm_put(handle->chain->dev);
 	return ret;
 }
 
-- 
2.34.1

