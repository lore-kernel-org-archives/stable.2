Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757489;
	b=rN2n1a9mOKTSdKaYBM1kLhK57Bc1O9yIFlqHCefIVMtmUlRwaePoECoUX2Dv65s1VOQ6
	 9I6e+7KiSXNf+qAi7qrie+kyePUi8JWAcFjpyv8HXhEuhHaCuSM5ZOYqyFWfdEtsJZaNH
	 pS8GuQIPbr9bDRGCGcfN6B1JaY1Ta93lOTZR74QbzPAzOs05OPbp6fK1wUuGNp+IvHSkT
	 AZzo9PJCxWy4wIY/wgjw/BR+vfbu6bMUQDxI08ygkPZopKVW3K+XbGR4LqlQT1xl/4t8a
	 LONDc/m9etulPSyCHuYKrnQ28AgvVU37y62YsB4h7KH7vm/a9O+PLBujl09eX2kcefA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
	b=fzyk3115zrLUJXCI8rfmYLVhDkUZTd/9Kt/muBYLjnl9BypSGmVX05K0EBwTnnqeQLxG
	 aKmy0664uG7rg7Lh9KLo4HcNO26NLsIt/hCrLTV4PfzvaH547ue2y6vbWWxp8yafIADx/
	 70hilG1fnlSW8V3UMXTBbOqWQXE1zRxpLec8Ec0Mf1q4ALBebtfRQYP7zI2TJwJH9NCi/
	 BHaiO8GfiXgytY9EHLcuIvlY1i3JiD6sO7V/JZqQ3zJUrseHbQ4Q6sgh9b0HCMeaYVJLa
	 SiiRFnh7ltc02NXkKKs5p+HebpyC7PpnvH4zpxeDkbKOGbHLLeRnS3Mh+RgdcIzedMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvIjZ8NA;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4F6606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4F6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvIjZ8NA
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1d18fbb98so24220145ad.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757489; x=1798362289; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
        b=FvIjZ8NA/T6ZYzG1yCaVmfYeTMglRWQ1z1f78Pr0a4wMDxzkPjfFSQbgi7Yjheug6y
         tTuSptrenkcv9FpDVWoSnxhfF9MBvWQCiRKJRudseu5ztHE1W2aRzwaKjbq7JkLs8wW7
         8R9wHaHLmeX5U201AV8ZsgANTb83jvrHnvvG01iBhx0OekjmawLRCAGGemRvQbTUaJf+
         s+pgI2l2ocrJg/+oDSn2dXoksC1NUaaoEXlG0YEVAZ2CMlK6bEj3bAWnn5SSLPbGd6Zh
         W6bq5fvZCKqWZmspwOMNcns9/zuDAcfde/6qbKoFVhZ9RqndmDMGbtDBHNMurP443P4V
         SphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757489; x=1798362289;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
        b=jD0IaDJ51nfE6sYidPoAW2WxkImxJnGCDc2VrjGZMpEEJngRJTEBpfjfwRo0TNCFXK
         kav8i9s1EMBNznfMX0tTqnvPY4KhWhFW86C1+KmJ94zZDTIrSHQBLNyE8FzIknd202Lj
         UfIFH/edyUUghssZzDqSXWcC09YoD3sYMR+zVteAYYpLW/gWFdZ6fcsc88oNA3fnc77a
         bxjyqAiIssdUZSuZgnxm4g8JOrmYkPpm1xWceKbHh9gGy+eG81lXArSrwBBOS9FfjE3r
         vq7B+hgX4FnLrF5zllimDR1y0PZvUrfTMGtte9i2NqCTN5bSecDrVUuTudTEgFg2eFBX
         +b5g==
X-Gm-Message-State: AB4q+uEW3uoRCV0kQjNeDO1wqmw7BWles6oz0VNeNuuKnTznteMgcmTr
	fZbn4SDQlNSaOEON3mQaEYxJUsyDUmeS9fUg6XJeOZcj4Nd05yPphM1OtLuYKvXNHAY=
X-Gm-Gg: AZFdTZfLSQCXnugyE/0Bb2g9Y+BKsGdsfXJaI7g2dvfg3bLCI/ZQ4CzdxQHJkt8jRIu
	PWv3mzgq0GvRi6Svotv/o1muvgELf3R/mLFu/sXAT0Q1gTBuH4VkTlAv7kQuV2zNaXyx3Xr5Fat
	pCWpCQet4WeP1DJhD0cUckIJmF0Ob7IVMFruhKomFKjNnDOYQT6sL4zZXiPE5JN2o1t7o5N2SmJ
	o1T0eGxCheG6m0yKQVTfRW1z9fTyWMlwV79S8/VRqRD8CKS9dkyAKkE4fCY/YxfcXDNz0QhzKZV
	6f/ubykBgZfHUlRKSwp996ocpMdV0Cja9aJnHGz8bzQA+SD5mTJRWLqrV+DQsJLHkAppXqemUSl
	Xw1Ek6R5uAnovN9JoBE9CmZaV9SI+rvLN4NkOonH/Gzh0ebL9QGhHRrS0L9fXtq8a8/iuxQNfpN
	/PZ1kCQlYYKm91D2Gs/0rMqTcwkpJPqu8ftrg9BSCBbVEC8Tk3ClgbE7VAZU9tynVyTQwmQYi08
	YhG9mZfS+/zoRpjpFBnz67/cA5QT61m3nkiGbaA99n+gfFihRdGopZpJLGKzgGrrX50eS6bbQxR
	YVuvctsodE4i4uq/8DNxXRe1wZwwQg+piDc0odT0hoLVZade3sOhZTVbpAzS7EpO5e+jpPB5VEv
	NUCoxXK+GfqLfMhvItPeFV8iYI+FWoUdNomSEsLf6V/hbkHQCYt5DoZdGz1kV1fZuZqWSO8AaCa
	9wOYcqulMGWTFeqCVnW28bXfjIVh84C6cFmkobNxOKMrub8KPvp435G+JU3cwzT0ObwPCuHyGyK
	CKDkwn4dTf+40LlP88qMgBlYlYyI9clPQaNEcuofWl3JMg=
X-Received: by 2002:a17:902:e801:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f590dc2723mr31403725ad.43.1797757488487;
        Sun, 20 Dec 2026 01:04:48 -0800 (PST)
Received: from ip-10-0-134-50.us-west-2.compute.internal (ec2-3-42-157-170.us-west-2.compute.amazonaws.com. [3.42.157.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm742535ad.29.2026.12.20.01.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:48 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sun, 20 Dec 2026 09:04:47 +0000
Message-ID: <20261220-raid0-v4-1@ylh440104.gmail.com>
In-Reply-To: <20261220-raid0-cover-v4@ylh440104.gmail.com>
References: <20261220-raid0-cover-v4@ylh440104.gmail.com>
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

