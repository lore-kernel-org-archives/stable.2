Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512290;
	b=P75Y4B7FHAY0S/ZUgfsujAtb8vFqzPFrAQs/uGfVTa5L7zHdbpL37DEXN4RgcUOvPNHP
	 e+iBB5HPlDuijf4Ij7r8P4lunCd3uFY6LMSCnMQW3PAQPOFzTZA1vhdpE4GUwwqq9KupF
	 aBWKx6r1WksQjmukwD8K5va2soejKbcXXEKr08FfS5/RAqVkpqMJ+zpX13e+f8uoB4WBc
	 nVn5qAYHsbNlwb0PN/zfbzKOuSFFdCo7qOUbS0ntmCsHrXVSDRrJ3vKIjWcmZQmUrIFqx
	 HCtL52+TdBwRJUi6SszOneP69VlxNY/uPS+ps34fuQrcrBljXRQqu0d/jZnHk2cIyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U4atKzoHjpiLf+BPVH+edjplIc3ZHJ2mQr8qfPYbIPg=;
	b=mXLMiCVwO3ilQEVY0VptnhGSrxqn5gXUeo5bfJ+y0i9ErjoFuXqd21/BbUizZk0j5gjT
	 P/6Xyt3FLCBItblnU2wNBLokmvpDO/kfj20djs3LbvUv3k2sgA4/lZAZ4sWKt8p6hnESe
	 2fLXi3DYwRb5vCfDk+ZDkBgJkIpRL9TbVKPPwhZN6oyAajEXe0f+pkReb1giGlOGNWZML
	 0UqU/K+Jm3fcch2C/+IjCC5lhZBp9baIYH1i6+EnKaquKYbBKijma6+rMP7K8D3znJF6S
	 TeOj2//457aWthBKAxgZUqwQtGjzYOIfpwJiCJw5VtkKNOHStGknTxmj3c4NfaMJdwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF3a9q8N;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC45B606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC45B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF3a9q8N
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52748f6330so105531566b.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512288; x=1798117088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U4atKzoHjpiLf+BPVH+edjplIc3ZHJ2mQr8qfPYbIPg=;
        b=GF3a9q8Nx/cqXjpSFNGnoNasXdLfWrJ/s1Lv993Cd8Ft7plaGEEcojmT7F+f+oKRFH
         GBabXyWfDU3IqUYNoRhEt/RRfN1uiXJDEY5sAyu3l7FVUmfsCgYJH1LjMJjLIVTKjCUq
         EpBE2IBHc4ePdbmx4EiO6mlRIYlsJRzbiV8Uh5xEjAIw0y7Ff3fEuztmC6TOvbP5QOcL
         bbXhUp1wNNZ4l8yLuiohiz13cLbe/7H58b/hJN3Pry7FaRAe8QfnAqXH57w9qH4bP1st
         EeryHSmWx5xJh4zjSqvawkrtf3obG9uzQwQi5KPoATqV6Z/JMBbXa075+TTkcJF5s+q/
         MKuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512288; x=1798117088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U4atKzoHjpiLf+BPVH+edjplIc3ZHJ2mQr8qfPYbIPg=;
        b=ZfB6KaEaZ9Fuq2bEwuyKEr5pcIKJOY56rjpm5q3pwx2i2vCQM5OkUX/AQgPQDH1jDF
         i2PBfMt2kx4HCCSZBgEOp0IZa+DyrWgcVb6nZJPIpfD7juActAp3H7Fr9wnIcMg1U1em
         17XMfzR4vm1QxCaFoSf4j42eEbGj99wGnfHRQnp7ESFVps0GdrowfppDk3aOy14z5/fd
         KbPCPcPVdwScfnpyFfMyDobouZjIPknLxR+iUKVMinIgipWuJ6RbjG1t5CkEqfuAkriL
         /2g/ECRfxAewbNYNUJAe8JDLvXWhkp2x5I/CPhVs12VZS8x6jx7FuHieQZji8RbLjksO
         fB8g==
X-Gm-Message-State: AB4q+uHjkcCcRqGHIjIuoVxIOf2SwFGkk6lgohzBGQGiyvubXN9ZeI8V
	zoyXIM7pr0/ffAQAfE8qJBOjm0zGkOC3pNxPPCcDebTOEAQdh+RtJush/x06yO2r
