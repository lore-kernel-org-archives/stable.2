Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441164;
	b=jARGDS7zxs7bAvP0Az1Kc3vdakLuuqg1c73LahPphgdZSXKpeLgTyTJZAvO/wm4+3dg2
	 JmQ426z5nq1FbsENYh6UjrlwfW8cUA9eRtXgFjf9+hTWQRPlKNJUcMMsJ1u4jESkPwzFg
	 8sPg0H216gGDcWivlWfHgX9Ij8HRyxUt3Rbf8XLSKW6FO4syxsYUnmunxj2Ni7M0WYKpc
	 7GQY9UIFN2IbLfojJIBnLtqTD3DVUZj8gueJ2jRRjJS1/rFbU9G12yqYbb4bi/izxMuyo
	 wzrXIP5iQWD7CCU845Yo168sUfMWHwCamal4wWJYy8OMzrcyYkeSyHKUkn9uKx1YmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
	b=crpuYhVfzL5izvreFJRMadxTDtVFCSlnk6AkYgVLDV3+pr/ba8dgXIeOtPzl7RG1ggHz
	 zQXjGBxSKcQqFxYRiKYn2XAxTsDb1iQpgr8lsq4F1KliI2s3TnObSzBZArTu9crmjfxX5
	 56HLtz5b/qL3uEuRFAeARxJBJj8Uwzs4+K+PP1GFXNCxP02KNxlMG1RL1lHbMlssWQHjT
	 lnZkX9OjusxXfaTR04VExvX28FM9ifHtzLFthMyprVqQEnleNBaHqkFrnOxTNDfUBl0pd
	 ziS6pYHRupK9ulRzm2W4/nuVtAsMcE6p/OZIv2AFdNOVShdWoVYPlQhWNhbPvD43iOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFDA60A5BCF
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFDA60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so14393045e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=NyY0XwefBJOPAO4BdKObTsKLe/3oNCfv3D1ATRXU7SsLBV+E7mHvRQkX/Pdeo3h4vS
         dF2xK2MgMjRtO4yypmJO03zrfnntdez8mXVH8DKQqZSuKm3poUSa61H3h2QgSmn8NrwG
         JaUy4co0Mv0A+hzfsaF6AqP/+cnqnrW3Pv51SC17moSlgij6DDbfeMhGwzTv5XgGaKZC
         8/oMVUK8mlBkkaQU0cnnOuujEiCVdM4225bSjel4HtX2fP/yrGXm3L8MjRs3DpwplRSy
         GdQpCXPYWo5w7FesYU6qbY10f5JGTE9yfoaHxYmVlUl3vyPOAdikysI/THZxozQSsJ71
         QqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=lLlXJhvKrNwFTRWkmi2/U4giyQqz5U3hRnyvy/fQTLZ0D/iwsYYUmwfk+1lMCtwVuj
         ZEYWEr8yqsKhaf/Zxsno4Jo7qnU0MvW6j3APyXIPFWkhM9Np9N8/9CS0DdTdlkGZw72o
         cemNXhxSsKmZ246cmQEagnPZ/gSXU32yMCusBThNRlzhLLlpqtGk9PPOsgJPiFaEc6es
         2sELm/thm0STbdxZhc3TlY/Pwf4kGkR+IykG8U61Y31p5HkIQOgaAr+xsUuV8+EuQHdM
         PBk9YwG0Bq4bZg3j3B6bj+SmENVrmxCYIEPvKGfGtXAfUpw0v7yEFAXuK4/a5GfvElGf
         TItg==
X-Forwarded-Encrypted: i=1; AL+hErGzyPRhVnqZdwX66112ktAmyaRbaxK10cM0FqcQ6+nQ2U54kRp6vMAzne//nuuHoBnO8cirhfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd0sePH56xPwwnFC8w23MS85OfmCFdW4VAyXCvAkkJ6cAWomM+
	INYVa5lwTzPdtvfDIqCqp+bh1Bw/M/E1M41SaDzau/bUMa7QlyA5BiqwnNfCecUYzIQ=
X-Gm-Gg: AZFdTZddUmhPI1Dvc44R4F9YpdXewkNj1tfbsYT20i+ajfZN6lafK3w8vJDI2KSu7Xj
	IthiABj53kGxiQUxmaa+JJonyyXz1iMlpm2UOH2Ymhnsz9zK9ynqE112UsMmpJ1DArc03Vx+IXi
	eVOkI/JrqJBMslNS9e2sqfn11XXwh4c0SaCSENptF+PP71M3Bvm/Gvzc3XeTHZocJDmU+Q/kCNE
	RHjHjGptChPaN62502hpcSmd6PuXOs43xL4zw+hsPnTPPpp8MAFluNv4U9Ru97Y0x4/KvNNMHjC
	mfMawFwNAucfse5HWfqqocVwRyfLFW+lh32t1qrNJmBdIA7ZV3QDxiPMtkJ8n8rqyWG5VyiKmQT
	M0f/IJI4CuAEWQqTRSaPutUeUOtFEOx9UmBhWEjpJ9oFZa6nmylNDhCyTkcUnc1BGIJODnhsVxl
	KaK3SMp1lZKLzG4NQCD6J4MngVwPQtn8uQDhGp5XuUiD2qLU/wFZmrz9LQPG/v6G20I+aeBaLLi
	fZR9htveo9EqI1pXBN5xnm6htGpo9fi7buSv7siKBeehTWo5ScHw+wv6fXiXchM+RWuj1jx7gPO
	q2f/7lACOscj8MxTIOI2gKydy5OhR1bVtzAuVNI3T5/EInPQP1calRKKhNSJU1u4xcsIoC6+8jR
	sL+6VQrXbk2zxKd/zYW60Ru24Zg2+c/7lpy7OSsl4cMz4PMPF1w==
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr54951705e9.0.1797441162332;
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 10/16] ceph: move the snap client fencing into a helper
Date: Wed, 16 Dec 2026 18:12:18 +0100
Message-ID: <20261216171224.1546604-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index d87b3539c342..26b3634c2cfc 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -778,6 +778,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -796,11 +823,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -919,28 +944,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

