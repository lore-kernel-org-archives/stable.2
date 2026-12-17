Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=BmdZOKalcQ25z4lBzyLSdmTt8mYlbCDQaQa3hxa9Nve3iWpX8o3N9EF2QneD2Q4kLcwx
	 6ZOBmq5/J+wrtb2LjPgnliZaU+D7LXbU9Jf8cC53aLwyLAuWw5bu/4hmbychy6nKanmLO
	 ogk2QLJyeqsmxrE+AvxItvxYdWX7GAAgdBwrp+GMwu3ZjHVuoAs31F8aJ73OvJeGTS9qk
	 HLVkFGPzQCewlwSPHyaSGDy8Z0nVcLomlWFDXdqCz8jN8TUV8aT/chzHVXX5fO/AnofQn
	 JHkTHLaQE13T/RWZm958nYe1Q6JQUIjnJQXyNLhoqDA7KAQhOM+XvnNmxs2j3W74Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
	b=bpSu1qVUH4PelAUEFvU+wSXTQIJwIhg37lZSnw/y69Kcf9CzEsbhFsxOKVtw2kZX1AHU
	 wZs8uyM/o0EeLA+3lz6RFsuN0CGFhCXWLmjoIDTbs+VA9waYPZLbWaqbKtY1P8/4qQZ1C
	 QGPNjz3RTKWlUORm1ehlXwyla65BbbbzWL83Tz9PjjzEItbpGKXTCOCbYsXEzhWPZUBOr
	 tDkdRLJiLj9Se+FQttHu4/LKNmlK6352EVjtRW+YHL2wcMRMtXZZC/ccqCWwZ8nkG4sAu
	 F+RWIYXnLjasaHz8S25m5M74P9PJj5fNcw2URXoBMrI2epqNoYGEtCcXhv3DechObew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314DA606AA24
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314DA606AA24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso916330f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526834; x=1798131634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=c3iT2csKfJQpMIJ65ZEDcPclKpNlODt1JVHHu78hGHB/7KiQm6ek4d9MO2gDIrUAlT
         yIE/YSzicT/+7cOL8kMsCaFDD3EBQWXIqiYCDcNxqGo54essGpRl9C4ZlkuvJEMG9v2z
         xj73OPRvsliHiEtDHnK0GYnkiLyZh0alZ/ThiJAxTpr2Av8qeM3Su9oKn5/5Bn/CWXe6
         Ma61YqkD5QcsgZp30mBmQSM1sGN1LE5RwWY45NSsy8hy8yaq5MVKz0waP6ZqVIcK67h2
         sg6fNk0FkMvOQJMKmOM2fdVdiHKT5YXVDyVPLXSCgwQI4H7VLVqGngiaIT+f5wmg0Y1g
         G73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526834; x=1798131634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=dImb9JUTRa5rmINxxFH8nRhEspe2hFRZTxQ+036qp/RTkrvwT5wwWJ5rC+B5s4M9Lw
         iFRX8nFYWYI/jpGESLHwof2iF4LsmVDLWN7gWvePnJCHCyRkw036zAJzU6tCKvVjvpkd
         WVugbxWh/DWDUVKwUvK2iw59SYKqDjtYnIugGW+2kYcctvk+aMrgHvcsYmWPpi+60Z+3
         MsGd+TQG+0Fo/99ur0tu/3+ar6YwP+66peGq10mGxsggP5Hy69hr8A7pxygqoDiTYJlQ
         f/0hs8QjoGPXZtmWLGuObN2dy1kR/WxxGj0KXXUblb+ajsQ1x72FFbA76NvNymIa+vNT
         75gQ==
X-Forwarded-Encrypted: i=1; AL+hErGF47kScChB4HPuQrRaEwUV0PNxrMsF22vat58/snlgi2A9uJitEKmANhBn2Q2D8EzyKRgz1f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywG3u6gRUDWyWa7I9qJqQeAk2X7zpe3YW7DMuNwrRlGbJivVx
	0g1RKsdWD2BqCd83g9j/wdNwmcf9FfuZ0/bTUDRGa0z0VygHKnJyAhRFhxCUNrIxT+o=
