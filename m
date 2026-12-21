Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839589;
	b=JIb54r8+BlZqsDwOTzNxAya3ZE0dVw1mhhaaEbt+8wFC4WkkREhU4tIgpQFJTVNPTDcM
	 1A9pehzQ1vDnB1Y3p5clfsq7km5iGR800bA9GlzdDpvzKExdu7OQ/nqyNZTMgzdrWyNis
	 pKR4IRdoPZuYcyIAv8ZkDXFIz4GL0KQSg/7QLob8IY6aHjbrYcQIND0BNJd6qNWRZ3pko
	 /DB9P9+4OQZO5yZ+WeFPab61YaemxUR5nAs0Zn5Uv4KspOdkYEcH3P5sc4fTIxJFo1U61
	 6n7TXjTifOjtTn6lUHme+Rw3HllSFQCDw/sxV6gsd17W3vfsZNCEYIjP4g+7AZtDxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
	b=d1g4hMkReBg8Lh1q30mNi34q7QPRy3lrUNTCSVargj+yJTaGEEDdE/S7EBLTnoYz7YZG
	 asKz6AlnxC0cPSaUQbR5hFuIaZSBFFw06wOoDqZiUPPuTtjOkJT+AYwg6+61AvaIQxCjQ
	 O/IiuE0JSuxeKC4Wcy4VZj+7W7X4t97+VBvGSilokZviJXf2XIwCLG6T1iizYO9hj6hOP
	 LYIxX4P/BnM++RSc7doOC1Znkd2Fc9chwg+VUdFzw9NCI2MiXsnBGJRzZf1JSNceaYbnK
	 4U3qUFjMd9i5FU14g+mocapq5zJvxw1GPqd33bS3KtDs8BooCBJd/6veWgWd9sa15qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HVRHx6Eb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACCA6075F19
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACCA6075F19
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HVRHx6Eb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so25182035e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839587; x=1798444387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
        b=HVRHx6Eb/kfHLbvrNeyunHMVsp/up+YlHYtvSt3xI1XOacYPfExvat28KUSUb5IUHW
         OCN5TOinl1JO0TPiiLV2Pq0W9dm2bKCRlrF9XzmFoDUDvRnfjW5QE1m1H2NqzCJQI7c5
         9rknac/W7JwARNGf7WadO+WD6E7jdTPWM18Gal2cKmJNoIGbRHlowuYCQ5sNfK6Dpfr3
         VGJifPXkM/OMFjUQLc+eW1aqxSHL/1aSVSJ3yMeSlOUfSyELsngnnDtc0TPbyq710l7s
         VRlu09o6FQDd5jHAz/8iZnS2/ZsXNBrQWYNFB/Rc7w4KXybfSt8tkSJCwfxegeqzjObT
         03Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839587; x=1798444387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
        b=MJve/mwfzkQEuqVF6/UaQpNrOZbHKYUiQGm+Id2XabUJ24iOo/RXtIV8HV4nWfEaL/
         yHDFTE/qcL4YyK0HDLOUinAjpbXsGweUFh4g+ob7CphJj4KtRJHG2/n1Z5pOUNvgjOy9
         rOXzpIdQ6zzcJvJpFNSPcPDSWT0JutIGngm79v8P3IYov/aIVsCjrE9bQKZnV7DEb6SA
         QkyiFiCqw9lX/D5mb12sbESDLcBGKm6DZT7psoQXiHNCiiMt5nqA6x4QqvhAN+QoEJFW
         t8e96hXvz1gS0TXSQIQvzsa/vJXikqU3LACwxis0+OEuMNej/l4MSkntUGUSmwDKoWGW
         VVeQ==
X-Forwarded-Encrypted: i=1; AL+hErHW+RqYE+S4L6SnUPwjTHm7tDxCAMfCEGldDMxdk0ez+2Hnz0D7Svpcf/Y04nkSuTJKaH+Du4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvV3DJ23DtReHcPiGRpx8cSUOYt+BpsqdTHj4l6RH/jMlclZiS
	AXgiokjKr/x84P4xHCeFgBQJGjKwWiMmymK1FuL/TLUoNLGr8TEZhsfaHRueexHKCT0=
X-Gm-Gg: AZFdTZc/t1xdHZDhpuQjNCn2IjCDtrcnIEIXjTkvu9eYAW1p+r91DW61KBHrRaCIDq4
	9o6Nh/fyWYL3LjS8xHvyIWqr7Hz/OzXcbFsP8mmbobKGzW/BBzeatVfthuVNT1Jnms3UwFzNWnu
	GUlppwf6KtYEvgCH7aWBi4notX2fnDIzm5SC40mrqMgJ3V5zHrGHJCHtGu0AYGSReYo4Td+RZEA
	BLKPb6f6/BiQuC4jHiCUyUWtjYc9lHFNGumrqQxLiloWVnFStqudj9j0wKKweODz3SPqmgpzMMC
	lj8I0FRyUYamv2humglt8k+h7LrmYNM5TFuSduU9c0GLZTmSwcSzEvCAcGKl0hWHxlkcTqy11k0
	17KanEIbV1xK2Pq1pgBl89s04Qsvcc3YOsaiDmMqEbfH6Gi3jkhcVBGEmKYT3TD3nc64ZRSFRir
	5t9DH7+8axWqCNQBenjy4hLThkQEuPLqDIwVUAXgOSh/4wUS11KGJIn/3RWPm3cse4CoxQtj7Zd
	a4v5lUTn9mlzdsJuGHq5forpTUT59VHbXOBAjh9MPAFsQ9XgZHjkFPYM4RzNYEal0VwLwIR5Ea1
	W3IBYoODSPPVaVxiEYXBcFtOQlUM8Jl6D2WnMPtOBToh+2DLefdAPSms5PfRz9pZBTN9JgHjo0C
	Dri0KMy+S6lS9yHkOV907kwb36dsCkynKH+/xrU3ggHeJeIfK3w==
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr114106655e9.7.1797839587559;
        Sun, 20 Dec 2026 23:53:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 59/64] ceph: fence the client if a SPLIT has bad split lists
Date: Mon, 21 Dec 2026 08:52:04 +0100
Message-ID: <20261221075220.308494-60-max.kellermann@ionos.com>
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

Commit d43fcb0d6bac ("ceph: bound the split lists in a snap message
before skipping them") makes ceph_handle_snap() check the split lists
against the message.  If they don't fit into a non-split message,
ceph_update_snap_trace() fails and the client is fenced, but a SPLIT
is dropped without fencing.  The dropped SPLIT leaves the inodes in the
old realm, and writes after the snapshot end up in the snapshot.

Skip both lists for every op before taking snap_rwsem, and fence the
client and close the sessions if they don't fit.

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
v6:
- keep the type of i, drop the initializers of the list pointers, and
  name the label after what it does
---
 fs/ceph/snap.c | 52 +++++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index cfe501010ebf..be4bbde3239a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1052,8 +1052,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
-	__le64 *split_inos = NULL, *split_realms = NULL;
+	__le64 *split_inos, *split_realms;
 	int i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1073,17 +1072,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
+			   fence);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   fence);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1096,11 +1100,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1167,26 +1166,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1212,6 +1191,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+fence:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

