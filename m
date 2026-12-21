Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815942;
	b=DA7i3uAPPwl4lKBhSiXX5EBJHblamsteTZVNhG7AAaOUWON5NBNmPuM5APCe5qL0gS8M
	 3eduVzpXzm0WYTfeeXbPUx3UmfWQK2zG66qNH5AAEOL0KxjMD8AjmJ5PiZ/7TPxtDKFuf
	 huNxskHPvQaOp59Irg5MPqBDnSXUMrRTjgHxHr33ezgBSiUYcEN4/88/dIwGK7kWs6bzh
	 gIz1yGzahtaGG5kYXxKlwqB3X65FbmZXJjb5bskFGWYN+yGW3gl80Dh3OnIWGu5htQbmh
	 kBYheSASVo3boBO8Lz4huA0CgjgfRpRkC1BATkdM7z48AFSK2n4ZNDGaSmKKYSSyz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
	b=l/ywuAxGVJlOgiSqEU2V9ZsDenZmrdyaK8sm5oPE6I4U9h1karaTea/5GzmSlP56Tj03
	 T6vSaQuju5nQpm9YOe3cRWdhfcCmOGLH3UZNYom9pfCVz4JSsKn5yWlG4pxn0pjk1E3Gq
	 V+ZB82A61JtUiaVO0nSzXf1M5OEfV0GEABPbklt40NflOVTo/WWs2UJ8s9F11pmPb0g9z
	 64u7EBeX4uBUHRN/7iP0+UxlxplyPywXZ/u8OQcqLubbjQ1V1CoeRAueC7WEaOv0N+NyN
	 Swx16nA9Kd7Q/g7yO+9gsJJhdX5utjPChsembSHjXGjIHveQmUX7DlybGatCKqZrrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHJ1uli6;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED885606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED885606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHJ1uli6
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c9138f7edso446866585a.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815941; x=1798420741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
        b=hHJ1uli675eu7iaz08EwgHPYdzyNtM0Wz0+/wiqYb6vfM5HtgY0WJvUQu0ILiNa9q5
         zxsI9lP8FXkKJHmaORb8LpH8l38BxDwzuk6mZjD85BsOiOad5YPVNB47KdylqRTJNS9k
         +cflQAENs/V3NgztUJ5S27s0OL8P9ueB5r3wDp2bSYTy2xaVGLUtWyA4il2lNO4fuJjY
         quVN7Dzj7NCbuRAVFuRsaZONxeehpO+vevE6nJdeswmGvnnwVP0kF40bNcS76QypgbT4
         1cq9d49qt2THqhogqGJjm2oRrBYqWubzUZe+medp0lo+EPHpbuQZfLwuXxAtE83bhMhg
         xWwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815941; x=1798420741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
        b=Ppd5fNLc/mrKo8ica+lE7ECbdRytaSF/76CLY7CqHrHWFZPE58zHSedex1rslos3VR
         vSzvZ4qA/KjJXzG18p+z9Ft7aclH5VszK/HesSY0xudFZl7wGZlcmuWsLJ8EvOTdbzJG
         rQOLQpAgltZmyw1awPl8O/LFrbA65V8wD8zPBa4AY8YnHW9uzPej2/N666S+uyg2u5Uw
         UVJU44ItwQz/aYuQ7/KNi94zw1CbGAAqd4wfN7kUQ1I0GjpXJV725JJj8bCH2J5zuGcQ
         JSBvWmuo7fzt2zZo/tPzHxbkf2Os2ncHDxVmMG97JEVgMyeHEMgBsm996igG8PWk8So2
         Z7NQ==
X-Forwarded-Encrypted: i=1; AL+hErH1yTKd4a8zswFHXRTk5oNchEiOh1mPmeVwuK5NUhfPIVQzqnvjWDlter4gHOYza/94TelYn2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMt+usFrtRYMO9I/PjAl1qCItGoeWJoOFeCm25oNx+xVOJYJjM
	l2DKjWxf4RmLFo/Pl6hFvG2jGUIE4Ey8GUY5dbOJrv++jI0NXMjL7ggU
