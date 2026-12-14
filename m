Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291225;
	b=jdwrr6xPHcoe0eGvJD2yxgBCpGf4bahb3kplWnI5Yt/F2diBRziBSNB4wGuHk0X7bGBH
	 c7/Lf3uXP8/k2CcX0i6IoIrvIdfrGTAWu+L9VP/nkL4YBvkolsawsCHdymwwn3lbYOLyX
	 BrydnkaTOvxpepNY/E9AtQeWEJZufXUHF3pUoXvk6RZO5kCy25PrNM69B5HP5uvMwkIJ1
	 rOQO3mQKtAkJneM5v6WRBufsKrtrgw1kO0RwfEuZPCVXGsyCJGxSAkuQ8dxEPWUBq9Wct
	 isomPgt5hUUgJkuX1j0YLbCdu1IEVM+Xmw2vS6Rfm/7cfkfOIS+wMo6CfKZnkdZmnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
	b=whxCfMgFcRVXrKfxMm9K5UMaFP/QVl8LBh7VbySnBE7su2/DGVaQDBr4B6SbzCEdoAx4
	 FSHnm9CCOLPNdkg8mh3kVoL/j+1xCJMfXIgSuAlk2nlAHVeDcRG7PskN4rMOoJLSzhduE
	 ICoA/W/PQSGRlKeknKNI36q9hdPZjNaphedbV8SNsawY6zSlLGzfmuIk12gCkdkD3aKR/
	 shifCRckDRPQo5+WXKYQZzArd+2vqgnEclbCKz19OOZ7R1zKUkGVCOn9gCdtdeRfoa3iu
	 bkAXbaiCH9aHXuBElTztjqnCIv+Y5xUaBer3RE+8dh74v7s1hpSlEHB0JFklCjDnJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkILAmzX;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A8A606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkILAmzX
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso42850a12.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291224; x=1797896024; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
        b=WkILAmzXeFdKbxtFtognTZEad9Y0kkyA8MBtc7MWHsisi0+dSnfLbshMLfPQXh1skq
         /2b4Qp3HQSFRfG8gqI00BpUDT7gZLjXCTNbiHn/S26nINR2wIAh5EG3Kt+bNQGYLnbwn
         Td8PkPXXzABU+LsYfTLHUMCLHaj7qir+y86VqK/MqEFMftliYGIPshr+G2sm8mMRcSVh
         HMm9Vr5q+F1u4DD51BurYnJxav25cWnkcTWwqq0cJobFDLYJxjcB2ipqwUW8pP3NDsYu
         OkLKyfgcVax69khLq7OzikdgdS7nfhtm70Ihwk2b+MGE37c5keMgsfQ3hRN2baHg3FbS
         qgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291224; x=1797896024;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
        b=rHH9PPy1nh9EqNXLL57btyLsyBjsBvashVs62Qbm/coh3IL5mcGkQMP5NwNXbNsWUn
         fu7/QuKGByIya82hl6Z8xRoBPSsGZ8aQ7gYnJdNYhyWiFKFNFtHaBfkx0WrAKepfCGM+
         9bV0j+1lp3qn1pzdRC4QXY+WlwYmQ5scOLS8xQl25N/6Vv/VanHeu2m8IrtC9Q+x+Bj6
         s7BqUocKV26dtdrx6E3fO5yd0h9i0lfbfrHfrnew3pY9uUJwz88kNjkjGuETKrS1SArU
         7UVeYBh7jQwEJozbcPGjwYdCj/qRsiLYgfJhktRMYSWaN48GPNOgEvN2ZaknIka5EacT
         ZcLw==
X-Gm-Message-State: AB4q+uEsvL/+38voU5jBq61PGhWllxv3pCr2fICTJGMtTOQVWpuKv0Po
	hF0vDDuO3EIm1mnIB6dStNFRUdiTen/6ZAZEfzy4cRPjBdXBHNMWKCDPEHURuyjz5oQ=
X-Gm-Gg: AZFdTZds/XAPBnnkbuteLAexLsMVEFa1xeWD+TbO7q1a3Yth7O0Z1OLTNuXj52RKcUQ
	oOGo0WEq4ebr8dsm3xDd64EOvjNm9cyu/yQWBhPH8zDqPi6WG8dU9g0iN2HyvuHBhtvyqzkWlbE
	if4LlRdBI/DOcXZowJ9PLfRuogHMQChfoAstgxvNCyzPvXgJTa+SDjQgeI3fwjZLrblJn/904Xy
	H4SwwdZduXlcidwnamwYxcKYqxH6DP3sX06nw1wpzkoT/EKI6NKt7jC+hTJNv1GFNzuwCo7D8Nx
	/5cgPBfg+XKfz7j+JkLeaaT5LEa+BPxgqEWTbUKCpeeK/J8kZr1plbOWCQNLGQRbcEKQ33oPPVs
	FzyCEltZ/huMtI5hFxecBzgOJbmPqPRizR1/boorRudoB/69I+pFMW2YK0c80zEXjpEDsHRjQP/
	G5lqginsZZ3oHeUykLWFacJgypmeHx6eEQVaLLH5icXCeLwYAd4ZyQyMTFFFFO/2Lqh3xMlImyj
	bJGSbQd7I1oIt5rKfOMEAhhe0qJHaqdXUwzDwXSoEUQJn90bAeFKhuVY+q2fnFPF/up8tuBt3CK
	tk7exzy2VUFuHT7W2Z2rkEQfbq3uToTHjIb7SrOPRvIZji/r4yHy9yzTRSgaofnfY+kpZByGB5H
	6ay6nHrDTLRnSg4S/j+Dzc1KotLnCgR3cnstNdPSUO3babgAONIDjUUU9NOHU8vohXf7/ke4XEZ
	9hoQIxOhyDHgQSHCWF+ssVvNDjs6ffgbjORdiin5gq0YZR3zB85cd4XYSoiF41etHLGPn9Z9EG7
	kckFkmaAM/3Skk10V5Fahf8
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr6667474a91.12.1797291223667;
        Mon, 14 Dec 2026 15:33:43 -0800 (PST)
Received: from runnervm5g69j.ltim3s1bkl3uxk3xlqsa4yvwtc.xx.internal.cloudapp.net ([20.3.167.88])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm179325ad.29.2026.12.14.15.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:33:43 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Mon, 14 Dec 2026 23:33:42 +0000
Message-ID: <20261214-raid0-v2-3@ylh440104.gmail.com>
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
Signed-off-by: Yang Luohan <ylh440104@gmail.com>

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

