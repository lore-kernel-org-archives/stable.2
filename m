Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596764;
	b=LUXqcBNGh1Oxr/48nuvMtWsnP3AAPURY5m/jlrMPMlIsbxhrs0e7OfzhuSqBeBqM/0Nz
	 lrXL/kkeuTBu29RynySrniJhU7ac4w4Bt36k2z9jkqbkTuJVNNrsX0qMo7Ha+hHPzPK3D
	 1qjDeC28duWkomDhvkawG/6ULHXylN8ZATw/WzDcyXR9quASkhDwyBjTUSb1GcCZUcJGw
	 7VW1sjjPzxtmlUt9C5PEa/J6dab4XMS8SPSRP0fa/AtQ/Zlpuasd9739QDYsuwSyR33/8
	 6Tp6OH7gl+5eiF6F5lTzwYbjBULkke7TyxJy0JMQFCYaRAOmyL+NVWXlYu4b5mkC7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
	b=qRc9bpgrcNn6DVW3P4+yFloHaCh3Y67q0BGDvD9ihEDewuFbN2jImZJCG2+cYNjWoUdl
	 38aq1K6wNqtdEbB8gqzu4hyRWe9PJC1rF0MQCOBS//ZGaOMdN1BYatUzeN0GIsLkl3II5
	 LwiJYdlZy4USTH2gtQW9OL6dY+ElIcMr/HxSs8roJfFcUee2uS07sV78tFz5/9VMavy2m
	 Lg8rH/D67xewKeEjQI/j9EP2t7T03noO8uWOg1vwxrlX455iiIgGd9j0uUQAMLS4fEZkd
	 6pQmE4JKvh7GMjsBVUApBscqTISYerRbFPq3ESzKEJfLpRz+UmM+29Nw6k17OwZSQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82177606AF6D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82177606AF6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MP+kvXZS
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18023735e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596763; x=1798201563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=MP+kvXZS9OJxkg6hrVd9DHW1IZY5L2FBzLetXnQPGoLUhgBDHo8w5YXEHUx4XbqtBB
         VmR8OUCN0mlCO8utJlABbEcNV9lluchhCGwV3PL8OIEfosq1hno7i925D22adZ2pdKbZ
         Zml1THFMzBgCX33Wk1UnNt+MzZufq6jLXUbydw+er24NcKQZoVswEG1s2UDGsRrMLjcY
         7VMqFSdWXsAOMnbbjpwpnVie4ZukttL/fm39P9r3CueEZVyONvbVtvO2dZ3ZaFzy6DAW
         Azfhf2To+RXvdXRHme98m2VLiezCm8Z4bTPsXGtqdgLWatT1xJkKs0Or53OoIWv75Xur
         Lqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596763; x=1798201563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UhEbgJt3Be2EiSTWn5/S8FQ1WDhbmEgbXNtwaqvDeFE=;
        b=fGmQzLg6o1tpZBbssxLziaFp3l3xQ3iLplSTx/7r2YohTmzejD2N2wdZqVp0J/riNN
         MQh2Y/oQaw0/4UAHnJmzyI++UXl/OCVo021L+Xq9DFnt9pbnBGkuardZfuDGocpxVBiG
         9yzi6S89OMYrZf31t+fleXWimJtT01g2B517Rg3KJj4x9kxRmTiQy/aNhLJjhtU/Rq/S
         QP630Wd8isKaRaGkdtNI40YOm8XHox/3sSN869t+1kieh/iIDvcC7Ij6/K5IrTJO5lQT
         WLEGodJf3YgZhbSeUEAkkCwjh3n4nOE1dKUkNDEDm5CCE3dIMXZpCvG3Eo6uNdqOgECm
         80gA==
X-Forwarded-Encrypted: i=1; AL+hErHiyA1EHNchxtgSjcKDPju4/xtrkH07vdFslPANvfO+zxrQnZNjzEAD1CtPLqN8aFmuT797maI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxzgfaQSdqjIozr0R5hNTcvWXxKDlytmLY77yPpcf+KsWOZe/3
	Ze1LIy2Pxdl9eQiTmH3vhq6DHwgWoadUUJnI0QkUdDDKVdz+ih0H7l0jieFyUaXSMZ4=
X-Gm-Gg: AZFdTZdTmmH8TYjsci6EB9ZhIYiuUmbRkzPx7hBSO0zbAjzXTgZnHn8UpWpCyPUsl+v
	SVN5XH/aPo3b2rEeThsSdhInniteY63Hb/dMdPRqnCTcLHSxPislc1/TUmJNcrd67PtmY6Gk+PV
	rXzMD4OqGcFcexsJXn5aIFKkxb8TnW0uXJPnjAMy1sVepfAhso932DhZt/jvTjx0bVDzlyDLEuw
	58qmAArj5qTFz7H15A84tLd2O3Ov45HeiId1TB3nBgqnkRBlReWN6OTRNsUgoXwCb7xu/lREI3B
	ZR1BBDcdxbM48bjMkPpePxMG+EY1+2DRziAs3e33hMP2T8wGMfUWqCZoGffcdHz6oR62/Dp88zI
	p4/Usm03epHMU0U2jU2bNHU0mC3Zx3kqvaSBjPtDQHNElflDZfXhWYj7fisxJYrqVpGwmo6vyiI
	uI78KXSvpIHutBDGFlIP/5prvzXzSa/+1UkaWMOzZFE6MF4eAwiWuuyvHx697xro5sNWkINkKXr
	k4v0NE++vhIQKmFZR3iq3vEYTweZunvlvMPFCoVyzKZa8iSwlKBHGHuzILaoqp3Qzpi3UY+Orj1
	YEjcy+yhxPG1j/vxWoAble5lFEYYXKVNTvbMzQcPfZjnzzr1M1aBPwf+i89n1cONzJypgGHsx4M
	q1XiNe7+d+qDHxF/v+G1tWReBko/P/mdGgJxDfzouNHKww8nTSP4=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32704225e9.9.1797596762958;
        Fri, 18 Dec 2026 04:26:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.02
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
Subject: [PATCH v5 42/51] ceph: don't reconnect sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:16 +0100
Message-ID: <20261218122526.3429257-43-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

The same applies after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN and leaves registered
sessions in CLOSING.  Check for both states, also in mds_peer_reset().

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 88fef3436ab3..3113b5409e56 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5498,10 +5498,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5542,7 +5543,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -7471,7 +7473,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

