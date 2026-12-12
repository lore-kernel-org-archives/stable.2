Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086488;
	b=cQkcvoMRhyJjz2eEfbyzLTIUgmd3Q+UVBm3TgxILpRmCMhUItlmo42R10zD5OMDCov05
	 fH93zcN8cpL/Qp07jt3Xq4TKJ68jS1qWfPrpf7bDjFRGrxV/rYz8mplGX0O0dmKosa2r9
	 aKc1Pzy0itZYmXD3G/8nOHx2HuwNsNPQtPGgnYNvWPmo6SFFfZ6bj74ozw5wqS26Wxz8s
	 eQjGguveeaLngbsqgQ1FiEiyEDOfbwPjfGDJVnAU2BqGKRR58W9FicbzjWBPcj9lAVEoC
	 4p3KNf8c5dyCf8+4jXN0lifQ1vK6+JLTx7qxRO3/tRwXHlBQ7Z0mhqEaS6Z21BI+OuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
	b=dhT8h3hNWHqXOa8VsKPk0BmAtu+xgjHpBH3NRcnxgU73dF/1RSBEeEer7LWcxRYrjGAl
	 4oWYqoTwQ8udXVGcpN7CYVK6CMplmJvNuLAQumzP9f4O67/6AkzMKhRQ71DmcgounYJYg
	 1xDziqTqnheFEbUPP2E8X0OKDqgyj8tDeiUFc6AHaBk7VEW0TJatFbgZ/FqbAfbQHyM/j
	 oGibmdDwS2dhvqwrRyDZb288YNCZbb/1HHplbdNxqE6R1ohF16/Rf7BW6hnYOcWpv1q3Z
	 AitYX2HXgcAZ55yD9ojxljb5E1nAIe0DXrXYbmQELYXcP76n58oaautpsw2+7bxL1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7u2xzKd;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382CC60A380C
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382CC60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7u2xzKd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso14745681cf.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086487; x=1797691287; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
        b=r7u2xzKduGpekItyJGtpXSLOJlIbtXr0OCy6zwkkL9D0SvTScb5NO7AOcvwTuPIo0c
         cG3VYDd7/cSibC2Oabf9WFIL0cH/ZAMS6STuoZMvz6zXzYm+DjipTOV6oeAFIYsOPrbf
         ucn/DhV5oYUVRwxHSHT8loNfvOFNY3NWURGcM+R34yGqxC0pKv0u6hLx6Vt1fV0gXmuB
         bVMT4M43zDlMR9jdoU7FZKMEI/cXseJGB/OS36B1qbr/bBxuDRziEsccwE0KIKDFnJqU
         OK0lb4WsYZC/N2QH+2eHQshDLN1VRq+JeTqm5r34oMgENB9ZpdTih9/b3aYlvmo/Edzs
         j5jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086487; x=1797691287;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
        b=f1nn3ZM0/a8n1vjZoo/IWGgQj+zEkBb+Vyk6nYhsbp62F0raT7qi5Dqub0af6crgx5
         Xig5a3T3MCZXokqf0HJp0L9cL+T1DdSIh3+GDIe0aapK6dTkqbifcRsZT9iO8hqn2lN8
         dSQB2aOhH8vH2eY0/1tsC0X21TmFmo8t1OWGbO1VnyIpcjYvX6LPvYiHrrIyWc9/QYc3
         isiRZf+1dGYvRm0Z/2/z7Sm8lo5n/PN6dLrEtcJhHdP9SS/2icNcOFZ3qab1ztWS052h
         xu0+yV5tHQOR4g3FqtwojbDBzfzZIfp6iAZkGTus9nDFSF3AB6SGYVnosW7hR9XHBK3J
         YJ7g==
X-Gm-Message-State: APuU4Z9BtXqG7ND7u3X1sRphHFZnf+9hAd9w+SZDq9sNT/vDFK8Q7g3v
	QYUE9Ah+WzCGpo28ZhJgtofP6AXs9jJE+mO0aoAUnrQKMEa0JU+5kfm43qojpJKiL6U=
X-Gm-Gg: AZFdTZdGQ5ErMCDodJLyZa2b7KbbbwFJv0qEqc613F37YgrrgCrT+QCBKXHxpgnNpA9
	sCdpQ47uOUZzC4arTfRPhRyVbmcG5bhroA368SZ/hJaMu/9xYT9BFX4JJUkLX2eoNHCrBJ9GOYH
	k9vBjg7Gn/CB4+wqujRohrAvbUrTz6VFfpiASoXyf7UP3DqjOmbX1QoSFY0sINZa4tlSGOUSN9V
	WRG5oZFdrHJiIxE3oZ30mB1UrAbkfGrysh2/Iz4f7dtrcoxtGjfJB0uaWA0Kv2kohGlfOoHPjVX
	lahLsMGKEWLggbA1NyD1oVQdVxAPyViBiHG+WnwtTeQhL4XE4b+QndSL2bvjdQgqOykTq9dVznw
	nDU+js8iUYQqnj9RmX68F4S+KFI0KPPdlsG/rVXMWaJzMDgtysxRWEQHvtco4BNNv0eMYRT5OPA
	pyJ4U/xGNqQT6+U4DeVqyr+q2jOxjY2FVCMOdyOZm+oNCrr5pA0WVPE4BSMKLb4xs51QGb0E5rj
	cB4+0vj7YYZ3hkhMy3MSwZA/YdIgibUz+pizNI6j2efFqdValOw2nSBIEyDitMq4Ua5G2o2+e2V
	L8Oz756Ne0KHImJAT0i7nEdqDrChmYF/8tCLQ8NdGXcOI4gUkpJZIyDi04MWAy23gLXZ3QZFdIM
	7KqaOT9x8qNyDF/9QeQ7EwCnQGu/Hx02t3xFn8AImHcpdF70NwQrIbEbnEdML+5oqC3tNLwq+pq
	5t4g3nqLS19X7DOrKOc+yYLxjVbuQ44mIhwbAJlpHQu9MI9/NQYBuZDKkHIeDfXJE2UEp6
X-Received: by 2002:ac8:5a0f:0:b0:55e:b02a:12bf with SMTP id d75a77b69052e-55eb02a1703mr1187131cf.38.1797086487292;
        Sat, 12 Dec 2026 06:41:27 -0800 (PST)
Received: from ip-10-0-128-197.ec2.internal (ec2-3-41-210-68.compute-1.amazonaws.com. [3.41.210.68])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm46798196d6.32.2026.12.12.06.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:41:26 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 6.12.y 1/2] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 12 Dec 2026 14:41:26 +0000
Message-ID: <179708648637.2467.4150650843467668637@gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>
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

Backport of upstream commit 078d1d8e688d75419abfedcae47eab8e42b991bb.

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

