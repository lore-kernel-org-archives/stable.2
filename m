Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596769;
	b=2YWledmIVjhBURkzHEfl9quAZlc3qod3eRNpTxJg5E1KWj4L3W69nuG+S8zXGCz4EQSx
	 583cYA8xIz5rs8S8K911kUXLrwEw0AvQro6bJ3mLxRuaq2cBnebfAYB/kGRebjZkOpudr
	 YwrkaDW+hQb/aXibhJUmItOb6Z/wvoniJ2+s+cpg/e5CEiKQm4beScbQlIgd44zM4xTXt
	 zmWkkOEEN6K0xOGKWUwEWkZHsUc9eu3TT3sw8rikuCXObs9XV5RMJFxOV7v6avvnyZrq0
	 qzXTSr7fMT4nJumtWhe5LhQVhCkUjdBdTXbIS0K9MgexraLy7qMQN3OLJTHb+7Nf+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=p3a1JzB5VWW+qrLkewK7yGJ539ajC/rJKkP+n8qdWAZdEMo9GS9OoIsAVzhEAkwcsD9n
	 lrVP+XFeZS42wSRtRPaDm++BTvpSrq/7AFOdEnCTTZmulgugEE3xKb2NFluGuX5buVv90
	 8ej/924gUnXEJN9X+A75PeXVgSFNkugjSHCJzYluljeZul8LIhLlIxNuPVmNaD/8jMPmr
	 h2Gp630civv4jINeMuYWDQYDs4Njc2FZits37bkk1HdniK99PK7fA5m6DNvKNatcoEqFj
	 0g75zuL9vTa2OLX9zesHN2fNFL8BM+SQ2bG3LmUZ1iqIqPyEAnpUmV4kog3WunNDuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD879607334E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD879607334E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11285415e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596767; x=1798201567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=MLPlJCQwoT1PvZLyc1//YGD5Yy53I+mqqjK5n6XNe3su3PppUOKTxYeh0VUuO/ISnv
         wu/h1z2+eVUTZSeJMZobWqGWJReGkklU35ZTx4t3Lw/fCMbpeVqJQ1Qv9leuDTSD+HXP
         aCZON0Yti90wddj9G5b20Lsx16G3hH51lGdbxfcN0yeIZytWOV/ejsWCnQS7aD5X+30l
         q9eje7sPo+3UlNRMQTcZnLJpeK7q3p9MHDa1w+DOjL1J1uEUbneb+7CoB5zQ4H2Dr4t+
         AG9wJLDht/Mn58iXj6lEPtftIH0/3YqOe3N3/7KXLF535uojE/zwCtC4ah80jHo5Mlmz
         VzHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596767; x=1798201567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=gDYwvPb4ROTeawE57tVaqPaYw23CS2mnELqLKtibaE/hum7mnAKfNdi8vX0c0pTWd1
         v2ucNbjOV1EH/lRdH0sEvNc7fzTowgubuR73/1BNCyalygpf/JnZD1aE4hI3OWugOvRk
         +mmwIVLs5Af7gcn4zqYnWuFOrVzG32hsDfN1WdVE6Ww10N7npQ8uf4Q3MumiBeoWxi+G
         Pk+mYNytyIFd3ruTs/sZprmWNm0AIpNjld021OGouaoP9OwrnCvl9sg2xLL2QrVOEu43
         tZ8F0tPMr5BdvPMiUwQLxAA+YH4GipDgRIOd5PCQTWb/gFdkxwFB8aIYLM1URFD7b0KK
         NDGg==
X-Forwarded-Encrypted: i=1; AL+hErFVuBBkyVpBLVFXvrr5Ztl9qTsnEaGS7UIWrSlx6EnbqQsyWiwHG4SA2To95a/u9wlHRUWV+Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcH+dgWww/NyyQRixCRSG52UCHL0AHbWo/xiViHCMm/13r5EDY
	zHqw5KQasCKt4MJGiulJrZdnIDPS8qOYrhPT6CuCaTDCfa069BM6/oMnsCrDtnaGnHU=
X-Gm-Gg: AZFdTZcQGdlMPZv6QR/yPXd/mmL5KnIIZmae0r0aVGwSJc2kidc3Zh7gzSoQsNBWK0O
	PH3qFyxqF89XB6Bn2PIcEhZ+veUvjS/XhbEp9DXVknYLi/Chhc4FGEXQKUzuol4zYor9pz9PQ6Z
	OJOPe24NDXtJ4vQluZOLHb1LPPyVGmtzzF0i+IzUFZHiOJ03Ka/bZOkfjKhQ2qB4V2hL11E+1EQ
	GEYLv48xXVBdLEFYxMhaDOY08w6wKWmwZv1CHZxJcwp7OUibtlDAVjquzIP32fcXv7QEqUybOhR
	RGmlkpcZjQBEIc/iMQeKBHUN/aaRmzb9K1bQ/M0rTlx/xa/A9eO66Y2YhWUEjFu4wWRTZriPiRX
	WeMetW/t9Wu+gK9wLoX1vVglu3GcKYN4AogfcggyQYfRfG9VDhjI4B2DUK5IIVTIO477DBGTZ+8
	NNLzUqpYfmzlLkDyDkLvXSD2NImgFN/MDerfzb2ss9PcpvpR/loNitfj1Mwi+ngXOv1tUmv0gFw
	xRlyasvhc5S98GK+G8UbC0G42e0HY4plKdg2uSty4hFPvI1JxpVtIzb931iT3dsazoEeA3NBtsy
	F09/IXEqhkqdYJW3XhJwcugslYNdXO5sDiVeV4xS3ApBbTNEgJ+HPRzf2NZd3ZEmtXRT+VpdKUs
	lDTg7bnfxIekzUVPCSvsADUda6v5FW3u6P6cBw6wDf+hOaSKfpdI=
X-Received: by 2002:a05:600c:37c9:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd9e0ddc26mr79389485e9.28.1797596767176;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 48/51] ceph: check the trace length of snap messages
Date: Fri, 18 Dec 2026 13:25:22 +0100
Message-ID: <20261218122526.3429257-49-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

