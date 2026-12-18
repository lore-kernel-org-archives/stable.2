Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596764;
	b=pip1t8l062m7YuG2jA+jBdycsM10caRZyD6UfJ/FELdpx5vVXU4wKVwk9hI11VfHvGMz
	 rRu+qsz5vq9aHK3/9UIO6PoCz0q7gh2lmW3F8gl338mKJa6xi3zXYLJ9s8JyaddCJ98wK
	 7xTo3uka3h73HvxgrjjM45yYmBzCoeR1bQ9yP7cjNHe/UWAx39ox8us2wsbcX0yJ8zb9J
	 TQMcUh2RZG4HJWvHnfh4YtR4kf+30BlM5bAWz0MXxekeaQ8EswQQ9chk79AW45MT5jR0V
	 y3pfcMTFM3lqCcrG3PYJ+aNU0nRfv8lf5pdU516dYY1XjVPBTvePGP5lC+p7rqGQnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
	b=s3JBR/jCMZZPJWTHt/CqicDzTcfM09G3C7nChxMrSJlgxV97mgc0kHQuPYsf8s+YfsbN
	 YLAbaz98d0DV2u6scVCb1hB04/vzGSf67wMdvL61bsOnP7Lpycp7Nf58ObjaFW01/p+SE
	 pdguVO46hjaEq+oq2j0O/d8ADRvtSXFXcHnHw7EYQZRWpeP54OMLd438Aeb06+Fdw13qt
	 D7Dcb0unBtlmS2kcU2zyx5E9OfHF8ioWzpFkTvlxLwwxI1/6wTAF4V9JP9DgzrDVUOnqb
	 dIlclsYYatb7qPjH1aGhoefp0/JGt+CHO0yYnQJf/RBBBRJWVJeYB068UMNoG1bfNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DDD606AF6D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DDD606AF6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A22HqgsJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11284895e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=A22HqgsJZjQWhJCpDytVGJ5qfGtr37UcdLIKThqnv7JhoLi8KbV/TKmKbU1nV12B9A
         27PYW6w8WDrPEImw0xagn50H5SF30hU/JHkNZr0ZYLQVo0Yuzw2VUQGxhXjTjh9s1P0Z
         2lf0YN0cNvZ9gtEBRm2+Z/xLPAY47TCWL8mO1UXjBvUR7kQQo8hCIZJbbBwl1F/pv41D
         k+6ZEX4dU6x5bgDY73HTo/5c2gLuatQZob20665uGcklbZ+uEjmyT7O/wgRS8tDQbtS+
         7Uk0mj8qZmb7lvEhTtPocrCA8a4IUQwv8OuGbJLZ32A92/4qokXo19Czf1QEyaqI26d7
         40ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX+Jl1Z8hMT+kUxE+0s+Ga0hp+hJzkdTj56z8TlJxwA=;
        b=US9Cu1FQnfxez6D/7JJRn2BkYxKkkUx0RmSrp5IfV5z+HjYoSDT9YgGyD9sLeNVOxv
         v16/xZ/L11h8euHFVhbe2iN4gqDhvpnUaSXfOAyax9Fudo6wckfBFYydiM2BQ8cgeIRG
         zTsbWxYoV6M6IJf8vvokjDwczYljHbo4VLSPKUks58MIlXL8aPfmnLBJpLZxG5rdWSg5
         VbE2/kmipJeRab5pX1GWhmJnKEdoxvF2mQyb8IYYv1VdahU3yXxIi/cgdINvVaPuAVdD
         hIoqfJ1XVWGQTuyRFiLCQ7qo/d6yT4Cyh4cof/JJegwjq2w1JkOQn+Zb3pmHQK5KTa6C
         XNYg==
X-Forwarded-Encrypted: i=1; AL+hErH2UwG52EleZpt7CtVDJ2znMkq9/DN+XG6RoyWDSL/dpDeeqJ2Rpt4J1a8cRaWqdF5a9KDwiOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMaceTVIdZ4CDAT8LCTb6OhdP0Gd4C1nV0xYGZxZDT7g2jK3kM
	KcvaLQRl3eq89uD4GwCdk1h2edcAqGhV/ATO1oT64scpyYJ8zlW2AMZR33Dby1It9Bg=
