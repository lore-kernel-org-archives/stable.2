Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246369;
	b=hFzZhvtYNDNCj/E2hAt5XuYQQlKRBPusiRVNfBBnJaF94j+5VqEBqFINyR2oBiYBPSDv
	 ObjXBK3Xp379VVNYEF7EEnEQTI2h9HuaPwDXEGFc0y6qvC1cwV+CSI6B7CONORtfXzTX+
	 onCAuL5BivqQl81gLPMf36akzv94D71q3B3ZKjFMuwqPKhCjh0q5BqcgAh1M8ZHQLLW9s
	 2WpNRwPAVIzo4qhK3k1kRa6VPeC8nhG7zUVNlwG6k6YuinthtH6vTxfGaztrPjvYpAn0e
	 MB9gvqj5CkOwoF2YA9dE+h95TcuwFS9C7kNJ/J6zY24AUYiMeWAQHsQOo5NGfkZ2rDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
	b=T1j1faJ/a9t4FEbRSLyoLWwvXLR7vqgOtvgRNcq6AM2Je4B/FZxCRb1w7ZtsLaX6ctF/
	 0Xnn6WKDWAGmY8kPWiAa0BG6sFxwdFzoKxL4ysPw1t94gmpWvAXFBr0qRSh/isZhadNkr
	 Egd+XjIGVkwzuErZHxacMLp+bfE/Se7gdT6geWfvrowWDK1oP8Wi0vuxqn0YsaDSRJP+d
	 l/Xq/tFT54TTUCIpD81Xnztv772Izs89S8lV1VyITf7JXsWpbqYg5dO/CwPGxQuihmhil
	 Nx+ayvBnI9g5wlX1gHVcu5dvqFpxqFjPVRALc61xwe+QcurSp2vb+Qzvnwzw3SElX7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861C1606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so27379995e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246367; x=1797851167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=dugyDiBCdeHnBIV7gAjJQtHUtnDd1/zj0dAp7nNLJBEmvWnEWyLilwlP8teYGuUSTF
         7aW9eLkZVTrbS7SJOtsPwyb3vl+uYuvQPGBfSwx/1ye+XBE/f6syd+W40zCFB2ybz1/G
         69md5MwTrSBWYIGxye/xbgJpfpW4RJGrnFirpXKCC2lVOpYrlUP7T47VGPASuDyWIk1E
         JrQO6Rc1QKMIpKisct+dlOur5cwrCBSxFGbcl3kOnV+vtJHLkOwRXkOAPlvsbR4Ob6Q8
         UdfMHbzxbX6ZR6z/AxgTCikSctwZwTZwwe7FLKvnSoDk3JDPCcUcoHYhXsUXeh8Djvpr
         Eqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246367; x=1797851167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=ctS3IzqV6/4vTQxG2byzXsm+DtLiAOm5MLxl6bLvGvrqLoVI+tP8bU4pfp7Hn4nZQ4
         sYfzEiEEgKkFN5rHhCijIEzFWrkgX+wGvCkqQGGU9/w9xLCuVk1o9Raz+Y89A/7dtOAN
         vmGrn+yCFP7xZi4IJN/AYXX7FYXs52HR6Eb1W4XqBQv/1tgiKkNEdI4QsEgh9y5MzwV5
         c64BcFZ4nA2hfqTxdA/FnGJwVowBXC7kqUrEc5Ey14aikDRI3lGt2qHJ/ZMur7RKUi28
         PH4AOlVAq+FvD9EWOukYwl8GyJrXdBx5GCe9ykZcVaxm7ILyXKC9Me7D3lEvOP8kQDJG
         JK/A==
X-Forwarded-Encrypted: i=1; AL+hErEyWx0N71DDbPeWjISvspHjtrQpuKv7AYJGaytzc5GWrn3+kC3K6jdNTni6qLl2fb0JNITyM7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z95YPgUUvQQC4jtuHSKqQsCukLonmZDMqk+aaWHgk/x5Frzozem
	GFvzZ0E69pE4dhACRWaSb6cOmYNcvL+RZz53NT1Go1PCHdr8ourFO1auRDbBSgyoRk8=
X-Gm-Gg: AZFdTZfYjeK+f5swH/sAFzFwadVLnr6kSsvr8URyJMNbv9RM0wmXnyF4foizXmOS4l0
	4KNDBeTT1qLjOuNaDac2ScaQJYPPnnHaUJeZIX2nrY9jPFlRFRyRkP9W/QEMUJQ+wu/7I2IgAM1
	jrVewM1giSqDXUyIeW3IE9cXL8deDXAjdGqt5382x+1bhCq1wSk3MiNZERiP8dq0QBxh0ANzqg/
	Ss8O7F/0aRmmnwUs/36ps0egi3hQdFE4xeNPMK4ZI1v6nGpD8u8e9MFQ2ImYINUpi7XLrg5RzWC
	FBma40RD1IAcZENJoSfrGg9dW3V9p5CgQiWnLBm0IdczPs3mJnVq7iESlOoAFycu8f/REgUflel
	jbFV8xotArATit4ekUb7lyRe45oKnI79OFZKS4evZ8FzUcQkmvthDyTOELXedzWD6nwqLdF1pVz
	07xB5MOEtSyfZWfZYCv4FwREYWd1MDMYldkj/4sa/nf9P4I7vRp+d2rFbn+wkJAMwNGuJ9n4XAy
	Op5Jvj77tyNFOJjC5DsmOU7kQt0onSmYTzitDBP7+CWDrxxrSFsfx+/bDaTyCIhszfLhTKyKrxn
	7Ikt/g3j0t7UgY3+OkEa4U/yQdIVE4Q3uGXRs+JB7/12C0EhwH+vlRE0thqkDgDq9vz5yszlZ9C
	VPC1ECvpPbywvpw8iGYzD6IK5Mu8hrg==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr96723795e9.11.1797246366738;
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] ceph: move the snap client fencing into a helper
Date: Mon, 14 Dec 2026 12:05:58 +0100
Message-ID: <20261214110600.3744103-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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
index 895968ab6a1f..0f905331dd16 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -769,6 +769,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
+	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
+	     client->monc.auth->global_id, __func__,
+	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+	     ret ? "" : " was blocklisted, ",
+	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -787,11 +814,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -910,28 +935,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
-	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
-	     client->monc.auth->global_id, __func__,
-	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-	     ret ? "" : " was blocklisted, ",
-	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