X-Gm-Gg: AZFdTZf6y8CJYZCQcdpvkDhF6l9aEgCoD5vH1s2dpOcve1/DXhFD1c7/lMWfs5p1FBs
	7s2EeYVGU6KY2aOK0JIQ9JYoBDULsQn7MllTvQd3JMWANXT3cDRlFjHx8kvyu7naKs1at0UQ5gj
	OhC1p2DkSsjM0yT4eNSQmkHTw+fZV6fwYdpRAooZJouo8BzANJZj3GvPRt4Aeq7UUBzCKvfSu6Y
	peMpyCTc8lCdFdh0K4GgDgtZEqLRD4fqNm3pOZ6JX4McDeL9m/UXd8R6MxbR6RHgrbaUkPLx/TN
	aYkO9hXobd1+5ichGCGLBqazF96dKm4T93QPsD4seM18VcJN2GZO+pSMvO5bbYJx4ZqmEgeUX8R
	wVfuvvCHa0OpK7HpNp3INwJaFFAYibilYN7+DGXQ6k3ArGDcl/2zptaQ8w31jtcEpLbJhOvxpgN
	jcJCkM8rBaRVrxcpNqLXzFAFxVFCRw2lhPujgUxq6bKQoncnZoRoNUcZMKY5GOD7U22RxuBz8sw
	w56PSoMrpgjcGrXIwZb3CptpqtxeNbz15YGa+qHZkon1FQ/jqNKGkxQI0uIfm4/kBBO1FYFkK6j
	k9X399dF4+0x/s3yo/Sf4AF7dKtO1BU6oKSCx8gCnbZrElCictJnFnEGZ9x42rWUPL+8QPMplZt
	s53vGNakcNpKTDCez0yP8e5U2O06dHqwxKxObAbhEUIFYvMga8rA=
X-Received: by 2002:a5d:4441:0:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4eb8598d83emr6933961f8f.27.1797526834200;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 38/43] ceph: fence the client if a SPLIT has bad split lists
Date: Thu, 17 Dec 2026 17:59:50 +0100
Message-ID: <20261217165956.2732454-39-max.kellermann@ionos.com>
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

Commit d43fcb0d6bac ("ceph: bound the split lists in a snap message
before skipping them") makes ceph_handle_snap() check the split lists
against the message.  If they don't fit into a non-split message, it
leaves p at the end, so ceph_update_snap_trace() fails and the client
is fenced, but a SPLIT is dropped without fencing.  Dropping it leaves
the inodes in the old realm, and writes after the snapshot end up in
the snapshot.

Skip both lists with ceph_decode_skip_n() for every op, before taking
snap_rwsem, and fence the client and close the sessions if they don't
fit, like for a corrupt snap trace.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org # d43fcb0d6bac: ceph: bound the split lists in a snap message before skipping them
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- fence the client and close the sessions on a bad count, like on a
  corrupt snap trace (new preparatory patch adds fence_client())
v3:
- rebased onto d43fcb0d6bac, which fixes the reads outside the message
  with bounds checks; this patch now only replaces those by skipping
  the lists up front and fences the client for a SPLIT, too
---
 fs/ceph/snap.c | 52 +++++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6821f7983013..8f74cecd397b 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1050,9 +1050,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1071,17 +1070,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	/*
-	 * Both paths below step over the two lists. size_add() and
-	 * array_size() saturate, so bogus counts fail the room checks
-	 * instead of wrapping.
-	 */
-	split_len = size_add(array_size(num_split_inos, sizeof(u64)),
-			     array_size(num_split_realms, sizeof(u64)));
-
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)),
+			   bad_lists);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   bad_lists);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1094,11 +1098,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, split_len, bad);
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1165,26 +1164,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 				continue;
 			adjust_snap_realm_parent(mdsc, child, realm->ino);
 		}
-	} else {
-		/*
-		 * In the non-split case both 'num_split_inos' and
-		 * 'num_split_realms' should be 0, making this a no-op.
-		 * However the MDS happens to populate 'split_realms' list
-		 * in one of the UPDATE op cases by mistake.
-		 *
-		 * Skip both lists just in case to ensure that 'p' is
-		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
-		 *
-		 * If the lists do not fit, leave p at the end of the
-		 * message: ceph_update_snap_trace() then rejects the trace
-		 * as corrupt and fences I/O, and the MDS sessions are
-		 * closed below, as for any other corrupt trace.
-		 */
-		if (ceph_has_room(&p, e, split_len))
-			p += split_len;
-		else
-			p = e;
 	}
 
 	/*
@@ -1210,6 +1189,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+bad_lists:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

