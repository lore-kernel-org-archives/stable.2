Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526835;
	b=rKWoyesrs305gVtRcbDOkBfUnkWGFWqu2iC9XeK8WgpktxpcuMKLzGh0JJrAOHh6svq7
	 lldkMNVwRno70uDnnnL+4qjFIuiKMNP7lGPnbsTASXQbTcCEN8tbf5EvbXz1B+fm4RiHF
	 MFznHRLLENpSepzd3wvT5sCQo2skcLxn2141TEVjZCB3aSwnWBD9QWKNOWwVM+e0VHdSa
	 yQjLneWzic+1X9PErY8iH3uIBlsb7mkyrGioDQD5XlbgDhGA6DiJ2zxEqYHdv2w1RdxLw
	 kmuvxhDqkiOzPe467t1FLnauzC7AqcHVuM7dTy0a/ARv4Q7aGGDVTdPShJtyVWLa7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=P75JmWsPFvkk+HAr9HvPRgSAtla8/d0U/EZfYq2xp0fXIxUKDzYBZPvhE+Rd5q+dWeqh
	 ZXEcU4hw8o89PVSO16buH3pprZcMnQYLOL8wC350wy/6CiefcWXpPs/jS1u0q2d1sx+zU
	 mNS8WHwubgDOHoUdUJdpL45Tchgyt4kfqx19MoNNvDVND4UM33vm/9IeUC/3N2IwHQ8V2
	 ZEImhmyiTttsJdgv2L31nrkKKpzR/9hdnRAfw//B8kc3U8tVwOwhEbQrYybhFP1Axwp6P
	 nDsPYrsmqK+Q7hD4fmbA1iNEJYQYnvZoCkl7EuhXYIr1P7wppWO+NHHSAstgC/3v7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Tr5G/+xv";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3455F606AA14
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3455F606AA14
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Tr5G/+xv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so820318f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=Tr5G/+xvKD8ZPUeLc1dGBt5W0GyZOqTEyJSgigYnXdbAy/1UtmnN0nlhKnbla0uLy/
         5MS4e6m8mBskZU/Wt0wG7NoUcMhnm7J9G0QoR0Zry/ftBkDXLLdLtZqXs1g9jbk2cLuP
         pp+gqk8dmJ+iQtIgUWOO1I62CwNeTI2N0xZKjNvZHupfEEEMSN3LZ1yFinvoTtDFenRw
         pxoDFyeT+Vdg+r1+0UQNWYMjWeCQGr3sloG7OW7c+SsHj5tgzow6cViGK5KQv0yAnOM5
         Fcze47Pa//bdrvPrlQJ36Mt4utWzNe3jv//UCFMObNIkRnDc+bdX7JmbGlujow3CWWhO
         B+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526834; x=1798131634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=pf743S2DydndiBzoSFeYUpfGQqSJVyUsE6eUVNVbgKeydo5nUYyma8K08ijqeOB7V4
         E+CifrSJLa9g+1U/1NHEcRRD4CdwqGyuAOpBiulw5XUEuByWsrCXC/XGfhSijE2VZH9v
         bktHQKvfZQTTj4qWRjsn25LrSacObrWLdYzLhDKwmmc3m34/nysBaqppjFqkKh5+uK63
         cDVkD4t1GUmxPzUenx2ap0f5HeJ06YUHsU8b8V86GjsJwFxXKITafHPUVm8g5QjP/cjw
         PPaf6yzP7VF8lPovKRzAAv1rRh84VzMb7SWguan+h1NZ7jusgIqI/m3vpVJRE9uSzsh6
         ZtRA==
X-Forwarded-Encrypted: i=1; AL+hErGgQHuOn7GReyK7fzgWc9X096TfIgLgH2EOnbr1eDrXdMdXKI9+ob+nxEMn8k1M/9DwmqK/vlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ZeIb4RwkS6PilAo0ybYp/1yZZ19hVExMa0apQHgUckBUXzko
	HdPYq4eNZUVt9P6ilW/7s6pnf1gFupnRI2OTSwMLu2O/VUAgHhSgfd1aSfev9IebF80=
X-Gm-Gg: AZFdTZdoxGtbYzWC7ohtexpSFTbQIQQ27xsMwQZ8al99TbE3TBtCjXDtBteO6XzKo/R
	8z+Lnmp/Vc9gN8VmnXOtrApGf//gJxighVjhgYjyHPDyDPD583w/d3N7ybWswE0yEtOPmZtrva9
	fDEFvJuZiSEA1g+6ItyON0DO9GFjmqBgzhdlHnIg6VJhp6lnOyoUQyIEFR8RFcQqCKypmK6JNWa
	lNJnLzFrIhnvQeIbw1CmLmKiqltS/mPciwK+GZnwLptsI1js8d8zVrfg0fSagRBrLm5gGdgtGrH
	KAsvzFtNxYiqBqRroJuucNcYaCKZq9kZ/7tlTfepc9JyPYqYG9/bcp5rrFFNdolyr3tTXUL17Ve
	nr4UvLIat6ogQFZwKEjBwMjl5lCWYA8/3jZfPMLA6RUKNonJLg60D0NHadB/9+rx6ZDJks9QO0W
	A217FyzZGOFpLhH9OlpFJcY7d87U7ZtTGl+YbDSDJrE7sSCvuemLp3fMjMYYwFaIfv4WFIa+7+w
	v8rG8w17xrhrZ31jxk3W1ypbxATy/Gh5wlKfAVZkhoAyFXvIe1QywmPYduVqNP5X06oz5HtAPPw
	bdXh6No4qZHqCCn4mMzivCKAz2N/OdDFoD72vZCzcTpBjhTjr/sS6z9jMg7flolpE2eKuOKETUR
	djn3rHlwpdAGHBB4+Sz0FevM5QbbwQm+SB4GZ7rzGNLJchCaNdBDyWikWgHz7O65PDitA8sQt
X-Received: by 2002:a05:6000:178b:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ec1e238511mr4710001f8f.34.1797526833521;
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 37/43] ceph: move the snap client fencing into a helper
Date: Thu, 17 Dec 2026 17:59:49 +0100
Message-ID: <20261217165956.2732454-38-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index f11f7443d25a..6821f7983013 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
@@ -802,11 +829,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -925,28 +950,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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