X-Gm-Gg: AZFdTZcQqxSSUGfhtBXwMbAJpD02afNlxzWnZhEvwbYs6NdQftoJmW5aTqYSxmvzNrb
	rfXu6ctXZ6H9jXAanRuV3Ul59pK/dQSDiyRK0tHpR1LCXw08UziQjpZEBuCuyNjZhDJsIeiEc3E
	ZRvVtw15PIUPoJJu0hyo8VY5AN0/Y++KNiejAWPMY8w2wHznE8T2GQvTPsoKE/HqqKDuqZXg+gu
	XrQUHu/AVH7fpf051grDkVhI7nwEIFZQ6AShj8WKSMjkMc4m1McPUR7C9ZB6wJaYNMv2bHNd4Nx
	NweocizPHUV2xK3GrqXc+adwejlpXvaMPapz89jo4lLP2HKB9WVZvZLIC3zetopHdAJDbP6vlre
	qHtRYUVeobGKIxZBf1+vJhCjnoiA5a8o38dq8mATThKrcH3qvcGZll3xj1BhU0BOHbTuMc+gGaC
	x5BooHGxP833bMYPBLar0/qefsffOjSfnRw9MyxwCVF54bzBoFWn1qzRYaWUJPO51yuKV3qTTk5
	s+MAylXr81uBEcYivPGKiqbhiSuxU34Rkopz+/2zBbpeK44SI2i/grDEnbtHLSenS+MqaUyZw05
	vZCuZg/vOJGwt19CC7tOwpznqKSu6LQVGyG99FepK88DjpYbHrBAhVLx9Q8wctjUnVAi1BZfz4S
	RVy/YRDQoHMPniCo9El/gu3EbVsGqWA==
X-Received: by 2002:a05:620a:2616:b0:949:bed0:b895 with SMTP id af79cd13be357-9520c32379fmr974295985a.72.1797815941023;
        Sun, 20 Dec 2026 17:19:01 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm437126585a.26.2026.12.20.17.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:19:00 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: octeontx2 - Lock engine group teardown in capability discovery
Date: Mon, 21 Dec 2026 01:18:45 +0000
Message-ID: <20261221011846.19515-1-gyf161023@gmail.com>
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

otx2_cpt_discover_eng_capabilities() tears down its temporary engine
groups with delete_engine_grps() without holding eng_grps->lock, and
otx2_cpt_dl_custom_egrp_delete() checks is_enabled outside the lock.
devlink egrp_delete and sriov_configure are not serialized, so both
can delete the same discovery group at once. Both pass the is_enabled
check, so disable_eng_grp() and release_engines() run twice, which can
free the microcode DMA buffer twice, decrement eng_ref_cnt[] twice and
return the engines twice.

Take eng_grps->lock around the final delete_engine_grps(). In
egrp_delete, reject the request until the default groups exist, like
egrp_create does, and check that and is_enabled under the lock.

Found by static analysis.

Fixes: fed8f4d5f946 ("crypto: octeontx2 - parameters for custom engine groups")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Not compiled: driver depends on 64BIT and objtool could not be built.

 drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c b/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
index 465f00e74..6907f6b79 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
@@ -1591,7 +1591,9 @@ int otx2_cpt_discover_eng_capabilities(struct otx2_cptpf_dev *cptpf)
 lf_cleanup:
 	otx2_cptlf_shutdown(lfs);
 delete_grps:
+	mutex_lock(&cptpf->eng_grps.lock);
 	delete_engine_grps(pdev, &cptpf->eng_grps);
+	mutex_unlock(&cptpf->eng_grps.lock);
 
 	return ret;
 }
@@ -1781,12 +1783,19 @@ int otx2_cpt_dl_custom_egrp_delete(struct otx2_cptpf_dev *cptpf,
 		dev_err(dev, "Invalid engine group %d", egrp);
 		return -EINVAL;
 	}
+	mutex_lock(&eng_grps->lock);
+	if (!eng_grps->is_grps_created) {
+		dev_err(dev, "Not allowed before creating the default groups\n");
+		ret = -EINVAL;
+		goto unlock;
+	}
 	if (!eng_grps->grp[egrp].is_enabled) {
 		dev_err(dev, "Error engine_group%d is not configured", egrp);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto unlock;
 	}
-	mutex_lock(&eng_grps->lock);
 	ret = delete_engine_group(dev, &eng_grps->grp[egrp]);
+unlock:
 	mutex_unlock(&eng_grps->lock);
 
 	return ret;
-- 
2.34.1

