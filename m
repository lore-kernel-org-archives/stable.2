Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862617;
	b=xqVuUM+rVm66ydtaLBXqoCNnxONeWIdhgyfUDgMq2PEGxaoSp3fZc0nFQFfL/ofXXhZR
	 0yP+sqGJF7FQx65+neb/7Yb7mRmAG7Mm5JnY17cb1nPJaiUPgzRdChs67uHZSOF0ou+vI
	 Nk0FZENHnMwm1LQbPGjBpk0Bfga5bAP2Gnps6FTty32smcXkIORZkj1Ao8Vee8Upl6Lnv
	 Ap0iaF0bH1EqOU2phiOKa0O1SKmrOSLFQclM/Ncsx0Ty5GafjZ1O6/iZqS738PSELgdIS
	 BJrks+/MngsLDorC82TTcMGyiRLVbs7FR4aLz7Eic51C4B1HPTLJjWA3b022St2dDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
	b=rZxD8VLm/UoYCX3MnLwbw8zT9sQaK2QwurQN0OrQ+rF8XzZJe3cLhFJ8xDaXwTs9REuE
	 BPBelURPJkZQ+G8npZHCelpSgorMtATxuRifa3EeNmKMd6lcwqeB6fg5ZSZjfG/8Mk7cY
	 iDOoXds7Ha+P/htfVuXqMl2JuXFsgwO3FpLqgd05zhrY+c8KGLN8RRc+iaSP3leVaLYgP
	 90En08yi5aaM+NLYfeWqqooHt4ZS1gHfRluOvwTohBuA7o0od2nc5sQGSzAO5G31S9TN2
	 IEFAUwhZEhmK1a14TroBebHodttFPQffAUCzOGt08uwDFx9Rnk3mJ/VxuluAD5SjULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0C9606A33B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0C9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso4413965ad.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862616; x=1798467416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=e2eytePTLUJ/+VJrgMw/DQMkAQ7/O3tCY/oOqVJ7cQhLsDmKHWmRO6vCzhSjHhBQo1
         uplpWBlsDLaqB7zDW2epRGHuPZonNH9eQXC5Cs+ecciPOMdMnq077CbdqZ2gqF/ZPoJ1
         r9TS+UsNyJJIja9Gh3NdAIXhoY9YWSDXAaV/aYyNF/C3ox23kKrDzxZ/NROs4zh8RR7Z
         b9cNyXFX9aby3TJwAlga0qoGN8C1+L51BghZTiNpXA7erKL5/OclCqS2rez2414McjbI
         8gj8OVryzvWUYIj/UlRKizgzIKrCAwbcjT6ws+q4R60rkPsfejX4P104fOT0/v3n6SAI
         NAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862616; x=1798467416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=sp8hSof1Cl9rXZElF+ITiAYrAAUIhyhma7IrgSJ9CrFROcATyfBRP9fDNjDCNzpxsD
         oryi+ZuG8Wcs8n/2rs7VQrUDrlMq6bOJc6QZUQNsh1SxEyirekIglv0Hq7BtQazxRgQt
         w5JfEYAIxzymK87zwqDyfzqEHoT069tS3dNxYDSyohgK/xzkXlOX0IL5fRQPhSp6I2Ia
         8ryVSp8iz4NhEq1FU2GXNscI4CWu2akmJpjXaASeINekAQenGvlWnxpWUDORquT3ETGF
         eoOtkylyEvL2ESwJRDo8uYNty1uWeur0GsKLlyoDPpQvlk/CCJsziUXNf8hfl3O+X3Cg
         10Dg==
X-Forwarded-Encrypted: i=1; AL+hErEBH1n2OfejU7GMU0kayUP63hNGE43jWR3W9HHrxAfLLdXPUxIktM4Midcj+MaQziOLaU8ddDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFibTztuJiJ8hVXGktov7N3nKOSYp3kl43j6YuyDKysDSuM6mZ0
	1b3IDLl/3rL7gi9hcfpVfRI/Oc5bienoi7D848qgwJIgZxiVH5CrlbY=
