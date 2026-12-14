Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207255;
	b=3JvshdtDF9zh/r51s7VmK5PldE+aJB8QRPpWXmthKnFFeSittFadeOhekMiFAxi2HeLf
	 sDlQIfgw/de4wBqER0wVMiQVlg8aC6GLZzFfR2dEnDRe9/AEHPp2KQ1ZeXu6cHTtYbcPJ
	 yq+17Ffxg+xgsNvrhnzaY/hT6PKkl53oUri+2Fp+gAMZ2SStd3FIDEzWdbKo1ZF/GlkcE
	 nlhE0MOZatHqyGbDU+n2F9VwsQanaUuG7+gkPxWp1e/wpLuUKugu9FeOxKObdnXPllp01
	 mr9iPvszByhwMQ2hy+MHlix8JNg/uiQIn3/0AT+lbRICALEXSAEVDuOjrGw2H3VLodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
	b=PDWwJFpQkPiAD815pDelRkc2RnwyPmBOlQxs91isal8MnYTO8EkO2nxUgN4HRimiohlN
	 utCJru6WPkpajuTk7Zcw7tKn2xxuj3Pca07HMpOWoKtMsFYxZerP6bljAshHLfgGDOlfX
	 WK94HpEwYqZY3U3/Dz0TyHh2Z5a/O1jd92P7Jn5dfAFwJklc/BoDFo+Lve70aF7eIMN6P
	 M7W5PJfCTTp+AtWvuFzGgmkJc/mLFd+jRj2WHKHEjOysh8l2gNVjm0kj6nmWcVNDEgwwI
	 qFCImbnDAg+eP3OKVtYOZQFHeqKj5JSc74Iilq/kqXqu3+RtpGd2KqvDqXKYLEOWGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7shhaVx;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542E3606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7shhaVx
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso2256656eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207254; x=1797812054; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=e7shhaVxKKWOorVq4RGyVVjHqvtOetOn7w/uSdUXuEtEKrjNRvHSv0UPSqlj9Znf15
         /+zDiY4l8nbYBLgJHRoRwDIzLXH05mU0Hu1Cox97i3L9CcYlCo0/pDq/lo873QeizlhF
         ayuwaz9xR3YHs/DY7dDIJ6URrcv6khzsMcvCay573NVArHKUNtjKh5HIo+rQHcYX2J1E
         qmkeAaBvQNRpq+K+2/lJ/LvL/xiU8u5W7m/CYhJogvuKX4dUYDycdaQYiYLuYCQRWvIS
         kvBNn1w/XLxD/XlYPgrzdb48Fp6w8WvQDcuK+xqy3NEcSTZmFrqUo8EIc5bPCuKE6ju7
         aMZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207254; x=1797812054;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=2SBD7CJ5YjyJqiq691MWD+VJ2bgetQYHx6xVD27v+PClWqye9XbOlyHJk8yhhBas/S
         HfEzf5rdXo0mw1XwpVzOw83Wa/uV76xeGDYUmSHf4QF6rOPyT9rg/TDTpfp+u9t5Xb5t
         EVuZo2DxufU0bH+qqGO9Nkoukitzq6w9MWDUNBpZq+Ns+NXu/hCIHceYAKVtm0va4yUs
         k+EyLutb7ubh5N0aveWQQbHnb3CkrTPIxV6r0BCvDLnVRkAIpu5IRJkbiOlBedzAHzS7
         KpTo/bBcHA1YuVYgb/1Rl9n9AyepQaMa9pJrdhDgqIf36X/YNJSmEWJgyv70TQK9/S7R
         uEUg==
X-Gm-Message-State: AB4q+uEullQYrMgCVb//s+fap+Q0mW4gQfpG9qotS7K67RsQMj7RpHAZ
	kMrWYaxdAAThJM5z9W/WLfkIjCDQxgRNQf/Y+YyaiGdKSy2PngwrjvZzq2FRg3RlddVn/w==
X-Gm-Gg: AZFdTZfip8t2dEoS/il5Uh667BpgvxlktnV2NIU4/ibMn+dooYa3u8BIdtardCYA4uU
	FBucYRDeIiihcHhpTCdogE/Cf9YSepUxyKUOmEXScxA3LfBOGuKrgqPqTcKH+92ET59A0EtalMf
	tza9CeH7AGGr0RSIguMtzUSdFiSJ4DpjR0sVsM5EBFmpYH++AW2X6eFhLO+MTPttNABwFiHM98s
	stONErMHY9VHuBnXb66tc0/jASOQjU7beGy5n3iaUyA+jF/HenP37whz2jWlb/xzfXSg2cJtnLV
	oYUwO1OSxNR10lrBj3M0kUbZQGbkvY9RvAxUw8skC21eaMtUS+aBbD9JKEBom2Qr71p2jJ3v4+5
	I5YHNeqssbGMyd+xkjh01YTkEc6bqurbwghV4PMmzUXl92Xa6Ams3DvgZLWwhZCGCxJZWDL5O6h
	0Sn1yzY6b0XJWWfKEgjlgo9yrRPK02y9TmrVaNFdoKrKzlulDnagw3EHN2ol/FAW3/VhKC/pdCT
	Vik2o4l06PzNsNd+tuZTm3kt2/6iSCOmL8j7fCMZhr79EzJIw+p5V1KFFCjsl7XEYdHnPiSPEsy
	oCDvtiVT9HBwgWlhFJ1CRoHn6tOjV704l0Mu9BqbbZD8w04sRzo6LtXlwUn+van07ksO/POnStL
	K2tM0p0Oc+jrKzZ3RClDpPc5eeeTi8lJv234iNsu9iFaLg1erc/Mb6j1iMQHxAqog7uHtO/9ntg
	Bo2a8sLIOwVsrd59D0S8eJWcEDI6dgWPUk8TaQe4SuiZzmuXwnReT2M6Cq9eqdb+u+kay2hesbs
	mDy
X-Received: by 2002:a05:693c:20c5:20b0:386:b076:a940 with SMTP id 5a478bee46e88-389f496748fmr4856354eec.26.1797207254382;
        Sun, 13 Dec 2026 16:14:14 -0800 (PST)
Received: from runnervm5g69j.qinqkmn441aulnqxoi1sdzszoh.phxx.internal.cloudapp.net ([4.249.18.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm36815862eec.6.2026.12.13.16.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:14:13 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 2/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 00:14:13 +0000
Message-ID: <20261213-raid0-2@ylh440104.gmail.com>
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

