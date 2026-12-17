Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=z1NyJGMqr0sr0uMwid3LagK7IE8dpGCpvzSVQlXkgHSkKqEcu35YghWm6mTyr7DUiqsw
	 nFDLWIe/oPnCXLOP5qClvC1iNOicF+9aeDSJ6KkFEZYttasAjZLujbjjTAJajQTSRLAOz
	 Bmgux5kkTTxigDr/3rVZSNT8k3jQlQ9E2/JN2UdvJa+WFLU05GbBeq9pzuY1Yo4/NKKWC
	 j4Z302rS2Lk0s4b8AIwxzS19RnxKToxLxsWgkmKpZiAwvAnNFt0xghOTNbRBRMAhjMVAO
	 RGW0tVw4rI1ypzla+uP1W7e3dFv2hmmN/Vu+i8sZXKh2JwOFR25uIFnPjaMtGjCDJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=cjegcB0/dWg0LTfuE3emv6OFLF40uVFqln2oginwKPeAjyTzuXhPJw2YbMw3EsiUs9zC
	 Id769VTTNSZ+hjfrx9XEwXdtFFx7Q7bAPby1W7DbV7w8ZAcWmsIVSORTP4W3VNNB76AZa
	 2DNH3MP0N6/2mMGXTQtZYRHfwNoXWLvna87w/0VIJ2oP7Fz2NQKlXZldWxQ7TlBQcPdE9
	 m+LfQsjc83HKUcXPym6L0UzIbYsU3sLMMpUz/dkWMVJi6j3+0zRSe/epLQjdOkuZDKBU6
	 fSTrnAXv4/QTVzSBmtXm6kpKRA2lSsQqAZCGa9ywXkgFlTinFY41zuxECWBQcLLyvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5D960A381D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5D960A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so664407f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=Wwx3L2rg4RtUmKiWXfLx90C5Mc3EtKqCW+4dES7cHu8dOR5e2JNS7lMBBnEomYs5La
         Z8Xz193FVM+1XTBo5MHbc6d9d9L/z98bFJMXi5tv5a4KQJzI8YeuJ939liwJhvChLGMF
         8H4JSPiyJGyqHpMJwLu/Ii9szDtlz4m6W/5LSwGBRKgWqx8mwdd2Cre/k7laeiklXXi7
         NunWTP8mJZ4uYgoZ9Pv/lOCKovTxZC16CTIbVEI7VcPh1EyH4owrKx4jJhiRT31a4dD2
         kXhf2IXK72QvZezuQGfwEsGNaRRVG2EZfRNAWflXSVi4dyP4WD68P5uSwv+3iuOZ8TT+
         X1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=f1rtmphPOOoonmOvm7d5kunHINt+KZL62TSjB+sQXvn3GhGo+7q/ZuNB9rKtGDsikw
         1eGcABGZG36r8lZYoRtlEv5v/MwF+1PuqDe+zLor+6p6ltG+V9QGfm/cnWpXYzKJAVZH
         4967/GmvtjxV6xgCKLvHHDcmpJeK0WVLP7ATES6wNT9G0n/fTp0MytvK7EUe3+u3R/RQ
         cVKj4PmBR2jYTUcm61f9f2pmVRhIfGyQ6r/8ZPnQG5eCQShtQ1WyC4Npc6Z9zi2taPfk
         fQ6EcLBM4grCLaTXc8Ei2VXV7dyH8vuR4PKZdbGIPYcOQ9YA9ILkEgRzJFfMn8Brdjhs
         goVw==
X-Forwarded-Encrypted: i=1; AL+hErHoNs67AtCMRFLOoSM50l40BbTdxPMb9H1U4kq1cv+Nckp/9K+SdZVzzE1z+MwbsK5H4MZDcps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTA6xpJM4Zm8cvkHABjczBE9M+byN8c8WTZFhJoviXeIKBtW/l
	SOUPx/aC2l/mfO79onXFgzEFnEGazqVTwZPBugDz9KJpe3UorVuRmgW3N7OzSQ5HLp4=
X-Gm-Gg: AZFdTZeC69aAKXzxTMaTp96JC7y/SvlC7cV0K+5ziNRjR1d6z5FX4oXDiS6GGlX6QO/
	VHqeylYQYsBfQ7o6PNaOLjYmxCM5j6CWHIG2e9HbGRaukwAchidjmnVQ7Qzwk0TgIN1VyPi1T5l
	4yGquYCBI4xc6lzXgr2Bzs9g6uC9hrcBa5Uo/d62z6Cv/aTGoYRoKv6jkXA5HKQTW6wBz/8/gCp
	kY8e9L4jur/virrTMZiCH6FrFKvBmKuvsmifVrcftVo3simZCdOdt2uIV6WocgaKIqOxywLjzc/
	F8w3jg8FQmnuiSmYT7pzHO8190yWLDXY9z3S+1GEOc4zHd4rD2SNvODCTFdPm4TY9yXuBSo5yJF
	U4PfuIc0qJPO5B4DIbD6oi2ucNsvH3el7q4weuDG9fdU32w05K7tOveKz2JpKOsu9BrtKM4Mdpy
	6RNp31FpyXPL8+WrVubpAyBU5a9aa0r04uRi2lnKqf8B+WxVr3oXntoXWYpTWAdtk3DcLQ3sNdJ
	sOFP4+up5q/OD+0ADK0G5cX+U+/fonFApRwL5YP3Ph9AVN9IN1Z/o1YkmtFf0xNjnKRo+Nf8TjH
	pkvxzwaWg3OsHEQ+sCKbl5t8bStbHR7aX6aktgSEj5Wbd1xh240/1pXMmZ0pUVMublYNJ3KyUz1
	k60xo/NiR+269zB5D31CvbO6jiiB0m9JfxHWe08WOMzuWUOdQKzb8togUhA==
X-Received: by 2002:a05:6000:2789:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ec1cdfa45fmr3454149f8f.23.1797526834883;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 39/43] ceph: fence the client if a snap message is cut short
Date: Thu, 17 Dec 2026 17:59:51 +0100
Message-ID: <20261217165956.2732454-40-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 8f74cecd397b..6cc3806aa401 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1060,7 +1060,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1098,7 +1098,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

