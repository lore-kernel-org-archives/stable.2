Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117204;
	b=jGJgpgAL/thFxsFxJ80t3wtP43IHHY0jFyQ6GrRrFleHSXJ6F5J8C811rcghNQ3MvPcT
	 3v99Ebr13J+/a0x3kh0AodSKiI9hbk+l86+hyhpOKX3NZN5yhY42dySRrWA93ujDc7qQd
	 JX6dbs2vZGm3QULoKDLYwFCaglrzxuFtV3XucQzr9beoBAdT7knO1AhYFECJcT48zzhQp
	 DhNnpvACj/TdBspLJ+qBJzgf8JZY1aVAjykUK704P0g8dfwF+wvzc/gpUID1CENJlYJgB
	 qWy+HMaWrS0h7AnzQqd/tSOMEnaZScI9F21lgQ6TFQniulxAQR1gnBn2+O7ivQL2XnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
	b=Ba6t2Jrlbs4n7jXbPioi2c8Oy+COq11xE+ecQ+rM6Yu05azg1UFuq11cDCCxA2MOK4S2
	 KrZzaBfPAm5ycAAfXU5Xl6ihFWMqPI3SBGoLC7fYaM5WSgDfY5h0/wChTvXvWYH00yFzh
	 y04NO2zaVQ3YFIA9r1cliX/AR+UWLP5XIbWwu/TMEKMQGgBjURD1A02mj5MXfZUbV7dFs
	 VDkNDYhgX45uGE2RF7ippwfq5sXLx18knuESc9zm/eysKfwyux8FuQaxstqnGfCt9h4jD
	 uHibvJKa/oOaUM+rL48nB+eL6ALNv3Jlfj0FF2Gw11sfPBoAplqL96NmbbHsPLf8o5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E787606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E787606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b92735a6a5so16482187b3.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117203; x=1798722003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=Igoao2VWtb13x0hx4cOttgoX5tgKJ+qJPubweZBfJI2oIxialMxVJ1EMrju/QzQCGD
         6moCdt4YGZhXCGgB0yghrpGY7vjDXFGfTPHALwexnMwdNlCwEhmdJgWXWjZtyErMfxnI
         OOGaMiyUGBzG4TtQNrYf/yNG+tBgOEDXY4QuDT+clIYSmLHWG3OVYW4JEb31is6Vkxw5
         W50PpfP8YlOi6pke0ZgPWpFTrFNsmjRHowgGuvVBP0YlExwZFlGUWWs8CoCSfx6KK4sv
         AnoIApS9BOFbLi9MGQjFKsvidL2GFzpdMuru6fr+U+1XHGoU80mbIqT0qAAOBQpA782/
         AbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117203; x=1798722003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=JaF7CqocOTY+p6XKF94omdXQoTI6Zp9PuuWPgCpE1fUkFweEW0RTxvzPUNpY8uozzh
         +Lt2CltXiHlNObkqhD2pfo14YmE9XBCXYXbm3fSgmajOX8XCzNIXfiwrsdP+Yc9i00K4
         GgFoaIhfzynWWv0N1/hIdENQPHTeLHU/1Ru55lmmtNAWXOdcAhP6ZWIBYMJH4FGgbwWL
         IynHAswXqXCYECQl21BHoMO5eMC5KTvmekDqCyy1CHbB8ur3hpIBY2nt1z+P0PT6wo0J
         tZOb9v9KlQraPq7eJ5Y2UPCYsS5dQjG/bNMMS62pATiWQ8Dtv4pzef01VkhBGIv7LurB
         hpBA==
X-Forwarded-Encrypted: i=1; AL+hErHZhhZwbboy3ZTVrA90BC8QSKW6LRGpmim7UrRtXDdtKAvtzhje+MIe+q+QtKFIMTpZRvVFTjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfJ/h93NpSHVpIT/iWaXD7+13a64S/AkeK0Z5NQqVR6KuLJwBJ
	YXVaRo2gTEJ7+dv2X8k3IFhoZBanooJZlMZRr9RTCM98NzZilOdImVLG
