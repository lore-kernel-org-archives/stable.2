Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207197;
	b=J1PF6j25d6FnI51fzf3mXuZV+XG0lqITrUzno7xv4uuCuchEfwUpcdQ0TEXR62+NrViW
	 qNKMqfT3/ZlxDFd41q3iYSNggIZxuWJd4RCfLQxMrSpz5Hm8UWBbciCcCZR2d5xDBy0Xw
	 A3y+Qb0AEjEwr2K9Lyvv/q1TruiQUbuZ+9OE07BD/TBoSXKcd/5sxqwhTji/gFe1TIWr4
	 CdLgp0T8eQqjEc24BA2iEytJR7TrvMBMNDCLNdgdE+NJ6jCHjtHTjnmQEGbp9iPeuluM2
	 au3cjV4VSPJXvWbUq6bB6jRdze+XcovK5/HK7Qzffc5fF1zrJG1FJP7PtEIVhd958Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
	b=JdXwANNSCmVbuyIZ771ZIoCt1xNC9MFDc8LqaccQriuQgd/T037jPOzQSAcUEzobPoDM
	 3eacSjcqm2gRaDpxbU3VjQrC5ddNMYtVOIklcJozBeYiOLUTqwZB/3Zp2qKUr/E0ZlY6u
	 frRvQnRd8VlbxMZLC0QV3hrOKcPvG9mfu7/KjaOWgJIk8m8LZsICOf6tslIK1Fxw5S4to
	 tmMeXH5ry0yHXhVE0svbAbX9r0b+JiHYHJ6QfwJggHCudMAWFkeEH3nUcQr1mSH5YJBDz
	 P4WH0m7IJXFM2hKwVhIUYHKxIWicmIyV0X451+jfNnDQUmQOnD4Q2E8xG7pTFdBEkow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHtXJ039;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1188E606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1188E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHtXJ039
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d59aa5d2so18761796d6.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207196; x=1797811996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
        b=JHtXJ039+CYNgumLxMX44OVJuV2/AdSeSN5s4ai9mThfjUAaF7YIofTbLMvv/mgDAw
         LaGkWj8TFlo1T0la8pCuLyIIv+nAGvZMyEnoddYGPz2NXQCCMgHvVh8KxwgvqbaUFEkE
         MYXKcocIfTHQrKCVVFUDdPvQRplECxfp/oTZPETetplhQ3E/fqIJ7YCA3fH3ouwXjeno
         4N/ikAeKdqARfL6xbTNUsdhb6CMx/CrPhemOCpQ5Wh0cmPaWpYeKEJS+qsRntsW6q4gE
         yunQHzOPsy3tFhKDBYSvIGMXUU6GAHnXf6R/ZqXvtYpsFyVpfXl9hDfTjW17KTWbWapt
         yTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207196; x=1797811996;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
        b=2n3NEK7MI2hMqcpVyJ/Nz3mHka39mZJ2LzoLgpsrOD/rvyHkdnyjMiQSO87HqsYXxs
         VAFT0jKOJdOG/P99EoZr4uQmJYflDx0trKGxcsNNjYbjnDZBSJsFTHUAy9uV+VAImuE4
         EWAFpO5lP594X/+FknpQ3GiCVwPP0JJ39skIGSsOsL3zehqXpOFYg9LTN8b+QigkqQJD
         IbGnK4Pmb4CLO+6zdZvwF6pnAuwhD6XDYnlshj/A0qREjgRaqsFqTd8BIkDfU98y4v+p
         QXhcZCjkcoOb8hp/0oWr4f9p+ImnNWJplPXvlHcBZ6QglEsy3MFKKA49VP2d0NYmlRIi
         VEMA==
X-Gm-Message-State: AB4q+uGKlaornBoJZXHAqnVD4Its32jEP+q1ifaIgja4Fd2HQoh9PKzI
	Ebpqs4kk0/BjTGZ1+8+gf7O7GOJ0dOQunsy4LrvMld+StrIFS4+9tvS8oAr2EdM0lao=
