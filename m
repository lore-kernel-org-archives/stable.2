Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=u4GJZV/FrUyNJKzaqq8UfAdgV2BIGcH6Kg9O9T8Qs/sQGOZ12/gFAuGH6p1kv5LK4IbM
	 cQ5F6n4NpAv5k4l6UwbaCiX/XTCtHWCHdm3R1OAMu+02NjaPflUCZZxo1L27R+mEaWR7o
	 UOee3oqK/9hxHY3N1U3PAVqBHO9FYZpV70fx46LMlaZiKHIh+S6JmUy6ssukIjHzd+a/Y
	 8spSzr55Mpzkz4z19p99wMrnS+nbUDqs0XSL8juB5Vprw7rG1o+KvkuYMV7uFV70KBCG+
	 VidleEBESnrCDQiqddzKoj2vbew21LvOguzKQA2H4nWwWWFRTyhCyfqEam0Q308pafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
	b=CnHvZWdZ+CjXH3kguLfdcLWggMDX1pBK1GAKHyrJ/zDWORdbHUwwlrfx/JLOoA0qoWMW
	 j1xKaWZUO/QAKFuh2AN2x5WsR82uoC7JZ2jxphYL4YKOZC9wSxDDS9QsAu8kmAJU2Snje
	 SyAZreRtwwxZxWHkFka0PMSWBg8Uy5KiBFyD2zOLr1YcLwcEIf9ybdCDOVc49dsPJnDJc
	 CUNysahx9Vn8NEMIJy5ShIlj4R+EX6sh3atBgp03tpNSTSFSWxo22aGrCqU/zdqlUNgcn
	 R8ZdzvpPq6egvNJXrlvcAlLeJrtRR3+X6DFqLuJ806o+MSd3+1PeD8T29aoLWHDWqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="XSXr/KWp";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F846075F2E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F846075F2E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XSXr/KWp
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683876f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839589; x=1798444389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=XSXr/KWpP1uFYW133p5+ghy1GCo9fcV7EH9PQvEHhpuczJoux7uDD/JhxccJ3mX6ej
         4XOXC8xte2Z6ldveRY36ToCNA4jnsKu+NqLdfL2Jt+GUQCNWfhFxLHTVihW2IkwfUPTA
         aF4cGqXApGxcfu8gQthWTXd5bGNd7vUUoqLlLQqTM2mwP5/rcGArAkVei2JxsPfjyAuU
         VDR+QDKjZKy74eXt/hCOMjO4RJHr6A4hWYCtKRWQVgLioyZ++hxr93OMbvZztjtI9jyT
         L7QNwdfv297RbcaKGl88Ya/t9jGeSQ4I62XrNz5An/7/08zGwdLV2AyKlonUHwZDzMoX
         Q+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839589; x=1798444389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=NAYNEUUZzU+La93brpjex6loui4xMzQY7+30ZqPC5zz1+tc1IcBbS4boCKbzSmMjc3
         pODuTyrQa2rbUAe9uXfjXNvarLZUXVHb4JN5IzgsQ+KKCj/yfXsv2FRMOqqK7cIXESnV
         GiQxLRTOP1tyG9Ap1SHfTtbQ4X8lrlCDz+IIgB/FEfFxU5j9kx8unNk+A7UpEt7LM4eb
         CZkYVfX+eHaQ3IeEYK/FoQtb8kt8btnNPiofuUyA5A81RYymw4h8xc4qMIs4AWTsaS9Z
         Pb8hCN+yF6zuxH3ykc1IRkL2jJ6tpvkTZJIMR684PZlxN1e+IdyEK9+jzYsgQcaJvbyG
         awXw==
X-Forwarded-Encrypted: i=1; AL+hErFnGdMiMhWzpC0hVZWgE33Cna/mpQp6/pzKupfm9JOFj0IY2IKPl2l0WpRjcxn/jWr9n5Q+zhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWN3nf0PlQY0QRqqLFzkOkOottGNV29jCCJMYD70zfkcQznLKf
	SeDiVptQDlfzZnkYsJx3w1Ihr8MPUbfuec3IyivsdaIIbv9VEoA9ivYWf3oRF5CQ3dg8H3rFnFQ
	uPOqYZNg=
X-Gm-Gg: AZFdTZeGYsuPwyh+IYj1tKv/5yXe+YgXdxA51YQMwwII93RjYxBy6Vcx9Jm1p6QF5a+
	nEOdJ3Q21u8QIaIYaQa1yRNu87PCmVI+LydHnZm6qDerRS2a+LxOQPn8mPFEElqnS8Hw2EoJgJ1
	GwyzweqeM4rDgnInmdt5CKA0LyAHxQBSGJFzHvgdlnc0DcsgaAriQf9mlDHP2IHex6CYSVOUK3k
	eJ54pCRKLQQHftn1qZdzY+ftgECPXRmA/ynYUsqSoLIWq5+ywDMzBtsIPYj9DwWYRWKlQKZKeF6
	1ithzlXQLEhLc40CYQA98eA0cAMlnDT18XWlla8mflxHmuwgdYBvw3PO2CSNmnNXprFoudkQwG8
	m8qLQMFJZAA3y/93nDSTHj4WxRWsY4HcudFsrkTFRJAU71Ng+cR0f7yqq7656MlmIh4tI0/mKK2
	f30ffKwA+tWIbuYOvtkdyfec9F/Ni59tMuMib6MEK7O3F3RxdpHPf1UAmXvu5LYT2khb1YC1/6K
	yD9lQwH5OhYIOUlhXi05wFDb6gMOISb++6W+uZ3PkLCIAb+00ZJmZ+TQ6sgfMZfdweJrJxtNhh2
	lkuqX75RvmVZ/Cohgq6tuZ2iP7YqsQvwXtH4wbGIGqdeFtMNgG212bzMy4+gCZdRu4LLgqnfJ/S
	Ol3F9t3PXqT7yLKTn0D+nWHU2UMm3YgR5URkgcFqO0iIlK/viCA4=
X-Received: by 2002:a5d:5d11:0:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4eee3f6db0emr10116906f8f.53.1797839588902;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 61/64] ceph: check the trace length of snap messages
Date: Mon, 21 Dec 2026 08:52:06 +0100
Message-ID: <20261221075220.308494-62-max.kellermann@ionos.com>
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
index 9287759b5c75..2f1e5ed4a9d7 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1046,7 +1046,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1072,7 +1072,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1088,6 +1088,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   fence);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto fence;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

