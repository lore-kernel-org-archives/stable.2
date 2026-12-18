Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596750;
	b=c72WMPqYAAc5up+gTTGHjdGbfPl/R/Z4QGul2iyqrCh7sa4BxqbzlPga/RZcnJ5LWRD/
	 g4JlkSN0Eud1sHK3ivDx6dy/Q+H6WPoU1cR4kCcs3l8VsBO67vZzrliDzK7leuOYtluHx
	 W/x/dbeChwQ6CUHkTRnd1zHi9OY8dHQVKv5VzHy5Lv8IyFGhADm0s0p9tU28Fv/9WycWk
	 WgLwtXGt7TbLWOqYWAV+W9nHyjM7p5DLP7x8a4tMjsKhGwDlL3nSLlzfTJZ9MneE38RHI
	 RfwttwbHaAXUeLP7ZP4yO/pu2v9cc7obQEXmBSnLGav8bioe3wEji4P1Om8ywkTsEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=nd/0F5IRPkOTsQxHiAHQp2IvpeA1ZHx3yDsUyCcZ4eJ/2yD+3+yklcbn5GWSqwEGMkek
	 AKUDdeDHUNfY26zcYgCjwzhfSa1tS5U9tPV5mGv+vCHkq5W5B0IaX5rKkkIOsuc53Lv/N
	 hXFomsVHpuheW4QDEMpGaKV18tY0H7epd1FqVoXyvTA8Ecy1iesAmtNTI/aMz3Segka7e
	 fkTYYN+cXDKU5UwqfNxqUluppIQ4aWM7Tkt6izDkZF6teQgvcF3hFv7Yk4plHThmjHCIE
	 ezMZiBFjITEFUb5DJk7De4XSipPnxqmv8W+euPgJY/b8swDA6u2U8Gke+E3vYYxcsCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC22606B8B6
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC22606B8B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13465945e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596748; x=1798201548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=GKqPMzYmGA6bQRLUMU6yJOZCIJuTuIVy7Q3pdGEtHqXpc5ziNkTBDK6XAhqmr34nfv
         Uv/9c/Nt+M3wvbn0lB4ICZquAmRmP44ee0cMlQOV5aTa6rHn2AdZpEfmma/nFxgGbhIt
         FbScck792WJD1yUkhaDA266IvwpftMSa+iNb2MTx07G5QL28P+qjJ9q7mgRu2POGfP96
         ixS8qA/ueiw+TtBbK7UucaUc2v5DFsIFaGEaxjpm6b9/5PRJRrwjNPaPGlhLpoiDIhhJ
         uiOMZ83ok1hw940QvMRV1gVKsZsoKG9zq1LSRZLpL+Z46p7l4ngyuwUun0+fpYLRkvEw
         fqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596748; x=1798201548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=yRn7/t7nmYbdXhWeyRmm0a8wS2+6JMceC4au7z++IjoAZMqP4LnZjnKSRIiS4uINUu
         m2M3B0np4icZtQswBnQhicB7d855hmBWSDSTNDabb0EG3H/lbHtFqWf4Nyf/+N7VyeJK
         Y8eUd0uv5zYiumKvhP8YllGYp7dEb7KfFi8U7lcs9cYkeWqFgfaqdHgs3OMWpKpU7p6E
         Ucn595iOElVmSvus8H7UqCv8OSlbCCbiyikC6E+JVrSLtBhvtQKwd06irs4+8BuWbua8
         hpo9NcKxWs94rnl8b2BYVffKEulVycOZPA0aVoj/XxxWS19E8byNBvEP7HnfFWRdanyc
         qdGQ==
X-Forwarded-Encrypted: i=1; AL+hErFrgh59gqc+vIAfn7qPaXC+Eo4daFNVlnIb0OzqQN53WfuJ9IZUh8DU/8w9UoM1rI3M5a6v51w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF59PfdaWPedbNRdyUvUE0f/4LoveeXhcGRMKa82UfCUmmbjxAx
	fokPFQ4r9vgyIBpoG3Oj3cf+MqcWGXSTnlCAxDeo7YESbXIgN4HcrdqJcQ9KWpER81uvcZhZcWH
	/0QrhS6Q=
X-Gm-Gg: AZFdTZe2+lPW1q/ZOM9oXUDEt0W4zLaLqc9AEc8qVdqeff1QqzGmAokwPTtVsfqertm
	Tz4f1sejXlyG28HluT5gt6xRqpKqh+z3VrXSvvS74/6lhUe14vC4D4Fi0ctdm82b397YxLfSb6M
	J6SECv6UaQr1sOwsFY5KOGlIIenoZ/cNaeQhL3pcuTgmUKAuFnaT4jFB/VoslmJXN9SrnoGlB5I
	pkVoxbajTkH80oREUhlmSG0WQH5l8lArRw0UA1VWLfdj2rS2PH44RlqjT+G8IKG4x3ZkvcHdAFU
	XmB23IUdmBO3nQyzruop+CjVmn2mdbmRpyPIRCV55WR2S/atPNZcCmfPmNs/d2zqXXscEivkySd
	uMKA/GYmzPBFcgQPSuuezhdQ0AWKlAj2rdy10RtIrNRF57K7eQZWYwW1SItBAeQw+fGGcr09uD5
	qoNarDrdomuAGlhzlFeMc3KfCo+XxUL+dix0pF09TAaDXHOsq9BKjYX6k515N+Jnmdwy+6RUzkv
	a47UjbOpz5WK+4+MaH0+EkrD6znxcDLLhh8ktxtkC4fltcv6SJaUokw6zrGMwy+HMuNHvw9khRJ
	Thot10wVOmSb81V7y6r7bXuQCrhbXZZ+4lLFwI4QAy/oZQ6yoXndhvuFna3Sjn8Tptoqbki5i4j
	btUrda9T0210nEDzYUxD+yiZJMbb13HmaT26Bti2WUtjy4BsC1aY=
X-Received: by 2002:a05:600c:4686:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bd9e0b0472mr92677085e9.11.1797596748051;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 20/51] ceph: don't let session recovery override fencing
Date: Fri, 18 Dec 2026 13:24:54 +0100
Message-ID: <20261218122526.3429257-21-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

maybe_recover_session() checks that the client is mounted before
ceph_force_reconnect() sets CEPH_MOUNT_RECOVER, and the latter sets
CEPH_MOUNT_MOUNTED when it is done.  If the client gets fenced in
between, CEPH_MOUNT_FENCE_IO is overwritten: requests and I/O that
should fail go on, and the fencing checks before reconnecting sessions
and exporting caps pass.  The CEPH_MOUNT_SHUTDOWN of a forced unmount
is overwritten the same way.

Change the mount state with cmpxchg(), so that recovery starts only if
the client is mounted and does not override a state that was set
meanwhile.

If the state was changed during recovery, abort the OSD requests again,
as a forced unmount may have done that before recovery cleared the abort
error, and skip the rest of the recovery.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

