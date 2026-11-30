Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079739;
	b=A1xx+GFLeqWWby/ADLy3m2uu7Sxj6qvJrmfM7U7DWXgvuaAPrtfaCajVSl65x10SXaUw
	 WxRkHw2vSTHFJm8XyTdmJD7LK+qwXBX0oyOeu/qTPEJWhgQCOfexGsFgRyqRszcZ3iOSV
	 32OIReuhE8JySIq6KtyIiWsivvLf0MHtni/aOdbZXEp8iT+TVbeAUtWqTPpl2YIdptza+
	 Z90O/QIvjY1ASq7O/jCirvHWSaEx7BHuQ2KMby2OFS1EITbbq9BFy6HN1JVh7jcIoGMVN
	 0ZWAWfAHDv0rK9v6Vk14KzSBXy0FMUnWXrco+fn72713KWVpevt1KjgnttmYT5/00rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
	b=JqSAQrkxHGmG1PrsRiXTyG/S5fwT8P8EM5ykT0QmUj6hdtiFIvSAFvIvwvSQ7gcUXJI5
	 C3pg38CRICa2DHaGhbYPnr7EJlGtD8/005XpmJR7u1GKZ1/G0fa/3RxQe18Uq380LgmxE
	 YgohVrrp63f3Fbjz8wJWgnvi3zrM0thfwCpuu0lzpfauChOD2LddxJrYTYxNjNN9PaqTm
	 l0oFVD2qjYGsF46GHQeXD/b++B3DYykFqq+UyCMQe248KjxH+FbcSlI/SVPTP6IcdAsxq
	 dJhioWXL7yfBxYNzbZfTOTaNOGZsxvXPmWk+EXUt6bnJuqttw7zI6R7rmbKQICwdT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2081606A32D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2081606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so18171414c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796079738; x=1796684538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=TBXsR3ZGEHJPyhQ9mFQT8EWnDsGap9ht2YtpObwRlMzFFpraH7J8TCWWLihoIUNT45
         kTSJ8CC839ugmjrNxm7jmxCHhg2Du/eM8SR7wijkFzmnZk8qHly9xXfqo4Js3WxPGXF3
         0aVyQlYGq7Lt2XsSS74aiJ3+l9U8Hd11qz4OGnVt81hUolaw9jqxxvb0113H+dgfErwv
         Q5WcK22HlEvK0N9KuZBWNf7FLuwhbCBAxcEGTiFXB+9Qut6ytSl5Cm1y5EbbTzAHfJzP
         etx/mcuCpDyBKiqp8za1RSng7/x32TgULvBIfaktlkf+f/X3eLnaN0BkSg2j/LvlOM6Y
         2xpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079738; x=1796684538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=Mqpe0mh1Cc5WrahFahUBQmkHkXAOSBWe1loJRXjVKdSurcED5nmR/tvx9IBCuOoCHG
         D6DHj76z+XboORkn08+SbDvoAH8IxZAeXx78FBmW40FeEkbal23q5i1GG23Dvfx/KX4P
         fBTxAmV2zvbCwfnmve/0G+yJ9LjfaUSOYTKi09RArjDJg8kzrZV761uwbgn1+4pPPuxo
         v/VOPi/9H/UzJbigNDUr7XvUfqHPBCWsJrTHB808o0vr3qGt08VS7Rl9e1lz6WWT8Keq
         MVonx5BpvzfwVsC3tpxUStGHkouMncDkFibkXQvfIOs9LlqDaJtZjerK51zCgMqp3q8j
         gtjw==
X-Forwarded-Encrypted: i=1; AL+hErGEP0AwqvenD8dK1u0ITm1Vew8ZX3ko4pv2WkN4b90ArcNN4Yu6VAXA84Lxh94vmonoWvtokG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fmRxJJTD4XQGDVeJvO2MFIk/F3NyPZo94gXpe08TRfeAkmfwv
	H7h6Yx2LxraSz/PIfycq+9ZANHNIwyrfDao5EP0gk2UKEbmYpSHGgsJ4s8ktAjIDKg==
