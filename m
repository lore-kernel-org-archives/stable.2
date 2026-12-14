Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291284;
	b=IM5Def3LqAiSykuXGkIOkj0hR/Q9PQXCh1NJFMYAbqkbYTo93jK2yxHmyTONsP697qhB
	 tDA1Qvc5HxK9Ec51ev8O0gjAr7qUpch8nS+jWRdODpvUHCmmc2iLbQvdeiZG6XdNJlfKT
	 a1GAPcoKnZLJIJfgAp5jytKMVEcqk1hHrSW468HYi+kpRq9dhjQBxosql7oiW7LWr9vSI
	 JrQkffx7omdlVer4nNMjUyqtnPLTUAtNb7Z/WDU9EyxZXg+LxNVd/6TqdD/bMsgdVNQYy
	 L6cz56ZKN7FDT2F9EdEInmprJ1AKHOLpx10ZY6+EALtN9l5pGTIT7gyHFNHSIU5nx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
	b=FQipBASXKvPa3Rk+V3mKfnZeesniIm9xSd23MFmZqdA81XU/pCDZCzDH+NJkWzdT9Nvg
	 Vv8qrR16o+2SQALSCSjkyj4hC1QSJBhOx0uaoPlpC3I6VvtZ66RRKK3PyEaShdtrW1hUZ
	 mpPKqBKDZ7DFYqudWVUAYjP1HGWDWy0A/ysA92c8hVFX4qPFGBR009FR1NWk7cJMVigIy
	 zMUQKmrTsRIN7gpFUVGQkg7NjLZt+rMXYi+fGzT7YggAYlp7/OeqB8sYo86p81AICj7hw
	 5hpNF/ria3BJ9f9/nM6N3h3y3QEKfnuOIMci8P13KSq/8l6dIz6KTwef3fVJJczurFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICgHtBHP;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BC8606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICgHtBHP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c96db5e9aso18806685a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291283; x=1797896083; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=ICgHtBHPhrRhZrHIISVyjTlU3vgLK+ufzPB/cTN7lfSSusGpRwWlSDCKp4pYW96JjL
         wOqRcIODtMTCma49v9Zq8G6hQrsN7r/3LwR00/zTAruyqXzw9uLbFXAaFEJNRGti0P6B
         DQVe6O1qDH2GCCoQ36EGgARWx9ki8ZYydsGfefXem2QBh4DfVL0juCVgiZl6kLdSLP/f
         N/cT5DQbcodLte+O+8x51VA0uevg94IXZwnpPqBI3w+1WULQg1K3cHHAwMeGngMa/8Fx
         BYfvc09B7k3ywTWw5cr87AspPSu4Ti0FzbuO6LaoYqUkmOG9rSpUMLsF1wSZ22/6v5vW
         ARRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291283; x=1797896083;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=SSWR9E7myqhpBAuiBXrwJohSZ7K3fwUQZFVwGefYaezG7CciKv8pyvk2LqY7zVEQCH
         3LB3jELZhw7Y5Gy4XLp3bK2KG0oMlIS1Nsm1pJ/0OJ5E3Y7rUEfPC/kDnt1Zqe/T9YMh
         L0BnLzw6lhYgvczSnaXvhV7NqZRTpvNvvpiX8/iwgYox8DcZRNiMJwrZgQpf08SKmEqN
         ZThuJ9uSKNyBgxxyIznaaWSTDTHP9GT7nE2MpMairmB7uyQnL6/TB6+6ZCYHDCpoLvFH
         BBIqjQxVWY9C9TD9POHCIfu8OITVyeaDt7NJ7GeVvReXGEiobCiGRjX5hb9RdeqnkvTX
         ZnYQ==
X-Gm-Message-State: APuU4Z9X5bPclfBo+DH4qjeKVaF6O5pQsbAu165K9coIC6PoIHoOCRn4
	ZkNfvIb4A0ef7tiGc99EB3XgRbiQUufk3RTEd/cV3UXjZckjwE6AyJBGHuT/xOpzFDA=
X-Gm-Gg: AZFdTZc9tIJir+dOUI5bcR8w8pdZFrG9fRYyR9l5fMYG7mmwLMwyXDcSMdnfvLvzSxM
	5wOKQSlPyzqPsUp7lPssAVSeT0mkpKc+IPesC3zQ8WcOorjlYhC4xJdVgn3CNuPtbyLSjnlT2Hc
	OVEmVmrIyZTSiwIMWruPFbwq2bhYmX4MCccamEvrXXXpvcSen6To4yld4vICcaLHVHwn3L6dVul
	oTtzFarytokMwZY7Xk11GVVe5XzNB53PewuMjubqy1IqnMXKsmpGcvIYMktOpYx+tmMb8kgpz7B
	o/0YHQsIN1uwEWH5oQ3nnInz7VI6ymETJZX+BWaiqvsu2+K+n7/g9o/aIuVQwoLcX69neInAcaH
	ElPARcubKHPRHpL18HJy4Wz3KPeakUyRjuZKTmiySlnegxfMaI0//+ieJi/l2PK4pcgXmZfVTyv
	Drv9BsU1U99yenlOvT4xiSXi2KPNrqd97YiNY4JJ9OOGkkR/QkHcvhQ+d2d+hOKCgpDlEDXCIOj
	iowuVTRfIDry+nxts1scTITgfVoU1yMHzRJy7x15K0xAiKJFgk2N5DoV0csU1O+iljRuJND1R0h
	6v8CC7dAe0DhEmIzfFuk8i1KcmYETsbSh69cEfU/uA5nZ2lfbjgGDxNR+hLe+y09f6A6l8HZzEn
	0uJpwRSv9/zh7aD0Qi6t7UayW1KLQLydHesw25DzbiV4lqbrxed5VQRfkvwUOkJKp/Zve9uncTi
	ibgH3b+c7N7K0IFqp3Tj3WMOepHgiLI4KHz08GpQu808I6IO16ZZoerxEnyzdaBvFE7zo0mRkHN
	FVMj33ySd625XRzYMRS9e2MuRFl
X-Received: by 2002:a05:620a:a499:b0:946:1219:89ee with SMTP id af79cd13be357-94caead70f1mr56271285a.45.1797291282503;
        Mon, 14 Dec 2026 15:34:42 -0800 (PST)
Received: from runnervm5g69j.isxqyskguh5ebhuzwzxdfw3jff.bx.internal.cloudapp.net ([48.217.180.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d21ccsm3416326d6.12.2026.12.14.15.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:34:42 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 4/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 23:34:41 +0000
Message-ID: <20261214-raid0-v2-4@ylh440104.gmail.com>
In-Reply-To: <20261214-raid0-cover-v2@ylh440104.gmail.com>
References: <20261214-raid0-cover-v2@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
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

From: Chandradhar Kumar <chandradhar.2003@gmail.com>

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.  Move the
existing device count validation before allocation to reject invalid
configurations before attempting a potentially excessive allocation.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
Link: https://patch.msgid.link/20260907132936.6677-1-chandradhar.2003@gmail.c=
om
Signed-off-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index cdfc7e8..31e9882 100644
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
 	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
@@ -197,11 +208,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 			smallest =3D rdev1;
 		cnt++;
 	}
-	if (cnt !=3D mddev->raid_disks) {
-		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
-			mdname(mddev), cnt, mddev->raid_disks);
-		goto abort;
-	}
 	zone->nb_dev =3D cnt;
 	zone->zone_end =3D smallest->sectors * cnt;
=20
--=20
2.43.0

