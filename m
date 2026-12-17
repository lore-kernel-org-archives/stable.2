Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=1c4fHDYaxWu56Ar9rRSGWz0IG+C/1hXpB1Jr10VCJSfdxbylLX3Zn/PNMGG5ddP/XCJV
	 8N37ryBSP80Me3ZNrVt70omTfs4l594gUkD19xFZbrU/H4glzgGrF1zeynbDw2EZ/VHZh
	 WZ3zqgb1R0UnIqENUaK0c0evTFnHi/LgKvo17fSC0NOxjyawgfA+l5wcatIYnzV0djgIv
	 hVuuvpldBWZkgp5FjLkURnxJKsUmifbdMJ3Yb7zjxAfDjJSpsb/FrZOBFlCWL8GuJcrbw
	 6p779VsZkDA54BcAXuGqwM3PjbzNM3WG0I527EioJgbWoDybtn4OB1EwmMdSQppOAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=WtoRwyUsPCKSq+dEhhb1y4RHwxQGoYJ3LavZpxWahTI/xaB7enh+9gC95nxBs81L+o3J
	 JVx8Z0o/v23ExJXd83+PX/EZPmvfJbqCU5650q0azAbAsp+a+/hiTSy0x3GBbVYdb87aM
	 4eYBM/aBA5fK9q6ZjU6KkOfdGVDJWzkHIzC+XSfpfRqMim2ME6Y1Gr0Rm3waw+11ixlHa
	 JOUUqY3etGnIimZMMx+wJ2gCV6iOgnnRtSiSzYuzqlaglEG8TzaTVCUZx/xBCVLMGAil9
	 FOhkowcAaD0aKZCXFDle+7pM/GOkD/dvxzl0mWXJh5Aaqb65oJRpWZd5KX3elt2SKSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27D360A2601
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27D360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10034545e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=ZVSM1nUWpyTh02nUupA3jAPGOdNwOWVmB774R6pIXjglJHWWvv8OziAFCi+n+llz6d
         JfxXSUEXfa1e03KMOKvL7fcLBK22Bo4cUwj3Bhl8a6h1QsnCMV22FaNdSD/QMXENdZih
         7rRMZgMFPhIbCqhsgARgX+zd/r4RO6NnBkIL17WNmZIFtGNddzelDxrwbJ32EGYx4zcx
         olU95cFBysTGinS4q0A6AtEvH5cfPFdONXOCPwBRL8sz5x4/5W/p0lIv4ZB9RucOzO76
         SZzH2bd/jsJrKEFCFqGu/+jkG7Or3YIetyxV4/sosbUI6sdlQsmiI6vworuTQLaaSqw6
         Vxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=aiq50BbatF4t8vs12a809FGFWseHI1ir9OLFb4ev0YcKAZYx+2vksHOOLKnj6dBbJv
         +dLVJyUaIkUHueP1bIjDXG3EFK/T7SKR41ctr0I48fL6cYq8U3pTHL1yVXFs9RbSQT3W
         n4PzPYumPi12c9FExCCKNL0W8L9DcXlalEioPJWizkBTektaoKwXrjzGmmJoRCwZyoKt
         1pt5l+KwTw6SrTFzdbry1gxsG8897R36vicpGYcZGDWruj5ejYg1xdMI9ftmr/eM2bUf
         zDOjv2ex5dynuudsBQKKQPatr1xotQAL2YpIJP1+wNBw8djtbuEQUywNbA/+DfR7As3X
         ldeg==
X-Forwarded-Encrypted: i=1; AL+hErF3t0MIfYsjsMXG0bhRKCojjyfn8GCo1dr4Lp5apnf5hfLy1n0BHx9wA1ZAcUM951HznoCQQiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ddRYMUDKkRLtv9aY4MNatLCEVIiCc1qyq+0QXSA3anqkDe74
	sqxPdNOCqceU1rSzPq2X/Pkrdc4n4vb69GM0Yr6X9Dqnan/MnaD5BTJdahLhlHjDEn0=
X-Gm-Gg: AZFdTZcjL1aQRL2HbROjc0WLOYTMjd31W/7aJ33gJAjvrZKDOqmvec6Zvcj5+ljvqxE
	YkTt0gIlkUiWYZC15tkq7crM1XPoB4NdKqzjKEev13HW+x8uteIGoL4ztT5LrAuph2tU5LI3flY
	j4RCwa2fe3kBwmIuipnvPd4pCf5XuCHm0JDCi/XtNf5fccAHgaTbdmXglDUfI0Kb9bdQ5XYmyu+
	3sD6MD6H4PVvNQ2Uq3HqCcHv1/jQbWG7QaTEtrqKamxyeP3ZxGraMt1b4/jbNOhgFWT7jZt1c8/
	e4D2Is0j3cQHlZFv65RNRQT0Nc+LwdO9/JBoRfraVhe5QDsaREUdlAT8TDg/BRG2PK6A/Vy/pOi
	FepKl/vx+mg+b/4BgeghNF91Q5FCgoCk+yTBwvxs4Ze1q8qaTXwJjZCfRckkVo6D68bwtoQP21m
	ko0Hbs27zuBig2Dq6CMs4FO66t560gRWHsJhrpmOp7Zra7LKJ+SsROTsnu2MC3bvkvzXHSAqV3c
	yLXJUMfIQiUEi/D3J11vI5ehRDPgcx/0vJbvOR5dbltw7qjXSUoMJf7JgNUxiGPvPMWUnSDfRv9
	jYU29Ka/E9CEfUuzKUwdo7SbpNPvXBNVOoWYsE7r9qCgwfnPLMIMzkXb4cf5NYdTr/8BmAOvBKq
	qNyK0HW8gxYA2q5qRNW87Jshvwo057A4XCi9d
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9e0b49f5mr41350565e9.15.1797526806943;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 04/43] ceph: don't link the unsafe target of an unregistered request
Date: Thu, 17 Dec 2026 17:59:16 +0100
Message-ID: <20261217165956.2732454-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 63cfdc9a9846..49df651408d8 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1376,8 +1376,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4376,10 +4375,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

