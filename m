Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526827;
	b=QXang4jZD3xyxGr8kZ0qXOVOHdUp7xeJ093hbz/GfRvoFAAfOUXbCgIUXEFbLHdm8HT9
	 aVrYqwu8SMNjotXoMDUv2lZYN/WoK6CqtRntJCZX6jZHM4ppNAtcsNTO7+4NCCN9pRDPR
	 aI1yX6O/Eyvb7l4FpceuEE90Nrs/j/Fb/uWsTB8WZb0A3O+Bq80PXweVPgzpCtzUbMkrz
	 b/msSwWdRmf0wHSmFV0PT7/9RjLWqJ//UgQs+IuyqEpe3KBuvToBlGjnDvLdWC7dbfFfS
	 re96UPZZBZdr/78xr53ZwYvbG+iecuq5h5+5lBATfHfxE/tCR5lqrZt95VqIKAdBehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
	b=HppPCeW/irOYQQTB9XMrnd+8Xwv9JHHQxZe2aZ/nZnBqywQTHrWYavfjuRX/JkIt/nbr
	 5tRg5KpxoQ+Ux41uGMaVx3Hpy1RHEUnyeoXDaunR/IIec6uTJN5/3oVeTVs73VALAeQeJ
	 9XBH9+wZzs7jjmEcg/FNddUdUPfJtjFYV3Mun5Dr0+QQC65L0KVnW9T7kixdW0gv5bjwE
	 paEOqRgEJvUdOhxJ1sBbPRfUhyTxfoR9ZCDhy8g8h+lUdJTljXA10ezoalewHOzx+SxAn
	 Y/0BdaOMPwPoePxfn7QDW37600mDmNhODxVY1jeMkkoYZ4PnGaM73cGJ5j7QPt5PXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5B2606A84C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5B2606A84C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so664302f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=bt5K2SDV8OqZUL7Qb5MQPBJ+xOH0aoKiYWLC+/0n7Ae6t3zKBKY+4VYrPhcjBDyZPa
         NSP2DmGN13ApkHG0NGT3ei74RcMEmJXs4AWD/Hjl78FfJ3eXWu+xysm3rLdRmnFq3CqV
         C/zEks+C1pwHA+V2BRH96KyBN/X4SCBwFCLN1n/MGDQFDmL6SGHK/r1EIJ13Xv3PQOMJ
         DG/AktcUfN1lq6h7HWmLwMp9x+/NZtNHy6+9B/daaa4VhVIkkjI2UHrA98dDlTe2xlv3
         DvcRwk/yCT48TpDeybuO1ukN12nrsNvwqfXp0NHWauIadA8jQyDRp/N2H0qF3bbDLVaj
         rnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=G90ZLnPMjzG0CuxOiUpPSEec3aemlzna4XuB+/sX0qg9qgHuJb4X/fpCSSWjB66M1W
         bazZ5o0W/8UpVW2x7+am9srR4wQLxDG+8cHTnAAOrltzFul45rZyHQ4enkIl3ZC/yIeM
         rS+PGvgghZkWQhei6agHs03VTb4VkSXP8U6ouURL6g4EZz6942gC8tncKW3P7r+B/nNy
         yA5AZeH6y+XjfATc71bUCpv6LaHh8j0pTwoLixSUBMCc1Am9WatvBe3kbkcEPhtgcqkF
         3fyJa5hBOpgSIn5wpikZURzhJuZE4IC7COITTZexx3zP/0jhV+DjsrZQjWEkP+2UKZQV
         +VRg==
X-Forwarded-Encrypted: i=1; AL+hErGmUsR8rT6X56XXXzctt+41Ubiio0n3ldoVLhjvnKJoBKlNCU6iEvf/gxTOQS9fnNlBopbxnyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb0Uf6FtEgcfdKH8xaq8AlDumBv08ad3hyCxt9Mk9NcbaGw1aE
	tBufz020UdHyAtT3LW6ISyhyiY1Aj0xONkF3zMX79EZ49RNNin7+FyZQIScmqPiuXMs=
X-Gm-Gg: AZFdTZcFWN92WFw3CHQDKuuanQLafIRMM0RTrrRwm6Mc0VX6PKOJ3NNmNG4OWFFoKBm
	dDvuBEi8eZpweNZRdnio4GqRXZGdKo1IXyZENsE8JHljtNFupibzeTYBiOMoOs+uEPkdtqthn9h
	pX+aUOHzYb8TnuYZyGtibRBtrMypgDGdl2/5cgOFMKCGS6jndTAy5kkfYTUUeN1avuIUQHx6rYA
	8cftOazGxqIUGLSALNo0Hpm9k5n9SikZwlyo2bQvJreoYk2Sx7roKz5UBo5T0En1K1UxwKVN21y
	iUHoNiz/fx+VTjZDlFdAKvYePb0FYlwtSP9aJMeQznaPkQG6VQjBC8QfiKnWOjscNZTBfHH+h8+
	lwK0LCl+8ZJIkgxdhJnGIV8BfjL4WzJvH/u6JIzq1Te9SIre5TEIxyJZN3HLaeYZp0+/WQx6q7v
	pk83zVTjBpV8nzCu7/VIo9XHH5ZP5LA2SoXsZbY8SC9B14sCwFSYc3OHIIQQKAF5S4Xnc4wcFKT
	hKO8edLELuoKZ90OR+44U/SW9ycre5CCrlA6Akq4ARf5flN3RSZFKoeBOm9MdEe554ciawyJ8e5
	rYZWv4hvAz1vsRNzwDLoDoIMgdlDLMCPMqhrMCyg42q1Kpfn6z9rznugpAG5a98zBB+im5KL7FK
	ZEwzNNnZ/9HP1rhTkV8nVra1NQajupdFpzJZEb4C+WDkm156DGIs=
X-Received: by 2002:a05:6000:24c8:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ec1cdfb29emr5517121f8f.25.1797526825926;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 26/43] ceph: don't dereference a cleared snap realm in async creates
Date: Thu, 17 Dec 2026 17:59:38 +0100
Message-ID: <20261217165956.2732454-27-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f81995ed622d..6d0a563b107f 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

