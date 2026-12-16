Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=wVQR0LbS9JyyGX4xVdwbhnRgLG4BVuaLSyJtmUrhQTf5937MIdpqEatwE4V5RkNSKcD1
	 mnaQVQx3rs/g+xQjN9VLDKec3R9c3t5B6DChvTL/ZyrUX0culjjR7SsluMQbJIHZw3Q0p
	 VcWsfyLuhkeehAHYGw8sm5BpFQVgiv+aSvYo5ucRy/5OF1B2jG9yZpL2nnaUdSRTtMANN
	 y7H8X7fNZCckOPZBd+fObmP7YiZZzw+UEdO+A5ULRlfynIsQXSpFY70d4gBjd1RJ/wNBG
	 88laEXKsZoSUCJCF2Q0i4TNZKWgElaRpprPfs0aYIWmLsaItX2wS8ncWzpQpeyHTgIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
	b=gu6zoNymPNYqzGjnnxa53sBcdX8O662413lJzg0NtNwqGjKwCw2O83CCxdF6JaPhvzN4
	 VQsQrJX2Tvo4NU7gID578OvQDzrf1oRPs8/tcem/KWhu77IzxHpC/oNnp1e/7hKpMCpqJ
	 qb8qTqJFOAD1jejNAMKJwFwZLQQjNOlgMAj9s1Iqh4sUXnz378+cA0G6T+crjj6d0bxnz
	 yagm9APNjVdltg/AjeObhp6M/QV2VD0E7TjDp+i59Pu0GPcxy9vOu34rQWd98uChUTb2C
	 6BbAh1/2ts38OOf6U/YHLmjDX/Hs1/Rox+uyDCjYwJhJAczLcenkwogCNuu3lHR+gwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A958606A697
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A958606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so13351315e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=bnirDDxUqOpKa+kJARHRJ9kQwlvLghedqSeTPZOHIZMYCaokwAGbHTMc5CSDSKidCv
         SGK2ko3ygdn9+A8YZ1fR3qlwmn+DqqNyufEqv9sIkOdBlpbJvhkc1uS4MX5x6bzUmG2W
         JIdzUitfDbcy3O64FKDwhi6xj9bkKWHTHrgY6lXrd8Y8Z2OkQ5m8N4VA0AwukxsxWdwD
         H2XX/MkjDalicnjqBvmDrRjyzbFRySPDO08yb8JolNgDPq/nBc59Y3JW8ALfb1pcWs5L
         2JIWOthQveLhhpwKwKtA6/KjXK+nW+3ydRmiINwC/CbsFlAN32DIvGlB/MpFWbzycohb
         C1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=fuZ9l32BzD+b5iGAFc/b2jtdKu1CZtguGeF4TwZiN1GQH8+D79CoIskzlij0oaIh4e
         gk1lnGa0wL1Y2L8Ou5MdrR42vtRgEagUEzOjvDC0hbFyot9YkDzWQlYrqF96g5YCvNkR
         sviV33qKlPYDXXK7ckKg+xex2lD/PljLnycTKoMhHmzREGQMr960OAibgjHpgrCANxh7
         uvfj3VcYEkoKpQsZYYukwWBeb71MkaJGDpkIpIUoJTWWFD5FZ6ZC30Z193amdZkTWAod
         W3XC0lsEyql9O9rP3WwsylZONOo8j1Zs718YkkZIzhE0539FMCf3cciEJLcs9qgu790M
         4kbA==
X-Forwarded-Encrypted: i=1; AL+hErGn67yW0oAR+lqBI7kv0thBWW/h1n2zmUCceqZO9oZFFlltFEKW+W9s7riyKTif02KfvDvc094=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPbtRq3rXz/79w+wg0acfUy55AoANW8UxHGhyZyK3/IBvcT6NT
	kaeXspub/IbcdXQ7rkIUhYDsTggT6KvNPPoQL/Bhk5ykMhIqlYg3Isk/WEAwTUwfHXI=
X-Gm-Gg: AZFdTZfBVKmO0VwyT3Qc0BPRiLa+Rm81GBOpq0nObpSYpqE6FKW3eaM5oTT5ZWDvzzH
	v9hwvhBJmkSfVK9CgO+E4sXwHpgMBTSa44FSRsEJDuQv/BW6W29ukeej63QK+ZVGMaznbklngMR
	NeMG5KEf0UGVaXUgq1d0Kp0ksDVlxWkicxisx9Krt5qaG+tmV7uv6SFxk91DpSlkJUHd7O8vthG
	4Zn8fw3Z05FwkASyv1P+/39XYTXecWivNUyTXzw0x1EeoFVGga+Du3vs1Zs5Y17B4P35m04JTIq
	jG6vvkSLlNzhLvQjSErykMLg/dC9JXP7zSQDwXkNpcoCpuu7rqUi8KjLl1kre+loQbsxN+rkONh
	uIBcaDzSK4/TK2axKaEiTsD4Re3Ocvpxzg3Eopj7lz5N0cBkpkSwnTS1vO4lDgi98NbginS1Vct
	u85Zm5J/wJH1nAqz28nbDtkpNDxH2Q2grsnzwkc6Nv8W1KTS/ZfmsHMdRqFjWrmc6B/1LyizB2b
	RX/iyyxasr25zCI+V5b/nMunWCKC8pzoC1QvV9sRAC5QGl1E6U20qQ96uVsOdykKfirr+xs8R/d
	u1XcYgSqur9sJGsfJDdXgK533EmUUXLzpm5WITKSFHnIARcPCXKTk4mrV6xpFkD4Ln7jhkWsZn3
	EpVVx9EHJNrg6vxWHYjgIRNGbWzQxZI02DI2AzvVeaOxSXZiuYw==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd92c72b39mr66106025e9.1.1797441156541;
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 03/16] ceph: wake unmount when the last request is unregistered
Date: Wed, 16 Dec 2026 18:12:11 +0100
Message-ID: <20261216171224.1546604-4-max.kellermann@ionos.com>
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
index c2c408ba41ea..59ae0f4397e6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1368,6 +1368,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4233,10 +4237,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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

