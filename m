Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=Sg/Izl2FB3Wi3+WrZPmQvkkGyhwU/Hlwc+D1Anllpva4FUFGwF3q0/kK3nfQgi1eKCfH
	 /zr2uPZxmVSFcfcO0xWo2y0PzaaCQZNOqO4jtFggd0/FNEpVysZrp0pZku2pn2QFjVqKE
	 FumnzlOdUHTIFQlkSXHXz5m40yKGdpT/hXSj4nF64PqxVLx5RyP3R13sjWHRdW1I4bzK4
	 0NebVihyhDMzXvNA4er+5lPdFJpe0PUeF1wCyB1DpQUt89YfEGegR3zcY6w6Tqv8SqEOx
	 GT97HnWmbKWX0ZTa/Xk9UR07XKyp7q4ZIvFKdPRI5+x6m2uivNW6a4bB5l9BfnzEz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
	b=kutagMG+W35/a7Fhb1D0pqVDnO67sPEvYrDSvOEJyqJX1H0iVIYI7MP6iv3ePkfDTobT
	 gqtfiw99TaDbNA0BxxPzy3YrShjqAUYGvedY82S8AZ3RHx4kMJpyrlNqMVf41YM96GqaQ
	 kRcjRPKKDjYNWccyW5KohJ5lnyp26quqGN9aW2Xi3MeUMvGarOma1IkhQF9CCDnyWSMW/
	 I5Mab1WSSMPiVdOS0YYdLuMikGIQMqjLHKZcRdXmm1nU0oJCZzVQWZhlqa93oON2F8KdY
	 7WPENZ75ZvLFhmWprlvrkHD/NeQUWl66EuXm/IMxIs6clPOJsbI4P8GKhG1H8Ge0u6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFBD606F8AF
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFBD606F8AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so6791055e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=T6vutNnFNKWFonxXXpdZQ+CUJEXfU/pj9mEQ82pc4TYJUtKIUMJ+uizUcErA6K6qE6
         rCl4hSqb8nmxcRwldDud5o6DyHtmZne2g65FQn3aqWyddGZiAquHEAA7E8OqEINrJafK
         VlWz9ya+O9SwTkssc92A9cDB7zVUEUCfWHCjE4JSB8R16FdyFNaZZjT3b7dUEHRd0qlP
         CB0tkzA0USiupMKmnWk/u7XjAp7Zw8UWVnTP4qH7ctOHCWhX8NdMMhD5QqFt7K5iBNxz
         ez5tR59wNJieM84bY0tEBvtXIObQuLZRLv7cCzDMMWjLxaCRLPS90SBZ91cu7SehG5IV
         rklg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=xEctQE2BAWACpQsHo9PPyr5bROjSiok9CY9IN/G6xPPl9uxGCCj8uXV7UKlOXXlWsd
         rTPAOvHiv9BxaOb8WRZPAeX6fPYbqxrfUKJ3GBLKsDltyYabJyzxfuBgMU2u/2SQm06r
         GCE6OnDTOzRUCChrp9afqU3E7P3lnSRefSaMW+zMimsmvsLWBBo7DCHttSa5NQQR04Uz
         +FEOOsiyrynZ+7QPK1cLu4bLZmIKHgyld4+Nzq+RoRd71L4vCmStEeSxjHW8akBx31Bm
         SsfZTs8rywiO3abkpmOI1VErTIkvGqXQgRbg/j04ZE4SU+5VoU2NfXBq2j+PR7mb7ovy
         o+fw==
X-Forwarded-Encrypted: i=1; AL+hErFl7rB5dlsJfZNCFg7okDFq1ZP7vnr4KgMGf/idUNhKAjJMaaQKJO7fvTbILsRCwB541DuZEE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiO5MOxlDAgjiRlYi7UzoumoNzH4v64sfZ6eGHpTi3afH5ZHYd
	apym5JgW4ZTJOp5atJOtAKtSAKMNonv3SQSXheE9uRzcyR1Q2H6VWVXQ/rToGymM3hQ=
X-Gm-Gg: AZFdTZdscV635hKudWEqOYu36Z9g/U5NQCXf3IBT9pclm3dCKlttHhPdh5iuPbb57to
	yc+PNkEl3xR5pjhrETjw4lOfsn+XpyGKWkgCI5h/dZY4B3BZCqy0OyJ5LF1H/xwJxxu4+d8Epj7
	XzugO73pVis/ibJ02zedAVGdMbRPHDTp0apHScKorc3Qzw7WkOrJRv6cSMkhP3CKfbpz5qRtITB
	dMyctcg9JTI8APdoj8af1fAFcWtcvqab0HzqrSYl9SOPpMQii7iNrzTtYgUtrAJLHej8amjgm0R
	oXDCG2FhpF5BzLpzqVUjs4tqwrkD1ltnV70xq8AyPpZncBZdHDx7a9Ukh0oy+50eoe9WCGb6V3g
	XUeBOECD++BJ5pJft3dxnFpXpl4mbhVWpHuwEbsrhoGKR4C/qBZOoEuyaFZm9BLhuyifGMUfUnl
	U5EgBtyXGPiJz4NhrAuOYnO8r5S65idW72pF2smRzV6BQrPtcwF0OgwklESCL7LqRU/gRlqZwwM
	4xz9jwKAr9ERAcuMdoTGRjiOInKqZlZ43g/65QodsXOJfY8AFvn/xwiWkRsMIdKOsI/VVrd693W
	ihpVXH8XSxKqrB+qmxyn6ka70fqztuatRMdZMgS7iEPmNol6fKh9HeXrT8TRro6xpHqAgj0N/yG
	dEl7YpwdjNJcSdaS+EYDSjlJxmui6hcAIMbBRJmT2sJtp0KXm4A==