X-Gm-Gg: AZFdTZdXxEblHfPecdk5VmRh6rnQkUz5EPEwnI2b9iV/8sCNx8RlIkQwNDoCETDg5J8
	bDnwibl/PO+2IRajigR7qlD+rONWesFwltTs56rlpi2SdwlaadS+7VT/idglKsAz9Ltmh5edGSd
	Zwbe1ohvIzMUiVejWDze0t2ffTFRj1b3VTyRwmaHHpMuxPcB+7AMyCdful50QhfYfX+v5IbSpo0
	/Itp4872j8dldmjF4WhF3UmbzTpldhVMsa0wG10t6HtGK+9CrFYXfbYrLIHLHYATKULggPFMPVd
	kJN1ZmXCjofizJe9GjJGNG8R0NI3A7VYns1aXPa4H4QbNFZ+uu4uLaHl+lB/Yl1tOunWxlftSok
	EazbY1BB2DXv1ZuV/3KFvEGhU5IXy6fq/u78rWcoJz0m/4iSolCbAEq6GTcIKDSJJ9oLrI66++1
	GTE5TXSdeLRlgEOpNSGnFr1TDbmNxMJ5Vo1o/ezJblGLn8VV2cJW7snJhDtaFjNmtYr+WaGgUT0
	SPmJbnooM4cbEjR1forhtakpSEVKYP7IiNYNrV/TNt7AyQqtGb2jtH5X7/ufjOGMcFF6kCF9Bhz
	yL+30w0I2wRup/0Wr+BJBReshHSvqdNSoFwBzIZDK64/D3/os7cPAfKGSVgnXvehqn7tvTypxu5
	qLg==
X-Received: by 2002:a05:690c:a846:10b0:8b7:cdd3:c691 with SMTP id 00721157ae682-8b9192abc0cmr23496037b3.36.1798117202646;
        Thu, 24 Dec 2026 05:00:02 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90d8e01cdsm46266437b3.30.2026.12.24.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:00:01 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/rxe: fix rxe_mcg double destroy race in rxe_attach_mcast()
Date: Thu, 24 Dec 2026 21:59:32 +0900
Message-Id: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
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

Two threads can execute rxe_attach_mcast() concurrently on the same
mcg object. If both of them fail in rxe_attach_mcg(), mcg->qp_num is never
incremented and stays zero. Each thread then passes the
atomic_read(&mcg->qp_num) == 0 check and calls rxe_destroy_mcg().

rxe_destroy_mcg() removes the mcg from the red-black tree and drops the
tree's reference under mcg_lock. However, the function itself is called by
each thread, without checking if the mcg is already removed by the other
thread. This can trigger an over-put of the mcg's refcount, which can lead
to a use-after-free bug.

Reproduced under KASAN on QEMU with fault injection in rxe_attach_mcg():

  BUG: KASAN: slab-use-after-free in refcount_warn_saturate+0xf0/0x110
  Write of size 4 at addr ffff88802134d798 by task c2_race/9840
  Call Trace:
   <TASK>
   refcount_warn_saturate+0xf0/0x110
   rxe_attach_mcast+0x71c/0xf40
   ? __pfx_rxe_attach_mcast+0x10/0x10
   ? kasan_save_track+0x14/0x40
   ? __kasan_kmalloc+0xaa/0xb0
   ? __kmalloc_cache_noprof+0x2f2/0x720
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ? __pfx_ib_uverbs_attach_mcast+0x10/0x10
   ib_uverbs_write+0xad0/0xfe0
   </TASK>

  Allocated by task 9840:
   __kmalloc_cache_noprof+0x2f2/0x720
   rxe_attach_mcast+0x7cf/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 9840:
   kfree+0x2d0/0x6b0
   __rxe_destroy_mcg+0xb7/0xe0
   rxe_attach_mcast+0x473/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ==================================================================
  refcount_t: underflow; use-after-free.

Fix this by
- Clear the node (RB_CLEAR_NODE) after removing it from the tree.
- Skip the removal and the refcount put if the node is already cleared
  (RB_EMPTY_NODE).

Fixes: 8a0a5fe0c462 ("RDMA/rxe: Replace pool key by rxe->mcg_tree")
Cc: stable@vger.kernel.org
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_mcast.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
index 5ca9211ab33b..8e426db07408 100644
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -110,6 +110,7 @@ static void __rxe_insert_mcg(struct rxe_mcg *mcg)
 static void __rxe_remove_mcg(struct rxe_mcg *mcg)
 {
 	rb_erase(&mcg->node, &mcg->rxe->mcg_tree);
+	RB_CLEAR_NODE(&mcg->node);
 }
 
 /**
@@ -297,6 +298,10 @@ static void __rxe_destroy_mcg(struct rxe_mcg *mcg)
 {
 	struct rxe_dev *rxe = mcg->rxe;
 
+	/* check if someone else has removed this mcg */
+	if (RB_EMPTY_NODE(&mcg->node))
+		return;
+
 	/* remove mcg from red-black tree then drop ref */
 	__rxe_remove_mcg(mcg);
 	kref_put(&mcg->ref_cnt, rxe_cleanup_mcg);
-- 
2.34.1

