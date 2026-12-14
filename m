Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254282;
	b=b4pQwAPQJKdeO8KiAcsPSNzaPakRJXX84xatGHqC3oc2CoxJ9EzTZooi2ZaBU2cNOovj
	 SOSEnkcIkedhFoaOROuVMjvLyQgO9RhCIrldOAesyuqO1njNdJqRNfqJVo6WQU44NxeuI
	 Zm4/MG86TC1mFs++Z9nU66DwVJmI+PmH4JszCBFcR4dNY36xvkGLuuvSnrJOJ0JYLa9OX
	 PhQiNsHclaNltXK9tEllw9iipPN0pgk4eDZk1ZF3NBxHdRkT+m3xmRCK5Q/WcXGgiRpIw
	 tTcezHrWJw1JsHIHXzkPQRQkbkwkHH16eji0pOTTPxgbdG6M89u32hxBbSU6fEICSoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254282;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KFeWz72dYSuP6dwUnhusrChfO+xnV59hGJ9g2bxSf28=;
	b=WSzjSsowx6kZwSrYZHkH6pi09GrF2YZtgN5u57gd64kOb8jfUT8sZiz6Hy4OPbLZJERe
	 FQdbR0JlC06IkZyxOU8y1LnyYtS3RSVAxn+BbntqQQOTGuUj59VmQNfnsE5KZ7+hukYFQ
	 2ffLgh1EgGcIyBQ9uofyHRCnCxiK+R917zF874NR0uyitZRxx+YTO2uMISuyIRO4i09Yl
	 m0+CbgWWk0qEb3xjuUF86QJ2b9NRTWKk7nTKZgCgaxw2paFWnm8pheBiqiBSp2v2JM4B4
	 Og06pv94LqKHi34owyH5Kaj2zqgYO3MmYL4PTMhSt6KNkdCdHxh8IKxn/pV4L7v98JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dwTT+ik2;
	arc=none smtp.remote-ip=115.124.28.146
Received: from out28-146.mail.aliyun.com (out28-146.mail.aliyun.com [115.124.28.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A1E606A327;
	Mon, 14 Dec 2026 13:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A1E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dwTT+ik2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254271; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KFeWz72dYSuP6dwUnhusrChfO+xnV59hGJ9g2bxSf28=;
	b=dwTT+ik2mupg2Lbs6tLKjgKGjvOy/dng13k1X3H6nZEE6ScklBBbNt1XN0COoXg2q2HfHAE19R3IMQyfn5gkNdQERbezbKsjonaltnO5q/KIAvGSuWhQhoT2SHT7/5+hHOI5p7olY9wPuNrLx4UxMJmAsTs9/SqzRSgKRaaXS3o=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1333229|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0118931-0.000368587-0.987738;FP=18367055003325584963|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtCK_1797254270;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtCK_1797254270 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:51 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
Date: Mon, 14 Dec 2026 21:17:44 +0800
Message-ID: <20261214131746.53932-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

Both patches grow a struct mtd_partition[] stack array in the
DiskOnChip G3 driver to match the number of entries its partscan
helper can produce when show_firmware_partition is set.  With the
parameter enabled the last entry scribbles past the caller's array;
the default path is unaffected.

The two fixes are independent one-line size bumps and share the
same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
widening the caller arrays).

Fang Xieyan (2):
  mtd: rawnand: diskonchip: size inftl parts[] for the worst-case
    partition count
  mtd: rawnand: diskonchip: size nftl parts[] for the worst-case
    partition count

 drivers/mtd/nand/raw/diskonchip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)

