Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=EwB25y8T3D5e6bWxIOO1GG5/PW+FS1iFen2pkLCNRS/L+Y3njTPHIyPAbABOldc8bptc
	 T+rBrYteUYZkcDLF4GzW+mNmVtppAggQnDHCEB3XlbybARr6xLCRstWrBy8W3x4tOh5PQ
	 ncu0W4FZ2GiqcyuGSJsTZrlgL4h9RGaVkeBoViZRm3jOR9jTOAzVDW3nQvnQo91MOu0VO
	 zaf/52y4BUeWf+ByG4/AInFXfAfunfT8sicudK4zG5zCGOcS3RPS6ZLOsC+8jg03JdQun
	 77WlLdWpFc+jFb8lecyufsSy+AK6I3lHFnpYp0ClxXsvIPUd0Rb5fcLreGvuxSk+y4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
	b=AjL5dsW+K67O4p1UhE5YjDQNWYzmA8CN7louTTI8xiqj8L2/Gi8ZTu8QthTRZq52Ld/H
	 Q8kD9JuUDoGeyb5QrQV40/1gP2JEYRZVXd9RxVfASsLBkkqVM2/xBI5+29gXhxNTITrrr
	 M6Ut0fSht15iVmp9qbxQCTKCYHj4AkIp3v83UyffjOWOi5mK1yD843noZrJoWKvJpnfAl
	 hrf+4hPQqkljqLEt2Dd50jBKIrGCRSp3ZFurwzGEAIDxt8w8p8lN5rhJY7MbXEBotuZuu
	 XvE6xms66LNvs6HDXF/dIblv6J5eg5kONAjB0s1dBODEikgxivJldRSKkd80b+80LMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DF3606AA4B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8DF3606AA4B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ByS2aO7b
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2940553f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839583; x=1798444383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=ByS2aO7b6RiV1a3XuckfMdFzOnm4OXwgdmlJEoJpwTW634NWlc/7gF51sDYpqBrcSP
         RZK3VBn0XibGtqUX6k2ZVKjT0ImoEh0LEsmkpG+7JG62qP6p7JmJHE+x2AB/f9S1Rb3o
         GkhuHk8uwtTc8RZEm7BJNk8cplv83AX8GP1hpZ41y6ZLaU6R3WRIPzDjU/1itZvYoBSg
         AMe+uDLQdQP6mABJHotNq1/QQ3c+Oj/YOsYpPGte+J04NgHPf0BaeAJa3v+h2+zwc1xo
         gUa5DnSQoui4zz4ktkunLM1Rnakbwd6if/Tsd1K7suJQwqB73lszWheknEg06tPhbHtk
         tPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839583; x=1798444383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1woqZU8yxqcSREcklCxABhkHhU+nph2juy15dmHOol8=;
        b=LknondpwwNKfvlNDaSJvtBsKua8yihbCMPJb2fiahHrvPI/xF3pBZqTd8W4R6FLgL8
         or3fCPZHqX+ram6BPF4pxZkjX5PhGv6630LWhJovO1C12K8ZogCqn4rAWpreoUAhOG+J
         1iglg+bpJaMzzIf6/Yf8jeUPVfj8st/RmcH4PgV4mZOwRXeLEkKMTgdKaOoq0tKpxUkj
         h0LSyfH/btcvYksnE6w2P+lbdmsJzet+GwjH1Js2MJ7D0A5ynJGiI7Shn/r6qF5xn4qG
         qz55bR6doqnwwpk9+7i4cyN3yjCLVrIKYltJfUaSh+WOI6p4GgBmBhvKliWVe3jqtCkv
         lNug==
X-Forwarded-Encrypted: i=1; AL+hErHo4RKr13QJulbOzyo1b2Ga79JT6BAZkNXgaXT0eadB1eVZTwnIMhSH2IijWbr7LQ+dCmWBeaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8d4yrP135ofLHzxEn93pZeeMbOPikZCC37KoHja1wkVpThwEk
	fZxrpGUVpfUrZV6BQeY3vQgKAS4gvNv9zwOy7y/gC3gj72k4yaFQdIRZMqBFWzn3uq8=
X-Gm-Gg: AZFdTZe3NoA/TB+zmIPjKe0GH81K5r6+IHiRrFdT1Y0SsUO3jRgmJBRSeC9vDuBzgxR
	QYarAYibEDBg8jFWSrdq2PhkiB9ysVrfgttWowlPWNcFF5fQB0FIdLwkE8Y4EtyemxC0TnxlZ08
	r3L22PE5IAiPKb+E63QlrWgPnLAha6DMF/D6+R7IGpqg2Qv827/pVRerXbk0V2SAUyDb29GQcxw
	+ZdAuTWgKPoxm0t5k3OjwjUO77a9gH8L61C0MXY+Mh8LHBPQJqLFPiiyWs+xDuieBxjmI4M0wOC
	lFymZ9+SCW+Uvps1SOHLvxtgjRLu+ulOGYye8YR8/NdL9nmG04IOGB7ik4BdfLcc+GRUMTYCQxc
	qR1JxjJlk+eL1wvUqUUlNhKCYNsWtQmm/q85TK1HdeOOx4xNQby+lj1GfxWnfLSY79wAVQf/vcd
	F9ybY6YJP8hnLN2uCjNDm8E9pPyQAuE5pdLbZ/3jDHR5Jo3ZyJT2OF/dwWohx9geSbngd/IP9qA
	K1JdJAyu1Ttu09qLk36rbyBs3Y5hiMht8Jc8ChnObFRM06CqvG/9wpH6G5Jd78/BtcDCxkNAzHd
	VZOqFd0NsWgs0eC4aM/1jKi51kAXG/6wMPCyav6xkPxV02Do1q9n4NZLbVaU1qHX+xAjKvbNM+H
	EuH32cWG/jYAu/hmbNPiDuczXcicgB2rRsB3yhSi4ZdWxBxEuLw==
X-Received: by 2002:a05:6000:4206:b0:4e2:720d:e7fd with SMTP id ffacd0b85a97d-4eef7292d3cmr9511881f8f.45.1797839583294;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.02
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
Subject: [PATCH v6 53/64] ceph: don't reopen the connection of an unregistered session
Date: Mon, 21 Dec 2026 08:51:58 +0100
Message-ID: <20261221075220.308494-54-max.kellermann@ionos.com>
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

send_mds_reconnect() checks that the session is registered, but
reopens its connection only later, after dropping mdsc->mutex.  A
teardown such as ceph_mdsc_close_sessions() may unregister the session
and close its connection in between, without s_mutex.  The connection
is then reopened, and its socket callbacks may use the freed session.

Recheck under mdsc->mutex, which __unregister_session() holds while
closing the connection, and reopen it there.  Abort if the session was
unregistered or closed meanwhile, or if the rank is gone from the MDS
map (ceph_mdsmap_get_addr() returns NULL).

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03e4750e481e..03df4ec4f409 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5568,10 +5568,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5694,6 +5707,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

