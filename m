Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221865;
	b=M2WA+3Cve+u7p9QXuu7nxmfT/9lfz/7iElpGq37aK2//NXPqkKd3euXB7GrN/a0u2Ulh
	 0hZusQMphJnYHyynehqyaQ0qyAPNecUIYo89kMJXrXzqL7aawwhsZcwMk8qZwpBszkpX4
	 1ebMCjLiTUCndEHGkO5uxiPjFt1c171ZS1lPe1EdZy4XXpYe4QlEW8i5Z8RNf9ypm4evQ
	 HdF8KrPinIx7n6BHiYOk1LYtdIWMHoBk4RKKcxpe3vQS66ru9ZS38B6G8RlBnRAAcvBUa
	 DCFkfokrA35Hqew9HLK5WRzXRnXJgBuFIlmmbBFlYgsvwHSfHNbWYfckqlvYIuIde9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
	b=mYoETgVGsvTvP4N6AtNjpkCP4dsvIhCt/b85G8JbLINn2gC9L2oWS7qEvejdDK+0ynWd
	 Zdo6y7LpmoblCNYOhAAFBqZsz9tfU838noUEZonHQvv/ZNEAzbzqfl5xLvh+68yX3oUV5
	 lPUAg6QhxdIiQPUD3E4i8uU19MB2Q5hiVs5zgrldgpWKslAem/D7qhZF5oBo57HG+ltH4
	 otWa20GIZTbJaLo0qYhuRld8fYgRMu4DBkkoHXQqqUrish2mi00iT+FzumcQTizfGrKaD
	 uzDZF7mCPtvvdl6/+v9TtnGYTX1oUy0dsb9+biGUY70rpayVceGlHJXzOb3HcG/fOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqdNDYt9;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD7606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BD7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqdNDYt9
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso22291287c88.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221864; x=1796826664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
        b=RqdNDYt9xE+EFu6Nzfbku78TxBPkBovoRFbfGonUPBe4EdjsK4TYYzyljx4bBI9fNf
         PfTWmFLEJ1jSXqDYK6bysdFihd3E7Oeqy5otOT8+rZ8APvzjcjoYJy59uJ6JkqTuFWtG
         Wy8Zvfozog/G5TDOxwHDnfBU4priqWlKWqj0+8Bu3WINsQ6hfJwaFY1vVmcQr5RU0K3o
         5sf4+1xTEW/EhIo03MwzaHGtXYlx08gPG4rTAydShQXkJcXUT5Hd+m7VAKDAtwZ51YEY
         T5/UyC/VpYaH9WK+mCQVx+fWa6PZ4kEOjDxrQNFQfoJlWipatCxY+RALPfv9h+fZXqIy
         MZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221864; x=1796826664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
        b=KsAOaMjf23JlGKc8kH/VrCeBblscU9oa5DVbdN/dN0Lc5jTNGVkAYqif8ZQkpvq5EP
         XWg+5xzaYhf4KIhU1NIakI+h7vnq3E9U1ZefRWEbQemD4oXUhxXsQOfdmAO2gN17Ftuy
         fAfDwYuPLEsov8Ign5IlEbGYht6rnnxLd0cRPt7eX7zk7XtA2rOZTUITGMF71ZJYHadM
         Vdz32nzPEH0ABfylNqoKFEjzVpwkkukeSSIBOYhwqxRFAJCS/zd1rIZzOCTYzOxwI9jY
         lid4PiJ68Dy3MINEJ3txJRPsKaTIQ0swa8ovwO2J1r/Z7gtITGQ3TXBDiQmQjRHduAP/
         8GRg==
X-Gm-Message-State: APuU4Z++ZUhxAFX6CekVXLp0Nu/A10YDXkqIJ1ZMYFX304UlPxD7ssQh
	vmuKpMVJPNeQ+REooTDMYQxvoh2+gHsPfePiDKDbCZQRCWG5i+yyp4mcdOsTsw==
X-Gm-Gg: AZFdTZdjWbehPjdxUrHM84iwbG78Hru3jOkk9mNKJpvqaJUUOGSSbc8X3Wm+iLLR/Bu
	ZKnyeeTFu0YSV4/D4wYeHpiHcFKMsMYWXwISdRxQOJqN6UbtW0La4RW+4Pfd4zYU5ZI2y1TzW8y
	uydj+0kE7cxEPOt4Nm/PR8bApjvZeh1QAD2KIgmaGPkI+nu9YudmOi0TGlU+alMDjThbIW+YOOZ
	ZIo+DvXSDi/nI/oM3nMkmxSWDuB5oNQmUMzj7WkRL0gzuKIIkCgiLtgiItYbXs1zyNxTcOGc980
	Gu6vpWmCFpvvRNHN/4QYygFJgmmvLck72/gXmBnYdLFuUBj3gfGU/yFqK6/BdAxEz5bWe5EwleU
	rfNRBQHOKBIjVMF5/wB93ssk2QpRZResUYyxwoywbppAiXOjkDgf57l5tJWzxiua6mokKyf8VbB
	/M0ecXN86iNZ6J7P0lTmpan6sytXlxGPYaPF/a5QyXFlKSean6n3OLlGnksv8pRfiFlfVfyH5Ow
	zOHNPZdOPmItj4HMY8cLYA+EP3VVJW9fkTAv7jDVXKh8ePqLygBMgcaUqHugCdYm17TCianf3kj
	5hvKSFgczP9gAR7/jpDu7ZdtPjv+vHyTu6ZuoCEdr1MnPw==
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id a92af1059eb24-1b5888aa35bmr26161071c88.15.1796221864176;
        Wed, 02 Dec 2026 06:31:04 -0800 (PST)
Received: from gye-SER8.tail6a86d6.ts.net ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm85670700c88.11.2026.12.02.06.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:31:03 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
To: stable@vger.kernel.org
Cc: Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 7.3.y 1/2] accel/rocket: put IOMMU domain on BO creation failure
Date: Wed,  2 Dec 2026 23:27:36 +0900
Message-ID: <20261202142737.620605-1-gye976@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120219-prize-curled-f73f@gregkh>
References: <2026120219-prize-curled-f73f@gregkh>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

rocket_ioctl_create_bo() takes an IOMMU domain reference for each newly
created BO.

The normal GEM object release path drops that reference from
rocket_gem_bo_free(). However, the BO creation error paths free the
object with drm_gem_shmem_object_free(), which bypasses the driver's GEM
.free callback. Those paths therefore release the shmem object without
dropping the IOMMU domain reference.

Drop the domain reference explicitly on the BO creation error path before
freeing the shmem object.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com
(cherry picked from commit 90035d3f26e011e16fcf9c5071571f0d956b5219)
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index d981c6a93ff..79135351b8e 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -127,6 +127,8 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	mutex_unlock(&rocket_priv->mm_lock);
 
 err:
+	rocket_iommu_domain_put(rkt_obj->domain);
+	rkt_obj->domain = NULL;
 	drm_gem_shmem_object_free(gem_obj);
 
 	return ret;
-- 
2.43.0

