Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651083;
	b=1mH2VOR5dZC77FCqvvAHon3ArCmEgBoqLucLj1ieGUMGeU24c01D+TRB7/I/tTnhQIGr
	 2Tk9pfBG9g2zIN3IIPK3qN+Uncw0/5sbg6hB7GSALdBy29S79KCCGajzvxibmS8lVQY6M
	 F6HYnMjhSi2hklNARizbixm+EnSn0fGA3ZYO+K+4JOd3BeykX/7lGF+F5q4uf06gbjrbV
	 Zz8rVigKtgUbP9rzbXkGVft0IejekxUYh41kt22j3XMMa+Yok4zZQv8ApFHvPLqQStu8g
	 mgb8305BagfzErBZ33a/i7ZCCRAYZUR0+ot1lXhgfAguLsgDv0WXp8LfSpeUG0eKptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
	b=byIgaFWMwKJdV8c3+OPwLH4fMBZK5L80wGHOf5ScaeaXTJc0wFgBtN47QPIO5dE/kVvd
	 id9CnXP2iEWKPtfSJgx2veOBri1IWNUzKCeb2KjSJsb/UZYzR1MzzmLhkbnK8qCIvHtpI
	 lyWQ/VfkYQnQjAKU1m+cImTFqUQmMXxGeAFRBGYMIgCUtB+1P+c00LqN1cxhm+UQvI9Xs
	 eGEm5/JXyYgLZytHWRbAF4t8qZUeXKq1fpXBWHHOUF+uQgVeUXyoGi9i/n7ArEKGmInk5
	 uizBnRnjj0pwZzi9S2SKY7FcirWpplU8l+2tjfEQv7Y+At2Ru+EXFTfKy17DXYeEKTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/K53Hfq";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2674606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2674606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/K53Hfq
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-920fed989b2so25088756d6.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651082; x=1798255882; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
        b=j/K53HfqSmLwfYg87rv/CiIr8gXHlg71uhs+3SOUYopKinvLhWmTISMaoAwIg2Bo8K
         cwMppVNnreCi5PinAt61nWAG10wOzuOKINAw1nWzRchwNkVvT7fojRtuzxxPfdXJ5yib
         TgQ2cCg+AlbQJpLlD7QdPaDBiOHq+VErIIH5owC+DcCNOec4j1kGfDKuTCNMv0nZRQBv
         XvXFiKCYF5LViAOBHl5GhkL6vFS7kQzF8GOtEE6MJw8ckP58G3vKSpJ8fp9irJYpYCDO
         g+6RP2QMsMWQUPvkdi26CiYZ0kqBOPLr059td9Iw+bokFaxqdPK4eNkgpmt/bl+SlVB8
         gpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651082; x=1798255882;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
        b=ubMlBgH7+HTc2bh15O1mI5G8g0/ObeQWC3JtLE/dn6Y1BTnO5UehNh0nOKszm/6gG1
         pCWDpraUfRBDlZJR7NU+nZ5lRuID1faOCrcvXNZPAeMsfeCn+3B7m27dfD1fjCN2LX2d
         O/Vu8fSXzF+9KoZuNrYJ4tGQIwxvLZU6megKClw9gC6fmKLM6nuPa+2ohEjx0FRQB6VR
         mLptwBmllvXwYmq/+sopGwqppIJDrB0MKzEsr/PzxogmA1XzjJDqctIm+694JAiAX6ol
         Vk8WlV2uYMkhdrMYGeYkBIMrvGo8r0egRn0gDQbyYTBKVwu3WUyIlQXKb8qemXcDVzZB
         mIPA==
X-Gm-Message-State: AB4q+uE/KzOVZ5SlRDPFJnHcdtrRAHNX1DAdRuP9Zk0KGC5MXsIbrFsg
	7UBIuRSG6Jq06jBuGBFYNQLxFQWSoj0qfM2dMBozFVbhQnD/hV+FHGZ4OZE0GAa3EHOHfg==
