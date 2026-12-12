Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086533;
	b=uBpPOFhH7WmgDRjnbBypGgIi/tk93bp45coyORO+WO12MzFLZwQLTDfPYX0JiDP6NO6m
	 RsOfb3go2Q32a9wxzApLS0MhqN+wCmRzQoG3Rlm/9Epn78IkU2nhUBK0LS/O5TvUMrfzW
	 1ozCUs01FsYXU/I5ZYn0swi7ubi4lnyFRi46tHaEM/v6472GLLw4G1mfpEx2OMmyHpb9a
	 qPFf9GznmrlK0kv107Ikxu3pSVFU4/mx6zTGFNk5JibFyWDId1Wkqee4l67gBVxTGlZNp
	 3Qe0Lpl0G/rs6b50skYKqz10qLScb84r+o8ZxpDkmLpunrvToXQuZwtUVptc5RW3Z0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
	b=YASsv7C0l94cq9qX7pjuLsb+0Silh6wcdQTfZwiwuW88iSZdU9PRi4q7Q0ADv0yq9raZ
	 mBiudAcMQeVw1vU8q9K6K0z7SY5gARzEj+CacsHx2g/eH1Pug+l+uFS5W9HkdZwYEixMW
	 iEqXVu8xXiHc7KJ5VyEQoaOOjM4HJC9hZnuGUkX1JuyWME3AyZPS9ZOd9KjvLu8BeBv1F
	 79HYu/SDonjt2bkbFxyVf/6/8nDExjS+WJM8wXT3Z8BlgjnK3lj0NnU2+jDQs1+8affiv
	 B1aab5TPQZlxScqAJEygwdtQ/mNLm9JWRkHCMPfAIBcnY86aRlqzE3R6fhazB1/YLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k4PEFb/3";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4014F606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4014F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4PEFb/3
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9215934a14cso18700966d6.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086531; x=1797691331; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
        b=k4PEFb/3GBJQv8h7Irf8G+oSzLyfXhZ7g0TVNzmezUdzyeV+hdKPBW5nbqw9JBjteA
         SazP1xO3Ot5FUEbfqwB+pZYnMzz/ay2+WgSTwj77jHrN+Sdj8AtixWEXAQCko+oH02eM
         b3tgXFmP8Ohw3QTybBOl1zChOTeWd7Ft3+XK1Pb01bg7R7CV7huX5RT4C9ol+ql/sEHQ
         fxAmbNmVUNHP286+GQn1d5gkjOjg/334QpWWK+NS0rO4B+rcGnrT4C24JN8ZDdNCNrTM
         y6mfy/wlbf0DoXr4TCselKoiQenfmyvsUkFYyBuNNtYSN52oHF5M9jHgk78P8mWUfp52
         v6XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086531; x=1797691331;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
        b=h6HB/fyLSzLID/yIa91v4JSFnmGBFGKpwsRqZwmSz4vgwb5dXI5Liunq1R/E2+f/1/
         9EQwdI7vz+47oIqJ89gmD7/j2z5/AKzsZzqnVWFIR3UvumMrKv2q2ns3TbXY3V7A+zqE
         6IM0Q+5IcDjGEmxlKlJxuD3FkYGO2FPhKO0heRoDkUZZaCMYqWcZsrrvzkCwK1RQbEFI
         vAO8UALYM+k1mJesMc11fsECA9P/vvdyZjjl27I1qF22aO1NPD8sq7Ya7Sz3jBNTNhPA
         8e7xhj1pnUJp3leqHtE6VXDbvBSehqo7+LsVKsi3iEBavp2LzClIy51tS5xdamd55a4H
         bWRg==
X-Gm-Message-State: AB4q+uFKlqoyMg1od2qyPwhbsbgV7eWrmBQVEwUq61Ieq0i9L1UweXhD
	7Tvk4BkHXQHyJtiELwWEpJbG+g3nAZqHNCSVyZKCstXRMk7a+i/gW6agNd9dvlnZbJJ7lw==
X-Gm-Gg: AZFdTZdTkc/SHicmcB5hdNMUV7J301aaMWcwWOaWMT/cgU1lOKKpwX5yIBs6Ve70Gci
	EsFVU3t5tVKOzkqt9q0Y1JIIG77FoAgy9ZXxh7HETQRptY6vxAG4v+TlMArMlGajVPjh0Z8GzCP
	NcN8vXGgMwZR8/pZ03xV5vfc2rl3Z/ZweHSrgoyyhyqrgxqPXl+jWXNtDgSA4v+7fVJxaF7DtoN
	v4kP6t5hpG+nAC4wvRalVYlL338flf+hEsJSMRWiPoHA586wcThic1UTEoL0X5c/4NvC0kaSmVe
	AaiLWLF6vqP8hF3/qrffbu8aXKGKbK3nAeC5i9HJBFuKD5OpJyP5nUT3UsgB8uQ0CmXvvKUfpqC
	6lKJ4kgylXXjhKgFh3Je00E7Ka4BBc285SxoHfHVf1bam7VjDKKnjqFI8ggvEilQm1XCRn1qKF4
	/Abgzvmh4GkI3x7v4cXdhxFiFB8PC+3ssNfMyYKEjJ2aVucyVb2IN2jENhN9voZN81v39VEVXe+
	XjWekY1ulBGhybGr/toW9bKzoBtZLX8B91hH+VXN0P6zo4+ePbSK0iSW1R1MfbdnpDmeeP6KjLP
	a9fPjJ8AbBxP4fb7Y0kJQ7PJf+/1lJfUrpAi/xIRDUukkQoSOdtO7iMjzkyvwP/6THO4HBQlMHB
	9aE11QCWM3pLZPpd4lKg1/4QG1l2DMFviFh0KnOnS0rHHo9iaTX1lf5Md/xVszuK6MT3hRiGr7W
	pj77UzPNqmju67mcXUPm8XJzNwAKZsQqiDHs2WGOtBa83UQhRK2Oyjo1A05M0eZImBEmM=
X-Received: by 2002:a05:6214:d0f:b0:921:e0f6:f780 with SMTP id 6a1803df08f44-923fc05e72fmr16919616d6.33.1797086531282;
        Sat, 12 Dec 2026 06:42:11 -0800 (PST)
Received: from ip-10-0-132-77.ec2.internal (ec2-3-41-210-73.compute-1.amazonaws.com. [3.41.210.73])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3dae3e3sm46073926d6.5.2026.12.12.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:10 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH 6.12.y 2/2] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 14:42:10 +0000
Message-ID: <179708653043.2449.16014324024874452253@gmail.com>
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

Backport of upstream commit cf5963d6781ddee4c59a61debc459fcc7580f7b6.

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
index cdfc7e8..31e9882 100644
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
@@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -197,11 +208,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

