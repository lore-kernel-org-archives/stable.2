Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382700;
	b=aeLhbFZ9RDEnws3XSY1uk09ESQXgUwCo7Zi++d8HKFLYUM7/nav7mbf6HqAB0u1svUEd
	 llI/szETWi+Q9US10Z/WOBuUOfuHVYX/Kdobappg9xn+GfA3MqqsSz6rnFHGk38i6X9Nl
	 A7o6NXjktC75gK7NlJT8Z7wDNPg0GrVizgaAQwzHgC/T2qj5EiP4oBgY5IhtibsP4GwHN
	 A1icPsXWUTq0CrY8nNZmNDvtVHU5F+B3gB8B8xBL2vd6Fb61qpvJhrnnUyoQV+4JGkwjT
	 5OZIykUk7LUuFTVd/F86K4tmy+VNx0kSGRi91n/ONK3Ku0d2zJEscF+k9IAmtmhQ1KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382700;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RxF43vj1PgfcWnchwAy4iOq0B696y8HAFOSBwegaxRU=;
	b=08fwlFqrK/fjtlV9vjYB4KgjPykqPT69GhLkhzRUNyotYYdFNlKHq6bcoTR2l6cSE6We
	 nr+07DyKCFAMUv6jkm/Fnse54lr7i/nXIOAikkB2O1Ppj2dFUah6XO6GfSLYHBMV9HyGH
	 t0TksEU/r2KorBeOMoJk2g9xY6rIRe/z69pfX+CHJ0e0Z5NSYFvXzGKJMaZsnMXnbyeaL
	 qisa5lYjB5MgN4Dr70Jn5zYzZq4w51mYcIOEnFwjt5Ii1OJQBRl3AaewWNYI3hL2KnYbc
	 Y7lT47d2CDSTst6NUSRzefcpjeRBKyb8SONazv69tK0Kz5nFb+gm3QhdoggqW2sHTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="AZOksL/g";
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71E6606A31D;
	Wed, 16 Dec 2026 00:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AZOksL/g
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RxF43vj1PgfcWnchwAy4iOq0B696y8HAFOSBwegaxRU=;
	b=AZOksL/g6h/mLsOWk6d2/x1vJj1oAhA4l2bF93Kzcvp32RkZq91ShkQKqsJYoN1wMHe7Ugk6T
	ql9TF2VorSr4TgIOej1Z3w83216WqXUnJi2f128hPNd8jZ7Ui+T7jpOvkAQQ7VFDmJbfZixfYK3
	0rzDr5j+Hfz8HEw/2YweNkk=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jpwTp4VVQzcb4S;
	Wed, 16 Dec 2026 08:56:30 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 34F3240588;
	Wed, 16 Dec 2026 08:58:14 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 08:58:13 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	<linux-sound@vger.kernel.org>
CC: <stable@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Ye Weihua
	<yeweihua4@huawei.com>
Subject: [PATCH 6.6.y] ALSA: vmaster: Fix controls_rwsem deadlock in snd_ctl_add_followers()
Date: Wed, 16 Dec 2026 00:28:03 +0000
Message-ID: <20261216002803.2850257-1-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemo500017.china.huawei.com (7.152.184.243)

The 6.6.y backport of upstream commit db2db2dec96e ("ALSA: vmaster:
Protect follower lookup and setup") added guard(rwsem_write)() on
card->controls_rwsem around the follower lookup in
snd_ctl_add_followers().

In this tree snd_ctl_find_id(), called through snd_ctl_find_id_mixer(),
takes the same controls_rwsem for reading:

	snd_ctl_add_followers()
	  guard(rwsem_write)(&card->controls_rwsem)
	  snd_ctl_find_id_mixer()
	    snd_ctl_find_id()
	      guard(rwsem_read)(&card->controls_rwsem)

A task cannot recursively acquire card->controls_rwsem, so the first
lookup blocks on itself and the write lock is never released.  Mainline
is not affected because its snd_ctl_find_id() uses a lockless fast
lookup and a different lock for the fallback; that locking change was
not part of this backport.  Other stable branches do not take
controls_rwsem in snd_ctl_find_id() either, so this is 6.6.y-specific.

Use snd_ctl_find_id_locked() while already holding the write lock,
matching the rest of this tree's control core.

Fixes: 2b045d1563e1 ("ALSA: vmaster: Protect follower lookup and setup")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/core/vmaster.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/core/vmaster.c b/sound/core/vmaster.c
index 584ad528c86e..a9dc23f4d81d 100644
--- a/sound/core/vmaster.c
+++ b/sound/core/vmaster.c
@@ -297,11 +297,16 @@ int snd_ctl_add_followers(struct snd_card *card, struct snd_kcontrol *master,
 	struct snd_kcontrol *follower;
 	int err;
 
 	guard(rwsem_write)(&card->controls_rwsem);
 	for (; *list; list++) {
-		follower = snd_ctl_find_id_mixer(card, *list);
+		struct snd_ctl_elem_id id = {
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		};
+
+		strscpy(id.name, *list, sizeof(id.name));
+		follower = snd_ctl_find_id_locked(card, &id);
 		if (follower) {
 			err = snd_ctl_add_follower(master, follower);
 			if (err < 0)
 				return err;
 		}
-- 
2.34.1