X-Gm-Gg: AZFdTZc1USX3g98iYVl7pT1nhKsiNkjNtUmTvAsBB3nwsG3P8zdoQO89Z0Sn6dg0CwA
	+HeCYTMdVfBUJM17fgp3pcBUPhDyRGDjL0lGfWg/1694A+Nr8xUK+orm1CNTtGetn6h1DjLIxxh
	71FOBcbBNPaQ42j8jjkQRhBTEyUahpHh3mMxKHP9rbp0YYh49J+Nor2VCqMTzPWTdje/UXOksHh
	YXs3UOkVTgI0mb7JYRO+/NbefOAIIGhyw0DIw5CCukKxZsyEXHGNr0EsFVkg54pfY8WAobcnlN9
	X/GSSkUUK5cNrVHdkh0vfAoCHE1IE6qkxrWvyb2gKEydxVgrrR2Rt1mDDKKoVU326AgF3Xx3suA
	GwW9TiKr9g5UwKEMXw1LVuzLx1FdWxQDNRWeWg8p32qqSIOcoPn39Yhq2J9zO4hBzDrnOYr52kr
	skGK8eJs+nlAd+La0my1wa/Gwq9ClJXh3HE4qTyvATlzaB4Suy0YR/pmXgN0Ur6zqjP5W8zZteZ
	8Hobm9VKDl4wk0iw+HAq9fwYR2D7jxHf8TazYa4+HrKq5ppHkTkFnBxM7fErZ9eJVgxVRxr5lU7
	fSHQ47z3Pm1tpLKsAKse2sK2EiRQI2TpHRK4sD0hz57+XR1ZRpAPmMN/JN+NMp8xQdRfAQODr6t
	dQ3tcvRcxLW0FWJsNrKhRqKcx/cUP0aTYGiqO+pNhugB/239bOkCmnUDxQsWpyN7Zag2Xte5KtQ
	6dJ3Wal4YGHQ4Y7xeIKJ9GjYQfrhTArPM7vq1N0VJMCCtM8puNLBh18fV7RIhJEBoe0GwxM8A/Z
	6VHhQy6GsME4ZMc38tFML6TcQ==
X-Received: by 2002:ad4:5ce6:0:b0:923:d255:508f with SMTP id 6a1803df08f44-9246eb9ff03mr10759086d6.27.1797651081722;
        Fri, 18 Dec 2026 19:31:21 -0800 (PST)
Received: from runnervmee2he.u5fusulrtfje5kgo0t0kndhe3d.cx.internal.cloudapp.net ([20.81.142.51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f76csm3673406d6.28.2026.12.18.19.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:31:21 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 19 Dec 2026 03:31:21 +0000
Message-ID: <20261219-raid0-v3-1@ylh440104.gmail.com>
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

From: Gregory Price <gourry@gourry.net>

commit 078d1d8e688d75419abfedcae47eab8e42b991bb upstream.

syzbot reported a WARNING at mm/page_alloc.c:__alloc_frozen_pages_noprof()
triggered by create_strip_zones() in the RAID0 driver.

When raid_disks is large, the allocation size exceeds MAX_PAGE_ORDER (4MB
on x86), causing WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER).

Convert the strip_zone and devlist allocations from kzalloc/kzalloc_objs to
kvzalloc/kvzalloc_objs, which first attempts a contiguous allocation with
__GFP_NOWARN and then falls back to vmalloc for large sizes. Convert the
corresponding kfree calls to kvfree.

Both arrays are pure metadata lookup tables (arrays of pointers and zone
descriptors) accessed only via indexing, so they do not require physically
contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
Link: https://lore.kernel.org/linux-raid/20260308234202.3118119-1-gourry@gour=
ry.net/
Signed-off-by: Yu Kuai <yukuai@fnnas.com>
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

