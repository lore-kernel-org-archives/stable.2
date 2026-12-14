Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291106;
	b=CrJyi2DXgsYDaDtS2OC5gN3H1Eu9VF7eC7r7nladzVjBggvvNotnjuLWIVbt3u8NSCjc
	 1Gn21/rdyNyiHbfOkhdO4FwCZDl2qBWx2p/kyUkgZ/dnfvjpGGWe/VheE1hYtF2f6cvOx
	 DmUii5n+iypz3gUqs3w98ujgBl2XeYcB2PM7Zhqu36OtNPTAS7w/AEV7DP7w9U2zgE3J5
	 q7qhZPyeSUQ+ipdvc6xaJvQqoHIGqrvyKMFktbt7u96x3JlovQGGEe9B99c64RmRXY9xP
	 iFNUuHmra20j/x+vglXzl0aJfX8+CjNdpIsLrP0n4FHhpvUrjg3P7rN5AWXgRWUoKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
	b=V3/xgEBcmO0affOwnVyAqRMoqQkkm9dzgdRW79g+weAYfTiU+O/js018abbO1DsqUtbS
	 hjSWzMt+rJhJS0NGUjKAFeM/TTgv35Dl+ql2Hnwez7QrSkIR7X1oWH/4tVL/xXJXnrd+v
	 aapfe/6u8rEAkWw3UzPV/Mp0NC8cAJihwvgOvtKBr5hBLu8EA+NxPxu3LSEH/T6Jxzv9X
	 b/YhY5nUz9tXPEML/XeqiET1vTm0H5b7Q3qxxGKO1UCsHuR7wdJ7HRweqMthJMmkP4Mti
	 E5uVjhQ2R6Uqkfnglno8ov4UUKo915elf0+5cA/NqW05CWgr+AvjhtD4v+F+6IiArWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUZ8WUc3;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6F1606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUZ8WUc3
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f2f2edb19so16199885a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291105; x=1797895905; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
        b=GUZ8WUc37WbKfFwQiQjWAGRYuPBTWDnnelivIUo7r8R9XodGYzF0bRweXhqXXL9RB4
         rTmFi/A7HoxQhO4/Pn4/3Iaih8ytw4LLUn+Epbi6H+ksEWJxsCFBmQUVzrfVb0F9F0FQ
         1c7l0FBfOe0g8TqPdqarrypfrzy4qniB+S4pGfWwHLgIDttA9QWEi8F6j3s0YW5gl+kK
         mQbJ1tE6wqWfn55/94aJCu5kHOG6wF4J14PidKpE+AJEpQOp+0aOzH1MPYjY6/BKq1g/
         e8yojd24nDn7NKwbr4HIhN21Ikw2innK70kOFPWCTPcpxUR/igbODhyJUYG3du92Pc/3
         9aRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291105; x=1797895905;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVaYK8nI0Zu3hdxJ07SKi92JrTw0GIW3sBBBulxZIiE=;
        b=NS/KBetfGjUWDh0hVeWy7jyvKw0Svfow4Gw+nh0rRX/IdGS7pLD4kqpzRAqEyetBB3
         dLUVHYSVsE5oAr5zI6+sOM3zX5lpi4wcOHfmBgor03lVh78OFCSlSenL3OS+de2J9Rxd
         UFHhFF9+IHagMeN8AZl4U/QToWefCEBXbziKv/TuGyuHoCwoEs4krn3kK4Zla0pYfyRq
         O7Zh1BGnrcWa7qoYXby1b+bto9dQ6PMWVK0RNgLq1r9hK4MHI+x7nf9SrnjKD82ycmVd
         Xcg2aUvXAQ7YKlSsGn6ownYWflrSxiuoXRwVYGCs+gVuLC2kl+HLRcqS7Y07bTasvGdT
         Shrw==
X-Gm-Message-State: APuU4Z/uCv2fqMOpCKHBOnZNJMxTSk2DmwfW0QQksWfnScq12nIMLUvm
	8suzQOvIsGkEX2dBKIf4X5evFrmm7FcTIzwQEEuep+nrayKJcfUq7qDVBuGqmvemB70=
X-Gm-Gg: AZFdTZf38Yj/6QAUJ8q/HaUveETAUFdLUxfVi1i+4kMSe6/ZkszhA2c+jFsaa3/UDbR
	UVZVB5bk5cWWbhQJpKNxVlY0V3wU/QkBSrDN+omxdwOxmCp50sGgJzZ9n9LDCb/PU7DZSoJPog5
	GKXuUuB4ShREyr8xoaKQ2e6iYYMslG3ENA1SIAkPRrVpOQErZ3tPcH6csWVBAF00+djXzRskLPg
	IKwPJQ6PLkBUlfar1N3Os0xIM60JhxoQHnmfucHduNQHtcpdHuloSM1WoOSUzZHd4TbbEs41G26
	c3s8FQ5rpa3YvgCCpO2YfskdYPQKnJQhoe+QUZZvuADeHZy0HT0zLebavUD4UVkMf9JVSGR2wXw
	zeZJIjNgmkuTQrZIIgbN+upQYQ4NJxJj6oBdbUXdaFyjNq2aVdlXnfpY7jdM8FwhzM4DY+M5lJY
	aL8BQ7PtxX3yVWHB8F+qmsIcjQKnBiRg4+05LJXZyyUeEU0GGjvJYa9hUrmzUyZDp78R3X/yoIL
	5lgDYkCdHChEH0ZObdR2rr4oy2KCEbztnvOBiF/njvxrQGuoTrwKMjY6XCor0LfJuW8pZz9zZV7
	JiQT5JWIlsvPWEiUZnzQemQcoEXVAbsb/Cd4sEciuIv7SjCUki3iWll6OB2gXtWWxl+lsHq0yih
	bwo+SsbdmyNbEo0Dd0SerGDT5+xwoL1kkfa5xxQNZMzr5ixao7Zr0WpQScWlum8DfodkSiCPXyr
	YRGL/ZJMXxaqbE0DqySOdBNsTdmZKqwW/pPyeElZCoF+vGseASbDkKVbWVjRsK89Yo9MkZaSrTE
	vtcRNFZB8fHYIklxHxOxZoIwmrg
X-Received: by 2002:a05:620a:6689:b0:94a:60b0:c36c with SMTP id af79cd13be357-94caebe9c78mr44906485a.77.1797291105392;
        Mon, 14 Dec 2026 15:31:45 -0800 (PST)
Received: from runnervm5g69j.kxqib1sbdzau1etf0vogw0zgpb.cx.internal.cloudapp.net ([68.220.157.209])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad653523sm37679385a.13.2026.12.14.15.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:31:45 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Mon, 14 Dec 2026 23:31:43 +0000
Message-ID: <20261214-raid0-v2-1@ylh440104.gmail.com>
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

