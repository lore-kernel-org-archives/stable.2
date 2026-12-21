Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=3DzSWBOYvkeJwBPNmp6jP0xEY1Sq5rLhRkvEDJXUzMvdVzrYe/YqsgFYXyL6VMP37K6z
	 MXKGJ1Nw/g34yg3PCEdDNZaniInOo/zVbHsg3ghqcwR0Gj5eBirMgWORS4jRhYGO0pOFA
	 YPwfafdMBzCIVur4yz8jNbicI7xFPmSO7xdUpkL8GpSAxMGugOzavDPnjEyb6ZgE6otpP
	 pdJ6sEORK5RGSTvSkoRtDnVc8DuGgroKmJzt92M97xAyh35hDHc+L1dV94U2B8Cqf/GIS
	 P0sD6WcNurbCvQ6FHFweB+KcmOXT/4oD1PlvkSQtUx3PchW/zRMOFAl9Z50la+nENrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
	b=tjHj3K+T0eHXnQN8RSEw3FBtsNPfa/qywWcgp9fhPmIKmAkkaBdYUMCMSI0nUzpneerm
	 s7Kro/RgdZO3wOHWkaHttLeVb5wvIbmQ+yjalF4qwW1nNC9fWY9lQliAvNXGYKtarIR62
	 WytGGOMko2iH6h+PAcyECTTEWR25Ql98kqLNJ/NKAYbtQJittaCK0FCJxsJrVY8FbTH/q
	 OVrGaDug+O5BhJ2cI8mziqyn+VWQGlPqneOZOJNfwZnaKNDbcEMLse338Z+mYeilpaijH
	 GDG+uePRS5FKz2DK0Gvkn1iYlYDSQjmE/l2snrnPVRaDOabCmtUOwGoCyNXWi9DnlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92183606B41F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92183606B41F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso608562f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839584; x=1798444384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=d54+H5UkUNOyjE+E6p7t+YxubIyQDzqpJ7IQwtWNXMuwQK19cVC0jIaVRrjHwBrS0H
         1HgeazAw2V7oQYpGH+btwgW/j17LVMfhGft40jOS3W1EXkzG9k8ArVQ8OI0Gs7Nhp6DK
         /xj/+9EoBH4Osv8wfZ8IOb0NjgmSodjK+5WVG7CbbV40Pk8h70X+QYqjHOldcj1p0g0o
         yEQPNe81rGN1aSvaWs9hBLuM2IJ07iAB1MAn7aqKReoy9aNXMdy3NMGSsSR+QzsTRUmB
         yCUSTfpqFwH58H9Kn0ERBA5SQIs9PGXqOZ2Py8+xR1ebpvHr4kulAm1r4Payea1N85yU
         2V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839584; x=1798444384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=GYjTy/krW2OqiQzmp9iSlGKrEnpBIpDG2d1t2A32lA1q1yzvjf8eQ3Fe/ufGZHeG49
         GZRMznWLcZ3GP/GqhwyeWd1HscEw95C2t9FVVYjtJEw6EbkVzg8cdfMw8RkHY0HauPBy
         zr1KqK+O4ea9OJ3DUH04VxdVqcaUDNhNG7f+B5ME5eWyOB01r+FW/ZEtLV3MwXgobhSB
         MCWRQ8uTPlDNm1h49CxArs7P2RQiFBwWhmwnCgGZ/5RexDFTvoAR1198p2hF/lkqDEGc
         VxkFGynVd8t6gHtUdL65w4W2plfXQQSlEJcaEgP7hlP2I3AmZp88cYLoaDcdC6TT18wS
         GyiQ==
X-Forwarded-Encrypted: i=1; AL+hErGpSEuzJmLyaHpR3HXBPpM+yoON4ZfJ525YP/pRZV0VB9tYiSLKp5+agxqQjYtkaVzyN5m8G2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVjI91pTwhTMLwCVOO/aTw4z6DxtnnFFdGnz8srPeGOHe/TBMT
	R4WhnpR5yyIrVYmwcvoW8+tOfPuA9bNPJn1dLuYgdafcfLb+1nNPeqKuO/h5Cch1oYTSjMghe1Z
	ao63X21c=
X-Gm-Gg: AZFdTZeR+CwcTqgZFQuBBeR+lKzHXNg7fkINENgp6VoPa3tzbgrMtEEl36JqGi/1rSp
	UCZ31tNczGy5wWAgG7q/bYBbnFFQ2EGJMVJP9sMntXrYTWeTDZInh+2uu9O9FHvQOGbikboivwS
	ttCOD18Z6oKzkTuny1gvklXk9U7RKiDEmfkCP4fdx3q3CYjd0bj+DWlwkHbfuGXIPQSqWtONbti
	oygkKsPyUnIODCSFDxvztrmUQ8pTDBtaG89P15NiIjUfsPaYtGln759IYX5joJzqgberdmiHrVL
	ZYQKS5tT72kPvU5F7Y06gFBneP/aXZ/nVLdvcyA9H0EBbsRqurhEUUhCUSQahyCYJTNp6+xKFz9
	Pk7wu+9+t1JL+dioMNAznIui5cH+Q0RTOT4wXxL3YWGGfr5t1Qu3MtdImYuClPKPodA37XGUZPw
	lYTBe+G1UX9K1RGv2n9bFANiZWwhdZZ2p5wVffwWSgipd2kU4yUstKKA3Bw/6M8t+sFaMYepW2Q
	yHkALRnKC6dcoy2vmGbntBBZHicRqFQwjWAASVCyYhWBmJlWwUIZuW/qHbXvzUaw+/JcNOCzunt
	Ij7emYp1YGQgQwjVqe009T2b/7mhpS2m0D7k8KQEfx6FcvHNQzh1xc+oBELHk1ANAtzr3sDrMNV
	Bvj+PG+qEsGf8h5fDipTjV+fBMICqn9E98uIamkhiEeE2+31HKu4epl3q06l9H9JNhXtWBjU=
X-Received: by 2002:a05:600c:4e0d:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdb7308528mr83106945e9.5.1797839583971;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 54/64] ceph: don't reconnect sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:59 +0100
Message-ID: <20261221075220.308494-55-max.kellermann@ionos.com>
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

send_mds_reconnect() reopens the sessions of restarting MDS ranks even
if the client is fenced and ceph_mdsc_close_sessions() is tearing them
down, or after a forced unmount left them in CLOSING.

Skip the reconnect in both states, also when they are entered before
the connection is reopened; afterwards, the teardown closes the
connection when it unregisters the session.  Check for both states in
mds_peer_reset() as well, and don't let check_new_map() warn about a
skipped reconnect.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- don't let check_new_map() warn about a skipped reconnect

v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03df4ec4f409..dc87f1d2a925 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5528,10 +5528,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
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
@@ -5572,7 +5573,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -6285,7 +6287,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			clear_bit(i, targets);
 			rc = send_mds_reconnect(mdsc, s);
-			if (rc)
+			/* -ENOENT: skipped, e.g. because of fencing */
+			if (rc && rc != -ENOENT)
 				pr_warn_client(cl,
 					       "mds%d reconnect failed: %d\n",
 					       i, rc);
@@ -6356,7 +6359,7 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 		doutc(cl, "send reconnect to export target mds.%d\n", i);
 		mutex_unlock(&mdsc->mutex);
 		err = send_mds_reconnect(mdsc, s);
-		if (err)
+		if (err && err != -ENOENT)
 			pr_warn_client(cl,
 				       "mds%d export target reconnect failed: %d\n",
 				       i, err);
@@ -7502,7 +7505,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

