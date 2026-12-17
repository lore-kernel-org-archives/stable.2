Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526816;
	b=sjZOAcLjaNFOvMCATIDYATW0pxqGfdI44lmvZCxjcTBKlPd9a5oaM7WjgQoTrIEQa5U9
	 cSw9xXuft3dvI6RA6HnCCM3ukzirb4NYyEZ+MR9XNVvFta46X/4cjqQMwqT7cOXh9Fn8K
	 ZO1g/gFNNV8XORiU+WEISqHMAkgjIpHv1x9sfd4S7rHLHiWpY/2Hg/UHflTj1hKSwPb2b
	 7NvajO8RRFw6nbD2ce16lsx6ruMuCgTsnBHLxnbLbeld7IevMbTqDFyfdced0WVkqOhwQ
	 +cwu9KlZBsHu6tc9mZ2x4woH7jrnMoKg+QZoql0hjyrJRM98xther00kdg4VVJhjhpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
	b=T1KkAcHllB/XBbSe2ZcuHBccdo9IZ/GX2tPlZx38ThlTv6LItMJEQKenOxMeIaFH0fLX
	 lx7yqL3P1qc+KrAhURpnc/+P083g5a/WBzFmAlbx0aanjKYEV19ZDbUc0ZxewoFPt0uBK
	 Q0vHOo+dSlYCT5R5Cxg3eKwuSs33pkn+GIMYHvz6Q5/0pYTLZDpudjAIzH59487nHac1S
	 I8oDtRNSNtwsP4zpFGQz4ox9RE+nwc0aI9CwFha+gNGE7Gezqt/V1898MOSVx+buLUB/e
	 TaHINCnMtFOMawaSq/LN6S32JP5PbuGDh92EgS8dHtX5Hgw0Kq+raOTuKPE9uMT8aBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF4B60A6F4F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF4B60A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TEt5rfX+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10451575e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526814; x=1798131614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=TEt5rfX+y2cezIdm/gAXyxBmPMmZlaLRq0ZxPnU9rEmofL0Z452jTCA4Va054J8sNu
         mi0QEwW01CoXNZZZtMM+LYNRrr9lFPb3ZR1IJ1VYjLcnBGXaOrAXrr1hCU20JqdId+kY
         dpUCkV+sdJa3uKgn9FfOssslS6zcNh/IUe54Rm1mJDqffrZH3nb4Rle0Q+Kw9qf5OJpz
         TxJKuRLNFWoxzULjRmHuaOb+RHQXPpwyRPKoyclSAfvWf48Fe6AreVFG2YOaNJkBDpCr
         aNxdKAfFuqu+Xq6Lp2nW51nY7stOU9fjVK5i3emL7dW+cTOo8mCEUJjj64oPYo7A96IE
         d+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526814; x=1798131614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRjQwhZY83HZqc69GKutrYopiw5tLCHxrR0Xgr6+Lak=;
        b=S39C7GY1FF3rJPx5x0/k35G7ubD8CpXtbxHLKzL67M5Gubq6QTTbxoZT9ISiiex2Jd
         QKuCEUm0D6BNCqCG6gyClOEF2rF9sQInZh1teAdyAdcgV/fqze94KTzne2OFNJnOOYU5
         PgCUqTqoAM/nu/KvNJZhNjeRE4FYiZDei3lRxOXv1nTFBcuI/JILgO5brRzqq4A7Ql9/
         cxj+y7pIhn4CIWwUjtwu9pzOV+rPJc2oI5YDPd2tbzs4k1g6oFXzajS0T2JgU3WFmN5t
         2C3NOwNQ/6TiksUyi/8HwAXDu/fi9RYj1+iASRuHdZGMh0mQyfL/dOu6297cbcbPD2th
         jXaQ==
X-Forwarded-Encrypted: i=1; AL+hErHOPv5MVWT+tMvM70cEyfVvkDwcoXkRVnzD/8um47FdfVqnWQ0UCvowLDqOyFD0GTaXipt9ZpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvQRHlgBEAFFpV/DcDSYZlAPs3mDMh1kOYg8NPQ/As2gewUgOL
	lbfxC3VbNsgOyvKNePxP/KfsFFiShMeJ0g5ViulW00IufH+Q0JinBWBIBQ01Ta7prC4=
