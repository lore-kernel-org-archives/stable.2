Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423334;
	b=Ms2ed98WB2oRwZrYTSq20NW8dG81QIMGpyC2OWlR3+LrjDeiRzn4ik8T6jGg+7tchY5F
	 gm4K6C7c3XZYRy1rwlHexJebQUQYtD1VUo7IogzWAKzbrcAz41qF9TR2klXIiFQiSQXGr
	 hmOfY/92igcbNlyHNSI28okPshXv6Z59fUrXvmaXhMzAHXgbkkX1drF4QKAhqKHBGTnHa
	 pMPvki/JCsk+qYKjkBzW/TGJcKTKTX/Zma+az3jUyfXJxYOv0DsMAuOMoUWwSCFYyvPnq
	 o0iRmRCWq1E+jxjayudkn998jFBfRUQSZWeNEX/1algIBXXPlA1WQeJXpmoatFB2T1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
	b=n7RJWqM9NgTvfBKHIkZPOlkG0i3AkNJBoLtFso1kDKGg3T/WxEluIDVZe3PL+a9NmFZ7
	 AoAgf8BqiN0HrwauZqGj7pdA+mbu778YDzwLYj7rjl5vjYmP7ip1N3QASF3gTUSQrtoH+
	 ttimIy6Z0gAl/jIm7c1P9K5T6z3U9yES8/7jJVo4ksTUAG+QijgP/rLYiRTqN8FAdNuqc
	 3DARmatLIb6WtT6zDuin824k1u1nflrAsn9cmaqRA0Jc9HFLRT0M1KWjs21qi5iIU4Xj8
	 Gaa66MEyF503azc4oi+pE8jGllBdw/Bc3TSNt7PJboPfsLt/He1avKYj6aO+1agl0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcK6y2VH;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFD4606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFD4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcK6y2VH
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86156cf8a7eso1927639a34.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423333; x=1797028133; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=HcK6y2VHv+cm2iVQ1GoHMK0jQWI2r2A8suP1lpawf0LyFb2ZAnYCIOmvQTtTa1JI2S
         hflLURW7u+PYvuS5NeNMFwhUp6T6AvnEP7st1gWsgSUOSbLDMMkalGhSzE2gkTXnNhiR
         QckfciRf3QtjZzTAUWAKENJMKAkTLntIC7zmdMZUrgHFdq28xdoTjj0OKVnVHKZvyg/c
         x9wiKtj7bbXetM68mO+EbD5yZc3DCdQsUnY5r1cGZw9m07/EnWR2ZkBkhcGdm3761Y/I
         ECb/RRWqoSrCrhF0FJ/K7nxSvm4+QX+0FmTbQrvzigz4NKluILNCfeOyMU/o8VrH8sQq
         le3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423333; x=1797028133;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=Mb2PUf2tLbH+CKK1dcLJAvGe/a+KDYrsUH3nyqE6Sfg/C2iWvudg60CXvD91KGowFR
         7gF/nzG+TSBntxuwfkVYs2JWJqsSiX4nsOSwTJ0ztv5LJAVF/BRRmh4xR0sx4B7nR9oB
         rrxkPeX+0yCCWfp84Pahvxz9lolTLaO6uItfC8oAWAh0ajI+1w6Vgp2n3pqbdKn3xnup
         Q7hJS7fKAC1ic7gOx3hpMwuqvmGwD1Bx3OqptksMEE5LhVMInTrZFsDhvcUo4XucCguB
         QlL28mzy+z0C6Sd7pGUGZQbroyHgXWhA7IjLOc9v/lw9tfQk/PKSaLAb4Neu6wFPETgZ
         pYdg==
X-Forwarded-Encrypted: i=1; AL+hErGeHTRQyPq8XNZ0+ySojpC3WttDT+pyJ4uyO9+2l1VoR3q5nWpL0hCABtS/B5dIo3Iu/GcoD7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dww37G4Fmo2RYlQmdovRi3CVoiaSph8sd2dJufeZ78NVauapm
	uSyMilU47p2uqbc61zB5+NLgFO1xl/X5Qc/YpPFJ1eh+Ewb9+AL1eP4C/VFSJQqligM=
