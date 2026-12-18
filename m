Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596765;
	b=xwUlLtDhGkVjmfXq3OulTpPB1PMQasWEZPpb8svekqerPsbTeVy2eMS6GzuMgtf5wHlh
	 SeBgcB9V6IZTi0NGoayR8ofsH8ERGAAKmDUPr1AvWJV1q1XmiLEHRu6z1dierUlISDRSS
	 o+jADZvsY6lq/iMrSeQkBBDxeOLk/iVxNCVHwiDTRzE0W1ocoulTXvvxeYyj9KP43yp8u
	 GS8+VxCTCIWHkI0uIMb1+CVQ28JV1rOCTCBU/aGYW4N5a3yVlaHy7Fr396e8HNhIQdGfl
	 qwDqov1HSJ/MawQXK1MBASuVTh372NtvCwJLZ54QO6qdZOm97shUUnY1p28DCll+rJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
	b=omgVGPZ7z+75alpILSrU+FWWS4q1BTAGhY2hyNvx872eTT+9WdOTyCrCx7sAf6W+tMt+
	 4nLz+2P/UE6xtJhT/yet1aSP4NEkobYc98GTvzg3aHIf9rrCknDi71853+Iwa7Muf+hWk
	 MGLKvK8oxbJAVFzftqmj7i8uCobEHQ4J5vucHgxmWjLB1ypm5Cven8b6coKsW6CBV9Iqq
	 7rYxJOjE0iZAqpwvvI+Tgwd9VcNttq+k7ineMKbJOvHZ4RvuWc0ghlDiUaniHpBboFr4h
	 s6UtEBmWTQDEy8T8UB6mGmEMYFvUg244zuXEsyI6cYx3w1/z/zkv+2vKQ2SNRaor6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6026071A9D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6026071A9D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so17687795e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=MR0pEeV6LnWvOwQKhoqX/+nCgrS5oPUxFzjUhTHTKYZ5CMyvGYxT2qOLnwDvwbSbZa
         OpF8bsmpsD/NcQuN2LEw9xaWBAWoC+0d7MFRpiNDsTJS1E8vx75oyM6D7R0QE3UI2X1h
         rYyEJzra5FZ35N4UEBGv252phtZ3KiFN8JvfIOyxxJUXTtj60+NBZ+LECEbBCHAZDBlQ
         h7XCO2oXSSsHBa0KSonfYebJ9m7FKvsnHK3qB4e8vsWFOzcZjD4pmJf/c/jBkZOioZMS
         /GGQkQ8+UeL+aFzuD7nXbBsDM8HaQoZrnZ+RUUqGyRYczSxR2MwShMqytOtxEzR8XzRF
         p+KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=hW6Mn92wKcJtzzmCOnpOEj9XQqyc4vNCKbG/EXws4kFXG/AMz1pFOcHZ5sE1T8/GNo
         CfUFP6UZm2IrDq5I0OF7uc0OwLV7BYJQs3fRC00mrWnFsF4M+Q1L1rNGGbpTA+WxktMl
         iMM8ql+yx2Ata/dYpz6TB/Y1XajZT41CnlsVKKcFlMuoZ6Yqe/GzrKZdFVj1WtES/AEe
         xRSUMimqDaiLJzShiJeFmwR/DSjdY+43E7Cz/992G1h/46RN43HPc/qn2QqtcsX9L2xp
         9QXXcNyfSZcaen01FLLi4rx+0VbDBVLjGysYLRdQ6d5EfO/zEqJsWeZ+JCFrOFVJUaju
         WNUA==
X-Forwarded-Encrypted: i=1; AL+hErFuXy5uCdjzcyMEVjxok4BpLF4D4E7BCDSjz9MxJH/hAUF6HGuz8rpSOGrlVmQnHNKnRKuVT0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVCoZp6Wd2pZPKhQX/paN0jH6qgE1bGZM9IMnJQbflBURS5Kl3
	YrcG/55GvOefaVZlRqmqRy7p9x4arjPPuCTKr43XZgomiM4ge+pWwv81d8gjfNBW99E=