X-Gm-Gg: AZFdTZeXeloCDjYwkrGjFTwBVKPPEANRv2ZJKE+yKPLwzpCQOGcSIwarvJ+Ru/Qs0Ep
	24PJhz+r7HbNrdzHo8ILKDTUODr+1sNsy6a/1KbOGcahc7k43ybQ+NG1c/I2Q85v24El3F6jI8b
	52SNRd7grUCYGCGsTXOAU4F+WTKnlk6i+P9c5OWb6L1Zbpmz8qTUQwsqZyIUeZd0idn3+ZOn1lI
	wLcfxkSHQLFkQJTHug3uSZL1NAUYsrKBbA0xBuK2bAyKsS9qpa85BhZjTmFjzp1PiQ4bibLIpvc
	ibkdM77VrEP4GQf/iqQgZL4uOJprboi4SGwvmW9h/Sx0y7kvPGKaYRwRAJN7C/EvC9JzBhHOb6Y
	VWBw8JSCSQ2+SwOnVT4ys+NKWqujc6xp9C+NUoAkWZS+KZZnVGgddeyEGL6YReDXPdcFsiQdjVK
	0fQ4+oNZeuSyvyC+GhvYduzTJhQyCSAhfMO9ukRsVl0oVlIw39szz7+6u7CKlr9RLni/oxN0eYx
	DcgI4hpvyP4Q9n5TBGU7Wa+xkLpIkN3prFdQO8f8R58pSUZEU7oRGRhDwcctGjof5OjQHG4/n8C
	ka8vDeM3HMI83LmJxiWu3/RM573oE3T/mZMcJ6lox+e2H12WtK8XXizfHEsEchxtOedrj10RbOM
	MjTjnoW2C7a3W3J2wB9xY4/2+syA56lw84PfaSYpZqJ15cpvpsYw=
X-Received: by 2002:a05:600c:c173:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bd9e0b4a18mr36644375e9.17.1797526813895;
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:13 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 13/43] ceph: drop cap messages of sessions that were torn down
Date: Thu, 17 Dec 2026 17:59:25 +0100
Message-ID: <20261217165956.2732454-14-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered, but
ceph_handle_caps() takes s_mutex only after decoding the message and
looking up the inode.  If ceph_mdsc_close_sessions() tears the session
down in between, it has already removed the session's caps, and e.g.
an IMPORT then adds a new cap to the dead session.  The cap does not
pin the session, which may be freed while the cap still points to it.
The same happens if the session is rejected meanwhile: handle_session()
removes its caps, and ceph_mdsc_force_umount() later unregisters the
rejected session without removing its caps again.

Check under s_mutex that the session is still registered and neither
closed nor rejected, like handle_reply() checks the registration, and
drop the message otherwise.

Fixes: fcff415c9421 ("ceph: handle CEPH_SESSION_REJECT message")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  6 ++++++
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 fs/ceph/mds_client.h |  2 ++
 3 files changed, 27 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..2302cef28c70 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4908,6 +4908,12 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/* the session may have been torn down, closed or rejected */
+	if (!ceph_mdsc_session_alive(mdsc, session)) {
+		doutc(cl, " mds%d session is gone\n", session->s_mds);
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 09af6e8ed0f9..7bd1af393a0e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1099,6 +1099,25 @@ static int __verify_registered_session(struct ceph_mds_client *mdsc,
 	return 0;
 }
 
+/*
+ * Called under s_mutex: whether the session still has its caps.  Its
+ * teardown, CLOSE and REJECT remove them under s_mutex.
+ */
+bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+			     struct ceph_mds_session *s)
+{
+	bool alive;
+
+	lockdep_assert_held(&s->s_mutex);
+
+	mutex_lock(&mdsc->mutex);
+	alive = __verify_registered_session(mdsc, s) == 0 &&
+		s->s_state != CEPH_MDS_SESSION_CLOSED &&
+		s->s_state != CEPH_MDS_SESSION_REJECTED;
+	mutex_unlock(&mdsc->mutex);
+	return alive;
+}
+
 /*
  * create+register a new session for given mds.
  * called under mdsc->mutex.
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..ca2814c29638 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -633,6 +633,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

