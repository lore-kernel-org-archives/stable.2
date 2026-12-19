Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651198;
	b=seqp1macdmqwGHVkc2/HKew/lcNXmXYOzzTReobbjXKgGctY7bh1msqLtl0BewQCyZ+C
	 DZONS+zOO1NTn7txDoZtp7gMrd/qSYDSs1d0kBvZ+ZQtNXUNMZ8tvzEcGqls1QTZN2AyE
	 J51Ylgvaqlw60CRaDtgfTbJ7mTCS3FZXb9MwG1wR3ifZfpq6QH+/E0vGrrpQr/V+uYg5G
	 jEhtRN6ZvMWTZZ0dHesZrwRvWHpbR4vImahy4YAk/jZ00OWq812tPyAg4yqCuiaHPSzn9
	 3KdeLqiSgCAlxg9MzIgAfOB1A+5RrF6VPxtXQZRBJcoX63WHXdpZIXAHsz1RLc3LCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
	b=yO3LZ0OtOvQTVknWU5YudfN53xbaLaSOxcJuusIVS5Kz80KZm7ht7g6TiaZDtCjNgj9y
	 HymGzBrHGjOLEuX+iVhhq2zUF9wiBEJo4wUd6YSPAruOeYzsaA3cCAfFQ/L/aJTAev3s/
	 pzfn29dq2DzNqZ3pbeUqln3ASL/0fFXQSlKYrOiKnFgxNUbRv3gc++B+BnHxmt1pdL51O
	 cABEDPmOc8O42FrdsSzsO18GgoeM7NGSFANtBNc9COaMOM3otVu7Reo/eqFPyk1tsoIl5
	 SMZzUvF2REXxz1WOQBHqFFn5z+F98fO1xTQAmmMcPXARENZBCAVLI+sVA9hlCtV/bnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhFyWTmI;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBBC606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBBC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhFyWTmI
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-582f369f7fcso1117086b6e.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651196; x=1798255996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
        b=OhFyWTmIULGV1HJcVrrsdNIlxvNGNRtN1gZONmu0/ZN4AZzq+ahqWop95H+DydxC0k
         zhRhghqrH8xf4INvgJwDqL3HkSKJr1562RH+1DU3Ei9a34cX83awBPPLO2HwEOW779aG
         wrFt0zZAKNGeiPaEg6tgJvow8Cw17Bbg0OAQpVzc2mhQ5Lpf2FgV87j8a2llnd6td+JF
         WyGI5gsMIpQ1ulsLAzghlf6RA+v0TCbdlPduZktmv/WyTJwyXk2O2pXM78p9HGmqhQ7f
         RWciMRBeWPDo7MxTKcS4Bpz7TjhipNecw6uy8tHUjx7b4uVko8gM6zbAISjmVbUu3hZi
         scAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651196; x=1798255996;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
        b=1/RGQR0J9N/gn3/6/YK8NObhHx167sQ3SkxbVs0HZsgqibnPjUXAMYrMazoxRTZ/Rz
         kwNTPMrMr2oPG09BtgW/1eFCOcOw+skkpf4kcP6d8oZB9MTqrkV10bx5wtZ49ZZ+FjkI
         op4rqzQBcXwjJRjP3ld18QPDaz7IBi04FxSpnxYaT32Fb6lMvwqjd5oHH+xxB7W0I6IH
         Twfb9dRDSnFg1yUXlK9nO3AFP0bbTJ0SLRlYWRdd0sdpAVGBQ33fXdg89omloJxe0q/P
         P5m1fRWK5M/GAXovK9jUja9nO+f/pByLNl/yqsa6ylxyUSl7gPF4Kyj7oKZbTaMg9CwL
         p78A==
X-Gm-Message-State: AB4q+uHxliv0pcsMvwPUAp5Zmx7i5sKmIx3UG5sKm9Nu8DwIOalzxs6Z
	EubguJ198OAs86RmIYZMkxoddNYIxuuXl0VGJbc3+71O6xsGpElJ97v5wsgvCP7/3v11pQ==
X-Gm-Gg: AZFdTZfZ+GIlNbqtn0Wdl3lBARuhNzWI8yMdfiyGCbNuI3VqNBmM/GQAddV8uqP0FMt
	VQgoJma76ScrY8bm/kDY2KnxCpyelZVLeJh0HbCaBlPGceFMaDKpvGirqZl1ejWc2rVRiVttbMu
	7hWvrQ/rA4WA+r1muhO3cbK4T1hPGcM4phslsBJwNrNwQRfBj1A+S16tAvmn7CZmesDKJAbmb08
	QZKK3SsaLXV8Xhe9hp/4ff7ctA73XBobkwChicpC0Dr4OCYwc/jvTXa2ECrxLvGwfv1hyrF37WK
	xOtFWLomOw1oPC+kwA67EnUKiTKmUoCQjinbKcCjEumpB6ImBPxenWEXxyX17RgQ765Q57y+D8/
	Fz/zHYCDG5gmo7KHPZw9ix+vq85/+FEmypICpw9i/Y2UeLuvxWQiS7EbmW8/lEgKnI/5PZQ3YlS
	ey7FiVuuVcxx84y2j0PAS3WdlFwaaX7KJPhD7MSGKXO0mzIJV9LsBVsxeTqByIjqrvfHn9g6Ju/
	JnAQKX2cfZByz3JlUdhns7ZsDqqQN3NVQqkGtxm+6MbTusrBPK4iVh1IByUMG++lXJzQBjYnU6K
	u53OcXC/aS44VGXigbxZCej1phTwbBNiKzQ5ZMyzwuTPUsAHR8BtwNO0p0/vvRI2XZBk93NY6fV
	HfATD9+yqpCY74BvdQO9qrhYjo6kDSZWi5FDIg5PwhzVzvKoDLrZEXrtJRnaBlzcDqLKpeXIOD/
	YmK97Q/DD3pQvmfBAdzJSP/ujVb6baxRbh5GXZ2c0GuwX16O/meNqFJTInQmi+8mhWOI58p2/EN
	wnWPm5L8I4RQcF9Ij16ENVVZFM=
X-Received: by 2002:a05:6808:c3ec:b0:4f8:716d:793e with SMTP id 5614622812f47-58542f1ddd4mr538270b6e.46.1797651196661;
        Fri, 18 Dec 2026 19:33:16 -0800 (PST)
Received: from runnervmee2he.4igad1vrg20uvig0k01iekocle.gx.internal.cloudapp.net ([20.118.39.253])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm329389b6e.13.2026.12.18.19.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:33:16 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 19 Dec 2026 03:33:15 +0000
Message-ID: <20261219-raid0-v3-3@ylh440104.gmail.com>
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
index efff5c4..cdfc7e8 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -139,12 +139,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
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
@@ -289,8 +289,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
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
@@ -371,8 +371,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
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

