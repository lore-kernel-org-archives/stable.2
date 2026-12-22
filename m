Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939563;
	b=wqU7VkUns5C81RfvemSKh0iK8BxrqmxrOSqra6Im+VqD3tXHdS3t1WB2REA5FyelCCMv
	 ETDkXMLQqDly+J3l4ZfMjHl4iNeEmFSwSfsTA1IQgU4UyiWEFr2/IY0j6A8I/iZv4ZyFB
	 v8k1SBNrAGDGhEYIHpwwKWRudZb+ejLxnmIVnoxuJBKzy8M8TdrHVjD9fLjt4lfmv5IFd
	 XxANj0LdCiizO2CZeO7E0r+zgTQcv2zUCfZ4o3w+LB//dBUzRxpx8d/5nkAs2zBnzoFwh
	 BpFyawEZQKlT5gJ4LvzqXC5eEKUMgmJ1Jk9BNIVDA1pJUcXmKwDNB6nTVFd8ILRc7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
	b=tUI4UjUwjBuqamM7KtY9x3i4+uH68hVFFmRFNNhL/KCIMJABVA1Ik+cEXXWELAWxu5i7
	 VgprsqCQoepqZm+AlNo2/w+GdGN7yNADQC1qbD5JnxlDbm7VLwa9LEnBMIFZOCO6OxDAl
	 +J2jdyBlq3zQekBybp73SWuw54cekpWZwPPiJazPLVbltNc7TabJrNo7M8NCDbZ44haiI
	 8KvmPCbXHtkRcWvqT1rkO/U3t05Ndpb2YV6k9Gz1+j2uN7fqKeGG2h2pJVbPtKMwnPQq/
	 MSMkBG5zgfY8Gz2Q0JNLz0pOfVwD1F4VpBcjlh7gnykskTmNBkjo9rbK8ZwQw8r3V3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtrNi009;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1DB606A681
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1DB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtrNi009
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso373092a91.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939561; x=1798544361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
        b=QtrNi009Br4SWifqDrNu3e9E8B5hLWCuIf33LWzwptXQr3LZthuszWVjOjHGswEH6t
         RoZSbly1xYYMY1DUezaaIuHHCTFG4wpOJ/vsFcpi9DpUQAvmGAOK+57TQBnkOXOkdxLF
         9xHRQ3VhkxrsUqxHyMs0D49PGGGZ7370xWgY1l4lw0BobloFqomwq0ZqhlFSFD00o/Ce
         g/AR6Sw1ni9zZJdMgal+dYQ1JzJumUL3MNmZGDcVWjsw7yf0Gkeo0E6GVosP7+d+zMsG
         F4Z20GxrbEPo5+y2Q7BOLztgRbqP2SzKgf3uzTVHMzceubZkClD6y55LyG5UaEljIEu4
         GgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939561; x=1798544361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
        b=AuGSPIADqo9Bp65Nxd5XYY2ZWGDkoyfHthdb2v5HeS5HcXnrcRCWbPPn5WRPqT5gkM
         WjklMAOd3WYy0jnhA633EANtGu16is6oxxlcnaJQn4uSy/+fVqshyPWatxx3z9ljOM3J
         4pUo131ovCgmUL46zRsSRbRvKPx9lIeM2qhDKXHQzQzLnzuMsqMenJhHZmj/ynccV0Fp
         vc2BI6o5DF7MzttVg463dLsrc6KgqiTCbe1CQ/XhJ3N8gRyrGDj3ShdD7ZBMAvcK3/B9
         pKVivmwh4vEdiYKRaRbKQ+Zmf62HCLWX/6PdD81t5SCUp6AVOheF1pBdGAemlIb/9DFx
         dBjA==
X-Forwarded-Encrypted: i=1; AL+hErET7NbvuRInyQZcqhLkB3OUkZYVtIZiuZVf0/AcqiGtA9rUTeB9Cbvo3YaBtET/w1djlBhUtKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8PqNryAnOT8zZzgTC3ze9+huhqf104A6HS4wyXID/mq20vaYV
	heccAXY5v/kUBr2xGDq+xApU/KGG4uDJR27EhWPF9qI3IePQEdhLQkY=
