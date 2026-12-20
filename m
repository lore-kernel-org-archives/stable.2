Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757497;
	b=kx6l3KfiaBAKTU5VpJQ1OauEePeQw2fZXOj38TRbhwlJhHkcNUPTaJe/uGhD4NRIASg4
	 X7x5KcFu0td9rRIcBynXANpqKfkYnB5Uu3mL+F/41WdHJ3LFhvBNEXXV3Ypb2qfegXvtC
	 3/335gSOTnI6gbVd/r/5iWVov8OP89Shl6WaFBS2elyOwR6x6B3lC0BM1cg3S/RpVhhIS
	 OXBZ/x64kiITfZmA3QH1ZzcKczkwgqdQU61bhPAn7OSvy40mJ+f/9Q8twd1IILZRRb1HW
	 MW/JUAdITF0yTir2+Ikiqv4mCsQFsrbqD2MqESazr4T6HQAiUCBylr7OAit7UGOTDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
	b=A90n5iRqxwwrzn0gDSNXHKp6fg7gN6Fulj7rh/MDin8UZWMegs36nsLuHFtU/014f0a8
	 iHj+vTYY5r8Nbjmx4HlUT5A3Mpqlm+FqLtr9C/zcMi3Q75yxdYjGT2y+iJgFi/Pjz8Ayg
	 T8hkTRQZPZdC6kQKRAPBPBB+0omhMDS7y/fEgX4/t3vPcYD5TbB1wIYlE5qsctScjymRB
	 omycCLNVagqfzJOfo5bbw8rIgONRIId2ZfhCX4LRzbfYYUih9ugBfphHJX/rCXGJdUfEi
	 0f3ArkVtcIKd8tsPXcwv2HPPd8ng2D9SyRfd2bdXTWww9OJIhqqd1GrcxHXZdqMTBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6JaoP82;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4FD606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6JaoP82
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2481689b3a.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
        b=Z6JaoP823DhNX3LRJy2Vb9/W5Eb84rgBRUfS5iWwz5/F40dJd/jN73DQimXl881NEN
         m8YZPKjxUqngM8rNmvH20RjyVd7Ya1GSJn9BWcrL6H3P7ARMnaEZUYR/4xD15lPtZNHF
         LhjDUnF//Fe+4/aKoTnM5JrdNxMTYQX/8JOq+5wV+8oSzhVTCVL0JFeJS5E8y4VolfCO
         Q/x8pWjvZ9LxFAr1+7DLofzqEyItZJgWoRKW/eH7dqaQcEL23jfKewOd4SXAWDKqZOfF
         w4VEohtYryyQXEmnTFtF0YYmtm2aPk2YNMWKg1eEZUfB6kOd1yj17aMNO6M8+pUFPTIL
         apTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
        b=PtUZMZkURv9a3q6D56onWDNyDdFPMOmcHklKnKheeEQIYCJJ4v84yDr0IRlLphhkKd
         cp8wR71G0xjbfsKBxO1nPzvXm97aCjHNs/aKr4uMnmKYbTn195vtffT2U75mvVF1atQg
         oKQgpOsWR8L7G0gn1VVtDqDroQmTWMsrKwS8dT8Y13/BQCQC56DAppVJs+h5xWZ3prnZ
         LnTIU2tXfiZbBvpxBQ7trDkrO1i5iTIdg6bzSOTwPpZXssHRQMjpnz8l8Du6f5dl9sWi
         BPaXGHI4kR7vsvhDNXDRitLTDwdbRHLJIgN8Cu7vKm8klG62huEmUBkrai+kiH/Q/VCd
         staQ==
X-Gm-Message-State: AB4q+uFR/9wTQ2KFRDFBugA3dXFUTG3x8mzcviDkjV5NONCoHi49SHNr
	i7VpgNPWHnheqBhHMak9gSXPYKZEMD9NP7sppzxgVReqhXybRRRfuenD6/vnJR+G/bI=
X-Gm-Gg: AZFdTZfVDvW8yjPeTMkIs1oZWNrljQ+hkHrtwF4bxbOHaW7PKXjXsuf8tvpJE2jZqbs
	x+lB3iSwm87Fpevwf4YZ4L3Y9msUBa7Y4b5HS7haSpfBdR7XglVjVYkKp59AyAsOQf9Ww/jPzmn
	t17lruiLJmxm8U5fQJ2HOxVhXM4ymDVVHUNHkQ9O4UGD06uRj8vZm9+yCo6NqvPzncT3T/DnOuA
	hIFnQSMRBJsWzJmZ3I3MViOF3RupfLBl0MuehExKFMlMLFZBCf4H5i8tmsY5dwscW3hSP1lczke
	nRN2zJD3he0x6GWF4ZHxlJ9aDNpUwZKjXHLJdEjYjj0fRuvixU0KlrIspZNt8Vh+vWT5QKK8Hsv
	yT+/Z1kUhY+udi//+L2KgFm6vt+jUARCU2ALr2amlyUUI8oTI1y4PPqKwBQC1Bq4Rizvg2Zs+iy
	bMerPGlwaWYCSVqVc5V+hJHNedl0d0bi6f7ahMW2uPPea84CFF744J+8T7lzQ5t73wnjSuHazmW
	MV0mhEVxQBuZH035+8cH1RtDhPCbcEQo7ikNiwiMWKIOqha9NODvpY0wyAF5xx4Ki8jFsHhtJyl
	BmV6orKFsNk9TwC4rkqlOuddMSSN+dZEkuKgnV5dQWx0Dx77d8RBYfGPDaqL4GNLXZ+nG6IMBPM
	syyQIIk7YGBZI6dDyc6D9686Jk2wXgqLNMNYKofnfKxpn49B8txV/qxzTXMPMTSWGtS1Tz6wLHb
	yCEcp7h2uE56miHlUP0BYZjS08TSuqFeLr0F9pSgWXqaU1DrUqvu789QXolnHeNuzXCYuDoo0DN
	90Kr4N9mGcWXa7tqBXYksvELWwI3/6cH5H6UFkx23FVE2T9
X-Received: by 2002:a05:6a00:430b:b0:8f2:37e6:29cf with SMTP id d2e1a72fcca58-8f24612e00bmr3116879b3a.49.1797757496596;
        Sun, 20 Dec 2026 01:04:56 -0800 (PST)
Received: from ip-10-0-136-149.us-west-2.compute.internal (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm2770407b3a.13.2026.12.20.01.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:56 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sun, 20 Dec 2026 09:04:55 +0000
Message-ID: <20261220-raid0-v4-3@ylh440104.gmail.com>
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

