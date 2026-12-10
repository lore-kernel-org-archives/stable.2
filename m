Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910413;
	b=A4pWYHl3NSjQY+xxhv5+vFYGPh4glzkzzxNqhQA7qiS+Hn4efs1nYzpgckT/zsrsGDZK
	 TbrCFDuzkFV6G/byll7LoeiMsOj1C+7EMpjwPIzRxu/QBHPMbCtJ5A65NFBWH4546DBo7
	 agUqE8d0K+WnOTxNNwV1z8U7o4EGYAcrL9eE02suQAgiQ4C4gnzkgsNZHG/RoyXG2/4Ef
	 tk8IihfJYcPfybglBicHCgVvlIUmLSBG2og5YOlPi0Ip60GqqntmEEkaWX8RYTftGRkZw
	 pgIyuCpjbDZRUYa2vd37zKt65CPqnw7N0H9aGvHqXJz0TmDDs7cN0+lbmWqsD8/ey1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
	b=oOFDEQzamWegMhmRLGZzn7iCT2yzvVD4COYqWLc8u/jZp+AwUK3o04cw+CkjhOBxQkyr
	 d52dO96bRNxepg5bfPaTHQlNTT4WrKcpXo0qSXdSHVN11AoyxNKI/8Bq+6REZsUk/pjij
	 CCF4ibmT+yB7J0szxNQTZY9NmCiNJVVVYItupz4Ahkl1x/qdvvKQnXgA5OnG3C4dIGcuL
	 3FK4AkSkoJxigVrjQMKvCiDtPVoRw/sEMA13Q+xE6mfTofDs0PiONf1DJPTc9NiShuxdT
	 +NoHNRtLbDtHjc8px81TGg9Hab7jwnRxSvr5kNd3hUMECJsk8WBKS3+VwvwF9HfbmUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862BB606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ExAeXtff
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1263313f8f.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796910411; x=1797515211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=ExAeXtffCtNvbUI6jewyc8EzD8MkNSeJhKkYwIQpwhTeXLhKgDRK+TQ6M/o/UW29zO
         0cLBo3MMONykPcRJdfhcwK+4yABvyFWOlQtvZZpoXtMQr4pcEJkiCdFwMgE3d7q1gZd0
         6ppQmH87NAEYoS8m3emZv5xhUs+l+nBQgf4ZkmWdPkR5X5QuDawV32uNLIw2nhE87EdV
         1jvBedUI6up5MtNXQFyeAOnGcgGA1SNsui9LN1Hw1EH9udYpUi6J1EURM+avXdcgtZOv
         eKi4FjJtAzlaIn9d8LmNPEq81Kmg2c0ptOPWsrs5aAQaYe1Ai8J4MQXYQJaWV46eD2EK
         Gmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910411; x=1797515211;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92PNjXrerfJT8Ut4/cQGj4+HUF/dbGLHmu+o50nXi/o=;
        b=waPs4GcV5Zwg16hAh3IltS/8jNloUfJZbrt3tTGIkAVTVUhe6kdGk47U2gN8U+wdku
         2tMQ2TTBzOzFbnvrS+jN78F/VeHztyozGAOtutsfcX+uFRw2Gqb3YAzssPG25bxmsqiM
         7d1Wclim0pM3IdaJTJa+ugmMERiIUcBgwxhlKfyZG0oE7AGLXkgP6mpbejTskALxB+OB
         CwRmoRn5Bj3wHCbDkycLdXK5DrQjfcV2aH3hcZQ0LxuqrosXj8Vc4hykA31DQ+Mlb9/e
         d7K7pZbUPykBVrqMI2wquy4oNJu4wEhzl4XM2gZNKFfql8bB5MLsbcuCjf3CP47ZtNl4
         w/DQ==
X-Forwarded-Encrypted: i=1; AL+hErFNcbgBPpBbieANIRdJzsfDW2WCB60111uhw/QUKPCKlzCVtn2yv3rrFvk0w8RT6Htz1hX8RE0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JZ+Waj451lnR+AmPK+Tv0Wl4c/NQTP9fchqBEt84B6/qjCAi3
	WYZzEQgKbrL040jg0T3FZr3uvFknRCc5oQWSU4kfSLNiSJZUOFhLpSXNAL7FuX1yNwer4VmI8AD
	2clh6fhk=
X-Gm-Gg: AZFdTZfs8Z89MGhfwywu7BWGhxa6l7BxG9nT+woXMXtLK8xRLTlDfhrjiFZgQV/QoJc
	MkYr497WqjXTtlSIdSdd/cvB4i/rk3Y0AX6mzTbLpqxAbmRAp5RdAdDmACHqZjch+YPt/Pf5AKT
	drjZoMFO2zVq/c7DrHi3LOIDk5dwmz5W20Rq1a0GckoAMTzasiZoyLsQFv2uAuJ1Ak2vwQ7lYoy
	AubE9ER4VFFTro3E8sBuaAvIxdTr/6wFom5vcXR0UeiEqaUoBxYiffWi5jGvbJiNPVGCiEFEVz9
	A3C1JndpwOKu29xhQ3M94PFlaGlJ1kwiBCljaiKHSha5L7EH0Z4jpdX7iRJOMjKQr3OZSbGcrqf
	SS/kiujyMdBLJvAaGiyhTpkEUExZrC2NgzIv46Y+jlgheheYZnyVmnnlBx96LpDYxxrDe9WPFA1
	SYqz/cLaJfs+da+GVrik+iw/qeWw+jwdDNayvZ3OQ1jS+wG82z2rXGVgzZvwJfzn9qbUcwytZzS
	ha475XR0WXtfODgjEGR76XHNRPTWJuhc2lz0mPyhpQx+m853V24/IFdRuaiwr9iiGJJcmSdtdRf
	RRKaggK/0MOgX9rszp0PW2Y9wWArcWCFAqcAeHqVgueCjgxs+gHXl3EH0PCYHtTufNT3rY9m4rt
	sw8WdncoPZ5l4Z/Tp+ia/bxZRoCzg
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr102581915e9.4.1796910411632;
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b341sm13390628f8f.30.2026.12.10.05.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:46:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
Date: Thu, 10 Dec 2026 14:46:36 +0100
Message-ID: <20261210134637.2780469-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

num_split_inos and num_split_realms are decoded into int.  A count
with the high bit set moves p backwards, so a corrupt snap message
makes ceph_handle_snap() and ceph_update_snap_trace() read before the
message buffer.

Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
for every op, before taking snap_rwsem.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..479ee2357870 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)), bad);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)), bad);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
-		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
 	}
 
 	/*
-- 
2.53.0

