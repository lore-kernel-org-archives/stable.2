Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080945;
	b=0Zu7NQZMdbsJETbnjbCZWDohuCB4JxjX460rSXoblCvJ4XfQ5SAmuTeZdZaxShg7cdmb
	 mnhN/nu41tM3dFMhomvf86d/8rgwaBQ57U7gopGiFYayRF4YLx4K+2V7nNzjQhzcUzqvq
	 vR1L8edkHy6WyQ/wODLbVw4QyxCCp3XZOkwiYx4bJWvkoWcLcMOQAF7OGvddXcnxhSm+Z
	 UE4cXHpUhjDN9mxIMorUr0x0HbBxRmzkAZwFSJhlNwzMXgwUppJi0lRIrluTmnnFF8atf
	 uGOVIvAjv45aODRccNNTDo3UD+rzvGZ+7cC7mgScWrRfU3PZbloOIR75ZUdc9esSNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
	b=WoZtjAnnqHpeIuiGKKZrQjWMnN2auyHGRgpAPYbVoLegRMLU+3eQJQYmjXnrJYbqvCYA
	 cbW5gLF9vUhAv23yXO5WdQKmAIqLSUnMuV0HW0gpD2VLEIk6+hUMry8Gs4O37Ze9ZbHrB
	 BCzClmZtEfHMhhAbcppzsrdy9RN8j+TmOpXQrmv378/w38LJE6Mbpspc4D26wfQM7ULQO
	 AgDnjQkmMbyp4qjYCvsYW/SKl2NTZQEOH3CzzGombLdsUckmlquBa1149piQZKRVIl4hm
	 z4ons9XVhpuVvKc8vm0dpMhm3JXJPnhRFP0qPFhmoT7XqtwaVwc2vBT5GkINW1PLhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpXF9ICw;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCB7606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpXF9ICw
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c180e6d00so745593eaf.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080944; x=1797685744; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
        b=dpXF9ICwDkBAZAiI5LHXI6Gssz4kDDJeBYP768X26X4tSAbwn7Ii8BeY8oEUECfeyg
         71WWhcyQqrGvkvbPCEbJrP2QFuCcZylcxFtzeQq+/c13NUxcdwPsf0MtO1e5TlFP21P5
         g+FwyMGNUNG89IwsRfkbKWQovstzoD+g4LuhPQXCIjnURtIFf8QfQREQvVVqAfkpCbQn
         lGygYr/42mdH6TV0ubZ9vIBxO4bmu2kktTnwhX0GuhBua3XE1npE+OizMN6rySd4KELY
         stMS2pMJ6CtHTwKMPBVBBRkrWsCI9YqXmLrO9J5HZviahmEGBbL72EfBcQcml8TTmlhf
         eFxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080944; x=1797685744;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
        b=HEL4DyhtgEOHCOgpVVUCaZ+r+CxUJbEr0/Q9q4ZBmQKfRLYrYXxdi8F2p8rJVifsXM
         wfeYl2uTyvxBZoTxP6jBhIfxd/FJXXbKwXUiQneZ2i13B83t91TO4jJ7EuKSD70hhsRm
         upqx/9qogIGg0XAfk6TV72SyIgjsG0vnE3wTuBlCXq7924pC8BEiOkK7WhRNMQ1Hj3tw
         JqccNh4aer8HxrNVHe6h93qtjBfUTEuyd2q4jV+HF4bW5KXtcRYJZ80zY+KZFcLm1gz1
         fyw/wi5cn37wFCGu2FjL3Tz6JDTZu/c9aJUQjYpDtAMx896BqntmiP8588pvq3K5d2u1
         VmHA==
X-Gm-Message-State: APuU4Z9E42k+UcZEGFkesg58kgkhIOTZME/bUKeUxCtjAYUHPGQBjCi0
	+oFhWI9qfM6h/LR68BenMl2CcGgmE7XvZk66tUkqeORQ9Zqet4uvRXWwo3H0aTGM/vgJo7T2
