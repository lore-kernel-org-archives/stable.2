Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=YZsvuqxH0L7pCCE22+0Y4Is7QJ+FvMi5oMy1Jgz8HcBd7gVr2rQrgBwmW00huFvtyHdY
	 RFwGDtxZIAur5bd760+EbDp/XZdVdxZFaGJfun2IM6Yqz81j4glCTHmqZ3QX62siCoVsm
	 nBqHCOlTYBv/dl4WGrlP1ZmzN9WsSBr969O6BHxadSTsyFovoME4FSexSoAOK6+qZQnxA
	 kOxb6pXcSmktcf4OKKhNwrAlyXWm9AeecpUhgtiZ9185IaeHEYRrF9iXFIWJ2LOsrLPFA
	 MOGJt31M0whwQysGTJxTBFdash0bbm77Jcj8/zodeLVRWqMTD3DT2bDH5EuZt9i1BLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
	b=Gg8a+S3/3EPGYJUlXnnal5JM/rSGQzGusXRzu6pWHXFSkPSog8v36R9K8jTjHpNwNy5j
	 ZRsxg10QuEFu+7k5c77Bpn7mNbXyKOhYKpTYos1AXmX92CEbLOi3E34mrFEs9NQQ7SP4s
	 lZ8cKhwNbh97q2dZuFkKUDn57QcRN5ZlOm4kzZGhXd+S778RVH+SRCtGdyxxuFTuBSl7f
	 VIAo1NwQK1tTVCCpMsUSmokT8SWv0WD0NkmcaKAr7uCMZu/8mfG1QZWyQwMNBo1hKTKqW
	 NmTk6aTCM9t5dvQexGWyJi6BOAdnuGWwEjinrg35vnpjseT3tb3kUrUmREw5QayzOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671A7606CE55
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671A7606CE55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec721089f9so614116f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=h7Td3YI30QYBwxGseWqAtoegYRGMxU+t8YIJ6VvFIdODE1p2LgUI3sPwxIqt3qdsdi
         u099seN8X4aO4Z1o98+oO61ndVYK8cLEzU2uV9cueXF3hCFRBRxGNEo8SfW2mjZckEk/
         Xe8ckSW5vdM2lysj/SMUQ5voX2ysGLsaM2lUdZuJ5cHSERIQIIjeYB5v7+w8XaNHUNvM
         L/zz0MYAOKtX0ijvQeHZEltj9S6JtXwHS7YhgUrFJwGdTkLjWIMr+40i1hTO4kgFR5El
         7eqgQEtlfuWyN3koS4vpOmcxhedR58TGDmJZGbzp9+pykqy/fymnLaafstlhRk9vLq+8
         Ih3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=N8z53xRzRKw1lZ3cXeeC3FMoDjoX0SHu/N7BvKUBnruNZDGrELCIiwd1L/C/kc3g2Z
         wqKHF3GnKU1Et69EPSh8HJhTIiWybzoDx0lvgU2CodtBeEnTWZaFNc1XMSGbr+ZMMgo+
         yosdfnmkz3jklYUrojS4VgQq5DdIpTT9jVpI42DlwOPvvAJ0ebD0Szmw/zCSC1yvZmBv
         4pfLYnDQ36VoYDz9ReuLYGWE+ddbi+jGxyDToiz25jVkrME4LAI396Fx3BDDKiCwzL8t
         mh6kdkmZEItdq8f6otzljwC4YXtHtn8QXECeTM7LdluefEeO2MgcqzzEctBP7Nax8h/c
         XAVA==
X-Forwarded-Encrypted: i=1; AL+hErEg+pYlV9vvftfxHyGqOUKIOCb7eZYnMugRDyKwLArgxAiKVm4QBTPemoXcrg4M1t3DeiwEhoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN4vt+pFVUn/AyyFNCmY3386yGjxI7VXCxUiXkhRdRywieh27g
	V61tGCYIXKBER3FQL9lMar4snTbNt6s3ICqEGiqdIQBbxpMwZTDomIzeHOgQAIgufMA=
X-Gm-Gg: AZFdTZc/Uc5mK2g1yYN0CPGv9l7rIfAlbTacFm8yaJUkGzleQqk9Gd3ZmIuc9A+bpEw
	JTqGiNIISF7K5J2GUX5WgJCTXPXtNvKb5Ci1FrXzHDj2PaewP6Vun33/EW7HPd8gvayrTwOMqrg
	fQ03TbiEoT+Pifyin5nw8JyVh/ZD8tQ5JovSQEeifT75ZSlv/bHEMkgn7FXrnPkJ4YGPOUTAouQ
	XtHrCRtw9tVM846I+/io3r1Q99xBoeZZHTBzuTvzU2OGwZUOWm5OCvWPPAhwOpZNuYcYOJhZd8G
	wreS+f5q/UOJdSot5dYrtxPUa6mDR49FQApJKyc4BYpE7qL3oXxLdgo2x4Yq8TwexgWIJ+jtUhW
	94d1kSu722awcstzROPP6D5f9Q7CoCZW7M21E/jgCpIOW3OC+/zlTgmrNCvyb9yFunpAnqTUHRm
	5+5XH99Xe2zwcqOpDEDdmMgEkqugy8dGWq5RJJrh5teYEkrhatX7LcYqSP4Tu2DGuuv/pfaFait
	EjSU5MVZ3t/qqMjW8L/7MClWVOzI/i7jVyqSDdilXzsXG42YMmPRnha5VbmECCXM9yX8choM4fh
	59WzCbogeBDtexAYqSTLuRUshnjZWLPegwDTz8BZaqN5fmjME6blG3fAn/bvNcBIpuHy2Zg40rs
	+ws3gSVADJuKPqbfJa4KJhLHD3+YfqX/OLnABS06uY3q115ENZCY=
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr8745813f8f.10.1797526815664;
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 15/43] ceph: don't export caps when the client is fenced
Date: Thu, 17 Dec 2026 17:59:27 +0100
Message-ID: <20261217165956.2732454-16-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..50d22b4f22ae 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4476,6 +4476,17 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static bool ceph_caps_torn_down(struct ceph_mds_client *mdsc)
+{
+	int state = READ_ONCE(mdsc->fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4592,7 +4603,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_caps_torn_down(mdsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_caps_torn_down(mdsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
-- 
2.53.0

