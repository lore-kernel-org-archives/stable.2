Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526833;
	b=YTLo/0wSPX43RMwKN17AbH7hW7KG6pj/XTY0qa9sj9S5L1M9osEOZmWI1/xnR077zfrD
	 +HOSQGJ36E0sX+RTu/qIWlqC1Ssz9TW8MDOWybn2sU2AFR1EIFJuPe6jmIvl9mN1mEz7j
	 7PRD5W8YVLBIctrht03veL+pCt5IJSpP7i3Y4XW0Xj9b54F4UbWRtE571y4jTn6f0cMmV
	 0YPyRyNIQcbiK1DfWEjm2yAcnYLlSUArQU0xcdh2cgIggERmc6r8nH3Xe/qBmN7rXQzpi
	 3Umc/X9bywiFk6YuOuQ6MtwlZ4MX3y9chMGOvuxtT/SI3DyN95e56nF7vBVF8cT1uuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
	b=QwLNcVu5H2+SBZhhMeVn/k5QiF6lPfJF0FlvHIO8WThVOHCoSNFoSh1MkrwEME34ns04
	 0GfrrvioxqTrybf9BVJxTsIJrwvaz5omY2RPzToNKKbZWAnNll29Mq/gi8EsXXrcywBbg
	 JpkmXhWhzLWIX8IwADuiv6yf86Q9oB1Spo+Bq86/qFyUyUpdadJdJauuvh1SA+tDbWvLk
	 h/6+HYONy8fGThd9xG7VRXOn7X7NKrtR4B9DA3cR3OJ8MB6h+hSDzrc988/9O0iZSxuth
	 B8q9SwhA8zKTpz/Lj3q9VMB0wcbwTpAEY1IM6MFiV47BAC9Mtsx89PQIOU44Ahn2DsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BF8606F92B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BF8606F92B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EHWyLc4f
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso747803f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526831; x=1798131631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=EHWyLc4fhv7LnkYGZHswiD5DknhLlA2TaIKWrdKsHHOgAehF/W8lXWosbsOXzYaomb
         2p/e65TkLZuBKt0lZKXKZbOx0Kq42RaKkq3GjuEYlSwAVkwwSKpIXuRC4UWV+Ft38G0c
         6x5Ma49YRwvgBmftwCn2pM4rdg5t4f78xwmxiSHwylyoK3hIUaBpqUtira9OMS42FGLz
         T7ccUVeDpWb2ejp9p/CIXyNaaGcdC6mNHu2Uwt+PCyEUZN+loQpyyoJDlKYD+zQixeZu
         4BIgyQgpmJ27NOWR/Y0fPoNVuiiHLyfg8FmDXM4iOycyJceGdZ/020Flih5USmBtMLcJ
         y+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526831; x=1798131631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QP72zWyHug1l8a/PD3GNPzo+MBjdK7hWN/Y3Sejv4uY=;
        b=rvezKl5+jfkq2bLUi/p/LI6h99OsYX2zfoK55fz/urZrkl1EbmaQvOTpsW9qY5eSxN
         lVuZaeqbNv2SiUxMx7UiCZuT7d/D9kNdX8L9j8O9pgciW1uSz/OPcj/QtyQu+qwRDTWY
         XpFcYooUwZvwKKVyZc2FK4b1pwKjW9aMn7i88/Hqfm3E2Pz/6Byccy0Rv3ruR4n3Wjfm
         nz3Iv77mvNhA1ibO8wFB+zx88SRf92fpaRdXHWjKDgi7ipBLmxkSe9P8GFFsS4bDNhLf
         ofYcmepnBNGUk1PjoZFEyjTCZTscU32tN5QdQV4nO50DbsLOdrOQ5mHC/F+0h6rgMxOt
         LXQA==
X-Forwarded-Encrypted: i=1; AL+hErHMzslcFVTd1bFFjv7wRxiRuQQeR/29mWka2dZd9X5fa/jYtuwik4sRRZADVStRz4GsVxx+fDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjfEkkclM8jEJBSjV7GYBbWSFfJh/Nyx8VHPfRWpsoziqEbZor
	WrukUbRhfHUSCXBPyyiNzw7GBAknKdrRRTkqi0GSb9w/Eteoex9v++LYEw1qSlcroy4=
X-Gm-Gg: AZFdTZc4ecw4NJ/2KOZDyjczs1+vBrMqDN/xqd+Hlek7lxUOz9XhfTt2G4lGnNriebr
	bE0gJR0ywJOveGimEYZASE62JnFGOsq6qPIlE1WPLv00KoC+tSmtRqzfHPMoQSEUki3IvZCtni2
	BsZPg7s72OcNsrrhnGQijfwjdNj1hW5h7cUMedYISOFUCI2708c6ccOeMMb2GwBej/knM+i1Q67
	+Jq9telmOv9Oog5WAZiUqHDzfGTF7jVobAgLgUbZrlZ6l+Ouzdk2XFhaB6CuUu6jFiLlI/iVURS
	2G2C2VaQqBYqoCSyFttpFfbRXt4NBE2o+nweBSLnWE/r1dOtItkNSe1ErxLDtI3qQOu56el5Cha
	OuCx8TYZo0PHB1V8NOuc3Ckof2oCcGHdhBYJ7zTSGwVtP+FS6H+3aVWxhdQzkQWqdSdi6r70aSf
	Ybx8wvU6hzY7Zzww+tuwl2k9Jt06fjPXssMrpquV/c8FxX6qfsSEfTIjd6mS/YQoKwi3loOyEaQ
	idcECeC8JZiRpBpGWHS2eCF9Y3PAVmBSDlnyBJRJZ2YK9WYFxsTbUNAZJqpYJahNXsD41SUfpfC
	V3oBB75vq472/POtKOEGhsQSnCnnqmNdIon0NV/YH9xCaJT0oFNgcBRrTik0lS/s7OyVE+NqKyS
	nJfAFRrxPYz/vSq0/r0b94POQN7lXT53Zl99waL8eb/obqmp5IYk=
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr4561078f8f.25.1797526830915;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 33/43] ceph: don't reopen the connection of an unregistered session
Date: Thu, 17 Dec 2026 17:59:45 +0100
Message-ID: <20261217165956.2732454-34-max.kellermann@ionos.com>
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
index 10bcc614f86c..3af299939841 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5515,10 +5515,23 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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
@@ -5641,6 +5654,12 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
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