X-Gm-Gg: AZFdTZcWYi0V2wINXZly74cbDguqnpNLVg25TSxjXyCeDr7hWPJIRM96fZnwVSCn8nL
	tVcO0KywtK0pLmWVbXlUKZgxEJ8Zj07hh0/p0U6fjMRxnN5RXXBF4OPY6ApnF9g/dl3Mw1qKIcB
	Spykrmnsqyq3Qbesd2JMAx8lJDtcW0jv89ofbpHBagxlazXxGg9GHzU2BpDhqJMnE5LuHrMBd/H
	8mUqDVIOv7zvB1jTOKwpDeFE/posm6ml9C1jtZ3CE0HEuEYfTxOZBmEmX5rOQNB0XsrDRFIxgkP
	1khP5+P0TGHuAmgeyR+iFeyEdeVVWWPTeKzbFo1ioaiA74cfCMOVy/+JrBm9dxUVzE75j//sH9b
	wF9jezSwEF2rpKPUX8Nkvc4KIrm+cHDyZ42FgafLGw4hVpqRkujzHOnDKQ3AIR/btJ7Cnl4Hazp
	4q2AIyJL49Olf29VlsFV8XmCxuKRtq5pYMbm4JLwqheITBWFDVQZhTv5laY9KSl9D96qCpSHbLw
	3348eqIs5F95jrvcSfmwDzgrnjjbnG6B8viUEQV02HOSBXBU2eHQoavBZ/cjh2qnsFnlrDcm5Lg
	rzD+rw3s9okv73E3zruonTyiScChX6wjzqZ6W8cHiS9yWUt6F4eAG8xWeExky/1xCFu119+ptol
	MaddNxS64PCmcwDwPcoK/ReevUTTgtSbH8ejBRzAvlU5/x4VsCM7g0QQZW5V2m5viumhJs4nnfJ
	tXMt14lNweZbPzyGUXqHAb/LGdM9nVDYwCdnDFy0FJdgvHhcrV/i63EcPHud8t6gwqBHJxvopzT
	WcZXS+1
X-Received: by 2002:a05:6214:3d8f:b0:923:c251:9123 with SMTP id 6a1803df08f44-923fbeafe16mr95994686d6.8.1797207195969;
        Sun, 13 Dec 2026 16:13:15 -0800 (PST)
Received: from runnervm5g69j.yylovb31rw1ebfui3h43yzfmsg.bx.internal.cloudapp.net ([74.235.149.149])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407b74226sm23332526d6.12.2026.12.13.16.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:13:15 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and devlist
 allocations
Date: Mon, 14 Dec 2026 00:13:14 +0000
Message-ID: <20261213-raid0-1@ylh440104.gmail.com>
In-Reply-To: <20261213-raid0-cover-0@ylh440104.gmail.com>
References: <20261213-raid0-cover-0@ylh440104.gmail.com>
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

From: Gregory Price <gourry@gourry.net>

commit 078d1d8e688d75419abfedcae47eab8e42b991bb upstream.

syzbot reported a warning at __alloc_frozen_pages_noprof() triggered by
create_strip_zones() in the RAID0 driver.  When raid_disks is large, the
allocation size exceeds MAX_PAGE_ORDER.  Convert the strip_zone and
devlist allocations to kvzalloc-family helpers and convert the
corresponding frees to kvfree.  These metadata arrays do not require
physically contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
Signed-off-by: Yu Kuai <yukuai@fnnas.com>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index e443e47..343ab69 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -137,12 +137,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
ct r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
-	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
+	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
 	if (!conf->strip_zone)
 		goto abort;
-	conf->devlist =3D kzalloc(array3_size(sizeof(struct md_rdev *),
+	conf->devlist =3D kvzalloc(array3_size(sizeof(struct md_rdev *),
 					    conf->nr_strip_zones,
 					    mddev->raid_disks),
 				GFP_KERNEL);
@@ -287,8 +287,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
 r0conf **private_conf)
=20
 	return 0;
 abort:
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 	*private_conf =3D ERR_PTR(err);
 	return err;
@@ -369,8 +369,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
 {
 	struct r0conf *conf =3D priv;
=20
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 }
=20
--=20
2.43.0

