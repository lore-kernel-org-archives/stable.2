Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596762;
	b=aunWa4kDt+tvqHchCnkujMBCJc3dMGJ7UP8Ul6mU9rYdIRLPQPXJ6tPCaF/tij3jSgcn
	 tu295hIapqCm7y+Kl3vVWOMcTqy5dsG0wDPqs3fYxY5UFUF7raLRvLZa8ZatCWfIkC8Qw
	 3+oHRglOlNyg7t1MDcPK7BLl/id+aJHHuuxFBCqA/tMTqHytGzEs+OhZ9kBx3H0fDLKgC
	 AUsQs0raBDgMAuV+4XZH0x2MrRxD18VC3DOnxPui39FZI6ycbOq0DsxPdMKZmhG1Ypsyd
	 gtWLPo9SDtuZAvAw9mCG/sc0gaJ3gC5XxBxZhB0pBs+87R7uKfOQFavyC75fOdeEdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
	b=RodXCgPp3zpA82GZ3QqMofJ4xo970btqdmjZTYM5atbwpHuVKt1aR3PJ5ZnyrdIrH8EZ
	 aSVk+QVEwpYbEA5s3gGpfjuW1OhXj/nqdC1sdAdCm1wxAJ83oXcXYEltOYbR51LDPQF15
	 5J//KbpK4c8vogGU5pAycp+n8m+SmlZh/2jW6spa7y1tMqoaqK3DjuNuIn44zAlTnSL02
	 bvCdBViOnk2uVTnu5KAfwNb+DFuqhiIvNtJOJIDqGOfp5du0NzwwX9ztjeHDf/OAS14Cg
	 S3ThoueaR1zpAznkt4o0tKdXCuyA3aBAMGk9YxtY8d6LOgzrTsLoDUMOe0uT1kSFDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAE260A5BC0
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAE260A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Oh7Hgtam
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14556015e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596761; x=1798201561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=Oh7HgtamO89Fui0glqtlLsTllz84bs3zI68FTWx4o0Urb4u5WDjQd3XMo0z67wAFBE
         Yn3N8FSjsy/XKlpaefzn1LzpwkssF9Ey8G2y4OO9oKokMA/L1sQg/S9TMz6eekCfrhlO
         GNRXBDMOTN5dOWmQzpUH7EFHJdLqVqovdd1UmwmkGu6Nh6hk3nOCNIChfVErUVX3Pgtc
         rBoDEGrgwUBJXTcenZETsi2xcqXT+B1eiXYrvDG+xjHVyrcvHIi3vSm6FE3cjOZ9q4C2
         DZBzrLAohCJgF100StoZm71sdXc/jEoTcbQtTD9VgunCc3reAW/mMHAAQvX1j5FlnT9A
         CKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596761; x=1798201561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnL+LBOmH6q/vpO5KzNE5X/rD/fFMpV1HitMwluOOq8=;
        b=LWdYMQjpjshozPv/NJge4pmHiUh9SPkXmCTsl+/hM8+VC7lS3jhjj/knwY4Wj9ih9b
         w680lbJOG/ow51yCy5r3sQjstVv6vStF+j504Xh7kp5PCRi0j9i4OvgLu2nwZE4MtmQm
         7LKSlIVuAREWdqVlq9a6vH+u692V1iUfJQ8HiHzrWuPhBvwYhnEW9cbhcC6yb7u3oLiV
         qr3DjxHAX8XULzZJ1FcsxHEUl4snipTj3HpdmILMYa3rFgz/9WjNSt7/1c1xGO5bsXJ8
         xtOPaZgzaebwQrHtFKVZEUL1u2TAzHFLKlvcia5VRMdWK3GNTIG9RaCeOn2GU3cLmEsw
         Hirg==
X-Forwarded-Encrypted: i=1; AL+hErFyYIYBiSKfiv85X3HI3gTefpCrUHEJExNf5RFaJzPl9zYnj87kwqWHdMF6nnVgrG52A4jXrS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLZqYODbdfYOrcejijDRwNvNCa35Zv/DC6ZSSm1j2DNcXqUNkq
	X6YvfpunoHgI9cUTn3xKPsbnfCONGl+h+24jJHgLkEbAMBZwZvTOrNocZsu1ui4ob4I=
X-Gm-Gg: AZFdTZdkRxPY07XQXjHnHohNnAEgjUdHnNtplyEnJ0eWGNtleTQO7iRqYopuUMSUUxp
	6mytLqFCV32ZcYHoHxKGwlhrZBxzi2WzXyAwrGWA3BLy+AbJoDyI9d4RoYkxt0eMNGxgFGbvzzl
	xjsmUxEVEb1PG6PwtEqxeH5CCwp6ZsdfLoTha463V/QaooWL2DmRoMjxhb/DrvypkuHH9ZGehml
	ZsFOv/GsdnM2SXEeuLtv/JI2ldfAwqIBKBIT1pMzryTxNV33LlOSbS2l5fCiaUxNSD0pOUrqGxo
	aZaIKBBfkhBy9WrzciHLeC30yKC/fj5SbJoCSDKR8F06qmXhQM/3ZfNOC67qT1l073MPRmibUSE
	n+Oet9p4hxxk5FTlwdo8YtSQ5L+RT4ESUCo9/mG8Z9CyaAUWkYdJ/9GkF5hGMuaT4AKst3sCDdn
	UPhkSUaLz9rwrNbzB/ZEFURIxyxC+jNMHCzkrGeXdQb20s2QvtqdT3cCu1XkXkwvHZLsXVVmgbW
	7tV3o4UGiv/wxY+xCgEl56EzNDHmJCyfgEA1Ber329a9U5k4vGn1FgMMH0zC0QQ4MDYMWU4Yfhf
	INXWDUjCBxn0r+C5vm1XHBShCq98+LKWbyqzsBPfoZok2G2qjwCa3dAJB5oqNFoLu1A1pXOwe8E
	Sgvf/hQ9EFMm2WW3fFsF3YTPTbzq949CL6pqQ0/WaylKxNE2JDqs=
X-Received: by 2002:a05:600c:628d:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bd9e0dfc90mr91326545e9.35.1797596760974;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 39/51] ceph: fail the requests of sessions that are torn down
Date: Fri, 18 Dec 2026 13:25:13 +0100
Message-ID: <20261218122526.3429257-40-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 10088bfe64da..c49e5bec33a9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7149,12 +7149,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

