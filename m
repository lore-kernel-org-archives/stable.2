Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596767;
	b=tCjPpnWS1OzFBkpY529YwlU7/LMKNFUi7xKJv9kA4eNUn0CXjTJLe1jmu5NGs7/R+Isg
	 IdHzkNWHOZZWsQINo6OaCBWwtwlF1qqP+8e4a0x+XoC0Sm7TzTE+N61uCJ8GDnWsQH87e
	 SaQ05TzDde/DnLQVG47dwHaPGkVF3l4Xdc8h56RfokXzotl5jRIUjIk4a7fqdlfMkhMVE
	 b/rqzGnCfO6xf3wqa+jsmQ7NcWRsgz8JeKkO3cg9O++PXq9ViucLRRFbBP/g/U8gcz/gJ
	 CdsTNXnpUNG+YDzj8DFb1zyapssrej/knxQ+/ctE2ChJUFJcwKvIrYx91kmyuqDlUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=z+wTAbAtQg9m4FPWlu4NurFiDGIikf6WR9kbOqS2FxIuKol9SYF6RJEPDAXjoC2KNZgP
	 p6VM1ODHLNEsbgJoemBi1AExG2X4kjTl7s+iUV3RZ3rGV83WPW8uvuDGZ6BjuKRMQT0n7
	 sydIpU70MHAl6FI22hwsNY/4lCtwgVdw4sa49s3InpBfnAJLYRC+MuPcj7Q0hTVDYK9L+
	 q1ijhGV1UZGsvcK8B5iGxYgCTjzIaUhfqHQtdxAskMWu7L7+yS2QG3f16PalwYw2qClcx
	 lEOS+2suIFRxe2OaqeoShf/LiOWNYut2Z7cWxf0bxWD87k+zO8XLviA+38wGvL5RlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C890560727C3
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C890560727C3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17570445e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596765; x=1798201565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=A+cCT9tdeQgDmhZElEAlxkn6CBmdfO1sv7b4X8cdKDYeYkdjI3ZPtlQUutRw6cAgC3
         nJmkEH00aVGXIyNc6spvRCEV9KcbCO73brr8ZhmknbWn8kFk54KgPSgneO9wXLSoRW+c
         6pbxSzcxP9plivkmpXLnYMUOv1H82AqFR8yf3zb8yEl3QyiN12/YE9D1dFNwUVQ7L6jj
         BiPCNF0LSrqZbZ4BL9f6iXjWObfimk1R5nua8rV8UI6WXSc/1emG8oveTS4j9QEJgWaf
         QMdAkd92xsUcUiFWyUOBoKZUZvVQTGRvgE0aY/2eez0nE1ORCsfETr7mXZwbA52JZqRQ
         3Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596765; x=1798201565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=usAmJs/8jXXmkzIKTkNOfuFG6xVdV5def49X4xnqm8OiVgS7IPPaWqyu81ObVMKS0g
         tuefJ8fExi/w/fX+j/G3lNMCBF3n2DHh19XZvhBqyBwsXAnxMEdbUR0cHxaMp/DG1078
         1jA3893BO/SOvpmYJztAizTh6JEloXkQvY73UWNTgoVQJo7UZhv6GxjmrVrikT4lTC5l
         lD06M1q7tInl0/E8UCCInZ1Xs/mwZS8MD/lwSnasasxkhw+mcqBhYh/8fzgL6FdYJim8
         3g9l/E4869VMtlMz0eOTnc5rm5U+WXtwSo5OAK2pZpxVp8VcUp7kPMJDoEi3zPCy3BbI
         1fHg==
X-Forwarded-Encrypted: i=1; AL+hErH3sR+ZZ8c+c43CSC9X40eqfJLoBJtXajjcPpUbWoPy1vLhiREkB/OWpi+relyTUJPsgri/xEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxzjUMfL2GXmf+4sN1fGXxa77xb+6PmMXi/nj5nnYAScR7HJCs
	NwRdwPWDs4SO03tW0xhTkQ+7yKKSfL/7buLtxaWuVqdiTzaETdosh2Ur9bYsYPsAM/8=
X-Gm-Gg: AZFdTZcFPdHGxicdGTHegEdl66Mnm3e3IU750CKyUTqyTqVDVjxiH3L+7xyQWvky/tb
	AIYvJyVcDrf63sDuz5Fi9uPxXHdCYbnlZvPSOBQl4Nzs5k8xmNXExRNXEoy6ruySXRpdxYSY2oH
	gbNfSl+AXGXkIl+6A2sW+7FURc7LqUrYKiTec4FJClrXe3XKT/pKiubK+u5/XLUXnV2WwvaI3hs
	wW3nuRJ8Zx4XkdRKEDMARqmfrjPpIDlbtNe0l+DvOZYUzIZyv7o7xReHDdJRNtRK8MoGicdTmyE
	JEC17l7qQg+my5F6B4RtbEu/sDN/X5Bhtl54Y7D9uiaHa6yM8Wy3mWp7546HaygxzgvwvfzAG2t
	F4JjIqo0fxyLr84Uo0Unoa6vwEXUYj6uAz5atkMrSx1lnEcrdx5+FkSNxCd29zliBJ/J+i+7mHr
	mfogDLWauYbxvveNdPOdZKK4AJzHnMvFGlx095J6kSqZN/S5AXI6d9BPVxXwdv4vyzgyNdTSp7p
	9RVnPkeKRETI11wEKRgg9hzKWRfhF66cO1aqCDeDIcyhsIa5u1CbpNt+78unjxXTC4Ffm00vLcJ
	q0AiGwOfVT/3+cehCAf7SEL2mHde9iXpyeNPnZD2dkFDX8CtaGGOTabHflFojYFVC+I1Uzco5Qv
	YTxwm9zyQHC02hLZzNs540EKulqoZpbAXdCidehGHnxvwqcvYJyA=
X-Received: by 2002:a05:600c:8b63:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bda5f6814amr31463085e9.29.1797596765118;
        Fri, 18 Dec 2026 04:26:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 45/51] ceph: move the snap client fencing into a helper
Date: Fri, 18 Dec 2026 13:25:19 +0100
Message-ID: <20261218122526.3429257-46-max.kellermann@ionos.com>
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

