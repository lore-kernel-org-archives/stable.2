Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207315;
	b=PhV1rCiJhcQR3AGZUQ6ZYVrfGsw3H3nAyZpbcbDshZfIsBrv71zSocP7hJgTVvUPqyQ1
	 A2bo+HGcf5WNnmf/0G5aZg3s/OkncFw/ZOmdCNiROfqyX0pMB+MtMtFURvvh8JMwdSSq8
	 MzWFqmK64X/c9Tdy2ivN31vXqY0gIaw57ps9hLLgWgznXvaoDgC7lkWLUBTVa7yCuEVhN
	 8YBrs0yEO1o8gHKSy8mGSAjPJtWVTc1KFv2/h732WVpVIuWMa5WbojOC5us04xcdbuEk9
	 jPjp4ofKB2hju22XeI/26CckqGr/ZjN9ed8jJsDCyksT+wXUzyiuzt5THg4r9UFf1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
	b=2wT+Io8IqSCgfyvlbnE2xz3BMCeyH5o3x7vu4cCjpChS7ez7y9QhEWm66sfCPSW8F4AW
	 gqz5aWR3qZB3UGkSPl4N1XNxPUMDemSwdGRZr7xJjWkCyHZCenTuW5A/lvWO9qIWhdNm9
	 gY7ZYMOLWGLl82XtNrSaUZKvkTN32rwNlxQQbnvHhgs4t872qOGaD893PGH98RbAFfGfB
	 Cax5Z+nAx+/qUA+SWsf0TsjqKNHEEfAPQRYjMlKskNxaus57coH6OEH5nDKoxkyZ1Gup1
	 O+vDSDpLLyuKOluhUgPFY7g494o8cthb3E2nlOC3bNV1/2MOzU/LZKXQixxyYprd+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3+tqQL;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA60606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA60606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3+tqQL
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57728d87699so992760b6e.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207314; x=1797812114; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
        b=AV3+tqQLRi9oD0eOSli9wzZmfYorOi6A2Z8p/jaX7dkkqdWuOVN3xBn7Px0eC/dslp
         83/51SENZRXQeVnprqbFBPwAZKqMMdCMNuNdGDhILeOXhWvGEd31HQwoKY1om6y6O0Gr
         O/qZ+w84g0Tc90kgn+W2BpdfsTMt7Ce9bkI+BmrPiLTgMwhtjY/aC5kIBw/eCxKoKjiU
         yoKsCIjCguF0PhzR7qJUVGcqvK4hIGl/TNp2qf8FfsebZGeGVXT+GnqYQResfL6k6Fax
         fgYAn8AaAlrU30tmHwDyJNbSWnbdvSbBgnpgPf6ItJyujLeve5xxl+mtTF9296XV4Mw/
         iIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207314; x=1797812114;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
        b=brfS9hLg6yJRjByTbp3PW4HkRaCD3oVvPMJ6D19Q4rm3jnlWdMLXlMbvMqrAxbtY1V
         Qcg1EImL2CCEIX2DsXelrEx1eoGuabxgmSux8McmpnargCjwtgKYYIleIkqt6glhWSGA
         VWw1utE3w6o5ji0YltTKY+ZdAkwF8Ni54PcYZ5rM4wNc/jF75OWHqdtGwmYTIkWBQLaz
         mbV3yuLR3zL6JlxbF/AyvvCJso+bFX8wlwEwh+y+2mkfReTZBqhHjt2/N8Ca0+YVUKbD
         Bfg6vnJBX3+1igKpHZtRXJIDcFiUc37mz+8fICLFR2h+pBE6nvXlgzR4A1cHrnZGbfum
         7+iA==
X-Gm-Message-State: APuU4Z/yblGVqN5Ug4lgdN64XYxrPxrkjdM7UMVtHBmqxmw3iDG6o64t
	ANmYmhv5PQLTKI2WUG8CkSR62BDACGg5mbMMjnnxCdf+uPcUjg1Nppfj/eDtVTPmq70=
X-Gm-Gg: AZFdTZf35AklhPC6pAw/25JDLfqKpd3L9Wo+Ua2pYyVNJtrGH7rNXGIX5cHb/0ZtV4e
	4s9QBRoN1vxIJxu+Jzwo2WUY6a+I/K4bw3KSIsTwFX1k5DMLL7bpFNAYotZcU5Od0OKY7xIX+da
	zVyngXENyD9jCudegUm0ir52zb0L9MTua0uZifVJKHxGIgYQwsMPSQsyJq6z8cvPf4tD2it31Ru
	m835KZhkxu2SGaXk/nalv+4ySrUclSplTKSN9+t16WkpPn8sT2MBV8OPeIJQ8CYEGzQdZfCrdrh
	ImSavKHEBnkxUw2uRQZWkNJ+gpKCjO1pwvHMwc9gvVGrHFWexEj1s3Tx1gqMbsQ5O6qKM6KQvxh
	G9C3zO8b+egtU7urVB+Wkf0b08qEKDXxyrL6me+hR3mvS38AH+9AlHvAb9cDiUteqVBuL28s2cc
	IZCkMwyowhXiRUSTymg51YKWcbI+RzjRFfXeVH30USBoFdfbhmVTZIuWi7nFPg0/6EzFxzMkqI4
	ZAobbMXsm2nU05meM6dmkXtoQbP9kVULGzmNMk9BZm8qzKowRKKwNHFnruPFgnYV/ptYHwgAgVQ
	Hp0ogMITL7Z+y7+Ktk+brnTOSiVqdbk7/7p2UI8uzlMWu79btzK6XaZ3ukPBG55ZQQP+wbqqv+Z
	cY7F4wqd5932hqeRypNom13nvZQzCZDXcOV9qL+KF1xQIQb1TgP7yL1kwjFAFdbsCEa9MKkH7s8
	XfEegS7pWi8CbCO0itFKmB9yoIT5zT8JEE4KLRjKxV1RrtqMWw9EaFjVaHoQq21IUGfa8Fr7D0i
	nsfLuJF
X-Received: by 2002:a05:6808:1c05:b0:574:9463:5511 with SMTP id 5614622812f47-57fedc7ee73mr6141477b6e.48.1797207313660;
        Sun, 13 Dec 2026 16:15:13 -0800 (PST)
Received: from runnervm5g69j.efu4aw0lgpzubixmkaspn5g23f.jx.internal.cloudapp.net ([172.206.180.167])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4910786b6e.1.2026.12.13.16.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:15:12 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and devlist
 allocations
Date: Mon, 14 Dec 2026 00:15:11 +0000
Message-ID: <20261213-raid0-3@ylh440104.gmail.com>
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