X-Gm-Gg: AZFdTZdxJGCNXX8RbXl8r1F8W2d+iKxQf/7eIeVsC3GW7UOEehBEMGFaVsbcvVU8dZO
	56XsJfXgxal0KpliR5Wx8m83U+WwB5MfC4aOBPjM/rsEzSWPb3zRnziS4JBrQ25W9zAHHOjyi4m
	2RRDS5D55IwC6+FlSEyM9N2+mj35w/fzfSzHKryM1nekA0gpIdXZhgqzNBWWXTdmLUicoTp7HD8
	9yWRwcWY0uRFKg7HBMRhtf9w1V+1cd4W+c/hD4X2l45cdR07msBwVxgjIeV9oD/LPWBuIAxuAs3
	7i1kILGA0Rai8AsHsl1tNrxHVBIzTfUS1cDVAFx9ypcxSKWvC2qaCUNZjhrqgS10UmRPwXLFgDk
	UVUv9l7WFZrjeLdxFioexm0LetFEG3TmfWXhAs4xmujeFPTaQK0+RPcJA9Mfp2uFRNPigBrCuKx
	g5AFqu9SRLM8ArKnVO7Gq6KeB8d8vTd5j5gnIrfe2yw4cyN85FeCS0k5XTSB0ae4J4tCZNSUmCW
	INuJT5WNRP7YFril2E4X0b71cNOa1n1bbUURiE4XFfal6FF2hS8LPdfMYJJpGBu9bs6BHznQPOP
	3W4lStbxE5w5BpcIce8zC9JGtLGfw5K/m7icPRmMyZd2hVQvUjr6dg6xqbFh/2/I7L1oNleZXMU
	o33vjTQ==
X-Received: by 2002:a17:907:3c8f:b0:c56:77b4:8893 with SMTP id a640c23a62f3a-c56a35c455bmr129432666b.23.1797512287819;
        Thu, 17 Dec 2026 04:58:07 -0800 (PST)
Received: from cherrypc.astra-monitoring.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm148434166b.51.2026.12.17.04.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:07 -0800 (PST)
From: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
To: stable@vger.kernel.org
Cc: brauner@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 6.1.y 1/4] proc: add proc_splice_unmountable()
Date: Thu, 17 Dec 2026 15:58:03 +0300
Message-ID: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Christian Brauner <brauner@kernel.org>

commit 32a0a965b8a5b7b505babae2ee10c513ede376d8 upstream.

Add a tiny procfs helper to splice a dentry that cannot be mounted upon.

Link: https://lore.kernel.org/r/20240806-work-procfs-v1-3-fb04e1d09f0c@kernel.org
Reviewed-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
---
Allowing bind mounts over /proc/<pid>/fd/<n> magic links can leak
mounts until the process exits if the corresponding file descriptor
is closed.

This also causes LTP's mount08 to fail on v6.6.165 and v6.1.195.
With this series applied, mount() fails with ENOENT and the test passes
on both kernels.

Ubuntu has also backported these changes to its 5.15 and 6.8
kernels [1][2].

[1] https://lists.ubuntu.com/archives/kernel-team/2026-August/171300.html
[2] https://lists.ubuntu.com/archives/kernel-team/2026-June/169274.html

 fs/proc/internal.h | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/proc/internal.h b/fs/proc/internal.h
index a8a8576d8592..9e3f25e4c188 100644
--- a/fs/proc/internal.h
+++ b/fs/proc/internal.h
@@ -349,3 +349,16 @@ static inline void pde_force_lookup(struct proc_dir_entry *pde)
 	/* /proc/net/ entries can be changed under us by setns(CLONE_NEWNET) */
 	pde->proc_dops = &proc_net_dentry_ops;
 }
+
+/*
+ * Add a new procfs dentry that can't serve as a mountpoint. That should
+ * encompass anything that is ephemeral and can just disappear while the
+ * process is still around.
+ */
+static inline struct dentry *proc_splice_unmountable(struct inode *inode,
+		struct dentry *dentry, const struct dentry_operations *d_ops)
+{
+	d_set_d_op(dentry, d_ops);
+	dont_mount(dentry);
+	return d_splice_alias(inode, dentry);
+}
-- 
2.43.0

