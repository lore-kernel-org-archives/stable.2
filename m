Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441165;
	b=SRZOdXNCie23b8LWIDd6vG2++9kzuC/+4b6wMp5QK0HEorSoyfwtPT69w6k+tf73v5C9
	 Kp4lxaPJa/Y84RNMr0D8lDD1mQS0/T78ccOrtPqrDv83/K/7JdFkFi+072fg0ZfdxB0iU
	 0Zsn6c/RhU5RcL9aVBT6GSxkddGFHXTUCt8R1h+ajpdVynbpbvdTJ48YDe6oY2+hnwrl1
	 BzXAzlGcrEPeWDG3iBW9yHQtvdbTt5oKQyOHvbbXyuQDOUfNYcjcEAg1Mx4uIlXZFxucp
	 LePNYewdoHz9cbvfhDTJYmhsO3BU2oNVi98RGE7iADBaAT9ehkcaqELqGH6OrrvWTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
	b=V6oPE6Zx4pFNnLayFA5y9Emh0bBcDVTf/Rz4jF4E8q0OpMN43fWr3vjko2WhKDwJb+ty
	 ByqwiDnyqKcTATkpm3B3n/rOamAJaHkJFh+rS1XtIg89ppEivVXdfCD6G+6pJMuXDzB2o
	 PQF5cMLLY2OFAz6cNc3O8yei5KDjV9wPr5/Jltdyxl4N42sn+CooZqZBXKXGqwqk0ZxEw
	 r6WpeV0b5riRDY3cP3p0RzPj/oYLzXJBRFR/ij0Gs4XtT7uWycEEe8ZAxfnKrFKz85pQ5
	 pwSudQeJC+RKrmNQEOgHlDHFp/7Loi/QM8cmHjNoRzXPoMN+zwZ9N8puZzH56eaVtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9FC60A5BEA
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9FC60A5BEA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19837045e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=eKLQlFtiAPqP0sH34j0Yrq3T+U7Mgzcuvdk6sE6wHDfwW7Ho6mhvTln6Gqw3S4Um1u
         ljWTFlj0B+cyk/oZOxdK26XqaTHbfGtX/j0s5NqS6OyA7dWkqKf4UddxxrNYFKG0yYjH
         vI/cU/F0DGT66nE7Yx578MlW14WggeR47Hs3P9exEVAsKOWHi64pqjXXtrLImhabLtXe
         j5wT0X3j61GWm5b9UpDHhnaQ/n9c2VQFdBfrsF9WQsNIPWcF4b5siAeFoyaEbGjZA0lV
         qNm8cnEnux9tTFKCf1ZL0D7ScfhbBUvc9qFjH12SXTnIeBGPhW7zt1R+C5xXJL+SpD5l
         92Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=KkFOQaZgf214TU0IrHDWaVdNjsKj6wgnbmZ4cfeDNqA6tXQ4zZoyhT2MQ1E+WtKIN6
         rd/nSMdrKdXvSLjJYO/UIc9UZV8tp9XDI7Gx2kIh1pdQ8+tOXhqWq+LWmrHdwPM+GR3g
         YSlSP+iqKIq6ATMEpP3gUppisg4GqL4bY7e1PXX0hMREoU0dXgr59/fkj9bdwyQ2QT3u
         fazqiu5wFsLShCNhg0rZmD1/3i+3jmzbO3xd/zPRj/6rZhasINxqtNJJQLh0RayHZPfa
         qyAgC48uYuWnorCKfudbR9J9TDhYCXxTQbQGUZU4CzMhjcX+DMLfIJKVmV9GGA/ALKYx
         hEeA==
X-Forwarded-Encrypted: i=1; AL+hErFG/IMxBo+pT7LWYLU5pcdG6o5yTRR1CIUITr6phO9VydFqI3s91kEupZVMG08x6xdGfrQ1yLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6C9wh6kLhfsbSepo/RDyxK43IUI87pZgEfF2dhqMKVaAQaX4E
	GlepEo/gnAdey942ytDzjkx/Giy0h2l2n63MyMXUaZys5ulV6ncNlaIAiu8nlTgo1mY=
X-Gm-Gg: AZFdTZfdB4/8AQ7iebhss5bfvgjcdTD/AiMGU4dKjLQfDC0QByCKXBo9TIX+FnLfac3
	10mEtlJ/9GWziB5cbyKiJ6w86X3vzYb9YxxAcud8jNBYQBgmwu0278yoKVNFm6zxoWTSJPdIZry
	PSfyhTyjYmXy/CLKdLB8CLyWYQ5daOYdZQCLSB0nbpUKOHazIddP20XM7sW55ybY9AJUrohVcjH
	fK5wbMXfyF+WZJ1Lt2LmldM7jXTa1kDvc5oqsJJoc8vuxAeJRYl5U6gjuu0q0sHdRuSO/bnD4uN
	DkKHISpaIlqmcdMhAkXjvbtqsM7aZv2ZZgYuvKWn9aEFzamuHUVO+LSg+5YRe0IBlpxex1tFDE4
	UPhpccSCnUuvJU36TM9/dStiGhhxYuw3aeINhF7PlY0zONlkcPo79N/QG9y0f+QLOqqduRUOJB/
	d960CdMM9b9h/kcb5YMaSs2SNo3sP29KxtzE4lTF1FxoqeSsIZMifn+9H6HSm0LiYruch8dulad
	iG37/isIMFdgvFRTvk3+FkxYG0m0BC+Daxqj/Us3+gLrrZ/9onCGdFvRO1IlmSfXdCY0HN4yZoT
	MMr8i1AGH1TzVy6zQJFwvFaUbUmubDsTHxllWdrKSwuM74ACyAdGbgOK4Fkhg82VXiFHhix6/tI
	pd+qH3sRG9VQ7dcXaXX8G5rRNTkQXxk+Hwcgod58a89cFMng5Y2/YYbyQcexPRDamT05It0U=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr38423305e9.9.1797441163692;
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 12/16] ceph: fence the client if a snap message is cut short
Date: Wed, 16 Dec 2026 18:12:20 +0100
Message-ID: <20261216171224.1546604-13-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 2352e83f1389..7374ae8d70f4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1054,7 +1054,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1092,7 +1092,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

