Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207372;
	b=tCkp9jaQKwskmiKL3bn4zR+AyAxD6cE1alvnS8HvlbG5SI86NsNU8L/7S77OBuykgb9C
	 JjIdkJgUOw1JPVi+2FoqK7cOt8P6Gi2sb4Mun/GbFilLDScoYgSw542orLlN4AmUWFg1N
	 J4gTaUByVcpCaAIV3+kp58UxiZ0KK49xzCVEsAclB38Lj/5E0A/Yls/aElLusuKkERQW2
	 QW5fnyLrf0znF7J/l4uri4yGdjdbsiQy/2PzImQTIAPOESMn1q9q1pIsdhS+KO8P8ceo9
	 PGDf8ifQxotcShbTwQ/Rb5aMzHzBrY2rB58XewCQ1Wp/qHD0z8unjwaHS/UnNc152bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
	b=YGm331QSbtjLmIVNmIzQtJVdVMWQdy1xT//jtOzT1UdtLVhml8qvfD0oWekjX/ncIgBg
	 WKuvINT7hkuINkKHR1ApJLGv3pu10HWjHoWPifblJq2VAZxRrrDYmrkeIFbkLcH0ofoYo
	 4H9GDMX8h8JUdR1N5ZEq6SpSo0yQbNPhO7lxkl519MPxmcMp7V+sbjCPpnKWg0f+PzG6o
	 UXfWv32IvvW7z8cQ9OugSjKN9h48ptGzcl2uqoRPd5rdluqybbr5nmnHUvj6mShlTHPuh
	 TKe0MZ1mu66yZQARRZzPk+5alZKN7SW9lAVTL2FtLD4yjfHeeNTkHonN4bCN5Z5yU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQWXyOgm;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B468B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B468B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQWXyOgm
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b62e916f9dso1874774c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207371; x=1797812171; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=RQWXyOgmGPrbHutZ4GMROdULaPHwUkGeX6G+IkoGLFCj706exL+CfrWinzo7PrQqR7
         EMK7Pde9yxcFjOMCgjvVgu97FSAZn+zFgRqgWaUsZonQHw4Oh0yOFb/Ji2ui/IGWGM60
         Gzb0N6oYmzojl9e/PRUHJ9PfpufebSU+q27p4W+uDq0eAYonjOLyDmoMHimMrrI0kJd2
         MFhfp/tQ2szVF338sIyQMJlT6ULm3y/3DuOZ2GJ6WyM+326fYmCGqyIb2LKzKBy86DBP
         DJ27DdtN83urknrJmJJ9KAXB2jnxJXKUFEF/wjCzpl3GtGZfM3FIFiB+pmxjw4q4gpF1
         ydRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207371; x=1797812171;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=YCXP8XXr2THFXZi7LLxXNkLQA7OyR6zsnOVgQa8OLRW6QLGbUOrG9IJor5wwQMrOhi
         YKjh85dh3RkDTC2JiH8509Cs3JFDKLPte+AluzbrTbhrJu8YL9ffQ3/zrmQbkDflPzXb
         Vy9pAf3hhEfq+DdsLVmV8Gl3ZRQkRf+ImTso8nYC0l1iPY4d1RWY1EEx7/dFnYnHyQ/e
         +deNk0NMD/ZQqKwG+dfohP1INoK5enO4+FBlsBjrK+CGXPSjSatv8YfJnmMS+eOaAHXD
         HvfSYDgwbgLObOtjDF1DQExUNNrowCeyQBQMxPZvd/SZ1b62tY23QKMQwOCSgcJWL23x
         hSzQ==
X-Gm-Message-State: AB4q+uGs90ODtCwP2VwjZeugzFzn3s8RNn2Z4FWqQfkWwZejPVWUDpZK
	2cmzcW9V7kQasMmiy/Dq0tLESCBiczB55TUqwyp+qmxKOBfoIFiMisk9VDD02dYm41Q=
X-Gm-Gg: AZFdTZcYG4an0z9xT7/uVKg4IBMymET7lTq00KlGFhlEAJ2LAGGphHuQW8iUwiQU1WR
	p7Y3llltEqNzDNFWyO5oLY6Vz4PcjJoBW3vZdVqy7atF5nngz17PxZD3PBN8Z4GGaEEL/vdo6nW
	/+7HtkVKEklpbuXZ4D6cW8djtE1VCa2SZ+NySh3WaivTWViPs2oQsl5crkhy8Ye13jTcctkgek7
	AbM5YfMHy8TwWZ67kE6CEMQkCgcBy8YYApGcWdee6kQEpBXlP4AZGhmdjqp0Ii4nlVPCV1ZRiE8
	UdVWgrPjrfB4k2pGkLwY+JKXX9y/lyM4t8vv0WZbygi181FGUqsITYmNOjVAhUjLN1Ov0bB/hZd
	fIY+YfvZgSqcsc9LaKyPTePGCjr+a4Y4IRDJf4dcXO3WQhRd7NUVL99HGF5TTOypDx3UNqvgFyd
	nVThVGyqyfie3STyLgHwJM7xOu1IOqXOaf0Ri8Z3rMqcOomF3la253GgvM60ixI6dImxHXJc2/7
	MONW9LVhsj4bzkPrIJ4qQHY5DkGE8JB1sUG3nmCFIAnGSEYdt13rUS71tgoBIm4py1BiULGK501
	5zH3X0svbAtLWNjVBNargI0NYwcBO4PkvMopCURIBaKfWhX5nJJARC/gox8tCHmE0Ih21tnxBOC
	7jO/Iqvt21cQAhHeaD+hmzJ3vNOYMbYRf4Bzm151jdgmvIITKRIsChhcRFNbighv/VlBmbydsun
	ouGjSDjCg+D6xQ7y3slpXjR/uoRuUCz4XyFQPO/D/qGaWguWrr+LRCyogc+6/8jQ9AK8/vMCBFu
	9ST
X-Received: by 2002:a05:693c:2d94:b0:387:6822:49c with SMTP id 5a478bee46e88-389fc97ad67mr6209159eec.31.1797207370642;
        Sun, 13 Dec 2026 16:16:10 -0800 (PST)
Received: from runnervm5g69j.vqiedlgbzl1ejob2pk40yn234f.dx.internal.cloudapp.net ([40.75.165.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm17298811c88.7.2026.12.13.16.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:16:10 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 4/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 00:16:08 +0000
Message-ID: <20261213-raid0-4@ylh440104.gmail.com>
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