X-Gm-Gg: AZFdTZdp5YoLyf+iWhlx26oj1V5vnuFldVPsIAyNufNsId7nLTaqy8ypWKZxSfXi9ge
	cs+VTx5dNr839p5gH0q7CkoRL+/lg0mTh+xfhSF7rZOI/vXn4DtS2Famgu3wiinGdePE7eLo44n
	Y2jaAtXYbZ36VTCIdfp+s4gTnZdKVM3BYJHoTz/e6donTbI+O8L6GAYy2NB+0JVG778IHi9HDEI
	zMf33+iGMHBhke7YiBtOlYDwJF8DT5PqLPK7Z2Cz6v9L4sw2uapb3/Q6ki3gtDfIn3baDjGySTS
	i/Nl433uPNPMtybMRDA+eujG5oGQ3bh9/kvyf1NcewyCaztcmuO60El9FwL1RhVTTV3x1mx2+/e
	fGq+QenQRsfAjd/FoODoFsHn5iy5yyhAqT7D14v/wJacf11t8h2s61r2ECfbsfkrW+xBTGcMzvz
	29M7JlWBTgQPmFHjuJdmjcyl4A71vPmLovHTwWpDXHBZi5h+OIBiG4YG+KaRce6JSmciUB5lzbX
	N1x1ohLaRIQI/O2Z3lFu1frivvT5rvpS7G0xRzq1KRTXW5iZgUTI6YXCzRWVeAosQYIiOPw22Pi
	qvdOwHAWEdJU8om1dz2gx3BWBS3M/w2/XRrOvuR0hlPLaiVmUr2OevXj9yPZpl4/GDmQ40yb0H2
	owh30UQQMaoLe/i0FfwOq6Cv7W4ufUK2qYfu1F9qU8N6aSzuOc9IYFI2jUjnALJth2BL1xMzL
X-Received: by 2002:a05:600c:3e1b:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd9e0aede9mr87922195e9.7.1797596763725;
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 43/51] ceph: release the global snap realm pin only once
Date: Fri, 18 Dec 2026 13:25:17 +0100
Message-ID: <20261218122526.3429257-44-max.kellermann@ionos.com>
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

The global snap realm is created with an extra reference that pins it
until unmount, which ceph_cleanup_global_and_empty_realms() drops.  It
is called from ceph_mdsc_close_sessions(), which no longer runs only
at unmount: every fencing of the client runs it, and so does the
unmount afterwards.  Each run drops another reference, freeing the
realm while inodes and child realms still point to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 239c8d6f3558..14ea94609335 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -538,6 +538,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..101d02ae77b2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -123,10 +123,12 @@ static struct ceph_snap_realm *ceph_create_snap_realm(
 		return ERR_PTR(-ENOMEM);
 
 	/* Do not release the global dummy snaprealm until unmouting */
-	if (ino == CEPH_INO_GLOBAL_SNAPREALM)
+	if (ino == CEPH_INO_GLOBAL_SNAPREALM) {
 		atomic_set(&realm->nref, 2);
-	else
+		mdsc->global_realm_pinned = true;
+	} else {
 		atomic_set(&realm->nref, 1);
+	}
 	realm->ino = ino;
 	INIT_LIST_HEAD(&realm->children);
 	INIT_LIST_HEAD(&realm->child_item);
@@ -273,9 +275,13 @@ void ceph_cleanup_global_and_empty_realms(struct ceph_mds_client *mdsc)
 	struct ceph_snap_realm *global_realm;
 
 	down_write(&mdsc->snap_rwsem);
-	global_realm = __lookup_snap_realm(mdsc, CEPH_INO_GLOBAL_SNAPREALM);
-	if (global_realm)
+	/* ceph_mdsc_close_sessions() may run more than once */
+	if (mdsc->global_realm_pinned) {
+		mdsc->global_realm_pinned = false;
+		global_realm = __lookup_snap_realm(mdsc,
+						   CEPH_INO_GLOBAL_SNAPREALM);
 		ceph_put_snap_realm(mdsc, global_realm);
+	}
 	__cleanup_empty_realms(mdsc);
 	up_write(&mdsc->snap_rwsem);
 }
-- 
2.53.0

