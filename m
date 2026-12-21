Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839589;
	b=pGuBGxQTKjGuxhX2yvoOneHR0Dr5D1u0x0RQEs9gnmcn2+BVjD60nmvRTDKWBP6BG5BQ
	 eiPpnKxDOlyG55K951eGVI74wIN+Tl1ih2FIOwy3XaL3FQ/AVP+7ovaCrXW55QGl/6vDn
	 tPzo+3e4agkad/QHqZMuHFnZEXYcEIiZcyMfUVMD7oNKk+cYvXcU4P8SOUQntwezhfi1q
	 jfR7uY4B3XLMlNDOiQImoyKL9b48acLS26miSqfKpTjHwjra+CMzf1ro7OTvTKkCGiGj1
	 aPUbMTdtzWYvYltawL3TFyYV2OwCNrmsq4w8ELcrD/thGxaZjEpEY1fDM8XdCQImOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
	b=4daKFNOWLP3Rc2cvbeg7ljYq1mUg0yQiTO9ougURape+ZL/+6QDuyHAUmEDTg7R1A1y1
	 X6RIA1vrF+Fklg+BOHYPUQcY9OcLApZLN9VBggh2pZfOIoeRXXbEUTM2ES8Tb53a+uJVd
	 OvuWsS4667VdcCqHAPulXanIliutEosyPjuawT+/rFBB+hurY+Nj2zlSXGlOGORz+UEWe
	 gpI2G6NRpEsw49NpVsc6BZa+5qfwKtlY79o6SBodgcSmZvvwVBmUqViYEdf6XGUgCtN3w
	 iM+anZHN+CD0oS8PRCVauhZZAXB0dxxU1QXKbGBe0XQ1lYck5dcqIriOA+FkPXFcynQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC8C60752FD
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC8C60752FD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458404f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839587; x=1798444387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=TyVzHiUl//T3BjE72sWh/bkb8HoVpwU1M6ItJjnCKZp+sSNowzzvM1WxJ4PwDEGgA+
         kn53TucDPNxJdF2mlBQOsB6lpxGJZs6+2VuAx3j9IwVUR9scfr3/s1TwNnArk9okRjNn
         XKPV6dF6R+Qqf0xLwEE1ocBIQ8ETOxaxapH9HAUQYYm7DwvMlmkn0F0upd47F78QieCH
         /QYxQrOSxg/YEcfxPFs6AvkAD8gBkAmW9md4WT6z0Pir85SgUooyivqE1c2D08YGQyg1
         PcZShUl0P+tlXm1+y1p5w7b4V2XJHFICv2w29Rg/BkfS2km47nKCDL1sjDTPqdeU3kdD
         hNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839587; x=1798444387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=yWpMU6TsGrHOy2Jm2th/kPnxdCvqbUYYhlon2qjVrSWSOTW0mRvNtzQaFJILjWFYLQ
         tYl4vvWG2gZCrKX4mCzXP+1ynpt8mFlkisMgTO87go6GJDkugj9NCUNOKj1WdcnXYyQc
         WBNMHn8QJevWnXZJgZJ4e2O6Ks5KWBL7fBq4yMx4F9OQIA9cGjlTd0PVFq33K4N/pjKI
         3jHmpSwVG9P48MqbA+Uz/joFV0A1ZGZZZN333WqhM9GQ1goFFwfKeDDx8Od1e6hGlSse
         cZZ/J6XHP1X0d1UZ9oKyZcwECakWI1rUtIB3Ek5aHdVw9R+Dkk7tO2ccakdQx8Afzl54
         MTRA==
X-Forwarded-Encrypted: i=1; AL+hErF3c43dFRQDSupJNQTUhSCP+0pW/48fXV6txb4F9vAYikOJcZ0/0IbQZTBTB4+5nG47rh4QBjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmnvHKAPfY9Ugxix1XyVVJd8JMdnn/yVgFnS7AfM39GOxEG99v
	YWd4e0LmxkwiBxqwYv6WuoImmg9k2lvsZPOleaBRjTjCqQ72B7x/C/y+z/qixuDpZg0=
X-Gm-Gg: AZFdTZfI9vm7maq3ESPjZ8Z7k8QYKGhJP6OyrdcQ8RXqoNlD2yICcsE4K8mQVZC2B6v
	/YO6IywVI3TUhFEqQiOKoI5p2o63Kt7sACDRF0OmDJhWsGgBdVMu9ZGMUcz3BGfaVX3TYqPVS45
	9wfXZMKdE4TRDwaqzCrhP7e7g7wQYSNklOQHK+bXnwy1MV3iy3aoYHK5EdLzJoL0lJYjgmf84WE
	UiViLmBkSkJM4B+YAAS1NJzm9ZhpLvIUwH26QGfya1H/tpv7NZ9ZOmgnmODFMkkYrnRakCYmZRi
	CL0+CeFYvrB39QPrir8pmySr8ykwSpf7In5TMRoL5Kj0US7aOMWj0zxezH6HSD+kKRFM8tW2+WM
	4sLDgguLN6vwqTwsGcbCatvUfpc2r+H0W1pUkdS9c2dFWujm5cszZa+TL4lNtEDHFEU1EKEtGnm
	BRqEjx9EAaW9FFHP9R+3SkkxCL2QBZn54xmpkpesfedwd8PXJ2aztfvYUd/vxIiLq1R16n0ujXZ
	PaEzKCJVhrCaHEVUuIT1yrBLrZXuZkzfpDpCF7HM8C82jyEkPDD9P1f68fwn6L8TQjWZOppyPzs
	Wl4kkEMDBI1ZdSHJ/AxMnGwNaID5mKjZLMratcYic/aZQDQn7obV3Y5erm7VbMc4ISkm8mT3ClV
	ONUagBir2Tr43MJyFwZr1A8iWlaT40F88rNh77jaFfEh16M3mHg==
X-Received: by 2002:a5d:6a49:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4eee294eea5mr7571019f8f.48.1797839586795;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 58/64] ceph: move the snap client fencing into a helper
Date: Mon, 21 Dec 2026 08:52:03 +0100
Message-ID: <20261221075220.308494-59-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 56 +++++++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 138455a5e7be..cfe501010ebf 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,35 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -802,11 +831,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -925,30 +952,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	/* see done_closing_sessions() */
-	wake_up_all(&mdsc->session_close_wq);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

