Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526830;
	b=KKMBCR6FZlU20ISABUJyoRnQBEs8F/BScrvs0oJH/apyz3pRpsah7crqFz43Cl0tQL09
	 plcBSyR7LOW8invdl/ar1nTnUGc1crtXfRLyWsznlTn1vFDzqeyOasum3y9v5MkUyLPGv
	 CI/2v4PmZ24YWFr+KiV+2rw+IdnJajZXujZhuI9HLGk+Sld3xRwiLnPDLTSLV0lBLxtkG
	 LSlGLpa7eslyepTJQkLyxTCmgZoOqdXToW88a+qnZDuJy3uJ1RXp9xN6Qglx55QXhAPSB
	 Q/RPk9YCwNBhYaBP3Z33O/5oX2UMEH7cfYKh0KCK6G6NczGXMHOorrG+Nlrx+gua0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
	b=cBPoVWMNLsf4pIxFFIR+cGXi5BvY5zu12j8Gd9aqgDw5os7zpHSQvMEoSGNr6Zf/w9UV
	 ratdN88fY2hUsMiUjC0BMBXIJwQEjX1kfS/nKhTB+KWWLlvZWCCCoYBWCzM3aiBHUN2cH
	 xGQVj0t1ZobVDKVeXp2XvNTno1grqAJxdZ3W8PRQ66ranFkc8vLiB/kzmA8JYj5kn+Go8
	 SwFSXbWz+9MQmvPy1icOqnNNchYyF1qpOYp1ljXZUk3vdJzTGJkptng6IE5PCK+4fZDiH
	 b+CTwKmKqwkhtFX1VAK7BBYYCz2Ke6023K34FnTA9dmlaKY6kTkIhZpL6oIspwFb6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D059606EDE0
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D059606EDE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso622236f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=DIkbY2JJlKQp7DsdJ6sGIiaefI5AC9B971KR70Bo7j0WC0sgw+1atED/Y9CH2rSb4n
         j2bPCbFq1enRLqXAd1yTNi/kueU4y7e9apnuCPRf0w2hANIK7Bj7gbbymskZ48BFvq98
         c3SxDVzOwlWc8iPRser7X6WJ1o+KYg7luhB323sNzPnl314Crn6fEPWrwokzwqGGoGrv
         JSb4MfPKOcYGRAiYP5kg46CMJPCA6od1+qNzMPzEg3ae3m7Avo4VVM5IZQSHNysZTSyL
         WR8+n4rjj+rCMyZ1wvus4JyktzZ7SwXrIngQ+FAh0K50Y8J1si2Q1M2bieOAyQqHTytC
         Vvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=x8gFWQcfTKatR3AsiKwFGmoB8hBi0mO1PAIRQi2aunplrpnDIVcTyqsZ6MSHlGGxQs
         1Y44udrj8V/dh197MWG0mGMrIgwmSYAxidEtDyV34WDUdhoKgOm+5wK+ftnCTuK5Ol4z
         BwkScpiyyiwY54GgPpHdJgek9LEfG63iF45yITdk1h4mHHMK/Ro3MabbqvDhMkg1YLMt
         aNQjA+gjDmmIMGK0ikRnJIxLN4C7Oj9kG30JBY7+d6SkJDZ34T4mGnyz7y/AahMEwXJR
         bd8vu7nNhFeqTIdgc4ry2TdmXXeYJ8z7oBFO9RB8nsBHH3yis6MGA3UOki0WyXEd4/0p
         QEWQ==
X-Forwarded-Encrypted: i=1; AL+hErEQjg0qI04dJph10VJNayHgQAJu2OF0xMDB4P8DwEA8nbzNHycXeqKGPM8L48/4cAqUfjlCHpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAW1zBatLDQSlS8Z3ZyVxo4cUgIMyrF2hqjLB5RHjdZ4r8Gjat
	0ZvBgG1rTqL9Co9tjJBfUOjreJgnK25WV5Fz9qxcobCp6YHvNs50Xb4iUXgQcVL7wMy1XMVPEU2
	EQzAe3Ug=
X-Gm-Gg: AZFdTZd8D64RBvdmPJbAdV8bBFWxl20yWTnK80UTn+/hYtUMZVBCnSpZ2w/HtFn0RXH
	Z1mK0x63B0pmdOE+Pb5jMwvey2vwCy2dFZLPvitBQABbNj+3EvXzzmlwEY2UsWJM5TlXnUUYTqV
	K9v3OcwFF7fez3EPOz+PSQSVo9JEeaUMHLzSPo4AWyEVYumBR6z0hrQb2ryWh+2ZVhSogbrMaN2
	8LOyctPYMVTfh6WIKzbegT3EFtIeFTGRSRcoLRBqGAoE7Wsn9Ec3isSu+aY6/6fuM7PAiCII6xy
	jm2Fv0ihZSv702f9QtolhVSWswMk8SxfztJd9oDsXFAgBMSdbRJPPpqgiw3YNI0eMsUBw9to0ZP
	fgfE+h7AD5/MrfpDoqYx+foPAKOwEkQyfjQx6341GBT0S11XwUDZoNFkXW8qFidms+7vLzwCOO1
	L9FjXpjLxAqGzJDNSF6mwf/xbbqdiAkPo2DRnMLxLTmO+Wwf/BrRUTNnIpIY+8+j30Yw/GtWhG0
	Z+Z3O2dET+uO5wA6+Xkgw8LMHIJjxbQyRYyMqPZ6oNXpie7DoYySUp94IpsmW8mDQpuIv/jEBtC
	NzmRijYpp+85sKfXa+jyNC5sfs3rZOOO+70gFQkzzgCsqeNSyT9AEXOEBucmb9aJbuypTcjDnhP
	BcNO2qLZ9s9gHw1BA2Is/RZ2gn+Bnorbxet3CsxzaoS8aMVMTaXQ=
X-Received: by 2002:a5d:64c3:0:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4ec1de5cb07mr4829483f8f.31.1797526828938;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 30/43] ceph: don't kick cap flushes of a failed async create
Date: Thu, 17 Dec 2026 17:59:42 +0100
Message-ID: <20261217165956.2732454-31-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.

The inode was just shut down, which removed its caps, so there is
nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6fcbe8e35774..f90253b46c9e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -659,7 +660,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

