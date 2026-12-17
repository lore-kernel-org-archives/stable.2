Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.136.29.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499450;
	b=sQxrxwEvi85yH48Z8uDpo3+19G9XK7FUDZs9peM2x02J72Ch78amHvGmB39kLISHJUP9
	 amGQ0ESJBnXnDTMFXetVNPtxFoj0Ej4/7bDmQTcjWcKvrK55KLwsnkth1YByZeru8yvTm
	 +h2dOuO4PQ/Fp6mXyKOngInGrkU32plyY1OXX5vO5zKbvR8kCzg0yUhW6PT989SsVWAwA
	 QXDw1liDUAzXVgX8TR0Pb6nISrV7TnIZhoqFfFpGnJXfEeFXir0ejMAFO4DzSFtcR0BVG
	 cCRGtudedeXmL3EdZS/ZKerB2ymne93GGBjkIGCfVMI/iaFyt+uuF0WNMqZLdyqi3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499450;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=aV/dltBw+Das4PpG/+rNh2ZOPYX22UbmMASgTqNFSQE=;
	b=eHbew+1FxfOGkpwdeyrSghRS3/XKmgLY6BIyxS1LJf+6IQcJjo2WuXN+/N2PHV+orlDc
	 TZM2PcesCrY60QbRDW5oKOtSquvhq4My8qzlreMORNsdG9MGlKFpVRXm9vvaCSiwRFQPm
	 QUUOPHHp+57JGEflfL9YqwiFna2pL11QqydvjQhyLbIQmE9716CUWb++p3TxXt31fvhAS
	 3ZPQ8QZK9jJtL7LgTOYB2WoUs6sbLXzPHS46vIgcGdz4Ns9w27n+8Xk5JRW86dBhbG0at
	 zn5wj+1XFFJ9oURu7jRuOLb2RvQM9PBBE/oNZ53E2cCCV1LrAoQZXuh5h6fo2zEN94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=proxmox.com;
	spf=pass smtp.mailfrom=proxmox.com;
	arc=none smtp.remote-ip=94.136.29.106
Received: from proxmox-new.maurer-it.com (proxmox-new.maurer-it.com [94.136.29.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C69606A31D;
	Thu, 17 Dec 2026 09:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=proxmox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proxmox.com
Received: from proxmox-new.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox-new.maurer-it.com (Proxmox) with ESMTP id 223F048C53;
	Thu, 17 Dec 2026 10:24:01 +0100 (CET)
From: =?UTF-8?q?Fabian=20Gr=C3=BCnbichler?= <f.gruenbichler@proxmox.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	"Jiangong.Han" <jiangong.han@windriver.com>,
	Diego Fernando Mancera Gomez <diegomancera.dev@gmail.com>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: em28xx: fix null pointer dereference
Date: Thu, 17 Dec 2026 10:23:27 +0100
Message-ID: <20261217-em28xx-null-fix-v1-1-6de2534f26bc@proxmox.com>
X-Mailer: git-send-email 2.47.3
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
X-Change-ID: 20261217-em28xx-null-fix-dbc33c8efc42
X-Mailer: b4 0.14.2
Content-Transfer-Encoding: quoted-printable
X-Bm-Milter-Handled: 55990f41-d878-4baa-be0a-ee34c49e34d2
X-Bm-Transport-Timestamp: 1797499440320

Since audio-only extension registration has been deferred, this list=0D
only contains primary devices, so the original UAF fix is now causing=0D
a null pointer dereference when removing/unbinding the device.=0D
=0D
Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devlis=
t on disconnect")=0D
Fixes: 95f76f51937f ("media: em28xx: defer audio-only extension registratio=
n")=0D
=0D
Cc: stable@vger.kernel.org=0D
=0D
Signed-off-by: Fabian Gr=C3=BCnbichler <f.gruenbichler@proxmox.com>=0D
---=0D
Multiple reports with various downstream stable-based kernel versions:=0D
=0D
https://forum.proxmox.com/threads/crash-with-kernel-7-0-14-20-pve-and-passe=
d-through-em28xx-tuner-on-vm-start.186799/=0D
=0D
 drivers/media/usb/em28xx/em28xx-core.c | 2 --=0D
 1 file changed, 2 deletions(-)=0D
=0D
diff --git a/drivers/media/usb/em28xx/em28xx-core.c b/drivers/media/usb/em2=
8xx/em28xx-core.c=0D
index 62a1c25a2de13e25fe25b8e8001244378d57190d..ecbadf50a1b883d31215e5ec550=
c145b1f4b9c5b 100644=0D
--- a/drivers/media/usb/em28xx/em28xx-core.c=0D
+++ b/drivers/media/usb/em28xx/em28xx-core.c=0D
@@ -1262,8 +1262,6 @@ void em28xx_close_extension(struct em28xx *dev)=0D
 			ops->fini(dev);=0D
 		}=0D
 	}=0D
-	if (dev->dev_next)=0D
-		list_del(&dev->dev_next->devlist);=0D
 	list_del(&dev->devlist);=0D
 	mutex_unlock(&em28xx_devlist_mutex);=0D
 }=0D
=0D
---=0D
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24=0D
change-id: 20261217-em28xx-null-fix-dbc33c8efc42=0D
=0D
Best regards,=0D
-- =0D
Fabian Gr=C3=BCnbichler <f.gruenbichler@proxmox.com>=0D
=0D