X-Gm-Gg: AZFdTZdz1gxqCV61lNRy0xtC872iiYR7IUgeVPFUv8T5SfKFTWuZDMQt9A8ktnJr2zv
	MQCUdna2/dTMyCsMbM5ITrKwVwWdsl6x8pFcvekfcD8zklvcL0+W3QaU3OD/dEgoSrn4C0bYXkP
	hZDgimnw+aPBGf3SpgKe1OzM+tE/TwRYkIRdk+wtqGBkQgsLHlaAm0uSzSMHiRukeVa6eZn3fa+
	8IAeE/9/rJmMwkGe94+PClMXqGJyxVhLl068Xtl3eppOEMLm1GFznH6zRvBAe8cwiaq9OXBo6JE
	4adFO8zKSLqHBfNz2y/PYJEGNcVFfakHeVc7AWvDBNcDeXdSWk7HBL7ZUUEiYPUPn0+Ylv94eBd
	GGPxHlePMwaeXSDjdEW+2TbqTTaqZUhZ+wx7sNJu+1X1DP2/biZntz38p0VrItgx5W68XCqeVPE
	MGFreB0gnYuS0zSfMdq+4yDDkHXCdopHMmbCcpQUTkHZkttMfKgpRd6RNGVco6+ihGd94QUZHiK
	JFwBddGCZWbtD39/E60ow2M9obcA9HSSC5xxqOOHpbLGshlb2B8YtgUmf3RsApThGuI/SpxEHkl
	Ye6YUT+iPLAxlO84RFmgihIv0u1X+xofWa/mVTZ+CZcg83qc1znGLaKJAN2uhxdIE7c8
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr25240956eec.35.1796079737832;
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm29157057eec.27.2026.11.30.15.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>,
	Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@linux.intel.com>,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yang Zi <2959243019@qq.com>,
	co+9f3b5ea84e1e6799@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
Date: Mon, 30 Nov 2026 16:02:15 -0700
Message-ID: <20261130230215.673652-1-xmei5@asu.edu>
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

From: Yang Zi <2959243019@qq.com>

The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
sub_features list head is not initialized there; INIT_LIST_HEAD() is only
called later inside parse_feature_fiu().  If parsing ends without ever
reaching parse_feature_fiu() (for example, when every feature header in
the list is an unsupported type), binfo->sub_features is still all-zero
instead of a valid empty list head.

build_info_free() then runs list_for_each_entry_safe() over that list,
which reads head->next == NULL and dereferences a NULL pointer.

KASAN report:

    BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:950 [inline]
    BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59ba/0x60d0 drivers/fpga/dfl.c:1611
    Read of size 8 at addr 0000000000000000 by task syz.0.2/1096

Initialize binfo->sub_features right after allocating binfo so that
build_info_free() and the other sub_features consumers always see a valid
list head.

Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature device data")
Cc: stable@vger.kernel.org
Signed-off-by: Yang Zi <2959243019@qq.com>
Reported-by: co+9f3b5ea84e1e6799@bugs.sh
Tested-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2 (resent by Xiang Mei on Yang Zi's behalf):
 - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
 - Add Fixes: and Cc: stable.
 I hit the same bug independently and reproduced it in QEMU (ivshmem-plain
 bound to dfl-pci via new_id); this patch fixes it.
v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A620D08@qq.com/

 drivers/fpga/dfl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
index 6f5fa7b2fc54..700540ffd31e 100644
--- a/drivers/fpga/dfl.c
+++ b/drivers/fpga/dfl.c
@@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_enum_info *info)
 		goto unregister_region_exit;
 	}
 
+	INIT_LIST_HEAD(&binfo->sub_features);
+
 	binfo->type = DFL_ID_MAX;
 	binfo->dev = info->dev;
 	binfo->cdev = cdev;
-- 
2.43.0

