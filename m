Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596762;
	b=g11H2Naqhf6ut/3SdtiQU/v0UTk5yZU7s6WhjOp9P2m9mdydVt5oY9H2MI86yuc1iSWO
	 jB4ce/lXT3ZLdR2xTZtrF9++Quv67Aj7b34qNYoZccl46M2BEYp29C3MT4ntAM8xLGBmp
	 /vboMZAaOoTvQooQV+YKnY3v33i7RbCOzgTmPAZY3Wd7e/1mqps/MbmGuXx1N0G35xxLJ
	 oCV58TafzZ/OyEk9J9wj7nGqvNXLqabbnks8FU2ZL4OgjgDAIapUhs6nF9roBNQeRfvVH
	 Urm2GND3Gmh8R8u9tO4Lb+QeX4lA2gqpOmjQNWumdsIH5McAJhLTVuByKaDAKCf9hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
	b=c4sO5+PV0Pl6P/0TJIYWeCtXapH+h1Bnrt0SnhLdcoboNEUnnBAyDzTm0NYK/gM40OPE
	 QfDEvZGmrLExKGeIMzOL0OYoaqXrbBBVJWkzde65fheFeTjFzF6wYLGCBO/3o5jceHN2O
	 Nqm6QU3sHfG+SACmE92/nZS6tK1An5Di1oI4HvuUu1f72xrGIhgi34xzzvUnCirbBc3nE
	 s51cd821QBMHIZKdvcbpO7X8qr1K+hXeZqUznvJ4JZtpyZxDkqhqf4lI+jhSw9imfUuMm
	 vMB53O8IUP9csNV6yuqjhzUqd78weJGGF9IaqvkgCRz3FND4K4ZflAFfAKtuQ+j8msw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E475660705F9
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E475660705F9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11168105e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596760; x=1798201560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=OqDHTj59Suq81JEGqs301v7noUoH93UYIMFrdcWKKTCsFE2C/4nAUEFgccHwO2xwBU
         O80XvlyxKZPsh74ViMQOon6XmUc/dA6i6KNv8kMuFGkoxH2JlQLADpr9Qo55lT0dn4V4
         Nkz7ZR3JHG3PeWOUhrkEm0yyLe8EQGa1al0P4R8lOo2MsusH+aUbjbOVacb2YUx65X5l
         tQ8Oi9F/GZd9b76W8sTntKmtdTvNpRaEBWTAbmB56qcFsPog9bKat8dNozUx5u2wB+xz
         oVCcso6GTn58qvSZeHqkZwYSN/1PgK9tR9eJgN64F9qN3++Igxs+SdtqBtecceeJt4C3
         hnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596760; x=1798201560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=pSr8w7/1FW7PhvtismG05ucxgXER/G5RzKoMRwgC+ILQy1ldYmFXtv1IiFcK0UXh//
         5bpcMb84XmnXxa1/26oF01QYyVSenuslBa0TfW/pK5dtXaUw5uY1xXMpLeeqdlWLHi5b
         sWkLOsZ0JuYTzAVkSgZVQuXNrgRPvN1h/2+kui6teeqp/jMmShweb2pMT9eXGnWTL52a
         B6uYnNjnmbcVz9CHCs9+fpT726L1Mrb59mwEU5tZaZPkh4fv7zZJxjxseP4P+FStnIq4
         KBK6GCMp2MaF1ASCaWMfDwmi6b2bM4GaETfRgW6cnkost6blKPypCEgOgjeHRO2lsZD3
         MtwA==
X-Forwarded-Encrypted: i=1; AL+hErFxw5TRthe5Vu8BgolGwkwezkwQ/t+wGbj+1VvsIpWfpSPCcIbCFqiFGTegEi3iTyEvjJUGy1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRKXcq7h87i0PZSITwUy0mOVLKB47cQUyUlAwkRzPH3eIWr7Jd
	h2tPMAUUi9bgUW2++sx7kNysYN+9sYLs4YCExaKvsTUbiEKViwDqZiVvp2pjbNpCTM0=
X-Gm-Gg: AZFdTZfil7YEY0NwJkPmi3Xiwri9Stjrohesz6BBdmhXfb+ayhinqWCzX9UkJvKZYiw
	DWg3qNEEXfw8lJFl/2+O+2Hi0dZP/uRIcqzsDv1zAFWTe1Me42efyGwN9jYUP5KW7ST5IRtqW+U
	xMOyf6ftTeOFoeMknVs18Hdq6bTWFsDvtybihFfY953eyCJb92x6WsuikrFhZgKtnmLXIK4pkBb
	bdAQ0bAftzwYSS4gIk+7LsHhq3T/DDQDDW+yqeKKiOYjtfXcQ01bf7F78dTBETFPVuU5fxe31vi
	iMS/fZrkFydlHbBadJejIgw5Xl4q/GnEJhbkbjzPeWCMZ5goHI+UmL5m0PTUapo39zmrMmBZ8j3
	myWAWCpIiiE8Gq9ATHpYUMDr+8coD/3/IGvxeXXhrGi0YQvPIFPADaCj72ZUhPMuzlJ6ev6QToi
	XlDyVt/tf5FXC5kHmrppy4Lidmuz7dwZGupKDvzmheUlJpKT5NC2lQUZNYdgIQIVK1pLESl2bxm
	8zkTVhMvzPlcBujBwd10VJ5tgZXudFIY9QRZVk3AthRZMKTWb/jZLVvjuTczEFDQOo4/FTGNieW
	WNFninESNViqghk6BWKe6/ACyUPVFr5BrGs/dGABIA9lSRINwKPYymiN3WU+c8sldAw10Kg575z
	lAciSDH+Rgj8ZIAtOkJtKWtAL9xtIcUDDnqbI9JWG+dV5PqMe8PlHyC27nQn474HF6gSRove0
X-Received: by 2002:a05:600c:e41a:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bda5f78081mr27033655e9.34.1797596760323;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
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
Subject: [PATCH v5 38/51] ceph: don't kick cap flushes of a failed async create
Date: Fri, 18 Dec 2026 13:25:12 +0100
Message-ID: <20261218122526.3429257-39-max.kellermann@ionos.com>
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
index 06a1383ba16b..4365e6ec63c8 100644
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

