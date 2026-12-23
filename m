Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052752;
	b=YhBsPJX2XnE/aFH8ZVWcOUEsRIDamHuHMWlDAndm+LCWYsC5xzNJ2RZAAYuxRnHLZzBA
	 Wwl+19O0tVzySrXgGSHEZOGpuNo8Ec6H7u9Zo1LTO2cw4Yyw47cYz66IjdVjm9wI8lAwx
	 vFhoIcNYa2micBL0OqF9aUE7iiE4uWNOFgqjcv7P4KSb+XbQBU5NfE4TPh9j+zLyOD94L
	 sAQEE0qniJDPOsFX2j6s50H58QtbA7/aojJTIZMjhYJfCcZTqQTpPVHt0c7sQv5AYY2+0
	 Hp8G24VaaN7aN6Z0HyN0C4QuiBEsnsM91Z4Yyglw4dr8LbBBQmXaSaTuSvRxmpifN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
	b=HZFqnsCLJhGS0UuFiTpHeZpZZvpyxvG7qejNRgl23diOHAsgWu7SJib/UikPgDqYLh++
	 yYHVIgHJ4vnjxGmL4CO7a5PZcRkjhNGpMXIICXkGJ7JQHXwvV+4tb03tR2Ye5tRY92JMk
	 lLYbmOqClCDCfWNEzslU72yonb4mhQ4l1N7+rqj8z5MCNZ/bDSsOdlJgQEHK0uGXprZnG
	 XM3QUJaKttR4REVBemak32hsN68wWjm9PpjYz349Sp/Ig9AqizlVAv4w5VBj57m/CdJ3x
	 KJ8zTnnMBsBW/4cwz6OiOWCfJAgwtGPiyX/oXNfb04SYgj9PR3O58XuuFzMBkTYdexg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NL4wFVbv;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3701606A338
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3701606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NL4wFVbv
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so2079741c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798052751; x=1798657551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=NL4wFVbvwfgAwjai3aOWKK8uC1+DdQZPLLsLhQu30D1ZUhAjTskQqumPUNJpey7K1x
         eJ4f4LpdwcxOTIH0oWk9tGwIOEPNtRqnOtkGs+4lijPSnc+je9J07od7UCBdFg7w/IPY
         p74bFovhY0WW9vHuQs9UBs5Q+tpOtegKEyngximdCfnJ7VWOvhMgufcS0DwQIXQqmfNc
         4pun+QMp74I9U/KCLaIxQK7TSkFM12Xu6/bgU4opweKJz0p+gFjMagDDZCGdl+74KEv6
         SJNu2u58vrXjJS9/jGCbS/+s/TNGgfqDDKso6gT7+Tck+NQIltRORAKCkr2SoZqDJeHs
         0zhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052751; x=1798657551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=l+RIgse4Zr6cGFuAKD4WpmHGV8kEEVf8cttIz19iZZpEEmSCElkqAeO+0t2LFQMr2b
         /zVp3h2kyIBovs/lvBpx9bPxkml3EPg5xoVb1AYAOeTM1lFLGPV9iUUeFwP6C3V3YOP7
         E5oP3xU8rSzBQOmMFCUL0dkO4LEya+xH/CROndOid0XB+qYWFPiVQVrXS19cpAjP8vdj
         +H0rLJzZNhbwrRh71sg1NPvQozsenYnUZiqXKP+jto/kiIyPXLgWXp/cbjJ5rwuzwru8
         cgQ4C9evzxmGWi2mkuvLrfNHHB4Opss0TYAbk5M4HYgtL2vx9zGESa+ULQQyLZatzV9j
         Nprg==
X-Forwarded-Encrypted: i=1; AL+hErH4gndbNy9dJICndOaU8hbR1Aq8PpzPHUN5NURwte4N7UVGMyBpSZVX6scD+RpmsAfv3E+PaVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMu83BvWRam1ZTt9UxM/FtytRqdAWsjtNfZCQZIGp+Lt/Ev7uR
	ftXGW4lCLy7KCiDMjQ3vwmmls+eSqJZ0BKsdAR9HyDaT3Ha7KgsHiXxEUMW+AZ9y6A==
X-Gm-Gg: AZFdTZdR6expbyzBZzTSU9WElgFhATqmxBmuD/p5mY9lUM8/kkubNt61pk2UrQ+10eU
	W+HNAWlqQPuK9zyuz+IhLIYm76r19hs3Q4+G5idzhy5zjcYaOG4X9Pa5cjGFlswTXBAIe3T5l0s
	jiwp1Q9VF09ekEF1xe4kky1jgFjP5um5JtnjnmNx7TLUae3nrR7iuLo0mJjkDS+1Z27LYYhg2yG
	+nWrNEdFXcPXRh4+YguIXmrHORJjyFYObYRy/HENVIGEKSHAgDdd34w6l0VfLOTY7Ux/OKbr1l8
	k5GxxlGogrLnGHJB1caGw9TySTbDWpQTEOLu30jd1FniNyWVX2eGPKDUgPKPkR48gdbFPpEmGmi
	c5h4jExnBdCbUcS6647lUT8J0vurwWB7q+tGWz0g1i+ADK+WZgGjfJFXTatSllFQyM2Y3E9Ytz6
	CIoLGvaHU4tYlcn9uQa7KC5Hj6x5zKtp0DeRcdgeVGePcJixQcGsnENIG26R2tnjYBceGsc477v
	6ZV8qkhXONubCHs7XwFiY0l7lrufEi74MZdcR/dzqjU/+fvciW8d1xYFoKufmSQlq6aVbEaQVlj
	BMjc7e5hUzzIxU4cIi9mKgfZMiWDf+kMPCqNXb+L5G0x8MNLEZDsDgBat5Kl5zCbIlRVwvPzzi0
	vbbbIcNgP7gY=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr8232846c88.25.1798052750613;
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33549349c88.2.2026.12.23.11.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
Date: Wed, 23 Dec 2026 12:05:48 -0700
Message-ID: <20261223190548.3010183-1-xmei5@asu.edu>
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

inner_nh is never bounded against the frame directly.  It is bounded
through inner_th, which it must not exceed, and inner_th is csum_start,
which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
skb_headlen().

That chain breaks because the two ends read csum_start in different byte
orders: here with the caller's @little_endian, but the parsing below is
called with a hard-coded little_endian = true.  On a big-endian tun
device the two differ, nothing constrains inner_nh, and

	iphdr = (struct iphdr *)(skb->data + inner_nh);

reads up to ~64K past skb->data.

The tunnel offsets beside csum_start in the same header are __le16, and
the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
virtio device cannot negotiate them in the first place.  Little endian is
the only consistent reading here.

  BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
  Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
  CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94)
   print_report (mm/kasan/report.c:378)
   kasan_report (mm/kasan/report.c:595)
   virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
   tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
   tun_chr_write_iter (drivers/net/tun.c:2143)
   vfs_write (fs/read_write.c:667)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  The buggy address is located 7872 bytes to the right of
   allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)

Cc: stable@vger.kernel.org
Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
Reported-by: co+f9eeccae9ffdde11@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 include/linux/virtio_net.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index fc9667176f23..3135dae031a4 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_l3min = virtio_l3min(inner_isv6);
 	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
 
-	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
+	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
 	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
 	outer_th = le16_to_cpu(vhdr->outer_th_offset);
 	if (outer_th < outer_l3min ||
-- 
2.43.0

