Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651253;
	b=NRsHNjfq1piCSwG4EaN+BxspG5pn1lOiJMUfi//tu7HrZmUxIYG+9c3DSzfrgz/PPJRb
	 GTuVgIHZUQ4wGZ2b017HtVRlcndruT1QEneRARzgSEJgs/72iAofZESOdIh6Rbk58wHTY
	 svBYbp42fem8uoDfGbK/nPuKv3y4bVmfxtARMCrfPNQsF+7QIQFHsL3EecrAmSW8FI7ze
	 /XSbwTYjvqkd0IyZIkItF3iEuOtfr736GJofaiNKiP1UIN+dp5tf+htNPDoVO8S0PRB6Q
	 QNtcApZ33esNqQ1B/kxt1LzoOhCSp018xDBKqT6nWScjvxsb6zQksFph1wJSVlz42cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
	b=qXzRA/qLv1a8L3jw8K9N02s73e5KoohsG8gWoUbh8kIiY0dthYfMqJLq53Y9ZvGBTCFY
	 hVVpHDzK9FEYFpyjujTVpJ/Ds+Zu9fQ7Nr1OLMxSgEDZeMUCZRLO8yjpEbl053UTqXMzw
	 F9Q/wU26E47Okyp3V/sidtQWQaPYZrCoq2oJ+cSmYvJ9GriI02gX8Bh8KyrlLsvV6ging
	 JN91yGHqR6juMyBU/Vlqg0a7s+TzpBeWE/3tfJxTsZwTPkkBnF7MTfKZHMtUZJJEyzoRw
	 YanrMtF4drTcz9ELov7/s87PLLMEDV5Zu12QdrmTuNdjJ2XNJtF/q+f6XizACxrts3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5iVbbsA;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E341606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E341606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5iVbbsA
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1406641a12.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651253; x=1798256053; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
        b=o5iVbbsAnjnX9W6al3IAeRQnIwXy8wPXMQ4i8UcW7f3h4YNIRbEYZgw+QYoKvPEpS4
         9Cm/ciSIfwhXG0fOfkwyWpVy4wZWoKl6XtUfzOLBBtB6U6HvxwB/TX+61k3uOiKzDJpP
         omyHVeGX0CUdd1oi1zy9QLxCW203Mfc3Luk8GTZYkU4cdXKGOrX8OXOPFDrV2nhuNfRT
         Jv7chQS8uboWDNT0zAXK6HdhCgh2kmbCxhhkmBmZEchsYeIdN4QEr5E7/va4C2vcYnnT
         Jxq9aO87MLhAfBEaGF20LDv+zpgOBorl/TlFYjFBcyv/Chc5pd7HYK1MVyElKj5r5eUZ
         r6qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651253; x=1798256053;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
        b=reYDGF4gmPCXVUDI9iJt4ndhFhT/+HtD/SAkMm3lEbofx+phPRQR8zccipFZAXwG32
         rYIdDCIFarLrccWL1P2KAcsBg9MdXIDPR7Oz+UeSgHnQe84UlOszwBLxWWgMN9NnPdEz
         YNp5TovETKmjUlXOLfcn3CptFOib5fEnms+5NRc2cXrrUhaW6a9iIul3vJu9nWdZQQrw
         bBHwdjb5H1ZS1W9KegH7Ti+JqIbCa2HYWShCjnrN5pn6c8THYiCcw0/a1LWgKVVO/UoA
         IobP84F7FQiKYHinY1utRDU9xDB48FdP2dSTt6rkn0MWtxN/r+8VAAhbINNnunDCTZWV
         YkZQ==
X-Gm-Message-State: AB4q+uGjl0Li1tK3YwQkM+hnkUOU12kP8DWqXNVBVKFCQTxLI+IDBnln
	INqhZ0CTmkRgxMTfRDqrtc9EAbN5gUBebmXKRIsA+6OOob+7dupHkVKROfIpX9nx45o=
X-Gm-Gg: AZFdTZclbPW2dgmJrZJtR8CuRIoy85X7/eFoPEK1S1FyISgm/Aa1C7aTsmgQEckRgLc
	Jk2aVHU5p0nKukTg0zPEYGDiOLK1dRwWRKXXVPMZewNt68ycKHH7wgRGnprZwakS+BjLZLIGRO4
	qxLvwDvlFWx8kLdzWaJUy6NGxRHnBFuHQhrBnobkKfkxuFhVUNnDyHb9lqvXFyD8TDbzPrHUKCs
	HZGIPzy/6wS89/zvIaGPLUxxWCkBCBdh6paKk85zxNbQ5cOTZcf2hBTA9gdPESdOUdXUrIBvRC6
	0VsymaQsgJc7pqFm3ZmhHIoUYGS4XieRBEOZMZNqvrtlMfPfs2PoJgXqEHeM/IiO3VexhIPhYz3
	sTv3vZDyQlXPJdkfnuzt8S4J16iOPwnvi9jxVSifljM8EBa1S04R7EjXBIRTy4Udctcwq3gG0Rd
	Wezdi1DqsdllezL1P/ZE8DWqtFIIXDIz+BOgy1J2totJIirrUF51zHciflBzFMllyn7M2PWsO/E
	XUGeoKCimItNTIQNvNo8JNwfxSXhQIhgida8rMGDRZvuocOWLnJeAU8Nw4/16tGJlnuotOqk5sI
	2SSGkgbHMxGTO7tBzquNoU2Ew7O0S7NyBNNN8jbBQcu/dVzTywIxhc7Y4WqmduPeOCxKm/ZCnny
	caM+/RazTkIXjeOpT94L9yEs0ZEUZ8rznHAw8ML+TCXHgJHApxHb6xO/0q9Q1ejqSyreQYjY7/E
	S6ZWjkgCwFxoZO53NqcDYLtmOjvw7f
X-Received: by 2002:a17:90b:1350:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b9b3ad7da9mr530013a91.29.1797651252574;
        Fri, 18 Dec 2026 19:34:12 -0800 (PST)
Received: from [10.1.1.107] ([20.57.133.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087401bsm778284a91.8.2026.12.18.19.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:34:12 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v3 4/4] md/raid0: validate device count before allocating devlist
Date: Sat, 19 Dec 2026 03:34:11 +0000
Message-ID: <20261219-raid0-v3-4@ylh440104.gmail.com>
In-Reply-To: <20261219-raid0-cover-v3@ylh440104.gmail.com>
References: <20261219-raid0-cover-v3@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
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
before verifying that the number of devices matches raid_disks. Move the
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
 drivers/md/raid0.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index cdfc7e8..6ee2e00 100644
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
@@ -138,6 +141,13 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 		goto abort;
 	}
=20
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	err =3D -ENOMEM;
 	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
@@ -197,11 +207,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

