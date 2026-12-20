Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757486;
	b=uJIGWdW86tG8vJXVt++lk0cIexD1L6S3gICGJE8zvAz9sOWoWwe9HP3AeFH3ClCxEeHJ
	 Dq0x3Ps10WkRwhfXID3KveehDVrjpgCqv2LCLZGp+QKI2ajBRwQ77gM82fGF1HH/AOKN1
	 ije7wGgxlJMjkobVPrN8Cy9fUDp6JT82k4t78vhZdnR6oMeIR4LI9vEUwkwkZDpP7XV2v
	 iFhHAwYVybruBTRXDiFe8wXL1IFTegnf/F70C70g97wVfPYmyPXINrm0r+CvkwPGZJ2Vv
	 mz8TbbgH66T03ZlbjMO3Mi/RhtHS7XJ0xNePDvabd3Lx5LI0jOh9gjB2KIs09MM7LZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
	b=VgFMsiJgwWarDC8+ZajEMUiFNBzhr0BYJPIeulAEkjmBu3G4KyauDte7LFORiYWpc/sV
	 s9CplBapA3jH/8xhIseeMvyiwntfB2MYdQt+Q16mZRTMewl6d+XW4qkqeQijauiXyRuh9
	 qyYgJfQ/vJwrz7ag0G60Sw/ZD5Or2wi6Vungf0ZFCB8/QbUmFRxQEPJGbvxeg4OkLEisZ
	 4hsT+sNoyEtHB1R0E26fy1E8bFsHWvYb0wTFwliXgwScHTgdw1qjVdLjWHzVdB23/nBo8
	 MfSKsPr3fSZWMiWLw+rWiY/vEJAPtufUMYAZ5Lkof2IMyFkbQ1/t5NE16Aj8I7zXa0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm1BDt+y;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7083B606A334
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7083B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm1BDt+y
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56075a8ef5cso4282821cf.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757485; x=1798362285; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
        b=Cm1BDt+ydfFr5ZGRiDaX1CNmHYxzTdgXS4A1xfZKfhgJ/hZu+vC/WhX/OIBi8yqGCw
         9hJNunPb+Q2apo2tlfi3DGG+iFVjIsARiQ/hOcqvFKwOWrl1Ezd3cu5ZVbzITl3gvLC4
         +UmcfyqpN5/5dtR/CYBtUK+zUkhQyiq5OXMSZrFOEWreZ1LdEjevjrMMl/FpmR3q/94I
         O4AOUPkU8zj991KAQx6RoOwyHXY6uom9XmRAlkSpOtpTXPVgPSpPwREkTXnUUL2LR+mA
         A/iExQzrRR4A3OV2gD5NSmM//+2rQ4RhbO6oe+nv2joCqqti07xfN2cvNA/cttM2eRl0
         gRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757485; x=1798362285;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
        b=Uew5wPitVEhvSfclNIs7yzpebLMRWBzq3VowS4osCdy9lpV9QLRyFB2s+39x1eZJKy
         5ea/Xcc0N0ImajZPlCIpUifEek9UrO8zDoYHMbL8QpAVzckgmB+d5i4M85gCEJm3VtsB
         EvRVf6b55SR5Y2C+vhxkmfuNOE7Q/5KkuN2kB980f5L8q4tc1Iskn7DAId1l2wgldGFV
         1mLdhvNTcRvs7yr774pWNSgQbyNcRFdGwkJoid7U6XnPvpyElCGM+ysmmbp8fKod5jI9
         LLBUVKl1StepaJpNgdlKdQpTBANSx8ZCjX0vsrET4gmiF8zKIZoejifpKIaN9WbtvMsO
         x/wg==
X-Gm-Message-State: AB4q+uEE84h0evRjdJjvTCCHdMvy7cbQhy0caHCE2kBPk6h4m+p3Hf12
	p17C5yJPmz5vXBhad/chVRW2a0k5PQy/0FpbMiqVI7w0druqSXOnxzlPa92rV8U//G8=
X-Gm-Gg: AZFdTZfsvr42l/zhsuyTltOBvSYyi/PDEP57Mg8ynXyegmt+fCWNLgaqiwTDj+Q+Kwn
	X7xbAuq1n+iWFQj+iqShm7HNnuCL8f/0svooMOQcWwkBSEtQs3EvEBBQQxh5W3zySneV7IlEekA
	gkivNB+bsUPoD6X7RVge04ER4q8dLz/HBzyxPDGYmDnX0uSO21iqgZ5eLfBQFL1pcaS8N+S0FqK
	tUAW1AZxrItN9qq5Wb31lF5pYWQ0ygi4RQCTtadpo1Zx/qtWBKCtcMEaDT6HcHkymkGMPvgVSIc
	Z9FTeI6eO57FiRfFxoIcZEUIN/sqqkJAdrpvcR6CB9w6KQEGTB5SxeDKm5rMs1tu7LACMuiY5Wz
	lQ0smacFWOrrbW1Eds/TbbomgzFq0+VIBLOVN3ea1az9rja5b3NzVU64bRlEi7YFs++35owShJz
	6BQ8AYC2Y/3dVUB+zjJtmYMK2V2yUqRFEjbFVaguZwIZk8y0kLt2/ygfHi1a3njPdyLfMK8qMCa
	83n5YZrwhaiWvG7OrD+pM4pbrIFkomvYJFCz+HJV2GGLj+3Ik90lj7dPMPVwe+jgBJnm28uQbif
	D++s5JaDSSyxPXO49U9iyivifzS2Hu1ha1Q3QTgvsQCY16jQTPN+vLmsW2w9BJ/xconAfpqxMoW
	cVqdu6IjAa/p4fkEWtwOlgb+nQ79epAlVOSgFD0PoYEPlY4lYMGRAsD55N+V/bWQrmX73Ga0czJ
	R6Z1UYyWmCNocMHzWtThQAEygYy7Rk1KzRdcxmB6qjt0iN9SRDUlak3M/aPX5+OefvPe99wqteT
	x6QrnmJ+1fqIZ0RoU1d4Ab1Yow+DxcEQdT3bDmizZSFaraO5Q==
X-Received: by 2002:a05:622a:553:b0:560:2505:b128 with SMTP id d75a77b69052e-5606c3905afmr60164551cf.6.1797757485353;
        Sun, 20 Dec 2026 01:04:45 -0800 (PST)
Received: from runnervmee2he.0au43mghesqeloigse5s542uob.cx.internal.cloudapp.net ([128.85.199.229])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm28385051cf.13.2026.12.20.01.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:45 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v4 4/4] md/raid0: validate device count before allocating devlist
Date: Sun, 20 Dec 2026 09:04:44 +0000
Message-ID: <20261220-raid0-v4-4@ylh440104.gmail.com>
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

