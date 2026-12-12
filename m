Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077721;
	b=XYeAqoM3Mo87XbtDksNz+ezjih6vFNoUHos2XyNyJYsWQvjCXS7RFNnCX6oYF1NDcQEK
	 +11ZHbUeifdxPBtSKwBAs6yTLc2YhU+O9cclhBPenlHgtNm7l3w4Rnr8AzR2uFRw8gufM
	 griodAHalnEjD7rnpNqjuhxEGoXDIXsVuHgrvWE6GseFVLWGWFrbnV+igD1tp9Rppgrsr
	 XVReRneFMM1GIErzXGFUYKgBFmvMaJwr/1n0DsjD+7JAv8UmGEZbBbNgCNVIrLf8t5IhY
	 N00GCShWShEjGi99OYpfKjP9gaGkM55GHf4nXkFdARx9hOSLgionokGPAcQS5mMVn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
	b=Q8P9hX/DbRg01zgqIkvMj5ysskpDuDvGDINeUczaR3gLD+ieenYRouQHwNwg9FCT5H8U
	 a2fAfVgilAU1c7mwI6aty2cOIGlZfFnA90xCl5aCRoNblcQtdxDSN8f7LoUMjE6bpBryQ
	 LRHKRYyu4Mv2Tnqf4ko2T9Yb+gV3vSjsaz8hYTSFbvfKhJx4JP5eiKMnRc+O6rwrPDDWR
	 /LXQrjh1nJhB4Lwvf1Gs/zudlOIk5nWJ1oY74HOrCin7tAe9qQWR6plDOTownbAaoESy2
	 RDTZya4PSqYeGVQxHr8Q/taoBIGP0ONaUgGooIDNsnAUZU+pYVWOuMdbYtF9Ql4FI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1HgTqIJ;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BC2606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 12:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1HgTqIJ
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso646585a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 04:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077721; x=1797682521; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=p1HgTqIJ6RtS2hk3+7AzGiPyQoz3u7hGZhZm+KBLTLOe/qvWMc9M+b3weKFn01pvIW
         d1WyQTXrnAGZPkRwO+SKo2s1lPhC9X8T1wWxKuvVAlcoPAnLMZ1A8boeC4fgeoqNPDB1
         yKdnFckDa8k58SpLU+cIMzBbfVEflp04WXeQbAofU51RdYtGjZbC+ItJTNSZdF1fdwNy
         l3Qppt9imFGFul8JqXU+WF82h2zEcbV1+qjc3VpkhdngpTJ/4nCj3YoNVqd4fwsMONx8
         XoxUJZqdDz6ia6b8yD1VVh6Dz7AEK8dzN8g9uciIWJr07ZboC6XCsnf/coQE085tDp+r
         299Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077721; x=1797682521;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=edNgmhCsLyWNhKrW4Lp6xHf8byUPUbQgjJveDwKCz5PyQgZ2CiRiiK8CMOwz0+jyZc
         d2Byi5pXlS1MmIWvby6ds5uIawhrWj3ZypX9kXEudlmmM3Mb4rXalBSdGjwiaPVtfXpW
         NFPUrzrfuj/QJA5hE2naJA4r+oVfUciT0BdaKNEgTN0QNNX+BBViPDiA3mxDTD+y3t2f
         GZX7z3p15+QwiRZ87MpGGhkECWSQD3as5Xbne65QZlYtD8akOE3ULd+TCQR2g5TrUVDD
         tajXujddHf9mqjCM2Jt3QJyUEBWnlKZWTyowPAloDAi5auOizX8Qv2XJhxJJW5zpJEFf
         JqAg==
X-Gm-Message-State: AB4q+uHji7mMQZpAgqT9LPKByrwPmf2a7PRnn4Up4+WcOruetzgGj7tj
	yb/oZrfdLYuSCOjKK+kjbNPxFlK9p2CpZ2g9V9Ln92COSamfS7O7OzLP90vx5aPVA18=
X-Gm-Gg: AZFdTZdxSHpJwTEvkgU1V0GpAd4dDFAV1j564rB7FufkiqjiQkE1Ipo+qbB7v6sZ60u
	E8PCz6CW8GW+qXKq+LfubvEvtUrl9zCouWHwKRp1sATWN7EbKSp2Rs2DyEGUe+IscGNWB2oeoPa
	YajcO1yeOV88kFtwVnr/SPdw8hO6JW3Ey7ADXqsscVIvWYYqc0En1XHQ777EJlupVj8Yp83cGIA
	inD5jDxj5INVEotPppiQuVhV4kZABmAtm2ZI//h7RlZIcJVdN0an49lcL+9+jxZXjjIRb80VB2b
	n2jySbE7nuhZxhEIugRSaIahw+HzF6T+5fppec71GJ7riT9kSHaGCbFcGdyH0ZmY4UWyHz/gclt
	NZuO2AaDf2mW+lzLUibflIeE87Zh1sADl9rDchwxnm+4QrHmIVaxfdpVyeua/7D4IF815e9P3vD
	t0xB/EFzY3iiKDIDBCAkgtfjR3EfvZT0UUE5fvtOIFnXwhYkl39oCfUAdRPGRvLk+m5eNM32VzU
	HWyQk2h41HAF01aS/OUVL42BZQI4d7uMlI12Ud7BYMtRv+k+UqcnSX5zOYf+nMLPNtOblPJ+1Df
	rehpiXJq0QeEqF+4MZj3HFnMh6quiWkgTePJ7lw7Rwhi5NEo9JjyUSOjwmxXreTfbYDlP3kfXjz
	Tf0vmZXVonKEW6ND4EXWi2Pr3RvkG0bala5UtUGGkJbbOERs78GvayZhfMbK7zerLrHAEoGYgIB
	GItTNfEuziZn6wZ+5vEW5oFSQtY38zPbvItJJAxWEYZjR6ZahOTnxh/H5qnIJy1KwuF+hjgKva4
	PaK9WWIljzjvWElscU8KAsCcyF4
X-Received: by 2002:a17:90b:254b:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b8e06bf333mr1104410a91.37.1797077720840;
        Sat, 12 Dec 2026 04:15:20 -0800 (PST)
Received: from ip-10-0-133-147.us-west-2.compute.internal (ec2-3-42-157-143.us-west-2.compute.amazonaws.com. [3.42.157.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm5127376a91.4.2026.12.12.04.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:15:20 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH 6.12.y] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 12:15:19 +0000
Message-ID: <179707771984.2388.17329123971175292872@gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.

A user with CAP_SYS_ADMIN can set raid_disks to a large value through
SET_ARRAY_INFO and then start the array.  The size passed to kzalloc()
becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *), which can
require an allocation order above MAX_PAGE_ORDER.  __alloc_pages_noprof()
then warns and returns NULL, and kernels built with panic_on_warn=3D1 panic.

Move the existing device count validation before the allocations so that
such configurations are rejected with -EINVAL.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..8f09596 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -75,7 +75,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
r0conf **private_conf)
 	*private_conf =3D ERR_PTR(-ENOMEM);
 	if (!conf)
 		return -ENOMEM;
+
+	cnt =3D 0;
 	rdev_for_each(rdev1, mddev) {
+		cnt++;
 		pr_debug("md/raid0:%s: looking at %pg\n",
 			 mdname(mddev),
 			 rdev1->bdev);
@@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
