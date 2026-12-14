Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291168;
	b=auTMM3/b4AvKO3jjputLIRSPn5SBmbRQjSXfXQUyeFYK28jcLncjXstqpgZDjGKToMYL
	 UUQRlsMvQNlc9QWXwBgB3qXVPevM8A0TxkQQdj78GnAQ0+8DyWXQm1VvzxzYVIvUfsCBX
	 9ZhZNWh5WCNI4KaGU1MtRWSdWBoVBPD8movkEkRTkGko1vj6GG7NXga4YQ6dl4AeuE9P8
	 iAlaM+6KuFwTT/TYi5W8FgQFKr7jTgclQsmHDv08Ri1T3tkBe9q6qrHMiTNwWsfLW69j8
	 8g3MAHtvPlkiz9XkTiNFPKDjgb5htCS3yywhdN3bH0gDNGbelscf3q1mrwhWxA6mmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
	b=IQe6a2C+AeqWrqJIt1s0dJJEeEiV1BtuO0Bz/HaMMt0V7DzcDjYThCTIY4rNPfM8ZnfA
	 B1ajUIS89PC3iGRHpScDRVZ5qp5rFNBXvCOQ/CZ8eqb25K81W0pJFOKSlYyrj+Uc6FUg7
	 Bg+kufp7GOfkSzQpIn6x7uI6O2wSMR24Or0DVb8hiyHpARjTyNzdIdMVZ51VjA+XNjAh2
	 n6IjgatiNKoa/0sfixka5xwvufrPipTFDOKQmC1yD3cnP/ofxJXJ+M+mx3osVq1vwY4gX
	 cpTsQHCgvZyYy53iBMsHbQn4CtD1C+rqrqktyGXL+sGx3ZCltWVG7VQpwTPyu4ZFp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZqYeRo/Z";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A98E606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A98E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqYeRo/Z
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so75440b3a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291167; x=1797895967; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=ZqYeRo/Z7Mk2hbMUjzppXoKn8TsnBegAjVr69TsFuIYgMlsMaB/GR1Sh25Y25UlIkk
         Nf2Q7XngfZvES7UOknamiDTT92/7a21xleY5mqHq9VeD6NLJJB9ulHf1dNGVjtyHj8Hi
         iGx9qrEGQye+550Ay5Rw7Ok5vVfKvmtaUszTvuLKamGNRc2kSsrPHhOzcAT0jRZZWqGv
         9FOl+DhnoJq73/XnnnJ9Ktrnj6PiVLBRYSdbNTTNyg47KXdWKGyph99nR72aawqq0SJd
         G7Jk42MMDjIY5yCLp6xptQ+zS21chKQWHPh/HSO9s5TVahqQmZVogX/47pjm8ce9PhLR
         94tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291167; x=1797895967;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=KHsmRsYaILnadnsrxtXerRQS8B1xazPhDxuSFw9Q2xOghEo0RKRV4e+4tYM0Le5ohQ
         bNh6DHH4ymUnOD8g6mO8dg1VIiR7F1OL+C0WhPLyaNy/A0lSqB9Cq6+bgsZKB0vRnx1z
         Xzd7hOQm6WJBkdqnE0R+aq1GNaT8PqDDuYSRtmvOVfEKNb8qHf18DS+FJWXWzZTKP9PL
         gPi7pO184c+4QtNGWWSUzPavYsEEsIt81UZt82bWCM1PomOxJvy+J8a05/v7TQfQo928
         J7Vfon8J/eaNsm7blrOzsQFXOoBjqr/JKV3p4XRYjf0NYk5ZITYes5Fje65KEFSbNJUP
         AuQA==
X-Gm-Message-State: AB4q+uG8kS80LCvybCHLVXG+UsRSjzGi27ksnbhtU7IxroT/2753B2y3
	3RJ60nExYlvWu1Bf6cHFrjRNgTL1lC57l8/BHzmIVc/13jNz5NSfb3xrfnIT9Ego6DU=
X-Gm-Gg: AZFdTZdMZ3ZsnrZ+zh0SKVSBKh7r5tZisqHMTQWyobDvg2kEYJkEOdksGalzxZiNl4+
	5zsd1lWPpyuwM5IN4mUz1mbuiuy4SCwWfKUGGg0bk1V8BHckWKyPAHr0a6cxMcOIkOU6+WR7ji7
	9nk/NovshLN0V5ih5lQf0Lx5ksAT+EZHoHGbmLNqLIDYvngBuBG1mrRXLdKJreLKPNzeoUOqyQX
	CGBapp+WgP7qp7xt1k3zqQ0au4NUUHWWByzkrWrXmOUPPuYtfLVd8STXAKc33AYc5r/aP7AvThV
	pLRLS2DSHTA901m2slR1YEhaJmwe3YXKcw2tVAbxxqV7CWXCh1VNa1N2IdzL149KeRxubXPV2cu
	DGBdG495f9kK6KxAeCXhvfbGtJhSHRCPHPKuDGAV6GsNFWSaU0hJ1g5em2BRScp3Gtwc4JsxSzD
	MKwn3y3iQm2L0ISeZkjKsRpkqrLMVmHbFwhOmI39/KMev4ppaVDqd6PVuA3Ghzg2PpEAHdQ+gH1
	cijF5OdJGQvU4IPl9wmFuCDAZyJaU64MH7OneWzIluBBqnJMZag8gjQ44gQWVRQAZtdCjAWmyy5
	PBcsUQCQ2FRQ2rqcWUkBglsCdU0GpzTOYIbh4AqvnsHn3m/diNajLWz1H9Nuv9cMNHDF+VQNFpG
	yKBBVO4sUiNndkMTRZdKsSvsTVnKbv5Tidz3kgsgLI/e3pQka45wX3tP6GOhD5CI/AyDEq1I7Ds
	KoJgWKH4o9NQEAsuYhFvaCR/SRcHFKNhshJT9qiHg8EhqGJ2Px9ixvMPKKxcx5hzO6xA0BRhPNP
	109+I414bchLvzQEc7R7356roizzffodMeA4FNvVAyUfW+/8Q==
X-Received: by 2002:a05:6a00:3e0a:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8e9e9fed102mr6078986b3a.10.1797291167081;
        Mon, 14 Dec 2026 15:32:47 -0800 (PST)
Received: from ip-10-0-141-48.us-west-2.compute.internal (ec2-34-223-158-89.us-west-2.compute.amazonaws.com. [34.223.158.89])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef6c2c0d1csm36549b3a.55.2026.12.14.15.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:32:46 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 2/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 23:32:46 +0000
Message-ID: <20261214-raid0-v2-2@ylh440104.gmail.com>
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
index 343ab69..67a602a 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -73,7 +73,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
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
@@ -137,6 +140,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -195,11 +206,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

