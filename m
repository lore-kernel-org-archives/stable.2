Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862619;
	b=3TFW+by1oYKpZik8Zwsa7Xmmp6pzBDre1rpnHwIiNKhIVeXdJmjELXAdVd2VDrKFFY32
	 wKTrphZXmeuH9ezscM81/4EmpEMnkJYgbVWYx7p8oxkWWh0B50+ERsehlJAhKRx8mLiTH
	 OLtXM12PnoMmm2Usg3p2//zycJp2J32TxHHfnLjXboaCB1M5zCf7oT8jC3cCjkhZEp2zU
	 6ZuPUwIRkyDjD+ZhkBf+OhcuW4B21yZOGT3xAVXb9irjILCX3Z0bdWk6KQBl6Z12khvB4
	 lIdVgiEnKKUMDlkNIGVBP56+WrUZgiliktMNT4oRKc+ceRcjMJUMPI3po2imEbyZ2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
	b=ocZEdBjMN7pnivsT42NhP2ll+p0LxKcbokbEUkiOR9MLkRFOUwQMnN+1ZGWC8s/gsbOp
	 ZtR9hnaSG7N+bx2Sbuk3T068c5+AyHKrdzlmQ3gko1hKLslFT9IeeCxbOoRfZ5fWRBHXi
	 HMn+5C/aPfI6e6RqOvf+3KIEvAfXnQDvrgnkeceofZX/Y+DJ6Fu0qsTKMJP2MFLn9CZD4
	 FM5oBcgfSbFIOC5eK8PHaHwiLjA1dlSHW4G+h8xt7HX8VRA/qBrXBpDQBYCOnt2Gack9B
	 M74aHY0EjOhHcrXpTIUOIUkMQ/2JV05cBjiowy9s0siyvi6HuXQ35kn47pmfkKkJgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPVNoym;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE31606A682
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE31606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPVNoym
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f52b18e6d0so20316005ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862619; x=1798467419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
        b=BwPVNoymh4FRCqgQDToz22z4xGzJ1fPHHrTLCdCpw+mrrmYNWkB6T6ixYeHOBynmDK
         +Y4qhGp1Ekh5KMfbR3IU20bwsSWpN3AxH99+xy8Pu8wUiin6jIwQUz4MOUkXOQHJuprD
         98sMx80Q7hsCVJqHGtHeAMKujAip1D5dOlMXhdynoqAcWo09WiT8OUV40vuSEsYQalAp
         S091BowcofmznwpylwyrmaCGzjwDVxKwpCHH20Bzcbuvrj6sXl1z4NR76TXb5/4b/lv6
         OQiMpvIfWlNBlF/RFeFq74KlyS0Sy1beR0XodEY4e4cFLuwEJSykiS/IqnSE2C0cIlv5
         HnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862619; x=1798467419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
        b=ejhEm0XUVJDFdYst17LS6G+mqlP/YSWYqnI54fhV105iprEOuCNsW7v6bv/fUapZam
         wRqq0DQ84YBicdRWlMBH2j5qQRWKhVUWHEwwmVKFuh3LB9xeadpZ1Wny4DhFGdtM0rCU
         W1GCI94GftEUq75JgXje/TOkazNT7zRGqdfHz7b9fNLvAThsFCQZyqpSLrmNwvA/ZNwH
         USMLlygyhJqjS3FNhBUDPTmbcnOzB5iljyljS5O2HEPDFbJxJo5jc6Cl9HHJQQURlGCV
         pE959Swbquy55ZRX/WVH4FxUhRZlVPqYxIrXJUDYRsZwMAhiuW87Bsrau4Mp6cYdiaIJ
         6QJQ==
X-Forwarded-Encrypted: i=1; AL+hErFscN9V+gIRY6cHWgAZ0EHvGBtxF3La74JzugQlh/QibaE8YtWtSyzUsLX9K18zO9/TLWch72E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEaE1wC6+7u7dV30Lw6fYL+cY4KJIHYi0+7T/iXdKBA3WxeOC8
	sJKLc3neV+DFf8MH/+ovv+kHyTQ/wfH8UXWxN31kfVMmgRDHDHRY4gc=