X-Gm-Gg: AZFdTZdYpzgW3T5jJQwDDvR3UwhDKxGw8a4y48fwas7uX3oiLUmbKiJPIBsUgmMq9oA
	4enHbaIdKoQfRY88oF7iMmidOwkv3VTWoHufnxnalzekCgg4nIbASvmv8fgrety0vT1oRJRkaZX
	Th/jExvv9QYk8Pm2YAcxB01kNPhN4XrYeZ+/lDngB/KoiQW8dWfoApob5Pgy6XkHbH2SKRALx/K
	5INjBhv/TH7ohJyJNcXuei0B4fh2XYom1OYQ16vbWajXjQCuVwBbEh1wRZAi0XDiq9VfZiZqNHY
	DGRM8xGKU6rP/X0v3EoWwLTTooEha/IJ8xieUFyUKKzV8PF3U+WfVvbXRQn9NR4FVSqtkkxH9m9
	WBnDMvbirQxor6W2Vu5O9EAiFzApXbXvXP8NpvTG4/nJNjG/4fSe8ybm6yLx/lV2cbL71t9p4RI
	JhoYIrWk/b6+OjAkkG7lUUWS6umA5cHbtcDpj76pqTcCeqtyq9AXDN/2VR9OT66wuPotzc2Jemp
	VuuU/FF7Gcq7o8SfNyfkG02F7yFvTcwfUODFq+XZ2qyJ4Oc3fzwJkeVLSAG1mK2vczVgoQRSLmH
	Nv18X7eUEVMQPqeynk0MMyt03Y1N6VN/szORv6+SQ0LIE+4h0m25he5Mrt6nDv6ty1TDG8acF3k
	od3p9mVwG/SBv3TkqqFxMeZ04hJF+b6WP7mqDU94ff9mi+FNZ/wH3T0fR1iUmhKy3jLrr7s5ovI
	Zf9tH0XIQII3ftazEFuCemq53J7Zx1bnFpKCSip7uc303EPj7TvGGjhw==
X-Received: by 2002:a05:6820:81ca:b0:71a:f4ed:7022 with SMTP id 006d021491bc7-71bdf734545mr4953162eaf.52.1796423333147;
        Fri, 04 Dec 2026 14:28:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f267sm3422501a34.2.2026.12.04.14.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:36 -0700
Subject: [PATCH v3] mtd: leave the device type unset when naming fails
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOuw4CIRAF0F8x1I4u4D608j+MBY/BxQhrAInG7
 L8L2lhqwhQXhpP7JBGDxUh2iycJmG20ky+BLxdEjcKfEKwumbCGdZQ2A8SbdDaBSxo0Zi8cQsA
 UHpApcNMryVAPzcBJEa4Bjb2/9cPxk8v3M6pUybohRUSQQXg11quirut4vKf6PNqYpvB4t8u0M
 r8VKYeC6HrDOVPtRuv9yQl7WanJkVoksz8sVqxma9q+k0q11Hxb8zy/AN3Df0ZDAQAA
X-Change-ID: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, 
 Edward Adam Davis <eadavis@qq.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

add_mtd_device() uses dev.type to reject a second registration of the
same MTD. It sets that field before dev_set_name(), but the failure path
for the name allocation leaves it set even though no device was
registered. Retrying registration then warns and fails with -EEXIST.

Set the type only after naming succeeds. The later registration error
paths already clear it before releasing the device.

Fixes: 6697dae1e2da ("mtd: capture device name setting failure when adding mtd")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the partition-node lookup change.
- Link to v2: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v2-1-09f576bcc51f@gmail.com

Changes in v2:
- Correct the Fixes tag to identify the commit that added the
  device-name allocation error path.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v1-1-a67f332c54dd@gmail.com
---
 drivers/mtd/mtdcore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..50f63a86de49 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -790,12 +790,12 @@ int add_mtd_device(struct mtd_info *mtd)
 	/* Caller should have set dev.parent to match the
 	 * physical device, if appropriate.
 	 */
-	mtd->dev.type = &mtd_devtype;
 	mtd->dev.class = &mtd_class;
 	mtd->dev.devt = MTD_DEVT(i);
 	error = dev_set_name(&mtd->dev, "mtd%d", i);
 	if (error)
 		goto fail_devname;
+	mtd->dev.type = &mtd_devtype;
 	dev_set_drvdata(&mtd->dev, mtd);
 	mtd_set_of_node(mtd, mtd_find_of_node(mtd));
 	error = device_register(&mtd->dev);

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

