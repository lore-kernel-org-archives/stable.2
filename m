Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519782;
	b=h19k+DxvMABefZZYNo/q/YYPFhZlAZDqzSMpuOg5nni+YCW7TcnrsDHTO3pS1eNoEWP0
	 19uDUVJhLvlemVL3olFoaVTbkLZp5LoJq0q20H/BXt7SXZiCT3G2d+wXvm65rO8DAO2YH
	 jMi7/UC8U5kpO1UE8PGxHCWUDnTiqGMoIVxaYHsAb2KQfvygzMWSUQu4jlA7ZFz/NMdOe
	 4pTzzlPJ+E4cAb3l2lnQB3ZxKp7y9S2x18kMGg5F03nHpAc4fjGtH8KmRvKXh1enGDwhc
	 wG5UZv0dC50MW72A09Ur1HSP7nQ5SO/U0pcfgty3xKHV+Vn3r3ldANREbsX1PK5OMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
	b=AdbsOq/PVidX4bP7TZUsvH3GAcrVylcnO5VcADXjGkT2W6ZcskyfmLrWZtRIMJFwqI65
	 02EIPo8CNGuOM+UT1m/SY2+Wix7y+1o8DcKFgoBTgmdPZw/9oPdCLBUihb3CwMxtLpdgF
	 ab5sohDfzURQ7ocjQGrUbBbNwX/f3wzjGnIEdMG+6emhjeDBTb7e4hCXCziR6jVyfRkfL
	 G3SfOqbnIDgTD5gxhp+BzdD12zVpSg4k4kj+I3SCJ+9M7ye/eXCe/nnDlAqPghW+qrrM1
	 hfW7yPoEbvAtoTFdkWOWQYBbHIAj4GSclTVbE0zk9bs1oHom2kNQKjjuVqAFZRj+Vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91510606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91510606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so30398075ad.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519782; x=1799124582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=NZHrlSD92V1q6xOb7Z/SSrc0EPlAOB5no3Sl0XkqTxEKDmMarp2+oh0TDFspNhm1KO
         5ZJG6lslocXEZcUr75tWw7UJP9rgNJlmjMz/Bk5HWsEQBNotITz4KPi653FDV/wlC3mp
         giRthQDDFQEyDRqogS0EZ8CXh1ewV8/AWfXBb0irOxYAvQyMhdSwmNxx4nMNFuEfQd9z
         QFATNaGzuU4Udjysib0tsXdZQfm5nDISdWFS7U9CI3/K9neQ9fXx8cGPKugGM3B9NSPK
         rJLN628bGQKED9Luad56crR1mVwfKPD20NCPAWddwWU0H9Rg+LS2TbNcG315c2ONe+y3
         fEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519782; x=1799124582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=qjJsHE21dYD8SimN2RaDcQKRoOvK+qQi+/8uvEJLbBu2axGyS2zGxtraI3cmtxIStx
         AhgNqrtOUFrWP9lJ5ZjCQ8589jB0vlFgrvREXrJW/5cUu9NSQDmjNzWwgvHGh3SK4EoG
         OT+TfBjV6CGFFlY6BtIVtHhUiMvOckpoUaUk/9dExuymLKsvSLcyBQv10jarmw0yVsWu
         W+nW1IUtTV0EtG+7sSBVhmU2XWRWG0mPU5A131edoKlp2+/cCWLcNhIBQZY+OfRMN8A1
         zKlM+gDxXwi/hQonapkA8DiGr0g0PYyhRD6Tb+lAm1Sk5qW9841W/EFv9BOdvqhLUl0v
         IXTw==
X-Forwarded-Encrypted: i=1; AL+hErEm9Ck3NtIGJttboXK7zXQ2hmTA/b+MTcvhJDHJVJp/si5ew0JwLd69UsrAo77pktMbJdUpG+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXowA1ibOJu8QMoVGoQY3DQCba7SGzcvFPsOkrbG5tYlbLf5r
	Qucz1qJw6ZMSE57Rj62y1VmWv7So/r7z3lt7d35NUVJkCQuaRrDaC9mH
X-Gm-Gg: AZFdTZdQ52U/fRmONXlw84jMfGc9UbLkyUzS5holD/XYMPDYekfWkmR3MX38u1T2YpL
	v4MNnWfos2k0XxarHAAlZkUhjxx0fmv4z1OTeA7YwZPb9/aVnRDIWjcNIYqNMkW9lxMTPUv/Fpf
	gjvjvn7nLbTzbXruxs/4/kwuctP5QCLxiNSI+iRSGeKIjaJ4K/gyiQ987Mao3/MszO+ns/uag3Z
	SYY9Mr6JTt8oWpnNXDRiAc+//sI7JyIGdnDMCZ23ViID0ef4RAN0I2I40llbAM8gtW+UruaJMQt
	RumUjCFmtF8hmaEsFV09qGLS232vZP1w+kj9QYOyaOVwRmfjcmk7Mnn5/6Rtfq+yvUOMnbzgwbD
	vdmj6dUULJT/dqFks11Y+Ts3eEy8XtweprlO7Mgs0j4HVsMLI/MiOyKvae/BeqnmJSBp1Lqphr/
	GhEUYMExqyyDEv4c8D4L8gUirmSyTqLrN1Zlvxd7LG9i47BdUulapORaKjFpR8WUoQ2UrzjnbBL
	TWvhH+u5LxGeQqqGq98p+G7j/4sp+l3evmHQRkeEvC92O+xwBvrpr5vmFtKymLPmA37OJGqLiuL
	JvIsL2iV26ApXS0nZoeC2zzML1IRJsChPJV/wdWJcPrK+Qbq3CHp11yJ5ZEDJ4yrsl3y62G54g=
	=
X-Received: by 2002:a17:902:fc8f:b0:2f7:13f7:52ae with SMTP id d9443c01a7336-2f7659985eemr123419595ad.14.1798519781859;
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm198340405ad.19.2026.12.28.20.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: delta: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:34 +0800
Message-ID: <20261229044934.2618673-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev). Because the video device node
remains registered in between, a concurrent open() can enter delta_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before releasing delta->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated delta_dev and its resources
to a reference-counted V4L2 device release lifetime.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/delta/delta-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module, and verified 10/10 iterations
  reject post-release opens cleanly with this patch applied. Not tested on
  physical STi hardware.

 drivers/media/platform/st/sti/delta/delta-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6fb..bff21ad8e 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1799,10 +1799,10 @@ static void delta_unregister_device(struct delta_dev *delta)
 	if (!delta)
 		return;
 
+	video_unregister_device(delta->vdev);
+
 	if (delta->m2m_dev)
 		v4l2_m2m_release(delta->m2m_dev);
-
-	video_unregister_device(delta->vdev);
 }
 
 static int delta_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

