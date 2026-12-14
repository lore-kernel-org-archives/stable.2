Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246371;
	b=P4f/IlPtT8C9AfYPP8ZFIfjqsuK+IxbaWoGZYN0GZYewiVf/5oXHUBRJwtMw+sHmaA8x
	 qzb0da9QnUAmJGZarwCUCxE/r+EBziqZ4WmOr1cbXk2EM56iBsz0t2OdqJjoMMSMU99sM
	 176cysbCmwEjEVW6ngXucCN9RUxI+3miQKgu8lfYZfCVNCt20Jr3DM996NJ0eZpf7Gtew
	 KGgiuDQG0GGfwUFLrd/42AXtkpVpCZFbvc0cKpqKGbp5LGKbUD4KLr3tdmETnF+sHdnm7
	 Nt20xQVePvL+2ooMcQxzDve/tqkPpdQSchn70P9xu1CbW24DRHDo08MGy4fi1/E+USw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
	b=gaOT6MBxlzTq3QGpf8cXtsR2dzJDZjYkaJBvg1MT7U5T9hGS2xxoVrn6aATteqDNSlPv
	 EUsBDRXf1HS+UYBq1dAVDlPVobYVjhZQlqwkIISx24C9hx/+qvBLoVUYuo4JPhWLaPVpp
	 P3Jkwp7aKfvz6o/Cl91FiVW1oyJehQV1jn+ifDiv+Ibxsj+mfeB2nu0f7BCANWmJy7vb0
	 Ju1+e6XfhpfDZqrP501qrTXcrbmHUsVeiNkOlNWsYO1GyMD+gjNLBgZDiPhpj9rDaKMLp
	 /j0OETo43mcqvCtI6vNokFiqrGu4OvXQ4PM6DXr0PNThH2/i7TozBernxGd/Choccog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BKBJ3uK6;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAE9606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FAE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BKBJ3uK6
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc36889656so13748285e9.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246370; x=1797851170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
        b=BKBJ3uK64AQHIAueBGKukzKuLrLjC2/hY8DxFRt3h+VKSFdMLLGYJ5vCycRRFx0O0c
         UmzfZMDn2L0Cvf3XsZ/nSPYfi8fBCWu62eh5JV3bQFa3Xcui6VGvp8GRLn5csJ6h3hPK
         JfEJnh4+l5BbRmmJxWBSUlpVhpZ2aVZT9hIve9nydzztRgwI7kSmlm2iuC5TegL9oArs
         P+Zc2wINfLgHDQKKzxT9N9t8mmwPGcmymMmv++q/cOsRrpRZVW4zF4gnKIo6SsM3vFd1
         Hu/vqE0+uYN3ttbywaoA7c8Bj8C45i6f9CZ0znJqS8SEIxo8rqVyBiCQpgOvyPoaJciR
         740Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246370; x=1797851170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3FQcvpb6UrvDxyh5bMuWlWS5tmk3DoJCps338kQotU=;
        b=g65mGpfAakH6eu5kWSqyWGavERa5NFEGeKg9uD6eh++Sa1DEoLmujffH92A3NetDws
         6Xu6WsNVzRhXMeWGUPXFbt+ZwwNtIyaeyJjovGXTXbMGVFnv8ga4FxR8/suIfihKNsLz
         6vI66laAvgoyigMWcFv1RiISExBPsnsRIYR/2OhaLbjtRvGLa8qAxfmH6934Yr8MimZz
         FFLjB/pinwlAzRrnpkQuu7C3p5Sff0Xy3MVTQQUmNm04Qe4hUu3abprd0roFY0tYfLNy
         orMaBvdoZSeCj97OJcNUPZGKJhhyOl4JlYAf5CPFuQCw4XVKKxrLr2E0fbbexY5ToXpc
         dSKQ==
X-Forwarded-Encrypted: i=1; AL+hErGLhbZWv3s0PIjhpkEG2bIBf0jsndy6wQ+M83gzd5qmGafSEbaJlzno8F8wnTkiKm/JZCe88Wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AWKPTa9yTIpHPKs90Yrnp7+1NLtqUgU8prDJJk6sVy9zO3aqE
	j0lX8NBHAgkB+tGp+hZ2nVCVBmDYS+FiAkB3tLGonZCTo952WcEsiYm001xOQRg4ECI=
X-Gm-Gg: AZFdTZdVqatZKBX4mdR539oNMo9puNiknqKrdunfYzbzMNrAPVhpXNTvHcLuEMh263a
	Z99NYVK31aj5kMOya0rm/7Xwi36bjqF3+0JGZJ64BNZQiS4KJeWAg1Wj9j2QJgkDiLNFyCEHx3N
	fHMuTrDqaEiOnSwEXkldavbgLEtnBGkTSqjOUcyjtY/lqSkY+fxWdaJxW0ZREy07f2FzM8U/hYB
	84AMzR2zHDQFLpbNMHniF+0KnvyI9jTfGf+lzqXGz6uQgy+YfyWMoOxkYRPo6AC0tLB1WY7lkV4
	78ZjaVrRg8/gdgQESjYB1h28mtllhj196FM/bTgEv2QpnYVO6uHMffUxxP3hbDi6JJQ73O1AwSu
	CT3ycXTB0RLxPdv81WQ88tBA3r0PWcwyQ+WY/XkRI/z1W5gjc17qxTqatweOPs8zx1+sSENODTb
	+a9x8FOCdhA0F659pZFswy535uPlSxpJTJLMkMMfg2l8gkEires4Qrd6DZx2avI48cLfrzq13bB
	R9Mw3Sd6lDlChTi7K5FSkAN4Mnx+u8p1q91aabr3RVPvxdAeczPjZYnpd5WIVqVLydwQYAlRznw
	kmxhnrPBW9Gm8926Al8djxpzkl5DyHQMtq0v3PN+QPvTSZeJeyHeQRzRVXbEauAwHNsUZ/gIaZq
	aH4y4JFZ0hGOgbn3JbBU7gvQ01P+B
X-Received: by 2002:a05:600c:198f:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bc3681ea41mr97284445e9.3.1797246367768;
        Mon, 14 Dec 2026 03:06:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
Date: Mon, 14 Dec 2026 12:05:59 +0100
Message-ID: <20261214110600.3744103-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214110600.3744103-1-max.kellermann@ionos.com>
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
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
for every op, before taking snap_rwsem.  Treat a bad count like a
corrupt snap trace: fence the client and close the sessions.  Dropping
the message silently would leave the inodes in the old realm, and
writes after a snapshot would end up in the snapshot.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- fence the client and close the sessions on a bad count, like on a
  corrupt snap trace (new preparatory patch adds fence_client())
---
 fs/ceph/snap.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 0f905331dd16..d8903fcb41e8 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1034,9 +1034,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
 
@@ -1058,6 +1058,19 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
 
@@ -1070,10 +1083,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1140,19 +1149,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1178,6 +1174,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