X-Gm-Gg: AZFdTZc74huj2QgN7UN4Vwq93FJZESioE4txAyeSHViJlObrBm2TPBe9Fevi9fIAv3r
	Gmv3++iNxwM+1RowFkoN+AtgDQn8hMfgLeNKXIqBUyHY1aR8gMugj1qGG2iF6X7LqUhMuHHdF7U
	hvFyIjBTGeRPsOIqADst+PcK5vNQQ1Wb6FtT3x1rE30AMQ/7WLKBclMah2t3/pHIkhOt0he07WY
	fsYGp3UI4c5KHWGdUxjd3qtwjz0uOzE/lzy3JQ17XqQYb+rte1LJJ7/THjr0v7JEQamybU8f8WQ
	JEiEto2M2CkByYbsuUlyO8ewPG9gojMw38UtRIsVf2y3SK3RlUUWYEYhTNKrl8EDbr4q9zP0PUj
	lBQvKicbtMNBJXiP7KnogZ5JqVVkZFKNgIPTW9dAelhkNrimc5EI8Xef5dibZGmHhxOdzPaKxNs
	Kg7HIzWbaBrlSE9uU5jLsaM5hOYdDm44ePhG18GsTzqOYt8NZEq17KIjVAVb4Rn3TWTxM3/OUL9
	bH7POaJo+GZZc1xajcwQ2jdfGzMpaK6YZ3rrxIy2cjpsTg5RFiL4utMwQ1HBpWDtVAujBArJg0r
	9fjeTz4dr2iL2cVG+ZImhbXZ3nYl6ldO6EzW3i9OHt+PvyYGz+fKDhwgyq0Z226ZaMBbkTCiSi9
	3Q7+zY3JREH/+Pg==
X-Received: by 2002:a17:903:41c8:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f58ccada71mr62485955ad.28.1797862616062;
        Mon, 21 Dec 2026 06:16:56 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] media: microchip-isc: unregister the media device on remove
Date: Mon, 21 Dec 2026 22:16:50 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-1@gmail.com>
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

isc_async_complete() registers the media device, but neither
microchip_isc_remove() nor microchip_xisc_remove() ever calls
media_device_unregister(). After root unbinds the ISC platform device
or unloads its driver, /dev/mediaN and its sysfs entry stay registered
while devres frees the isc_device that embeds the media_device. Any
process that then opens /dev/mediaN and issues an ioctl, or reads its
sysfs model attribute, accesses freed memory. The devnode, its minor
and its reference on the ISC device are leaked.

Unregister the media device in both remove functions after
microchip_isc_subdev_cleanup(). A notifier stays on the v4l2-async
list until v4l2_async_nf_unregister() removes it, and until then a
sensor that registers can still run .complete() and register the media
device again. If the sensor is still bound, unregistering the notifier
also calls .unbind(), which removes the video node before the media
device goes away.

isc_mc_cleanup() destroys the graph mutex and the entity ID allocator
that media_device_unregister() and every entity removal use, so move it
to the end, after v4l2_device_unregister() has also removed the scaler
entity. remove used to call it first, so the entity removals that
followed locked a destroyed mutex and freed IDs in a destroyed IDA.

media_device_unregister() does nothing if the notifier never completed.
remove only runs after probe succeeded, so media_device_init() has run.

Found by our LLM-integrated static analysis tool under development.

Fixes: 920b2665f392 ("media: microchip: microchip-isc: prepare for media controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_MEDIA_CONTROLLER=y, CONFIG_VIDEO_MICROCHIP_ISC=m, CONFIG_VIDEO_MICROCHIP_XISC=m (objects only, no new warnings).
Tested in QEMU with a fake sensor under KASAN and lock debugging, as described in the cover letter; not tested on SAMA5D2 or SAMA7G5 hardware.
Trigger: root unbinds the ISC platform device or unloads its driver after the sensor has bound; any process that can open /dev/mediaN or read its sysfs model attribute then reaches freed memory.

 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 6 ++++--
 drivers/media/platform/microchip/microchip-sama7g5-isc.c | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
index 1d029b2dbe06..65ec6d5f1bd9 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -623,12 +623,14 @@ static void microchip_isc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->ispck);
 	clk_disable_unprepare(isc->hclock);
 
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
index 43f718303a68..b8ec24e658d7 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -592,12 +592,14 @@ static void microchip_xisc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->hclock);
 
 	microchip_isc_clk_cleanup(isc);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