X-Gm-Gg: AZFdTZf4Io0xmBZOrz/DasmsDJsuS561AERjeZRxyhHCVwcqVtVU8r8PGmylwrprCDm
	0hbAQG1W3RpFIB7rWotwjqtwqCJAxHpI9zGgTQgQ+bfqsXLQOTlPi/c/CP3HucwpOwbRTsK7zvZ
	u3DVm0JV+Hm2Oibf9OqRDL3pgYkC9ILMhqhJKV0Aqsu4+w8fvEsoeLzAqDaSVHTbWL9Co7LiBbw
	H5bq3sF2qqVQ+4ORRuglxPgfURn/YJKQhrJ5LVc4n331a1u7VtxNh9jPFLtJvj80BkpZzQgEm6q
	Ov/j4bf0uG4qbwXC3XmCPg3I++2Oc1P6HLJZJ1D8sopgSS4l+7AgXbQinl9jDVYzNWoHZs2YNOT
	tgX5CnD+x5K6sdssmQi69+qT19LvjW0n/XqxEJJy2tdeVUAbgs4xK3UxphXbqGElAVPXRGUoDyC
	VJGDkgnrrCqFnORiVKlYr8o0ojGVUC8YrCiBVQpuPhtfiNPvwkKa3NCs0jkNnu/6wCVDxvRfUOz
	UyQv5BL57JCoRHZ2h+doP9z04R4u0tY1dBG0X/6C/iKtZn/jlhk0XnYA0bYfFxUrUwHdXtgdTqW
	IxZSzlvGO4SDph43gKzWRI9KtnVttIg0xO9G9VBy1vqwCHjvKmBHMBNrU1p4TzxHuonjaZjxKPh
	zdpqm6mdaydugkVj4Fr3i6bYbarLQnb/5uRLk+Vr12QkcEPJJe/I=
X-Received: by 2002:a05:600c:474a:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bd9e0cdd55mr86567325e9.20.1797596762284;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 41/51] ceph: don't reopen the connection of an unregistered session
Date: Fri, 18 Dec 2026 13:25:15 +0100
Message-ID: <20261218122526.3429257-42-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is still registered, but
reopens its connection only much later, after releasing mdsc->mutex.
ceph_mdsc_close_sessions() unregisters sessions, which closes their
connections, without holding s_mutex, so this can happen in between.
The connection then stays open after the session was torn down, and
the socket callbacks may use the session after it is freed.

Check the registration again under mdsc->mutex, like
__unregister_session(), before reopening the connection, and abort the
reconnect if the session is gone or was closed meanwhile.  Also check
that the rank still has an address in the current MDS map, as
ceph_mdsmap_get_addr() returns NULL for a rank that is no longer
present.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index e1a606fca949..88fef3436ab3 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5538,10 +5538,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	if (mdsc->fsc->sb->s_root)
 		shrink_dcache_parent(mdsc->fsc->sb->s_root);
 
+	/* unregistered or closed meanwhile, or gone from the MDS map? */
+	mutex_lock(&mdsc->mutex);
+	if (mdsc->sessions[mds] != session ||
+	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+		/* not if it was closed meanwhile */
+		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
+			session->s_state = old_state;
+		mutex_unlock(&mdsc->mutex);
+		err = -ENOENT;
+		goto fail_reopen;
+	}
 	ceph_con_close(&session->s_con);
 	ceph_con_open(&session->s_con,
 		      CEPH_ENTITY_TYPE_MDS, mds,
 		      ceph_mdsmap_get_addr(mdsc->mdsmap, mds));
+	mutex_unlock(&mdsc->mutex);
 
 	/* replay unsafe requests */
 	replay_unsafe_requests(mdsc, session);
@@ -5664,6 +5677,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 		      err, mds);
 	return err;
 
+fail_reopen:
+	spin_lock(&session->s_cap_lock);
+	session->s_cap_reconnect = 0;
+	spin_unlock(&session->s_cap_lock);
+	mutex_unlock(&session->s_mutex);
+	ceph_msg_put(reply);
 fail_return:
 	/*
 	 * Early-exit path for expected concurrent-teardown races
-- 
2.53.0

