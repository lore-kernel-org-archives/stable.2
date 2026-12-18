Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596763;
	b=Pd4J4mmcufFUyycZsi3BJSC0GjqdoW+O3RjQUg+plxiQBiUAOMLItS2SH930fuNfa9mC
	 BR74u/DAMr29M8lL7SocbSxYiHC6FWQ1sb65ABytsImJGgyXxd+Jox8O7HqUJj8P5WN/b
	 El2cpBzD2TD1/GTtMAo9KnV5nj6oyshUGhG9Z6W88mEvUyTQkEfllcSKkgEvHrfN3gC03
	 Ds67hB97K8kXeB8m+1eg+wir/vl3Sb87xf84OuKgIRK5BrAFDekm0uR/hj1tTwxbsivml
	 1x8suVACO9aldbfrb25bdjPW+pFFrIX8dijjfivStDQpChI5r5z/Iou/zkcPIHcLaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
	b=bz8TCkWAfY8CDqpCSz/OrHtDS+0hHQDIekBnaQ/424vO8BO4mk5asVUsU9AtKaNIbdxc
	 Wc5QbUj6FFDqCaMUu/QXVv6IjAIpuK+AGMiDGlCjLJgpj2uDkgdOZOBDCew5UHyATGhcW
	 dETyooJNLAnz1AAAU77Ja93/IsyY94JLMHrD9/UaiTHsnx0OKYtEeZ6K/BI0DfpHNSllQ
	 NgI9p6QDPpGO/wecLvDfUDL4SbPoBkjy9crsv4ko+osR3DfrPXoP1mQXcAJ0OgfifNEo8
	 4bNEMge77AvpQNmYMuUNbQ2MteYerMxmFsE0cKBGmvN5/2IJ5YodUa6XEyaYfEo2ufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43571606AF53
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43571606AF53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so16913555e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=L+OMiiByTlKH3ZtmZNNu+L/QTiAELXVIDas34fAeDgInqMRMMcfLm/nsyxf71tThYK
         sOAgEOU0ydFRlKXjz5an5XTLuXCwGBvb3f7PA825zz9FuQbw7H8aFbEfw2d0iQBfHwQ9
         wNlx/iMwnQVo3uqR+JJ/Q5po9pZ+hFJ/br8dJEDh7naOjVMMgBHB1sIx4f3NJ1bcH8Hj
         USy749EZbRcwtFHlo6rOqZPfYZk4Lf77mhe8DKr4QIB2ZyK8ptT5nurwkaVA8YgEanjy
         ZOgFqaYiXUrk69tG4qHjqvpHV/Z2EAAbxQDomPlDQX1mk/5p8Ezb7bjQs9YxDOzyX5Wm
         bhDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=srhUGP9bx6TZleuD1NmuljO8NhMAB8mUPpsHY7acu+6L2RFpCNvq9KsAXwfWZP+Hdt
         Vv/AvOWOKf0GgQ7pkMQ8BQXv1Whmrv+AjUn06tZWaewtkRXQu3wLas8vLZ3n1MDNYMLN
         p8HYOPR7KFJiyoymDicXn2NDzuSiEVHnmB06tTsiDZ8siXNyRJGm+D+k6Sat46olzre0
         4V1k/COGNQEWsFxxfzvXGLgn5xz64ixkiSVCRn6KzzkwCK4AHOmK9LnjmDR2XcFG/vta
         1xDx8tpFHQNCr7r7KQsH5ufN549Q/4jyuFwFzluu2cnSh/UdUN3U0E7wZRBJba9bWPL2
         IyOw==
X-Forwarded-Encrypted: i=1; AL+hErEtaBvD1aXfWMsgxAYYOtpKBosfilLVlDOpiiP5eN4UWfBSmE3zuG1Fb/GjTgiYgnpJboS16Hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUCz4Wk4IrMb8MRJd/Oyrm/tr0NywvZsJUUAoWNpQP2OAYlMGa
	FmGE+QZGlXNkz1Izel0nWfQZ/c3FiTeFtYQB55kdnPaLBe6n+JpRIVy79BNk/D1BarU=
X-Gm-Gg: AZFdTZeUxRXXxjTzVmogKXbmmqlg9Zlpha6ROPR5TG/sOdAwDwfNAbTjqSArzrSi0/Z
	3rThq/1iBwKtU0G3KfB6z8NZCQM9S8/uVuPBnqmTTtpA7kkgjbBCz7VlzBsy6Jl4P0TrH+hDP4f
	eFobCrz5KyEMH1AKCagwxEsF+TNLH4TwR5Lo7KFbIe0c9kwxg96Z69xgYswEekGZbVoiTV7v2Bu
	dRy+i5Y1zevrvcE1TiKjnswZKhlfehb2G2av6TNWl8VZiFUjOcxisBKA6u81OuQLKt8U11V1fRV
	82NVaXfEK6cxjNw9k9jjgv72tstq22kBwCUgMlogKKxTkpmwDuh2P9YGfHSeh3Iul0Ni4sV2aj6
	eMxIAx3Dx89Znselsn0ZJksc5VwFBitFeH4iddB05gTV6a9DZi8+ODV52ksHvU7SingcTf2P62D
	FcOk8+Ih6wV2+H906hly1HAKlT0zu8cRMZzm064gNbtBMvyovfmopc4jWVVUY2NT5KH7GO3RsLF
	sXB0GMf2k/o92tsaanRNIOid0nLbA8w6jhxK0DkfojcHXkTFTD+HVdWjDebFRoOFpXqPNBwLNNw
	jK+UDQ0czA4MiXfRlYffH+jhof7PEiDMMbyS2+uYX+h7lbGlU79Z+T3LtVI2+p8zdlNDVFjaFGX
	LS+hkKB+e8WbHb05R1LNOg+Aa+WGNH2PTA4Ajh50RJNGjISI0oDU=
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bd9e0b4076mr99766745e9.11.1797596761633;
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 40/51] ceph: don't wait for closing sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:14 +0100
Message-ID: <20261218122526.3429257-41-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c49e5bec33a9..e1a606fca949 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7098,11 +7098,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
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
-- 
2.53.0

