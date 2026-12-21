Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839583;
	b=OfqQy9lfEUaz9NneEMNy7jl9NWmAddU96YASdwhesRHJ5AlRawPlCiUG2ZRG9SOfT9Nk
	 sm64kuAJX8UgxAPmO/Ga24fcfPKyRJOGp3FNmoxbjy9y2KW6Mv4wielcNKaxYZWCuqK2j
	 8+9WJc8Dpv/UHM0nKDE+x1XLXSD1azqlE8N1jH9oHp1W2CTNk4yUffGv5EsKKV+z2Utvv
	 D9xbcw5kkbWcKG3to85GZt5q0bct3x1Jt9Ui3FC/ZcBrTIntDycAd97dFQFku9AOe3K1I
	 iKSR88WMHU0DnRH7Yn8oKz2gD4aG+NqLH4gVgK4uXxQjr6BaqKt6taHp+lZAJ65BVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
	b=ou0UiRTOkPYcP9vveoFkCplc9UehJERhvq9RFgJHqmicFoJIby6iY3G1kq3dylPq75CM
	 odsMvhVDi493rpdrDvfMdClhqgKbPrGcxgvrfuKB2AKtgtb8f+hHIsdqt44IVxcHiWSoC
	 mhvqpTzmwoPHR9OpJNZl1QM+uNKzzY1jbIM3/m3bXBGXfqopQSTWAxcXNuJiQoev1XYob
	 IzAKcs8VFvRbFTVZJPb7wmmhof1oE3gKeJjpuJ7uneLVPtPK/dApzJHh4kPx7/rRcJi2T
	 5GARKzOuY/aMzB4dOdimaoY681V/3Ctz1+M5UDgcf5N7jEv5KscMSXJSqkt7FgZBM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED4F6073DC0
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED4F6073DC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471434f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=LbIAU4IyzsJ/uxJFppPYcVwPhEmcJBaNaVyX9C8WRx1khJTIdWQ5hXMm+tJ3GVfzl3
         7NQs0vwYskj+KLQQGvsN4aMU+hyZrH2nzJP18OrB82a/RWoWnbABMQiy2ksn17l4LNyj
         wq31UAcssV95G8LTJ07wxc8YPhhEltDhJv7+5KsRvmir951jFljK0S+b2TPHAPWHbUw9
         zTO0J9IOH68JiIbb9EbzJfsNBu/RjlX77ek3hLhGdTrd566AZ0MfHKBg7ufi/aAXAlVM
         3FlzdO3Uyj7SBLBXDCgBFw3oN3TRj6wsX35GWTLZ82ZMEuo2MFUHTw4kd72h3Vaq/U7V
         N0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=a3XIXGqInajkCg79gclAle4JwhoRKYsrfawJVRt3BLWPtpdkJsQfbZZnYylqpB7ewr
         ABpsLthxjpTHcq6jkOcL7ZTl+iZ+7AizOra94PfHI3LcX4PKf9CJ0+SClcmqMXgTMQWe
         /giyJj9P/2R6XKCHt2FySa5ZTadnJoCkhd9ikTgtPtn9fxE/R5JDlgkWONgIJMVz/Tnk
         F/Zr0N8DnoBLRkJff3mEl3pKrHFsgQf/V9z7l8FeSOdJceCgrpqABnu/X4xvJWnqafhl
         ytVsnOIxvq8TYwInO+7i1odysFI5k7y1z4KkIUbsXWjMY7RtGIH1fCGdY2i1Sg0ABfuQ
         zz3w==
X-Forwarded-Encrypted: i=1; AL+hErFzJHEDS7qFle4xGsltvCVfV1apkzsBTW4wmhcB1zjGEe5jof7Oa6d3h0dDemE06ewb099sXCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9iSErIugS0vqxk4JAmEomey4icp82G5IiEA4Lv+dN1Yd4F/M4
	RnPtaIRkaO2HbnaRM6FL/uIaXn74Y+rDmE3yzXcZi5XozUdvz3vcqCgD0My19/twD0A=
X-Gm-Gg: AZFdTZf1s6QOyp8yblXrZeAiA/+VclCJnXmYyKDKEJGbPJsVhGNjHwGdsML39JlDF50
	JKdG+luqp1WahnaPpGVSFPdxIO3e9mxoU/31EUrnBb31ujsbrJ5qvAtZcAuNHukOyNDau1UTZeu
	j3LMy6nE6pBiPzAIy9RV/RH06ocBO6NN36j31/q+ocuuHxAmtcXY0c2ZGDNAh4Z8oxa+f5s6yqA
	/Nq6bIN9jqgMiFs9ROxkNCsALTjZg4wTpceuJfHkPkKpk/mbOyk8jIw9pyZtRwJ/y/0Co7rI17U
	eTKteRiLbyDISA5ubBZH2MrdxvM/eMuLTZUJJkEzx0qDzn9io4yRqYRG5OefFqVoLXNC4zhtOs/
	iMH6hiCBREENqxsQpo4lUzuxKYSAkwyhtaXPj2Dq/P2zUv36JRGWRuicCbigOqa8YXAreuwGbp7
	7qt4mx61AbhsMb8UTF5jbCT9zD8/xIPK67F9Z6cJsvgwZ8H5IDEb+mFqcO7SVe9TouHruGXg0zI
	YUXykeQYliwVwYeSzRYyc8kNKAErJWjwnNEap+az2AScIOS8sAkE65HXk3oBD3n86fYLzH7Vniu
	E1/gEpjIt4lnkoXnX2Zm8b3AMNDMT5elchs0Su81fl2JV8sxXqWCbRuZHBUfVC6A/Ir9X7GMHHn
	dnea6vzcgoxqrfCnPana0uqb4uVvK5wBCZjaArdpfID5KxEn8qw==
X-Received: by 2002:a05:600c:6610:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdb28c2582mr109022125e9.19.1797839581886;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 51/64] ceph: drop replies of requests that wait for a resend
Date: Mon, 21 Dec 2026 08:51:56 +0100
Message-ID: <20261221075220.308494-52-max.kellermann@ionos.com>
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

ceph_mdsc_force_umount() cleans up the requests of a session that
stays registered, then kicks them.  An unsafe reply handled in between
links its request on the unsafe list that cleanup_session_requests()
has already been through, and kick_requests() skips it because it got
an unsafe reply: unless a safe reply arrives, the request stays
registered and delays the unmount.

Drop replies of requests whose r_attempts was reset for
kick_requests() (handle_forward() resets it too, but resends or queues
the request under the same lock).  This includes safe replies: after
an unsafe reply, the MDS omits the trace from the safe one, so it must
not be taken for the whole reply.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bc29fb8e62c7..021b5b39d2e1 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4335,6 +4335,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* cleaned up for kick_requests()?  It resends or fails it. */
+	if (!req->r_attempts &&
+	    !test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
-- 
2.53.0