X-Gm-Gg: AZFdTZe+KvW8GxAuOi2Kzu5gwUFAj60MzlUbC7yv6up4GEs4Nq94sAUz7M/6M2YEsdM
	S0BE3nU5FpBpkY5gMoORlBNQ9xJ6jtSC51WyaDPUEqYiETeHPhR6G08oHPAqlEAbcLKFHMCrnvQ
	fK4OgJZvoHFc2D0Mgjfn8H/zi/aPOK5+Mq5wG+ajNQ0TiMJ0xI9unnqAWZlDjoUvC/sjg8a9d15
	HCa6/IWtazCOmWcQoaN1mzYflpBgEPI3Q99xV9DLLfSdhqExPWBYxtvCxBBAuUd+j3V+hbViSwp
	hgdit4co7T9xUup1FDeqotFctrgB7RvTtx59LLRu2Oe7IYCcLRU3Gxpmh4w4eCq4f+ufy8LZrv0
	ysDgysjPrtW81sjqR8gGw6nu9ZFh47Nt2bwoO1U8K33bYEohUWxITSlT3E/iIkRTrJQBunkgPZ1
	/vAOFCSTiwx+Uwx0ng+dp5MGrFp2DiB2V9Vnl0hmr8nNJPn8ReACrjOB1qOGm4SHQVFxL83TUiz
	w8w5/6fG8JRFlX2x4zuyJUmV/lgJaAnLDrd9ww0rFWUEGzSF+1YSnb9X8fpy7g5WmUwhf8X6aph
	9dbN3tl7I2dQboZ7jGdyybcArisPFbFrTYuwUwAdcE8XLre1sFDyTu+MxdNgVLew+Vmgm6JUL9z
	YdKT2lFTIXkyQDw==
X-Received: by 2002:a17:903:252:b0:2f7:649d:2aab with SMTP id d9443c01a7336-2f7649d494emr2826735ad.12.1797862618441;
        Mon, 21 Dec 2026 06:16:58 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] media: microchip-isc: register the media device only once
Date: Mon, 21 Dec 2026 22:16:51 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-2@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215-vc-418-f9d2712d804225-0@gmail.com>
References: <20261215-vc-418-f9d2712d804225-0@gmail.com>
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

isc_async_unbind() removes the video node but leaves the media device
registered. When the sensor binds again, v4l2-async calls
isc_async_complete() for the same notifier, and media_device_register()
allocates a second devnode and overwrites mdev->devnode. The first
/dev/mediaN stays registered with nothing left to unregister it, so
after the ISC is removed it still points to the freed isc_device.

Keep the media device registered across sensor unbinds and register it
only if it is not registered yet. ISC remove unregisters it.

Unregistering it in .unbind() instead would break the rebind:
media_device_unregister() also removes the scaler entity and its
subdev interface, which are created only in probe and in the first
.complete(). isc_scaler_link() would then link the sensor to a scaler
entity whose graph_obj.mdev is NULL, and media_gobj_create() BUG()s on
that.

With the media device kept, the graph is complete again after the
rebind. v4l2-async re-adds the sensor entity when it registers the
subdev, video_register_device() re-adds the video entity and its
interface, the scaler entity and its interface were never removed, and
isc_scaler_link() recreates both data links.

The rebind itself is still not safe: isc_async_complete() registers
isc->video_dev again after .unbind has unregistered and released it, so
the embedded struct device is reused with a freed name and a freed
device_private. That is a separate problem and is not addressed here.

All .complete() calls run under the v4l2-async list_lock, and the media
device is unregistered only after the notifiers, so the check does not
race with registration or unregistration.

Found by our LLM-integrated static analysis tool under development.

Fixes: 920b2665f392 ("media: microchip: microchip-isc: prepare for media controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_MEDIA_CONTROLLER=y, CONFIG_VIDEO_MICROCHIP_ISC=m, CONFIG_VIDEO_MICROCHIP_XISC=m (objects only, no new warnings).
Tested in QEMU with a fake sensor under KASAN and lock debugging, as described in the cover letter; not tested on SAMA5D2 or SAMA7G5 hardware.
Trigger: root unbinds and rebinds the subdev bound to the ISC notifier (the parallel sensor on sama5d2, the CSI2DC on sama7g5), then unbinds the ISC; the first /dev/mediaN is left behind and reaches freed memory. The rebind step also hits the video_device reuse described above, with or without this patch.

 .../media/platform/microchip/microchip-isc-base.c    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/drivers/media/platform/microchip/microchip-isc-base.c
index 963d5fd53b58..335b364f652e 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1851,9 +1851,15 @@ static int isc_async_complete(struct v4l2_async_notifier *notifier)
 	if (ret < 0)
 		goto isc_async_complete_unregister_device;
 
-	ret = media_device_register(&isc->mdev);
-	if (ret < 0)
-		goto isc_async_complete_unregister_device;
+	/*
+	 * The media device stays registered when the sensor unbinds, and
+	 * .complete() runs again when it binds back.
+	 */
+	if (!media_devnode_is_registered(isc->mdev.devnode)) {
+		ret = media_device_register(&isc->mdev);
+		if (ret < 0)
+			goto isc_async_complete_unregister_device;
+	}
 
 	return 0;
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
