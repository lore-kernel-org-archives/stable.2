Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839562;
	b=l67NbakF0Wjt/jSIqBSu3043LuhXV8pHyIPFLrK53mwsU0DnrS852+U4JkIztBndJt6P
	 aYBgdZL/O3MFUNL0F6rYtSO+Ud6GgsHac3mgK66me4WZcXMqtrJ0vG5SoROJYd6n8LLTC
	 dI2BffXChDrRKiXD2XBKykIshjS4uUcxMmk66Jop0BMmfjOyatEJ4O3eUggOsGttxqSJj
	 gvede6Jxy37C/OqEVcZMdvIyTxeZ9Bj99HgWn1689N0omuM0aMfUnhynDmk7ygQ4boK4s
	 57wlpgNCo6U50Nj4I67vI3lhcUR7kE3ije8IWZhkW8XqPJsOWN2Y3ZVf5jY3D1kNzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
	b=OY6cMKvoR7J2haseVfly3r4/X6/LKWMpr/U1efhu+cad63c80Yu4n9swNxdmf46K6qqH
	 dXS6i+CTMFK2i79KA6VdwsZUr4TJKv1GCe3Qiywp06oWW5gjncQk4AVXkAeo6Ihwl8DK9
	 XLa1mupgKnv18/3tJkU5vsYEFFi5volsKhBVO6JdcIVkdbgbef7IX8yyU6wUfFlui4Nvd
	 zTCI7HY5lan6bb9DcfQMCtOpO+NoxU0bC7epMeKouvq3IDnRtTj5hDPZIy5dh4prxoKu7
	 cAP/+AKwvk94U3fmaLJregPmU1qsb5O8dmpYFgr7wC1764a0j273rQG3A50q3F4/lIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Xq4fAPX/";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AF5606BD7B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AF5606BD7B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Xq4fAPX/
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so30308825e9.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839560; x=1798444360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=Xq4fAPX/993ufnUaLPvgX/RQ/cZnVL50Ab5mR+ugjzHvnSEKDoJ8sh/sZtgJ0yNrYn
         PO8V0DbQ2cFlYHzoYB45C33Q/RwIbdm4Z3z20F/fYrNCo8R09StVYSBq3SRQUT0I6oVo
         wPIxXJJ2OWRX5O7TMvJlTvjo3iNoSku0ivInczpe2v264ZF74izqxs+Z+gzght9F4E1l
         BB/JT41NXbt5ujoC1uJjsXlZjVj+FxzAGmMin/jVDvOSwrIJ6cmP3L5AYia9Wx0Qw/6v
         VD6t6aoONsA18pNhjcCyaaSn6flh2ji5d6jMh3vZbut0kWm0FB2zp7T7b0JA/V90wkyl
         1CKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839560; x=1798444360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=t93rFuKY7ch5C6nlPhnyF1xTFxql8fghhpTtWOT0mbILkqqTfiIWOXqCy1Fo9G4FSp
         Ck7M7bI+bJrHEv9JRqmug6FDblMrXEA9+WvPiVcMtR3xKjijtLz1GpD7ZpU40edktMAt
         WPp3FwWJkhda/k7wFsUWhOLwHRRcosTtZSjsg5HJJltQ82HrIZhRndpE/kz+dDYX70Z4
         Iqr12zQ6WgS6HVDc8gC0b768ivNa4tNZCXbM9qtLwD7BJiZvsEco0edhEmIvQFCclCBY
         3mvIL2HT4IsQ1AOwJKwSiWQn8Iw0Gv/ZeHwsoQk5ocs+EvR9KAOKZEbhh9NquTYhe2iM
         9D+g==
X-Forwarded-Encrypted: i=1; AL+hErG1+4D4R4TBBqywd4kJmP7U3bCQZgPfU4Uv3RjgIwq0DOtikiabl8fUX6D5UYuwfINfCcND2ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLYgnVBtZpPVyqxn6LqnV2k5wzIKWY5qWMgd2JXGX8DWMSxaP1
	y7FYaUnYf83qTel7t7D++LCHPbG7lNbxV6qF3f8L7+yYRO/NCZBDladmyzcaQJzvyLQ=
X-Gm-Gg: AZFdTZckJYJCUmYg3SCPAaxfYrT46m9lzpAkLDvFRlFbbXMDZtevjNavQzL3BA6sIp7
	+6WEuy9f5UcHrBVEcbu5XlB8cPzygIzzquM4N4z8PsuaIxhqF14otFi50Xw+BUS6UFP02AYiAQc
	G2HTqn5PlWZwA8o72CPsiWGokuSgX3+uaHKy/T1MzkP6QUgmr3AYJ4uuh/nbdzUsQfrKwP1JA7c
	ZJcHiSKLFslJr1iOoSBTecYx/TGxZxx3XxtOYDzrGAzHRGMcVWTvidmsHhvMxdXcYmsWYUsJSRZ
	FhR/zca/PIGCJSCbJgMCHmMZWn8ShZJrHTbIbxaWEZxB+QIwVfuOyRSnOA1yoHvCRsjkGKVMpfJ
	1nKt7tP/svbS6/w3CiW9NRRtIqAxA/WsQf0MokkG3upJJVjBX6PNZ3aGK5Sgx7+Kxp1sdTW322F
	SI/tvN/yw+NQoZnnIPneHplRaSYhu983/AL9btC5mPzPAPZfQQXIqdWSBKugXUR7XlmQDLDDJZz
	y4olAPKOZORNtIu3K2WBZ+7wwj5QauGWGDPOtw/7Y2j0nak0B4gsyBKc8jnqsUUa9WYDvuM6e9w
	biFcdalbNVltY3ymgKY6UDRJbaxMwgjCfwXJEe4p40MfuDywEBX0ctfwZEyjzRaWxRB6mbTyyYO
	FOU5mAgqW1Kc/3Ky/TYbXhkvNOD0a7SI1GVJkE7JENFKNmht0ATM=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr100501305e9.17.1797839559880;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 20/64] ceph: don't replay aborted requests
Date: Mon, 21 Dec 2026 08:51:25 +0100
Message-ID: <20261221075220.308494-21-max.kellermann@ionos.com>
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

When an MDS reconnects, replay_unsafe_requests() also resends the
requests that were sent but got no reply, and rebuilds their messages.
An aborted request may be among them, whose caller has already
returned and released the parent directory lock.  With
CEPH_MDS_R_PARENT_LOCKED still set, build_dentry_path() and
ceph_encode_dentry_release() then use the dentry name without that
lock, and a concurrent rename may change or free it.

Unregister aborted requests instead, as __do_request() does.

Fixes: 3de22be67713 ("ceph: re-send requests when MDS enters reconnecting stage")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 489cdc3d1ad6..5a0ccfe6f802 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4930,6 +4930,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
 			continue;
 		if (req->r_session->s_mds != session->s_mds)
 			continue;
+		/* its caller may no longer lock the names in the message */
+		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
+			__unregister_request(mdsc, req);
+			continue;
+		}
 
 		ceph_mdsc_release_dir_caps_async(req);
 
-- 
2.53.0

