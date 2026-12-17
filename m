Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526837;
	b=W9e7SDeeqXJK+GKq2EnYErnOGzEv0PkeOVbBCaDXwR2ldx1zYRDx7d+V0j8e9dzrfcfg
	 eNDX3kfG9Rf9qW6dU2j91h1PgLt9cBPPCw8ni28yUqVk8JF7YGSoFDymCEHZF6R6MeO1t
	 ECK1YYmSJlcrEeoGfiDRacLfc1uPbT8E4FhFUhNy6rXgeYKnpV+Bf2qWXAVSjwRuE0yBS
	 yRF09y/bRm4PYX6VqJlqVhjaAm/AxvlYe19HHCMzzZ30lMYpBq30gK2QO8E+pihWzx4bm
	 QZJfZSlw3WeXCKCUDA6TB/BFUcjTzQujqedN1beG8Fz54g621dBHjftBmYi/J5ewP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=t/Oq+1WGS+wN5VtdEoWPEfy/XPVRev16cmF/YPBtblvy2OJxYd5QAxWbmxkhF0STJ13O
	 99OnzlhpSx0o0iS0KNDkqRuqjEQb8k63Q4gPFYrnAV5/TOHp9yjWmyNZYANw2Y8bJ4LY4
	 3YMjqUWcl3wUH/gVnnoGIEf3aUsasC4EIJ2qdB9Q1WNj85K6eRpnRUDNmiuFO+Y3uIsIE
	 yr3h1QmSunUp7CtjGrUvjSYGpKw9IU5LreYoLMQILiqA/tkA8FpTWWjmGbGXDANhvX2ur
	 07YRv+/Bo3zNiKiIYLd99v5vD+zkKqKNb5sPcm2yoovFCRTA2s4JZlxB9+OF+WNu3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E416071D12
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E416071D12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so658858f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=Q5L+66ud2qY5J3R6165evR71xngzPllXbQvPoBcvLz37RylzS/oflZ9u6YJyna6oBU
         MytD7mHMExKOjNjwHoH77NG4ylXkhM7rJ+zb4WjoyujJjlH4PELOXs3PRYpbLlf2tRPz
         5CiYHdWQjkTH/bHkx7OeqjrhE0QhLsxh/QD/uWsh7gOsj1WdqexqK1mVU9mSjTNxOEju
         S0SwuhGbQbefoOx4Gxa3WUEUPkFc0bO5OpD4hQ9+2YeXCND4SM5J2cVn32qvES3FYRYU
         Ho4CnLAqaUon0oAonM6GRmc0k0Jk3L9LDFJ8n96DygtQDsAYYNEwaSvsbZ6aMNBiTFa5
         OKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=q0I9OU4JTUgZc5CPUSa4LYcYqk65Bu7SsSwHUUnKxJSzbadWk2ys9QULaeRHkuQSyY
         QeUomTXkJSgCNJtNhR1VFxdEji7nPAkxC3uhywhlI0igHbiMW/dNwVGbJWyTmwNMZooM
         dYynxO9OfYBNNbF8Y4DjhNzSlD9eUqYlkiTPVOwrDTzczMIBSqC3GQcpi5drpFfH//Kw
         1t0rFPBI8cTSEJz4fyVmIFEpY4mSIDMNrkNN7mUnut0SWBTBINTbPGsTLzzTLkq4+uFA
         RfoRvyxnbtqnxG1anwKnMzSv/yjthPYrqoj16Lmahvdu0plBJw0high8i01D7oWQNrnT
         1yZQ==
X-Forwarded-Encrypted: i=1; AL+hErHnVw0mF4XaNM6QSAlPxCgEYnRiTZBLf1Lj6DTffvSmzsKtiz6rlP+LSAKFQ43RlVHDNErf1Ok=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJpK3J6wHvnQpRaiHawe9mP4NjZDYsaN3P1QoMfaOTBmPJDSm7
	7a1WQesmNyQ7WFfqBMehMDff88vll7WXwlXnxx3v4Ek5bplAEvyL2anrd1WIhCCFWNjQ3vWFelF
	XPYyAxZg=
X-Gm-Gg: AZFdTZcH/VPSlJl/TUKZaoX4HVr9hd5l761n/5OdW6NDHmmQbSp3Fyu7QW5ombvqVC1
	6ODaO8lS0kz1VeLX530Da+qXFayBQYkL3wH7iyP9G5SwhCtVNLa2RHsDilAcsjyx46Phbcd4a9G
	3cWVv0awpCsvq12Lt+OsNBcXmBKGfp9qs7foZZ61wpPEV4rdZ+4OsUefdkkDA/W1UG01r1UaEJp
	DQtaB3IDXrquPQw8C3q/azvUz1YN/hDX0hZBMFwg8T2Zph7ng3zxSJx6sH6mdErgN+l2kJl0b8e
	6b+iyZ+4DjmkPMsEbJ9eQRUu2zQIp5N2wEfUPBKZ7ZnRTUCuyNaXizPAILacC+XuGcxApbOcRLj
	44Ys3MVA8OaTD3MNx1XUESxk/w8p3/gqwsLyaRTJAZNXFn7y7RR/211YMktuFJLFeQ7G/NWIvs7
	46iMrgsbcnAj2US74HcpHin206zrZRNsjGGtmIx7tggcJ4AGA8iRTKURiSiIC3XyBfZD/diGtLF
	YH7YHlIYBCu+hRc/ZdZKjI76woRMnBQBO7JsB0c3/xbE24l3skpn/fDG1v5pGlNtvOWQFqLUDrP
	qCobUMKrn4nZQc0MH3VS+6VEkwCLBD0skKE5q8e4KLFbV0LC8S9M4HGvbpcFOqUzZbPXe0uzMdy
	lQEc8OjHe7fNwN7D/DvhZIP/TQvSdg05MYIzlX8Huo6GH1aVWjz7n
X-Received: by 2002:a5d:6f0d:0:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4ec1df53157mr4591139f8f.57.1797526835520;
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 40/43] ceph: check the trace length of snap messages
Date: Thu, 17 Dec 2026 17:59:52 +0100
Message-ID: <20261217165956.2732454-41-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