X-Gm-Gg: AZFdTZcXffFHxHMTQEtPelb8vUiPxIWyNIRN7GMqrfQ6AQHdos5LKg6v2qR/XaXvW2v
	o/1S7ZiR1lNpG+gLIDlYtUqa9r/8MrrBQDgejPmDXJeVtiVSEQKZvHsKpAaYNLhLXZY3MaCcn7e
	wVHgj7n2sNvMu4v//nDazHUV2dr1ZEXPukh0+se3fnyX7LmoR99joH7eYWhRKVeEbQd2lpvfXPs
	MW644Ykf2rXhT1VgRi8Kj5GWGo9V6Z/6pkQRy0sz16hsXnD/aw35eP5AxUnGLeixRY8Yif0O4kl
	Qu6e3mpj8XePM6rvsdfDemJ14roVz8RDIQmQE8mtWZ6fP2AqtxIi8acl4iiXgxdftyHAEm6i0zV
	O+BRBsLKIzKw2iLXjEYtrNW50Xjb5oFDWoriPp/cm/XxqBywsbVUxophIR9c3FeHHsu9A5h4dBT
	uOf20mhc8vRyryJ7euorXLnQFc50AnZCuaYYu+sLIXg05+HChPq1Icmbk45m+Ef2azjWWgW+PhP
	yVjUcfjUS21JpNWNrdRLMYTskGSpOjDKVkS2Bh1LmfdnMkyGCRb72WjVEmEPLiV4YRXVD9GXPb/
	3cBrcb2eac6fZ9AIlIkwo8sVrVk6fiDhUl22ghuWP5AWfWDn+8QR05EDdH+2CcRnUTlPr0cDb0c
	MaqRztsNEYox5DQ==
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr1630414a91.54.1797939560459;
        Tue, 22 Dec 2026 03:39:20 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm11583277a91.17.2026.12.22.03.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:39:20 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: David Airlie <airlied@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Ville Syrjala <ville.syrjala@linux.intel.com>,
	dri-devel@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] agp/intel: Only call intel_gmch_remove() if probe took a reference
Date: Tue, 22 Dec 2026 19:39:15 +0800
Message-ID: <rc-900-20261210-vc-476-0b09c02ea4af@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Since commit ebb7c78d358b ("agp/intel-gtt: Only register fake agp
driver for gen1"), intel_gmch_probe() returns 0 to agp_intel_probe()
for gen2 and later graphics before it takes a reference on the shared
intel_private state, and agp_intel_probe() falls back to the native
AGP driver, which matches the 830M/845G/854/855GM/865G host bridges.
agp_intel_remove() still calls intel_gmch_remove() unconditionally. If
root unbinds agpgart-intel while i915 drives the IGD, this drops
i915's reference and tears the GTT state down under it: the scratch
page that cleared GTT entries point to is freed, and
intel_private.driver is set to NULL, which the next i915 GTT update
dereferences. If the unbind comes before i915 probes, the count drops
to -1 and i915's intel_gmch_probe() call returns 1 without running
intel_gtt_init().

Only call intel_gmch_remove() when intel_gmch_probe() returned 1 and
kept its reference. That is the only case in which agp_intel_probe()
leaves bridge->dev_private_data pointing at intel_private; the native
path sets it to NULL.

Fixes: ebb7c78d358b ("agp/intel-gtt: Only register fake agp driver for gen1")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: x86_64, GCC 14.2, W=1, CONFIG_AGP=y CONFIG_AGP_INTEL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds agpgart-intel via sysfs on an 830M/845G/854/855GM/865G system while i915 drives the IGD.
Found by our LLM-integrated static analysis tool under development.

 drivers/char/agp/intel-agp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/agp/intel-agp.c b/drivers/char/agp/intel-agp.c
index 4c9a79a0bcc5..ddf133798578 100644
--- a/drivers/char/agp/intel-agp.c
+++ b/drivers/char/agp/intel-agp.c
@@ -811,7 +811,9 @@ static void agp_intel_remove(struct pci_dev *pdev)
 
 	agp_remove_bridge(bridge);
 
-	intel_gmch_remove();
+	/* intel_gmch_probe() only takes a reference for the fake AGP driver */
+	if (bridge->dev_private_data)
+		intel_gmch_remove();
 
 	agp_put_bridge(bridge);
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
