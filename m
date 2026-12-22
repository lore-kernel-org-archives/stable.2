Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920874;
	b=XpdWMKKtRnoD+vdWMDi3ThtcHM6OtnvUcY8m/2WdwPP7vIDsQIZQ81D9WaIuYXKaMkju
	 A4sxSYyvgjP5tTt4ozQdUlXT5VzSsspvDD0XZu5gFpNgTmmgHM+NncvmmROggbhcr+mha
	 BHvPV4SYwg1SpcSKWckvRZ1vXHdlLe/B2UI/5l3fjPkSJINC0eokqUj4brEyLgaXol7uJ
	 6iIzlYgAWfa81hrLkehGNB+DumOXjq2SLzQ5B1s60+kUS0TWc+xjGeCcjin6GtnPqKma8
	 N+8nRgQ3PK3APOxHY1f96ZptRkpcv8yUWXVylmn3/7YzEZOMTlQQa7yNyTlZoZlN4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
	b=CYuJc0rwFRDKDzhvOHL+9+51GFWNn10q5MxW4fqSOZeKHYRVGaIF8i/Ffy41MqX44+Cv
	 o2MMVvo9ykVnMUoxnFLY1FD9oDhvghHkwXBLTFLcfmaIysDHSpCgFYAv1ObvcMKVurzGk
	 8xw32cK54kiLDAruek7ANBbYRBmZgvxcTcoCLsvDEDbWzBzJUC9oHSKmCRN8PBVdwNcvc
	 A/VtlPEFmLbx+j0SlX6LhHLkkBYAw6vM+a4jfzcMMNVW+ufz9OEBpdVsj2aMAqYrDmqRy
	 QjCDh3dGPr0QnBQF99jXA6v1pnycvwv73M6KBoJW1iYQ47P+PWGCb3xhAs5Xe4E2TvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A87606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7bf894fecso9305847b3.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920873; x=1798525673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=xKG4Qagk3hSy+cDJFr6DHVeuvUodvmMktmvNFDcHBS9hA/D9DLN0u89Wn+DXv2KuIJ
         dvF7BjKp76k0azp7x1FI5aNRGoj8uKKCb8C8F1Urp1sZEGfrLEXu3aKCZrnKLQMM1e9B
         AaGyhhkHVuOcDOCpHKYTORe56O9/2Z+GtBl343+1kNc1adeCbrcKSH8Kitg6oUY9c2qv
         aXk0+oT5Uc8/5qWZxZeaypwtmW++LEDnz5eD46ABKsrAGYVSxLRU1jZUItjQ9O6z7oV0
         Jn4Yn6Cs3HYBsiSA5zuy0QC5OXCeWgDhZ+c5B24gDRkodZao9If+N/HlJl3gAVN4Oxef
         87uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920873; x=1798525673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=jEzfurkTFYO2n0sNuwuDxIlOybHuFLyjM4T4SV8USZUH/vtCBLvbURNnWewyWyfKad
         THgP8c/rQkUJQMw2ObOyZ947JKGr1lViMcSeaoMmWfls5VKxGzSb9O7bazd6Ye2ruxd1
         XjnlP92TSFsy5fYTxIxXQ+bFqYLmN7tvW6gEKNJ2H8StSoRFUmQyn73uu/tM1DlXp2Ma
         h5TPEErFmUJU4ekFuk+cpSccJYI01BvNLzwjotcFloPctV5OgVr6dh7mH0DLua7Yspn3
         8ysxjaa38TmPDXotjA/D6XRB9Pp74rvopdG/cQaCYXlxKHbfphNmhSpSkBzuql+dykLM
         K1dA==
X-Forwarded-Encrypted: i=1; AL+hErFAdejMjipxVrVzDloV2JDC7uHnq4xc+Osst7S7+fzpL1HIc7QROUNj7DbP5SgXb0XSd8LV01M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Cz570wKtKcNMWpmR8ArN+nT44viqdcOGjz96UQ7juX4jEIVq
	CyGdisBWEkSoDhDVathzgkB8PuVoRRC2Vkn/9eg7lDj+FaxbrUMfYBfM
X-Gm-Gg: AZFdTZcgNTIKg43v+Xmk+q2e5ApD7oqpzU+OMdigA2HwxrO2JtqPHokvsR1Fza49yRK
	QG+KIUlG7w7fiHS2kzlpiWoQflYZQaQJTgm/C+gIhrpUXoQhl597G/C/BnzjAvFnNfxQqGkPlUr
	eHAwSRRoeEatXYQrPlsnEzOmbtzhydjaQP/8LqqY/4p0BEuACcglIRNIENU6iLqLxVmh7d67K9Q
	psM60Dqwc6SKeJ2A4G/WzMcosNP+jYQ7eTyorONcSTfuA0J0rcDBevvfrEhV1FTMWDGf52QOvvl
	ZXxxxdCrcf5T8FHcihF75aDQwCksmTsn8rXGRKSJuYdprkdEbm+Ak1NGGaiJw2LV1Fcz4pw22o2
	pvZSQjHTybXp9A5Ldy7HzHkXz4J3TOGFPpHFy1UXDP5P7ug9L/JPviHhFpJiDYR9mFmecPQtDnp
	f98Zfn2GzI6zSd5dEIDjJh5BCJOXFqpb7H5Ml1/FWK5UUka0t8961F194tdk/5Ji0H8KOqAykyv
	s+fsS0jcIgXEmh+eaCKq2Zfhz7doL8rv1fR+ErDk8Syng4EurHi6wftWycRzaE9f1qelFAWmD65
	fwvqydZKcOYUdImlCQiM/23hjBN/HG3TnBhsPw4kwiDKiEtXVnaYVWqg
X-Received: by 2002:a05:690e:b87:b0:680:175b:5f15 with SMTP id 956f58d0204a3-6820e9a383fmr429329d50.4.1797920872905;
        Mon, 21 Dec 2026 22:27:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm3760322d50.10.2026.12.21.22.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:27:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
Date: Tue, 22 Dec 2026 15:27:29 +0900
Message-Id: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
to each inode with igrab(). That reference is kept in lastinode and dropped
only on the next iteration or after the loop. However, if the capsnap
allocation fails, the function returns from inside the loop without
dropping it, so the inode stays pinned and can never be evicted.

Fix this by adding iput(lastinode) to the early return path taken when the
capsnap allocation fails.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/ceph/snap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..177efb218075 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
+				iput(lastinode);
 				return;
 			}
 		}
-- 
2.34.1

