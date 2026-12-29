Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519770;
	b=K2XQVh1zXNuHmP0W9IgEbg9tK0mvr3VcVF7fctZCz42kQi8+kvPM88F8tk0koGq+xugl
	 JA2dfz6cyMVhk3KLvMvRyaoFihbYV3jv32Vnwilg768E79CwSGjkjEEHyAJZdSjLTEoMo
	 a4vFkRVlJajkDt+acCXZIok1uyQzIXpc6UGjun7gj/nZkYB1QFHzZx+7TPmowo35EajRQ
	 6JMVcq70bxMMlKfmlcZduXUe1onBenV5e2t0YD5DQVaYjxLS1EA6akgxZBdydAFrOBlvu
	 vJRot2G9Q4aTJ5S/yOs9vCflDjPVvsQJaJN2lYj72+RxZ9IoZCYZSriHsFo1k7Dg8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
	b=nhEat+MwQB3zkTVn4BXbALXjj4ycnESqPOoAGy8LQOfpWzhD5uXSQxee4W3FHzWAraZN
	 iJYshPERo6dtRjytlxBayk8C/25dllWPnVpflKlLY6B4bBzhiRJylvZbhPEFAMSUktwQv
	 xSdG5Ll2OTiEkYTYUDRaJWMhpXr84z4zSRpR40zXa2/mdURrFO87UxRd5L8immIO2c461
	 PBxiMxSgJrGnZ9/Qp+b5Wmyq9xatT9yPhtsmatOu/NaQCNmnl+IgQJvMBgDAimLXJPNZQ
	 Lx7OJqmMaRxCoN2Klvlb9g8Wnr1o+wRumkgLHiY3zf2Q/ikzjztZrVgTAuEBGvErCQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2A8606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2201356b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519769; x=1799124569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=s0evzmMEt27DYgeOMvyeSuHsrbumUboWGE5T78900/CmJJoUWaHP0alrej1KexVDw5
         VQRCoDsBFaKLL63vFIP2ZbYyrkm4iThyi7IIf7FkefB/5eyxP1mBIe0BAQ6k642IS21R
         HK7RzdUHX9vLx9IJUfLQt6t97mSWXIB2E7mseKJXX6MRcmt80mAGuqoD7+zfX5bw+y3D
         yQ89P800CgP0nOLGcNL6YmnlrJK3MR0d2i6Yi+cj2GEAG1dTLxEGlAMYaHlWYfS9/jOg
         jkunMhWPwLZ1M2jQyQS4KUMIqukS7IRqUbeR+vnRwb0t2lmbTEUtTo8E1bTlWZH99qoi
         I8pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519769; x=1799124569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=BozEOYSgGKLkZHAFmnsg9mtJ5eeNpuFlyEZYTi8QfUEtWTHfd5o5fB21JNfXJ2xAfh
         noQyjBYF4mcTlhYq3a2vtqaMJs/WVgdU12dcW9BuYz+pl82kyCtLG4TXxjtpaRSb2gYv
         BUGIo2QgzN/qE7QEDTOofOgzt7z5xYi6NmpqEB5hceyC8yNzKqCOo3aTWQHp7wbQaCJu
         iN2GBv7rjyeHa+1y0dcSoK2wH4M7QAif0gj25otWAjSb2v42XptGB7Mby+6sV0CtP14e
         /Qe9oapPDytrog5dewxp8rErOrOBdBTgSlrWsCLCSx/LZt81Nf9VV45UrA9bIkHm3YnV
         ZR4g==
X-Forwarded-Encrypted: i=1; AL+hErFVDH8zwOx7gv1n2GGlldQimj+GbhO4cNDTAH/bXH9uwJcCOejof6w7to9yIMj5H++IGNpPAnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPu3wM9AXGJf04KOvgvn0vRL3dHv6EU0mf0yAsdgl7GjIKs2tU
	oD2GJ8XFav8aBRIDi7hxxD2iZNusiExqxSoUkq5z0aUd2fGYJlDLvS37
X-Gm-Gg: AZFdTZcadW1aadzXzb3y19Blwcd8ASIE6quinu6iYqda6fqpIq4nWQbkROvctLpDQC2
	/KIvQ7TB5+If2lDdMyRCcn0WAxK204uoin+CSYPIhXSGqcaIbTgBp6H7TWUF5msgAOjwN6uEj62
	3WEDUdjfv3E+os3RwBKLNrDMf/3xh30k6OrfscqgRcDMC3UbTGbLOifJ3X57ZJzfjWYNV5cjBhS
	Tf15qs1uLzvvUFih/VzSyWaIDUtBMEyA68QZZh9rj30kyje2TQwhODE9UBRfq2u8HZKV3JXrEAH
	/RrvkZzyjWRDjLpsF6sm+//8KNC8K8o1QdBshQqYlleozFCBnOj5Bi3xkel+9pmNAjjRbhCHZk2
	Jp7iXnceAAAjRxu/x3bH2YQIQ2Q23R+pXmJlzuKNC4qEpY6KiVdQTkek/OX8lta0Pg7RkacAzTI
	4GcYNYSm/qYE5WUt94m1q2a6zyOMG0KHKF3joQbidfuuOy1XHJVck328b4h34B4Istn8Q70pQPr
	Ph5qA6PD8uQzKBrQVpHztQfABuczSKFGuQg7FnRbA3ZA7G5ebwGj99zh6Uut2gTFGLN1GPl4S6Z
	GotEhHbwRFjclSqTO42oZsq59gYzYoqKkBXN/R1IZcRFo9+hvcf6UJtSs6V116y8ymMa8mF1T5M
	1XAAAkeOZ3qPCr6duhmk=
X-Received: by 2002:a05:6a00:4fd6:b0:8f2:2617:d67e with SMTP id d2e1a72fcca58-8f274de81f3mr17245160b3a.24.1798519769322;
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm21122726b3a.5.2026.12.28.20.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: hva: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:19 +0800
Message-ID: <20261229044919.2618443-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev). Because the video device node
remains registered in between, a concurrent open() can enter hva_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before releasing hva->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated hva_dev and its resources to
a reference-counted V4L2 device release lifetime.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/hva/hva-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked MMIO, and verified
  10/10 iterations reject post-release opens cleanly with this patch
  applied. Not tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0dd..b3f0e8a1a 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1336,10 +1336,10 @@ static void hva_unregister_device(struct hva_dev *hva)
 	if (!hva)
 		return;
 
+	video_unregister_device(hva->vdev);
+
 	if (hva->m2m_dev)
 		v4l2_m2m_release(hva->m2m_dev);
-
-	video_unregister_device(hva->vdev);
 }
 
 static int hva_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