X-Received: by 2002:a05:600d:6506:10b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdb253d2a6mr67274545e9.10.1797839570585;
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap can't be exported
Date: Mon, 21 Dec 2026 08:51:40 +0100
Message-ID: <20261221075220.308494-36-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If handle_cap_export() can't move the auth cap to the target (no
target, or its session can't be opened or was rejected), it removes
the cap anyway.  Dirty caps, cap flushes and capsnaps stay behind
with nothing to flush them: ceph_remove_cap() warns, the flushes are
never acked and their waiters hang, and the session teardown may hit
BUG_ON(!list_empty(&session->s_cap_flushing)).

Shut the inode down instead and report -EIO, also if only snapshot
state is lost.  Do it in the i_ceph_lock section that finds the cap,
so a concurrent IMPORT's auth cap isn't purged, and under s_mutex,
which ceph_kick_flushing_caps() holds to walk s_cap_flushing.

If allocating the target session or the placeholder cap fails and
dirty state would be lost, retry up to five times, 100 ms apart,
looking for a cap from the target again each time.  Don't warn if the
target rank is gone.

Fixes: 11df2dfb610d ("ceph: add imported caps when handling cap export message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 62 +++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index c25461042b3e..a367215bb8e0 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -11,6 +11,7 @@
 #include <linux/iversion.h>
 #include <linux/filelock.h>
 #include <linux/jiffies.h>
+#include <linux/delay.h>
 
 #include "super.h"
 #include "mds_client.h"
@@ -4484,6 +4485,21 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * Whether removing @cap, which can't be exported, would leave dirty
+ * state behind that nothing can flush.
+ */
+static bool __ceph_cap_strands_dirty(struct ceph_inode_info *ci,
+				     struct ceph_cap *cap)
+{
+	return cap == ci->i_auth_cap &&
+	       (ci->i_dirty_caps || !list_empty(&ci->i_cap_flush_list) ||
+		!list_empty(&ci->i_cap_snaps));
+}
+
+/* allocations for an EXPORT, before failing it for good */
+#define CEPH_EXPORT_ALLOC_TRIES 5
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4506,6 +4522,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	int target, issued;
 	int mds = session->s_mds;
 	bool replaced;
+	bool shutdown = false, invalidate = false;
+	int iputs = 0, alloc_tries = 0;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4526,10 +4544,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	if (!cap || cap->cap_id != le64_to_cpu(ex->cap_id))
 		goto out_unlock;
 
-	if (target < 0) {
-		ceph_remove_cap(mdsc, cap, ci, false);
-		goto out_unlock;
-	}
+	if (target < 0)
+		goto lost;
 
 	/*
 	 * now we know we haven't received the cap import message yet
@@ -4566,7 +4582,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		}
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
-	} else if (tsession) {
+	} else if (tsession && new_cap) {
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
@@ -4586,11 +4602,24 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
+	} else if (alloc_tries == CEPH_EXPORT_ALLOC_TRIES ||
+		   (alloc_tries && !__ceph_cap_strands_dirty(ci, cap))) {
+		/* retry only to save dirty state */
+		goto lost;
 	}
 
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
+	if (tsession) {
+		/* allocating the placeholder failed */
+		mutex_unlock(&tsession->s_mutex);
+		ceph_put_mds_session(tsession);
+		tsession = NULL;
+		goto alloc_failed;
+	}
+	if (alloc_tries)
+		msleep(100);
 
 open_target:
 	/* open target session */
@@ -4618,14 +4647,23 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
+	} else if (PTR_ERR(tsession) == -ENOMEM) {
+		tsession = NULL;
+		goto alloc_failed;
 	} else {
-		WARN_ON(1);
+		/* e.g. the rank is gone */
 		tsession = NULL;
 		target = -1;
 		mutex_lock(&session->s_mutex);
 	}
 	goto retry;
 
+alloc_failed:
+	alloc_tries++;
+	/* a reply from the target may have added a cap meanwhile */
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 refused:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4646,6 +4684,16 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	mutex_lock(&session->s_mutex);
 	goto retry;
 
+lost:
+	/* nothing can flush its dirty state any more */
+	if (__ceph_cap_strands_dirty(ci, cap)) {
+		mapping_set_error(inode->i_mapping, -EIO);
+		iputs = __ceph_inode_shutdown(inode, &invalidate);
+		shutdown = true;
+	} else {
+		ceph_remove_cap(mdsc, cap, ci, false);
+	}
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4656,6 +4704,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	if (new_cap)
 		ceph_put_cap(mdsc, new_cap);
+	if (shutdown)
+		ceph_inode_shutdown_finish(inode, iputs, invalidate);
 }
 
 /*
-- 
2.53.0

