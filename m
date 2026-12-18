Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596739;
	b=UBx3DS2nWVIVfTXoRDAecMPYlYs+AA101UyIxQ7WOtl1+mBlIJseMZBWVBjSIFBpSykq
	 5QAE/iFo01B+koXqXhsIZjudEzCt8YLKJOrMmmtLgLQ86CUH6fajUtasKbJFfAO7d9rI2
	 RWhvKN+xRgBpVVknL6dwY+7gkFj1zZjsTM9d9bW5Z7jDfYrRcIvubH3unPxGMJGHWWEj/
	 SRVpfJCsbYZ7uEhdAQC7WHD1RhnDtQGDBx/HeqZvEXQ+OSBZkJMSMP5/OOBOS7Rg0inqW
	 qMJE0LugA8HLZskqSBI7oBjPgGQeBtukUdwk30nsNwSpO9EqEZD4u4pZnnHvR8VzsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=XBGHpRsf+V88aME/fOFDYPYWYpY87Qh+x7u4EtOfE5OJmHoq4EObtz4TVtG7gstuF1Cu
	 m/mWUSXkCXZirM2T0l+qoX8RdXpcGYGRLfOVLFNaBZhwbF2E9JAI6tWf0LtWvYPSeXZEt
	 SrBeHypQRJhpyFmBlyx6Wf1K/o1CnSoR8Y8yf77KsvnhQ6ZTWuID4pYF3FMdh76ID0av5
	 LUPCPyBGgGTueAeiHBmRFyc3GOBoTzeggZ5Y1HntGzbvCYmFyp0AZLPLJiHmrSOCx9aIq
	 AnlornjJ89qr8d77AomgLMhL2aa/8gO1eWk9Hy/+mm7VhmwTdlmzWjIuFubvGL7GFeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09F460A2605
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09F460A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so328413f8f.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596737; x=1798201537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=BQkWWGenwPGtD2tGIHIs0tAz9y6ADmxUzpKxNLNT7/mGt34m0tWShuzHIio+oEI1P+
         vVmVwseUFTfpwkc75tX+sLaF7aUzRrfOcopER2ifv6PYjsc9h8xafUervm6NCEVyEydq
         zzpeHtgHKz1hZT+a9BH5swyKKlAeXeChgiaga9gElSDWjHZ82yN98gdnP28qCC/Iob3z
         QfVO8HsCP3YM6HMs4qgEmN85j47ysVZd3FA7cAxBPVQPMfexAQ7nIgi7Wmg7Eqk3GRDM
         Il3WeL0Y3ZhqwNnsZ5v4Az73kdfGEfCri30tAw2k/iFhZDXRhuRuqg7rppk9+N3uVV3f
         2rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596737; x=1798201537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=l/RfDz6qrgT9wDoLiIyoH08HBvOvsDgKmMubRCQ03a11ladHjtZurXWKjpzLTzM9Hj
         j2aD95OujLPPGG3SZ6QrtzOlYAP/tVvrCqgex4r6n8MGFXrinOrwLVAGaX7kgFPXHyn4
         KA3inSzmrccGh2ffYnNK2K++3eHc17qCP8c++22B9y9/ue30uQnZEYwROZ8HDvMlLpjT
         wjTWZSsvNEaqKcghsMOS+7VMe8jUk8XS1/ABqEVsHq2m5APqgd7g83mdJPJGo58pUekn
         4C7fM+oMtugGdW2hdRm4Yy7MEnit6jyE8fb3sRN2hiv+6nN2cOUWkc1UrteYtXP3lWvf
         m2fA==
X-Forwarded-Encrypted: i=1; AL+hErEkg18TaraPE8Z+isrQGaItrEVldPKjXd9TdyA6JGRdnrAwT8+Km+CBp3D8CR6fz3Jj7y/rLxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZLs8KKd0i/onDpCjSvV+qbG7hFvVeI/+Vl6H84LeKO9xCCVBf
	Envb7EXBvWZj1KFPlKbn3fJPAhHiecBjfgMQwf3EuZfDw6QKnMdHsCIGFn6hkPmX0ys=
X-Gm-Gg: AZFdTZfq+qLy9StIHXSQSvJkVxBtEpsmdHfTtoqP3Y5VwpJOO4WyoESXWCVMGHw5Bx1
	LL4pM8INcUYFc9N96ceIDLZS0KJ4KTOan9F5X+7nCbBaBpyhkTYzbdjQaktjY+Cg2iCNVfHqC9M
	VUFKDYdROPZzQpzvDZOua7WLahBR996MvONV3qzOklt3cAiSvT/sHsCY/2iGY8NzH1xrTPh6d0b
	ooX4MAiMYlQmWtacjLHPvyQjESchlzD5NtXO1uhc503KmSfz7S6xjkBCK0ltcYc+uR5SRuHRO4a
	b5JDBWn+QHeVP6+vC0FRE3Qg2S+EpKAFpkz03YWI0LvbfIugzU1Tpboo1OqKxigCRHv30QW9vD2
	KwfZlrCfcLFx1cFIaX+mTEgVCbujXCzd1FEg1xu10BezEQDqrU1PU104LZ81U6IFfp5vbGgF+eK
	v+A431DUzgNo8vzaxnqyjD7Pb9NiJCvQCH0Xbr8jcK3eUVqjEqDraa4UP9rSCAuWmOSZoPZsL37
	bRPlYbG6jm52k/YvrXD3UdB14Vev89gmIdsbgaJO2eU1sq/6sBUdMBkrhLO2US5wIfT/n8wtQ24
	NB03b9EgEk94bavCxM+yVKXphx6uynGlp2cYuRd/xrDN3gqM99HvodMeO2BymzdgHUeSZPFQlAS
	Dv/qQhyzs+QxFvxeNOZXWdzV+IsrTtQDIUKoe/VrXyXNHcsSsytw=
X-Received: by 2002:a05:600c:3e19:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd9e139903mr82384555e9.34.1797596737045;
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 05/51] ceph: wake unmount when the last request is unregistered
Date: Fri, 18 Dec 2026 13:24:39 +0100
Message-ID: <20261218122526.3429257-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

