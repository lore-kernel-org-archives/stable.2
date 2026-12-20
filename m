Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757481;
	b=nhRr4ES7dJZy/QOGIJdWmK4guZm6DVCAWHWw+ZW0oa8xbuK0ujdKjPbyDJWUoF/HVPhz
	 VQoNLd36YUCfGtROBitrXIzj/YQa16kZem6Hzq2NBvObmxh6csaSMSD3DPNg2LlTTKptS
	 sJKkJIzUgwTJHjlCvRDgAC4DaweqZiBAkXgdcpkI1QVZ+KDKHaTSaFo7HjEMZ+c43Bcf8
	 yXpYuqApR/pGlvdc9A7ttKde5ljANNP8/fGLefmudFw8c+xZN/HJWG41RhxB+5C67DZuZ
	 EYcPRYTYqiSoQajFFlLqQCkAn3EoAhqNrCgwOwOsoErD+MjXE/0Vnn24kLCu2Jy7lLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
	b=qHDusg0daSR3kkHB32AgZZyMphUu75CcGwHEAfrMcTMKYQMYEPSCD5T7U4LvEeDaYFR8
	 grFqGdyb/WXQENyqLhZXD4iODUFZS+E6TdkRTXyfPMmC1OEqiI496xLaC3vs1wFjRFzwm
	 2rl+n3+nURonsmUuUqNXocjSX7Q/9PNH3ODxjPHh0URPD/eGGY1QX1MeQRyyWL189ZJEZ
	 TfvwLRd+HfgYpIIeVrFva1Laivl/KLNxtB29Smb1qGT/yd//gLM6TgADVD+M2HAWC56Md
	 P5q2EAf5kyyGUQ11aPRwgKC8Tt0Nf/tmEswhpLva+hnFad1Ua+GCFjcprGYQmA5dGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FoNaee/Y";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422D1606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNaee/Y
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8664d69383eso631546a34.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757480; x=1798362280; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
        b=FoNaee/Y1IGPGLfLHD1Z3CWGRCMHox3dGr4OVi9krLlOO6vnH2245VrdrnkS7j0yvy
         /SO/D3DGflaTuXI6YXo9enS97VDszcudkmnTkieQ6SU7G+ph2wVTFAHcqOMczRLzDqA1
         XeyQmozM/C0xf6yIYKgqibmOl4C/3NKfp4ntvV7wIQKN0XQgTHwLZKEmXUhIHlPO3a1T
         vMOOQJ34wpkhyH0uM1syp4La7DfZhnzQz2updmblsA/gqpxhqfINaCVizF3mnJoAP9hD
         F7U2SBNNALI+QjBp/VG5ijY46iNh/nNNTbxSJfL0aDss/wTujiQUp/WF14rxRGxMQeLA
         wPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757480; x=1798362280;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
        b=UAv6bdpQQldwe/ozRW6gITo9ww0CPH016WFi2GHl7822A8VfG6VnVKHa9HCFyhji+u
         6fmZsvGohX5HOe2tLoKOMiFGGmELAZ0gk/n4Xrwce+EZXA3yX/Hk6qqHlalE0nuUOahw
         eHW6+kS3cN1EeRWVyqos47TkuqEV0cqhBRRbBZDIrc/VoSkIz+HbUeVDFMsYf7Z6jqJT
         qG0yjWV0lExrrB78I34nQ+MDQZIe7Kee37rLjGCO1kKqeaZ9iZ2A02TUzMrwQtlpdVtv
         cvZ6dge7ApjOqOk/bsgY20JEwL9iVvXWne9Bf087ARwjcaqi/J8N5LLGzk6AtwCISRVR
         xJkQ==
X-Gm-Message-State: AB4q+uEB/3j9H4dL+I1xFUlFIqT+1Vkahp36nAiKqkCiGoT+6dBi/FdW
	xsnH/f/Is7lEqkujXiH5vUltGfolODBXAEZv/a8f67h3VSwbc2n7m1JDFri0h3Gv7Dw=
X-Gm-Gg: AZFdTZfpawQBAJpK0q19SlWZ+RJhFMkjcTVXA9Iq+5pfH4J+h0zGMviIAGPsiZ5jfAe
	SiDMTJYDQPgzdSUCdgUFvYZGfHg84D3IHfTUE6Jv59UxQe2jddMnozNIoDUiznZRU4fUUQPuQMp
	L0ffjYtpBCbG5RrIlfqt+dMi3yRBVw6bz3z7POVsTWhz5PkgjCLU4QYbx6AGlGBWgeD1eueSTcn
	wkCnHq5BsGYUrlQt3UaW8Kr9isw54fQXLSCffxc96FRj/+OAvGNLn1MPnEVLD2394UqoumZFW7F
	t2arq3+zX0b5AeGd4Lwm3s0bSK0oX66Kbfblo6HW5LSHeRp5BIgk8EVhTqlQ10KcnTDdbyFUQbf
	uPuYzAD+CiFZaXF0pBb0cxNF0QvNcAugSlhlOYYTCX+3trQBwg1gL7NKqpto9l1nU4ZFvxHOTCP
	dXG+GLJwe7WrswNaXfmhhAVkSuVoQjCZgo4DkQJubyM660R2baInlw0mrFQpq3YYTSuQUta7ZZy
	05+1ItYabR8zlV0Nei3Wb9t0Axu+MQIAbDxEjx8sC81ZniFU8rGRDjOMxGf/cqS7mNSLKsya6vO
	92BHM0UZfoCIoV2jyFZYM5tLym2eHVvIhbeoDZTCO58wWZ72nezTJ0/vpz0kAzpaMkmXxG9NaxW
	qybFnOGq9kE0OH/rHNfkFAMW3bIpOUwtNMckUl4c43IUz+O0bQp/M29D9xZWI/Kr5NiKERW9TbU
	YcdY9hd2OvgyisPaCyhSmJccXOXU31WbsJGPjFyymm/L47New6/jzp+h2LBDFp1M21mHZN2UKyH
	RWfdl42dk1/LAhwDopx5jDAz25z
X-Received: by 2002:a05:6830:2706:b0:862:b748:25c2 with SMTP id 46e09a7af769-8664baaaf48mr3140773a34.23.1797757480135;
        Sun, 20 Dec 2026 01:04:40 -0800 (PST)
Received: from runnervmee2he.gemx50zvngfulm1ygyswaumeqb.jx.internal.cloudapp.net ([52.183.222.145])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm4493005a34.5.2026.12.20.01.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:39 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v4 2/4] md/raid0: validate device count before allocating devlist
Date: Sun, 20 Dec 2026 09:04:39 +0000
Message-ID: <20261220-raid0-v4-2@ylh440104.gmail.com>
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
 drivers/md/raid0.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 343ab69..67a602a 100644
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
@@ -137,6 +140,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -195,11 +206,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