X-Gm-Gg: AZFdTZehR5mYPT01ROcYaWEZev3s+SZIpZL1W/ybcNKpdmFzxhXE/As0YhFElAITa2T
	mjF1BN3jhrj/uXaobdcUQrHXp9BztNgo3dEDk/qgMmJgv6Bz8YHs1AL3XnA0wckGnSE8quDNOAh
	9zVHnaVWzkdHbwOk8def64TpMk1mGMi3dWRI2y3nFapBjDYBJ81qDjnJqZ1eNGEYIcVsCNn4rn6
	t09IMpj3l8PC+qjAKliXAuFRgXNl6AsggS1srjH+R6cOfTFYQKRB4OtHfT4q5jjMZQ+wuOtoEKw
	6+oTwmavgXbDQ5yMUWrhz14fMSRo75LULxdqBrSwqVnDvzuabluYTvLbqxkG+AZfoilFQf6KszI
	+k35Ur1Tuq7k2aTpZ+jwudMoFsM7XQjBUTRZYQpAJcCua/G6hIZi8/TA/ugaUfiJ5aUBfyKUbHl
	Z9iDBMtDyq1eeBc51+cgi0o8p4QzHKzu7BnS4XyQNxU+KuE/t/4fG/8jzOQywKKu8aRMgAVjx5f
	qDB1IZ3JWVmiv0TXjA9MbVHyorQS7/jTDfnJ34HkXfASeAm0rd++TXMFxyAkINf9OHz0+BxYLa5
	hEQQn9nIPQweVbQaZpQXCwFlWH+f+Kb3uGvCUFPtBcX0SpeRHnWOfWehEWCKyJ4u3y4mt+lMZub
	k/bkLsFDHW59LU5KNuBiLgc/ch3mB4SrnimDnTKdo5M7h9La6+RdgrO4hEE8AHBBX2GhWBXteRJ
	c+tcJmvazHtIVErgaoaR2dTdlpmjP/lIAd1LZNp7rMhvNQU9DaLDKlyL2n5pGgdqWgdtBol/IJ3
	vmcWA==
X-Received: by 2002:a05:6820:200a:b0:716:d376:1676 with SMTP id 006d021491bc7-71c5fcc5e68mr1626171eaf.87.1797080944006;
        Sat, 12 Dec 2026 05:09:04 -0800 (PST)
Received: from runnervm5g69j.hkuyuibe5djurd2w402aoccklf.jx.internal.cloudapp.net ([52.248.45.163])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm340020fac.7.2026.12.12.05.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:09:02 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 6.12.y] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 13:09:01 +0000
Message-ID: <179708094104.2275.2948091088987310039@gmail.com>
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

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.
Also folds in prerequisite commit 078d1d8e688d ("md/raid0: use
kvzalloc/kvfree for strip_zone and devlist allocations"), which is not
present in 6.12.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.

A user with CAP_SYS_ADMIN can set raid_disks to a large value through
SET_ARRAY_INFO and then start the array.  The size passed to the
allocator becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *),
which can require an allocation order above MAX_PAGE_ORDER.
__alloc_pages_noprof() then warns and returns NULL, and kernels built
with panic_on_warn=3D1 panic.

Move the existing device count validation before the allocations so that
such configurations are rejected with -EINVAL, and use the vmalloc
backed allocators so that large but valid configurations do not trip the
same warning.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
v2: fold in the kvzalloc/kvfree prerequisite, drop the duplicate late
    device count check, and restore the author and sign-off chain.

 drivers/md/raid0.c | 34 ++++++++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..31e9882 100644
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
@@ -139,12 +142,20 @@ static int create_strip_zones(struct mddev *mddev, stru=
ct r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
-	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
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
@@ -289,8 +295,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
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
@@ -371,8 +377,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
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
