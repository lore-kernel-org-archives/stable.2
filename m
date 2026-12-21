Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=5L25JCVVLMv+hrePpmd3nObS8FaQ/AexJGw/zuRwrctajnVbcahL7wmZTAzM9YsgwVgr
	 Kyy2Fp1ZY+cGnPg3z3dreqs5L2ABgO1FXjKugc+KUxA6Q3GlndMdv6x+il0xhcZj7PJiX
	 PFOjN0UfIvP+p8izt/ukcdVs/vm1j1qJGMgwjCI6PJkQuZNLQ55ULXJJIAXGctlnGp7Vu
	 iOODMfrBTFNbb31ppiy+c/TVeGdY/ZYv3cSaxy75uwcFVc1L9b6cdHvx1rUz9tKNCfphZ
	 AvLB3+IKuZgNQBggI3kr1d/BuJTU4KyNnP2D8/7mg9LB4i0U3DUGH+473/VKkYSIDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
	b=POzxZg1s9+kZLXNr4M1xwgWQY9/aX/BkXXeolwxicXVFFhJ7t3ONcruRCa9WaKCzzLOx
	 ahEo5PqHQo5j/XvJVk8pqybGPpCrQb8Qp32iZXk3BkjnZoKR4n+khu/2yUqnniphAOypp
	 JiRHR4zIxSy9CbkPye9rtVlg/wNOuVn302DItNfRurPDolHlcgRUoFjnFWa/q6lb0sffm
	 M0vGE7eabySQFZvbG8FlWm/BEpD+pXwuIHPaKkzM+dFrC74r7Cb9d15Pdrq8XU5wirgoR
	 S8nkntylfJCg/4wcejqfb6DcjnUm7dSq3pNuWyYqzuArAvZ/gi/izhVp1NeV6yjnosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B660A2623
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340B660A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760066f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=bfyJrZJKHl8lOgc9uUfGrgb2W+eRnH702Jp6bsNZ1skCOSXVHm3C4nbR8vrrQosO1H
         /4/07Y+wMcGL4crtDyHpGsrDK4PaXVzpjISuVf/zMpFlr7/t+sOlSuh42bRLcC6j9WaQ
         sOnMVrZuI5wcEvBUHNM0M5aTf0TyhntrF7LeJHQvZXLDvDeIfywCnmKzDBndYZWpNRTA
         kVucD4IPTNzN1PIOPv5E3gMNoetnUQ0BypG/gbJWkAIRZe2KRDqgKv5exjYICe8BA7y9
         PfeUbn1zFRSVXif2ivRPuaLgVXxUNJn3qLLGT5vWMjh0wWTrMU5VqRPAxOViosb0zi2N
         GPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=xukHOjITbr8mugTbjVIwf7KbK5B0Cg2qVpcdSVEp6O074nWfwiszXysvs1iH1j9tVr
         cbt36TTD5C3xyQka4fbGdZxI4myyaH6MzodGaZp9T+1KXsYQsP7ESuNKOlPTNtWZ2nY2
         UAPQp2kGuzGwdQCxWone5zltlAyoXKpgad2RYDPuUn3A6OfGPf80I13/1YWSXoUEhioI
         w0LNyeERrzIg94qh1PnZL51II6bJdVd4tVjkraww9CnojzkfOBJCOneoRNYUGts1vj5p
         L69gdLNrVVCOi1o1W7dERGZut9i48UgGsJoH8pmRa3TNJkuhVb4EdeeFmwc89saztuRh
         9rJg==
X-Forwarded-Encrypted: i=1; AL+hErHdKa3Payg1RvzxlOpH+Bj1mIZWP5/B/K6+wIoh3O2KeEJiR2KaSdMLv01YJN4RTxyP2KpJ4+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4uXVuiYhhEjFs3O4Mptt/sCaHXTPIdW8t5a07bjaUuBWrxUfs
	xMGYmeUOifd/oqolD5u60VcbbrKhwXWnV8ZlIhexGI9RQ9lLS9qThjT1CfGDOqxOpy4=
X-Gm-Gg: AZFdTZeXgRQfc20Os8vE6aFCPGRJ5o3u53dv8r/UHG0frdVboZIDp+FsqQAjsXe1GOs
	FF8bFqHeEd/+2kltBvL2aqbLJeMtJwrof+/f0gLLUxC7RwgaK+qCY9TYxz4a6JRq18s19L+A41t
	qyt1e6UiqT/5qY2nBhiTOsjoT/LOAf3VGHEl8HWC7FFAGdApuhYlLV/hNgw+Yn73jrXvZaNt509
	4Fi/iaoAbuQFv7BD5GYpq3LVMQYd34Uf7mmkCR896s7ad1l+oerXfZXWMQnnVMom5h517hfYujd
	23NO6ah52+S5N8jZAZdylGTFWpnjdp1i+ph/KPBnH1jOrSwwcYpIhyVqqfe1gDcqpj3VRoPEzII
	wvSlZsHdWXlXwg2UEHVJhafeA0YlpdBkIUv+lCJgdnN0n/BpRYHkCg+hWMby+8c+g4Ft+18nxwk
	uGIEKS/ePNzOQEo52O0zYqRyXZrLxXAcMlH4PA5CvL4tOdj8+LGdFG10F2qzvnxsUQj+4rdY7wJ
	fgRLPIkTTne586FVEfDn7ukbNXcvyGm3vIkkFAeORqD8TvU+gePPHkWOnNpWD/L3Q3KvSSmT3Se
	xFdw1d0MAOQwFgdrZuxf0vTOQCP0JR1egqGGKxWbmIsuv6drCuuwpBDDbZNCVAdnrBiRho3RC7T
	2EiZDJzP7Pn65DkDr770tBJLwDLN1aE4ED4PHqocEIbYrF6xiuA==
X-Received: by 2002:a05:6000:2013:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4ee5318152emr12870863f8f.22.1797839550753;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 07/64] ceph: put the layout pool namespace if an async create gets no inode
Date: Mon, 21 Dec 2026 08:51:12 +0100
Message-ID: <20261221075220.308494-8-max.kellermann@ionos.com>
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

If ceph_get_inode() fails in ceph_atomic_open(), e.g. because it
rejects a reserved inode number from a delegated range that wraps
around, the async create bails out without putting the pool namespace
of the layout that try_prep_async_create() took.

Put it, like the other error paths do.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..3eccf3b03ce1 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -927,6 +927,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			if (IS_ERR(new_inode)) {
 				err = PTR_ERR(new_inode);
 				new_inode = NULL;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
-- 
2.53.0

