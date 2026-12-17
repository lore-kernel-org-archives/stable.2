Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=tOn0RiDohoUvYvPfQghZHheqHnoMv91NLD4m8nLumyylnk1bT0xTUe19oes7YYykQdjA
	 hf5i6ecmgGpQA904r5/5z1wMzsZrBgJQFP7+Gc3R5MhBGhUduZZxzDICxhdVdsvXziKeP
	 1GJ29KCh3cx554oX5MtXbr3I01Z1kutFYpyQEAYoH4veAvhV94mHzmnNWw1vpbl8I6Pox
	 KYXleJc9wcHd1XaAZOZd3gl5cour+JVvkClLaLCHdu7XcWynF4MTwf73b4IV6BD1aKskO
	 BItkSiaCbhDAqhLebnbtVjF/jlYr2nJIm9jBClOSbIUrBKYz4WoHh9LZYD8o9ZgmYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=clK49etExXly2hKdJOtnQ13zsJSWev9LGSmQoZUNHB3QwVkfzXAeGDwOZD/j53Lp2LA/
	 QXmAoBiAwDI5Blhs2SVbK2ocreGqEJkdF7FXLAmrZ40r32vj1UevYbeebneH6W+d9XUA5
	 r/vjuwf36Ane+pZfpcH+CPqYjiSFTJGjDw3Eq2qOOmEJ/iys2WA7R0Qk5dEYp16Ds21OC
	 raXfDqP2+Q9bo27yH1kF04R1PZ2V/0TQlPFg5gIfTopgr8TXIBM6565V11rrTKqi7494b
	 ql9FwBlojp/292d66twQKKgDF0kcDTAx0wGUfnrlOa/ZCNxbY5kF0X3C1NUzgJGpbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V/9iE2ro";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B3E60A260B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B3E60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V/9iE2ro
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso621934f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=V/9iE2roDC9wsHhVa8cgRVNEYxJkEsS5sdS0qKiNQdbjec06zrcTLqLANMKIgEfWHL
         7SRtZ9ATnLiLrnoHNIULRIPScHwqYk77JkG3EJVw8SPQiWj6TWVw2otRap/5De95uoKn
         XlsI61PJwROvPtW9j+DB1KoV6uPhZd7W5WnOi5qlSQ2fdBLFmVE7g1zFyWsp4N+JmueN
         CY4ViMHdWT36d9BLRkaHvR5ivuKkZxOH8e0gD96wjTf+6W30qK2TdRAWcDk1NkPXHUy0
         Tsw/yMbUxBVRB2fgdIMX6Y4Tw7od+lrt1mue0J8tv+LbM0zGn5PyQpv5JbAxQvXKN0Nb
         B2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=ACV6tOfNWFb3OpSVfOPaWWOFUyj/hjWSX1TlsoFBlUL/EXyVNdR7vq+nB2f42SFKT7
         uBh/n6FkJepE0gPCQy62fUMxBEBmgJo3aUD78rbctJ9wd3vZUNY1N17kHTW1HOjlrtn3
         S72a8DCooR815HtTZMs8dEPxcNzi5F5iuuMa+VifEeTiac3Mou+vp/MqeEiNKAQxP+i5
         bxoUKBaSuDyccw5IsHkDd09mxyGw/MveRb/2HNV8afzjhPFFjIDwdxW5c839TcKZAMBo
         ktzXugqZEUf2e242urOKveyJ0+8L3F3BWwbsWJmnzw20wWfEv3ILazQ77qDxmqrUPcyg
         jLtQ==
X-Forwarded-Encrypted: i=1; AL+hErFWMYWf/ESwVmISJr66PXhi/mGuD5txhGhOsnjuqf7mINJrrcRII9Uj+r/hqL94DbT3UcKEAYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuNDlZunIDu1Ix82DPTxP+G/QZmIa2C65nz66kAk2vHQuFJKe
	HzpJe/w0nXdHHOHnxmwnILNYSwz+cTA+Es7R2y8RJ+9hmBDILxpcQroPLOM+B+vCHco=
X-Gm-Gg: AZFdTZfMQqj0IR8IlrtED6h7DV741Jr/lylk0YHYxM8cNwir4FefnlbkOV0gRtWuNuO
	VmjgJkrjVYPQvJ46FmWO73LbHCiEGq49HXDC2ptL7objO0vTSDdlHDcXZy6PlLG1AIy2HgZjIQ+
	L9dCN8qvhQy8Q5ihM+MJH0iEGryikPjsY7eECUUhzVLaVnM5sYU4ZXCOticuNgAnJiM3tWc+U32
	b+/Fgpt9ebZgzxi/bR8e3/h1B5MM9pPaFFfyiJnz5fbhqehU3ZlQUkvRlkr4D3+VYR/tu8cXdWz
	yIXnuMCMZUZblsbPga7cHH5bacvkYvJZ2GiWr8IiVtjtmPiL2ra9MJmWr1daJjhjzlqYR/LkP7Q
	BzaXt6Kibr05GSI/HuqRt9MPUBeRD/tn834H9i2nUI/er/s41HCoAcyDwHcu3uYdnOlE1vF1Ize
	gitI0+61ppiUU3dmVinACRvHUE9GuGrDtQOFz/JcK89jSvpJORbQiFVAnMDuogcHKNW8iDzfKik
	HhI+fnzjlBXgx73ETefpz5zu8zRcyMDb8XoIPYs3M2vqAFV8MujY8uJJsDE7nLdeoITOA+loATc
	KIqJyioM3/K9XlVLxVtxPHT30WOXVBVZ4siShSr8Z5yDDIZnvkruP1YnVBPq9WryetfJuxDwHg4
	vBQ0olBg31sRUdt60at4jMuOJs6vXRl1f1h5P43jUkeftGcPR5Iabmezgxw==
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr5067574f8f.57.1797526808147;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 05/43] ceph: wake unmount when the last request is unregistered
Date: Thu, 17 Dec 2026 17:59:17 +0100
Message-ID: <20261217165956.2732454-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

