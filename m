Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839592;
	b=rtLFdw2GqYRS3ChKglhkhWpSDBZkFj8f3+O3RBXLgNWMN3AN/Eucj6Jivs5ADwOae3lF
	 kRXUSuwKX5VUSIoVqaubl3eHSmvzXTzKDELAQ89fKr/T9ReSyUV0bXTQi4mahZ/1HylQR
	 lqYcmH/0zW03yQgXuHdkny+mOBAzK6KLmPlyvOyoFvUuVGGxKN80TKSZ1YDLrCsk1eRkc
	 bRyjk57fPEERBoWnWgdgeHyrVbCEbjKJXpXTb8AFUno1Y1Xd/7PuSOkLapgNriAAFLWnm
	 +z2IHUJ8Td/AZafjRojgukZ+kJ3tq4kpwt0qsPdhmplwBCy6TVXtMOuS+mah0tyx9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
	b=ybJfE6DG+av3DwR/sQoEXb8XxmnG+yalo6VVkyN2GKLDoq3LAVoWxl8+7bWa2zzpEYjv
	 4niAvon4KU+VF5TZAmCXUMgc7UTTSkZ9BDrwfLq6/cvqieYMH0UkHdDQNVLSNw5lGgol8
	 nk5V1/Wi5V1sK3Uu0HrhXRDOxOBauGiasAFLrXXHE/CYA+yQOoV4DAjs/Mv/K4a6Mm1+5
	 nsLIckMRo2N9IN5dDKqqeyIlnBXo8BUzvNzVH/AOtNNiFR7ZnozbEt4h8mcE/8vW1lSgT
	 mjCgGFEEWEZt2B6sA/BQ4HlCNYBjABTbh6GE50kWo1VP4YssgNpdHygsMy+MOudJkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451F3606AA7C
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451F3606AA7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1229110f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=agqQ88j8q7MGbokfR61rFMN+rjWMOXRIASyVa+F+e60DctWLQbMmi/qLcCVwE4xYZl
         gwqZb+FVtexOuzbHeWR1J5JIqc3oeQWtHeRTQJPQNLHntzFrywVtjI059uVOG5nXQ8na
         esPobfqDiRbh8fK+7IqYZvde/Tq2YP7NetuLTElz+507qTqMMzv8SmORVEKeBRo68c4w
         /NAM49LkfAeMDjoS2I6f/ngmFb3qUnK/AadXQLRPFElyKSFT3AoNxv2hMGOq28Gk0RMI
         QUJDOGV1/9bnK0oOvn3TA/OUqYukzTsFpjn1eXcyyuaTpnP5xic/CNwyGd5fT9CluRsn
         lndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=gAmtgpGbrRy2wABrMTrOc8RiFmkgZzLUpa63438bme5phUYQVq1MUr+heaStOIgyc4
         lM4fasCiq5CL3ViQkq2FBEcypntZo7IptkltJx5EUYcm2EqbtSl7mEt0HG5D1xLnIhdI
         DhKUP97HtifkdPHFs21aXVCQgFmIDcoFYYib6zdm0rFbp9t9z8VHX+BDNsriU50QmpJ4
         dl1gZSQCqMotFRon8yoAhlgvxUD9ZL1ctfNkha6ZJYENTyZZLrEi4f4PWPD19e6J/SNy
         8egkCuhIqrLfsbSKAcMav3cu7J3PFEXln/bja/2qkkmFV+aZwRI3J2n+WSTiMUotbmlU
         MCOw==
X-Forwarded-Encrypted: i=1; AL+hErH5ZpuC+/pjw8uczeSBvga1wV5xk9dDs3EWKoGXn+5hukgtZwCTkwC4Gc5LhgTEJhZjkWYfNAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA6uOMb3FBarcD3iJ/+e883wQuAYKQ8kORnDzMg50SlsK6PQbF
	7hMtkuaVytj0Lm/lt4nR3c6L+nh1CggFrCR4cOwoIq/7u/ecJ0K27nMrwS8VaX6xDlQ=
X-Gm-Gg: AZFdTZcXwoq0lG91LvBZUi7Iz8CMRlXtTM3qmyA6HFHzX4OBCmbdmSsHH8NjOQZIw4C
	xWEBVmIXbrZXb5WPKz1rjLbOWNnDJw0mW6M0dvIkaLqlWjux5/0Q/h3eSZ3svgz0YPsUIh6tifO
	d8der4tf/4WdoTcFZtK6NGqs1bqd5pub2SWeSrNmWjFFhY59bi2VRRUhlCxNMvJN1Lmc43ANsyX
	THQEyts1YZnRNGGVEhMAObM6LXLiTkHz+6GdFp9oWICYFCeYZ0lImu9Tc6MoOoN7n2SygqmfT3j
	Ql6RK1Mc7n21P3GE56Of775RZlZMkLv5tbPWl8KEVc12MU2P/fDYZiXa1/DfMsYOqNvXfULyhcw
	HhP3oxOWHvoOkKpb8i10VHnDhdrI8/DjX3jYMjQWkx/86YEipz7QKvvU9Lk3AsELZvzv7ARVb5+
	nWg5Pxc0hrRcjHoQ7CsA/ilkhUQQRqL7YpfYlZCcTmKswFfwc7AK/HQLKiHL202gVNEyQbJOKKD
	QbdJCXN2WCjAUGl5fbP3FfFdKtOmQpmR5br1zh1FLO1HcaTwCR1p3JPzPtBVGrZqRn2HCni1OLV
	DVRAcU04f2iok0LN70trmXUbmGT/jmqQKN690culz+3fxRWMLEFpjhZDlzReOyHfMhOOLg+wotx
	GObigUi511YbeAfndCL3R4NhbfpsgryvN9tVuD3AGHvVzBFrfcg==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr85418765e9.6.1797839589651;
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 62/64] ceph: fence the client if a split realm cannot be created
Date: Mon, 21 Dec 2026 08:52:07 +0100
Message-ID: <20261221075220.308494-63-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 2f1e5ed4a9d7..a8288f2a49c4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1113,8 +1113,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

