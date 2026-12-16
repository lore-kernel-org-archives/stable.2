Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=Zh+Xws5eWmaQqGU4w+keCB1EVggMLOGGIycW9xgfA18hnuefBlMMMQuMMejaVZW6hXNQ
	 kXOsSiTrbLvNR3xjSPoPXxlSNmnOtHallJbqti8vDixKK56gHrZTm+ry7IBXWtN9OKKWO
	 B/3gq3LjlkRXmRQNBJ7Facn/RBCEwCCQKkD8uvLx0d/salBpgMiGs7F7eHVYoJBFHmTh5
	 PfUCgDFB5BgyFRbJEqKI4z3YMI5Q4e/CQiQS+Cb3V/20qbum2FnGQU4gF09tKY8MRhk+i
	 XSM2sjDKclZLHMohWu43YQoc3n0hOCitprRKBFHHKf3o47uvlebh0jZPQcDU1w+SlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
	b=vQ0xxjB9Xjjhm9OLCrFp7LJUIcI/1v4P0pOPtGD90F8KFpeQS3rE9W2UOp2xvUdzPgWN
	 NeroxALmomyqHrD6nAjf7pqF/G/OfwfswbqkAagFHRah66uvr+4BBEaPCjdaoFBb/GUjN
	 seEXs98nb1FX8il86z020Cfd9AybEqoXM8D+kbaUTGt2+WnWbBbGxVM8Wtr0UaQjk+3lM
	 /LzFp9cgIyCQIDIKYey1uzueq1iyRc/sStunUA91jphT9MYYxzryaUqfr4doYkIsrnTeL
	 E0BkGGx6ionIP4OqE8+vKGgEm/0AlvTyevsXdmEBE5W1op4T3VPw41HPtEac/OmW65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819A0606A681
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819A0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so2470215e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=YTvito7ZufM1dW0Vw7FeQYifHtp4yuUxLvfZzL2KUBcWPmFtl0DTKEvekK8KC1UcKc
         faI6Qr090hwSGwaf9BR00clf8+orCKBAbOtln891nojap9UkVrqf9WAu2clx9yPN8Op/
         thE0pwFt07gJB/nZRwjSBJYRXsEdo1TnJUDXPw2PWoA+LbOvg6u7f5NhWc2xXe/fLgZp
         j3/fnhRr9viforGv2/YwB/tZa1P/gXoEZpq9VEgsP0x8BFjOtdhg0FaoCDUuk2PIt77L
         pXHvEtDU+2wVNQdWjnLEz7l4AOtLwM5ChyZB6wYZlc7CuK79G54oYCmHRgVd7KBRNr8k
         fBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=NVHKIDwfQ/k0NOIV9Z79rsXHElnX5jayqLQnL1Bsu8L9ylkvennQC9Ai6NJ29CM9bh
         YsHqAAa0KB5Qqd/dY8OCuBojZ2ndGJEGk3+09sUXMvWC7JfKxlwsUN2C8sBEqIBrbjrt
         7Z/1BJauRDSNE/OTaUE9sMX8rWQagzq2sX1CsOLFR3lUNdb3VbObPnBIAPokZaCJtFP2
         rIw5loVEp66Mj7+ykzoJQ7PlcCVxx15qQkoXAxQI4QDPCG/dnykxghTguyPn9/Pm5aAe
         MCp3cji1qnROdxtZ37Ii6HJxc1NFrHXm8bSLDvrsgobmK6t/4yc185Byi0kzNZIsmheC
         GvTQ==
X-Forwarded-Encrypted: i=1; AL+hErHW6YzKrdkHED53ik10KeG+rzJmYBbhB6ttM/dwuHuvekygUmALJkQWVsMvyXOyLyoY6wClmpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2AS9YlyGxfwPSQK6BjOCxBvud5o0+RSvat0WU80lYJp/8moKH
	JD0YDjhIMtFEo0wFE+u4dHAR38BNHSIK2G9DlNBBm/J8Lx2eD3YwOagWpLXqjgJOTcA=
X-Gm-Gg: AZFdTZfsN5Rs7ewtcBvY9xk9GOxl6faSH1yiM7zY/Ly2gHKCGkS7+Zr7l5jeIDU6BEN
	h4cd6NtcH+E3pxTEDJuq/Nc2Bal14wTlk/yFJPfl5/eTor4wiHLaFbbBe4Z48zkkIzyOvsxoNER
	zRzEFoqD5MiDwyHtT4rD04UsNIB8VqRXEl+/aj9hadAQQQdwez7Hqd/d6oQWApg9J0Q78WIJA2E
	WEAcIOeNjEYBOG9By2t6dLpIIaSGcxiC7WZbm81SjtidimBqo0cTe5w8+ESFsuBvdCFqAF4uXlf
	oOWOIe9gPCgPTFWvfU+Hfs8zHRC7d6Hq8jb79anx87DTitqZiFYVAS3qZVCRevl4w+cD22dvvT+
	Zu5t7t0UsXxEjcuKPx4BBGwfIk9YakPy9x/FwBOSPbGF6XnDuTM6vo47vDEbnlSTJtD4LQEQsvW
	uWZm9ukiY82adfWhrxpgI/bnWfzPF7yu2NfRNGuLN8/pKGEwNw9Ur61fzs4LZKlKi2wdheFF0BG
	DC1A4uuF/UX/VyP1YwOIQRTSgtHxW1hvBbzVwLkihcfnnLLYSXCqlfQhIatbRW3CZa2NmweBVNh
	A24QFcukl/QwCy64vK8dRSCNi/OHHuL8kM4qZwaWaBVZ848KqBAMeomSxKl8YhnnACvz4Ko6jwC
	b/QDVNbePoyJF8G3no8jq73g4VrR/Yv4YO3yDOMU7qYPs0ldwkQ==
X-Received: by 2002:a05:600c:6610:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd98fae8b9mr13597235e9.1.1797441155853;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 02/16] ceph: don't link the unsafe target of an unregistered request
Date: Wed, 16 Dec 2026 18:12:10 +0100
Message-ID: <20261216171224.1546604-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index af41d9b2a813..c2c408ba41ea 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1374,8 +1374,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4374,10 +4373,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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

