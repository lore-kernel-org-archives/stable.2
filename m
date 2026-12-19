Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651152;
	b=hMiVLr3lIP+sTTZK1GpltKteNDwkQ1bbCDIEKM6vnClqmiM6sq6nUCkO93rU92jVWQWs
	 0sOGKXWcY3uO9H4cOctcqY/iKvi8eg5BNngi/1zQTsc1Uy/Kltrxg+L6OCrNK6vWH5dOp
	 pR4GnxroiGiJYjR2pMXTJqF6+Yl6uh5eweJGh1svxsrRwTEeesV8rOVN5vtvkTcpb2buw
	 JKsJrSJPHQT3+tz5NdlqK4FGKAUZvPQbw5elF5IRjYBhJqauA61X/hGnI065Th8vdGZ0F
	 Mq5E18auPpayW1HARxqk98ZkQCAhAxnZa3+N2v6ZFDLbu3rc0B+RSMnTjf4gNlXJ2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
	b=aAU8EKq9+6mdP1Qxg8oo6X/jbWmo5PxQ3SY7eA94vDaV96al9BH1gxj5jtBuO7vBGaVZ
	 EzEAh5GjxvqbDnWmRW31T1rsgNSkrq7aTxTJoP8lhAij09BNLLUHfb99v2rN0vyXKl6Zw
	 Lk5I95VZ5kpKem8qxHmtVv5nTJR1oofjQGzqtA3JYdSjc/NoD0VC++LLPgQzqLHXLwiGS
	 jQi9+v0XGM4ImJQN1EZPZ58NF/fYMKtHkKvt89FeWXeUn7572rYnCEgQspWgjAgJmbis8
	 0KPFX/Dp4IakywnAgcOfJQcfVZftr7Gm+Vkmee/KdFrcieVRMLWlUyWhmxNPizEIZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hl4nJ+Nh;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65E5606A334
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hl4nJ+Nh
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1365485a12.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651150; x=1798255950; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
        b=hl4nJ+NhS1FHxU1a5OHTXxzgIRYfqjc+5Fo0yz3eglWhq0RkVH9SY1+Z4kPuXh72Ew
         azFwW90ZuKMGoet9ZrZ0pftAVwJYncD7492iaee+tSnkAVab9pakxOc+eb+aKSuYdwYo
         1NSmJq46o7Kv/dmkyRoAn62vCM4gQIiDiQKT7ZdwL6AwTJ8mO39S/y5jPZINCjvs3WYp
         eckh8651Ruj/7FNTg00cZEjMoZ8jlXCqtsguow+FtWzQdx6en+RjEM97D1E1WYAf2zFX
         VFUHtbHUBj2rulTtTjx1YQiI1CAWGsHP8JfzvVxzIx3GAXSjEvkoTmaw9axPMjW82s3g
         9lJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651150; x=1798255950;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
        b=ZJI9J5I8uc5TR32atANObT799KKEglyN2150/mw+6C2iW2JoG4BU0qpKEgr3hYLMcA
         kHrUrGesqaFbnD+h5JB9e8vOGe9ABT3GoiskxHu36MJlptpEWuKwnJfVdlreFXA46fAd
         6ii4i07YeiTC98YKh5Q7AK+EoSVWhnBw65SFKezAQD/bdISEgI+/Wsv+rlzKMqnFYZ1b
         FYwHMODghKLqBkIebsZ5cgWP8Q91qdHT3vfEm55WA/Z0oZ87rhQ1+rgFUg13QMziOGQs
         yJwweMn2aTe3PKV+gMcWNoTD6UmNVLvVVLDBQgmUEWrjw6DLMrSnMz/aMQ5931O6/CjO
         phsw==
X-Gm-Message-State: AB4q+uG2w9GmqnM+ZXhqhbf7hFNgR1W2EQM02N30zEK5Rprg7aatZO69
	+V3D/XSq/rPsEMmYN3IDRz1nJXQ5S8pbLaDPCFHJjHskAZuAoNnhEC61EMVhCQ==
X-Gm-Gg: AZFdTZdWsg/PPBJC2xpeEHcbIzNXkvmxfKW/SBXgd9zKAZJi050/6wY8B1Ut42RfeIp
	CexTC+lC9ekQwuN74tUTNzxfVkraNNLj8bZzavZi1BNV5RPf0XHAfRsCUd5gQgWRrKqtRVjZO2E
	Oi3F58PW69lJOxrQWmukunkEsDKHU5E90aqsTxVU3c7rKx6xg5X6Q3+5ZIMVUyw8Mm6YqUyHQGS
	SH2++nyOor6o/n5B7prGqWUi9RyA2aWBd954/s7HAaFlzYoDvmUExZPaAvoU9InV/MYxvhvsCDy
	L6Kb83i4hyv4Aw6XK9ubauMfRa454/SCir/96A32KeAvfmXLjUOfmaShfl6jJqj8nNrhUn+4D9o
	f8ZW+oceBu9NnE4h8Ch69TnIhP6UaxCuJjlf1KDcPHKfdcvxuq8SLvICaXK/nspLUuffnu9RmDm
	drdpMYu2TZYXEVCDU49UsfKGRJfBOKqw73sQ8yFazo/L/SRtWRVuSAdHFEBTeLYqHw1XjuAdvzI
	vCrf1C7Q51treZmg23mCB4ij4rWxR6jKRvZkaIYNwTJO+ru0lF8h7gz/eG+vxEhcilCnl0hFiHM
	7VRP/NCHA4kNLksDQCBYIuGdu0qgJuzqscI+wEBO1WjttL0hkHMvBncdmlv/XKg0N6UyFsascL6
	pmxd+OA5yPjQloMsg4cZ+m7K6bP+X7RjyGqkaBr6HWvvC9hDGQ4JGqSmG/YXKBDK2UdEsZcwoJY
	S+NUOdDKhEOoIMHS8eTCablrKqT2g8ntBl1onVysFjiELUmfdQD33QuegQ9FG5AlAMHhR2iaioJ
	YEGssw9ZVvaoF1NyvvHsQAVcFAwhF/l4/EYeJu6qQM=
X-Received: by 2002:a17:90b:39cf:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b9b3490795mr463405a91.4.1797651150114;
        Fri, 18 Dec 2026 19:32:30 -0800 (PST)
Received: from ip-10-0-137-6.us-west-2.compute.internal (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm212166b3a.3.2026.12.18.19.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:32:29 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v3 2/4] md/raid0: validate device count before allocating devlist
Date: Sat, 19 Dec 2026 03:32:29 +0000
Message-ID: <20261219-raid0-v3-2@ylh440104.gmail.com>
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
index 343ab69..e119691 100644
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
@@ -136,6 +139,13 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -195,11 +205,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

