Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839584;
	b=mL0uSkHcNzGF3AmK5tZyoTUhiV8qawfTT9GEspjDwovPS/PHISvEGW+c8en5/eTszfao
	 iVj1AsHjM8iT6W8TNPJ2O0lwZNHHVpv+3Eq2A6BtPrBkYODXPq7mO69ecdU3j5ZNHmm/u
	 oLLzj8rvWy4M5LQojFg7CGS4f/+Hbf+bzoo5fV96mRULL4JsLNioswp5sJskZpl/NcYud
	 y4v8J4mFjc2kcIcoW9rnwBkKUc/dRKh1X/7uArmChN8f+988ntYE9Nt9q6gBbdL9vhWBc
	 f0Fx679RiLZ/vw6AgaQwX+242m8JDvUuXZZnCxij52uRqkssqzDIUkoJmGiWwjuK35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
	b=W2Pe9mkYcV+hkIDszDEHTXh6GU3VKMaKzgiAqMmc31eGoUgewosmc6tAmnHH9yyk9l97
	 pbZyKm9Svavyg/Bq/Cpjbh0PyMn/KKXXdB/GQdyFA65lKCG7PZ7XjgqI9oEFzdbYoeAEY
	 8+rzh5aLWAJRrSl7INGsq/sm/e+P0nfGqhgr3OnvjSzgwlZbM2/tch/mI9bjLK0oE+IaB
	 3YJvhYYGTH+wM28DQercvr24gKMCdjMrgW4Tq/VqvL6zr1dFb9w6lAUKWSZJO6SlI+LuO
	 1tCIHUeLLzGCMpGzK/h3r9cz7ZPPZA04vT3EXlRE3DQedSr/ArHxO8kPTTwAM26WOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356296073DE3
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356296073DE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A1xZLR8+
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso917442f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=A1xZLR8+ed9vzvDUnkKRfF+w3ih7SUShP7IvQTI9apaKsAHytOd0OaYPWTIc6kMFeS
         Hs4Z1drNctNYUJ8Xwa86F6R30JXKyhaqPkWO8z0kSkVit8yZZdU9mZZYGPSzv6hHpCY6
         5ouC/OF2WrroftHfoL8nCkYaiAtDkBFPeX6WZuVy/wFoGVL39/UhlHQ/zJbsfdUnwsg+
         699PU7rs9dn5CW73Aaw2ZOt5XyvD/QtsgiXJ4vejBB/IltsQrEwGsuxxCjVlVW+sQpH1
         0oKG7sKGgcxDluYy2y+KLaFh1EP8VdOy+pRSPnBagSBGmcyHzaJTrZzw8aZuJ6WLs7jy
         GZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYewANSOImo8vKr/5ExSCS1nFBtxJEo7zliM3r3s7Yg=;
        b=s5UGsNV07Z1QofbOsUIgO9KzbCQfJJSUGu9LHCk8rONDGzsYnZSLY/9PjL3vHXDdtw
         VkKMlpfblfb3E5amAwj48prGck12HJHhTZ/cxjAWg/S9x5H9iJgjSiDZHbXLwsdDqGkD
         Bu0WlHi9V8+RPs0VmntTyEDeKMY49JGgP3XlGeK9h0aMY1vKx6K/ROcS0HunPyCK9g1t
         9OFXncvwywXH5eQw6LRAV89pPZDisS+Ezw6Tqt759Mid5hEc4txpzTdh/38JiRG4kXVN
         NnTMTFLmMJFS0KrMNo1u/bT2vi/NHYGYNUG8ibPGHwTVL//bBxht7lW3/Eaohvenwe1l
         oaDg==
X-Forwarded-Encrypted: i=1; AL+hErHHi9FVI7BhZcPfwhznZ+rOMiONoGqENzHgeFkGtEUOWyc20tXNkBvvG+h25NrhLhMHFt3yfpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEREGTjXhpjZ7HFVdZaT7GfZqtpwXxhdr+8tiM1sPHZ8tA/LqsI
	AHcVNWf+hMRV0tWayjW0ZFrQ1Vp5KVoiUtfqx5s748PfW0I/6MSR42PS6koyPOa9BMU=
X-Gm-Gg: AZFdTZcxrs+lWv/HOlRIANFJ8Begchtw3aIw7g8g4TnghtWKhe8M+ofPTD6LRElBF9n
	4P3y8AXLNzPba0sp7bqzffOWnJSH1Etl488UBveQLnokxHJcR1+HzAC8sQqDIuIOv3FbAThWTEW
	WckPKybKq7qnsXIoFIehubHAakNXvqLWpMJcjCUQZjuOXj5Qo3zv5LDS36CgxLK0YrYF/OjMw5J
	Q1Yj2p0f9mQW+JEQU1tWPXPDYSyntrX/VPSxBwLczYa6Y0sEtMgTVchbjGMW40YTPoRZSgNJ+ck
	wcKiKSIS8vV5oC1FN3U/MG8IXP11M4mh2MOl6/gb3Xg74lqcbxWxy1HDCcF9q+zGA6XiOlIrmEF
	JpHfylWdll6HSICO3++m126Cw2tKQwR0mv5RiX/hC3ypQ4N30hbCID4d2OpJFiyp3slF+qBt57o
	k4vOH+ubtBDWUtNmgN/EJbvQJ1K/PWTBSmncwbFW1Y4+l6wqZdjQFzivEttyGmjq5V4V7892oHf
	gDYetdughqrVSocyA1glHA02opMw0F2YHoTp2pLQnmZBA1rMrAHg5dnAoHQYLPqUja6v11MCl4i
	IAqDYOVvlJI9JGkPrdbAxSCKwmwUnKL1E3KpC84iH/IfMha/Z2MPbgR82y+eiE4aPcke8y1lVdr
	5ASHdaQt3kv0aCgn3ai/1kdJSVuPeyEwvRXwaLjehr3f/GMc84A==
X-Received: by 2002:a05:6000:4d1:b0:4ef:b417:8a8f with SMTP id ffacd0b85a97d-4efb4179cb1mr4318024f8f.56.1797839582614;
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:02 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 52/64] ceph: don't wait for closing sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:57 +0100
Message-ID: <20261221075220.308494-53-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.  Wake a waiter when
the client gets fenced, e.g. a failed mount.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- wake a waiter when the client gets fenced
---
 fs/ceph/mds_client.c | 8 ++++++--
 fs/ceph/snap.c       | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 021b5b39d2e1..03e4750e481e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7129,11 +7129,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..5e406da276d3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -930,6 +930,8 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	 * fixed in the MDS side.
 	 */
 	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
 	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
 	if (ret)
 		pr_err_client(cl, "failed to blocklist %s: %d\n",
-- 
2.53.0

