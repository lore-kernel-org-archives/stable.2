Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=f++p2DwFakpcAe2L6G6WqWKp1CWMuK2L3yBPHRBVW00h6ImaQiSEEJZJ260V7KqMJOaR
	 TN92DZ1Omdw3aDY/NXqmsgr/codRxOvBz5YuQVepNaKLTD2QOloQejocnyNeeYQcQpbTJ
	 sYrAPgunnDp2IXU/xH5ihXueSRGKamfxVt2ntxXXes2/JPY1iJg6v9hKALtsCVonu76Os
	 t5Ov30EsDBemSSaL1qjhdltWAHG3a4QjzIAt2OAsIOsbK65SYJuBLk1AHxo1u5+ChOGrt
	 aG3hQBRwm0t6zGLhndZ7IhSF9gFXgwh2C6H8qWueOA5LdK/lJfTX9+zyl4dprUp5kkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
	b=2zRk5NKkRYUYgAdnts9ePpBXmZGmkaB8WFXhgoQGokku4q3blKIup7aRryM5O2BawLaC
	 /L0NhXB6HC5dcBX0kmfVsUgOs+hKFPMWMgWtYgtJbvBZuUODZCTFIW/wa254onDG+uhQd
	 ML54qKr7HWhi8lMZURGTcEbVKcJ3SK4b56gU1Uj85o4TthvlpAdS0hMZnxX6Uz0mj/G4M
	 znSJIS1kAIQd0wDgnAkGMQHVVVY2aDgCpvvOjO9mg3upQzO0pTzkzc67vVXXD+rDwZFOb
	 wiRx1148tkhb3J42Px8nU4LDp8v2NQ7+hkM6GLA6hTKtvAhBxwEfvp6aUoaXeOKQsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E6C6075F2E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E6C6075F2E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2293149f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839588; x=1798444388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=DBH+r8ov5uC/upYEaciLRyATMKGaET3Ap+o9chX9velty9iQ6OYNGN/1MUfFibvqwC
         LjZ1h0h03nGPkbtzHDYTUNqtW1b+IA5auO6BwNUvm8X554kBI9YZPsHhox/fr1+863MI
         hPILNjdhdPPyBE5L4FEuv9ITvJgfwOPlMhxif5O0A/HTculKKbRviiBUe3Ip8epLi7Vy
         dtQbApqt2Oq+3pOtlug69XsXxq65BIEehoFo8Mqo5Irl1pAY+uIfJMeq+nFHEgv/y2Lw
         cV3oHOoSkJu0fJcckK9Mf5/7PsXFsAj/sJmj6H1bZ7h2hL0ywPN4idkgd/zIaIEuxXjn
         tp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839588; x=1798444388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=Uu/znPAXdxjQqyEdvKv8N773JEjuJTH1eW0hPiYBMcsyaEvP1o1SCdK+rd6oqdzyWr
         mvnOmgRtTlb2PIyHMI8hbT3aDgjzNUELzEeKdIijQU/cK6VKEZzM5niTb4oPTrcq23If
         SNTri3fTNqbvaSFzDI918QdxyYslN/nzSDFpOCuzCZ6mN/bgMf6xRe3EmdA/QjBuLVQn
         AaGIzZL654wL81AptsxUm9TCeu7lCikONuxWqCmk4w9wHZGB1ewvVB2khY40Z1rvXEYi
         bhsmYuIUcXP3ddiBRDF0+6artRoTdiFvbNR8FUwcEo3UcRHHyhdWlEwTKo6CjeBhKT4o
         6fKA==
X-Forwarded-Encrypted: i=1; AL+hErHv3E5JSwtbGNJWAFI7lqELEabYHSkgoiUM2XYh3AR62QxKAz4w/ssNRcUEoUy/kS0dCTcVlJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3WWua+ihLhgFLOLNtxA7s2uxPmN4WuI/79JPt92Jfy6lt0foI
	cJ2y7I6mRRQwlaHvgW7QI9Rzm7Jov4y1nVz1KPPzWH/8wIA3KkLsPBL+bKTmrx4QgnU=
X-Gm-Gg: AZFdTZcTRMCqeic1loha0ETsxMwpGBSSOU1antzIa+YcJjdm6et+eZ5Z5xDB+QFU2sa
	LJq2QL9J1LISa6uR0AasltXRVW+UiBzOij24SYVnw0qJcgNLlqi2nmtn5HTvkw2tln8USbF0zU5
	kngZ9VfIU6xhjUBfumTGs671aeRzXTcO51QTN0kOrAY5NvjQtTdRk+whYasZpx2jVqDfpxO/FPn
	6gAIesc/eqEpz82+2BclhjPylr+qHUNce804rvmR9HFHcfDWmx7QJmyEMOOHybdF8uM5mKgJWeB
	rBeBcrBOuthuRFCECXW1S6MienNqVXJMXVjgPY5P533H9mVG5O7gvAFoUnI3LIxv8nc0soF6/xt
	RHH8Im8K9Xd88jvOKJkgjgNEMPbDi/MktJR60M4HT3VYUmwMNr98sAJdIFszdoSCENHQnqDuht+
	3t24oS+V9+c9rB35FxjPpUZ/cURTzGguojWUvmvBKvbyMkXkVXfNe+uEr5y1s4x90OZwvfE0dAE
	PTSPZBeMBBCViSAKTNCY93ZK/THVVK0m7rmHf0LjTjsV5ruFFoRcq1uWQqdt34KqGeiNFkxphcR
	2hiLcm+leb+4sfE9NLLCzZnTjNK42zYV23igYdYCQpqGnofVoot0T+6dgg29p9SuIaE42EZ50At
	XXUtT6+fk95mshWPkTF7aWwdCSZvbFa/Xu9U9umjLDueIsrOauWI=
X-Received: by 2002:adf:e746:0:b0:4ef:88e1:cebd with SMTP id ffacd0b85a97d-4ef88e1d15cmr5470622f8f.19.1797839588245;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 60/64] ceph: fence the client if a snap message is cut short
Date: Mon, 21 Dec 2026 08:52:05 +0100
Message-ID: <20261221075220.308494-61-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
or a SPLIT that is too short for the realm record after the split
lists, without fencing the client.  A dropped SPLIT leaves the inodes
in the old realm, so data written after the snapshot shows up in it.

Fence the client in both cases, like for bad split lists.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index be4bbde3239a..9287759b5c75 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1062,7 +1062,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto fence;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1100,7 +1100,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), fence);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

