Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813805;
	b=tGX8FqVz93+xGB/wpfNgnbAnDUqGFRBeeC1TEPWHQR6o+ut48HqMGa7H5f9pYD2SbTfc
	 R+hF8UyhjsHH5MSxJ84i4K9MHPGZtqmQIdZPylrqKcTU2q6CXNj2qJndrz95ashb5rYB8
	 xGBLp5RYhwrXvDElFXmilb2ViwRDX3sf/t6dUhiW3Hx1OkUVdegekv8/lZt4nwRq9Qv5m
	 IH+K1DaoFC2bIEc3x6QTflLy4Na5XUXBwCytwZ5uO4YXhAiC64U7YgJ687s65jd/3At/t
	 lbQzD+QY8n8WO3a39m5pXXopfmjlPOdzhm2rnktqzFxpP0VRlbFbk1hQO76W2MMBEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
	b=3beJOke7w/M2xKA+ed0CdhJrqiT6qJVbxl0Dbg3tCb8awD3yDtiUUu5riqaDB1DMcGmD
	 wRlgslv3v/HjYwGSJJTIPJj9DIOYkSs0HpODN32YtkT5ZkO8iToN/W4+7DC3qGd+LkHpE
	 gAJMq0pjtnV6jgEKt/MgBAZH+LuRle+rwWIGwMoIZkCiIMnkbDKZGHj0dEJx+04K86VNu
	 SaOSKHTIaWdlGumrQVfpn+zDEx2z3kx3P9HRXhbMW/q2dj3LOLb0XR2ssWzvPK4JDpG7r
	 JYwXAvademlZptll/r5vm90dmWSGY0egMQR/QKNrGQetmZJmGnBgg3HCPxE42CcUiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1q2NewD;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC707606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC707606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1q2NewD
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f843a0e381so21032335ad.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813804; x=1799418604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
        b=t1q2NewDFQgetIW7rrDLFDRAf0GD5Cq6otNUiV/zmeuW3upvQtu7dmu4YurzemKjaG
         kBY55sheKXI0ojUafvqKcJnWlmBz4XCcVg7v9JPODYto0K7YOej285SkefgIS17rIh4m
         C3JnCtqVlwCvZ5gH1Fy5n1/zISbcKq+q8TpNPJrYRbUxLF+z/H9b9hfEWzPLubVQUD1i
         eq8/LfeR87B12DMfels0qPib/QHqs+b1oJOA4zBlI8FqpvqQj6QHjy+OH8ax42o/Jk4F
         9wiTdpibygHms+gL4Emr9/+YoBl/CnV7jHV6Oj4rHZ2BeQWXNqD2n1W2sKXHQ8O22d7s
         +bwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813804; x=1799418604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chdeHBvaBE2HEn9a1SExHYdmdAF33pqtxXQGPGpGTy4=;
        b=AOl7BMjn+6o5TQUXSPcypH592MpPsv4KQTtwkRPGhQtjjC1HXUtHwTrDNm6ea4hsVw
         exQ+STB5F+/K3o6DbaTZccIkbJZNJecT9FykHN9i/JIbRKmWNqK0afjtCEOs5JaF9T+t
         zijWw9vwDxNWJBxp96dBm7mQBztH0IAHqDABeKjZTvEIIKrFqJsW3V60AWyHmMBVoaU6
         rCHML3Y4kUuKwZd7qiCqxI7XxowWJLqSekg/ijQ9aqi82islwJKmhS8smPGzPCt61vVS
         yqonDlAF9otyDEPxHyglyEZZDueHkgBjVNb5+gjnjmB7gzFm+GZ6F8fpB3eP7RHoFzA5
         bw1Q==
X-Forwarded-Encrypted: i=1; AL+hErHMDOpa3P+10C6HGd9S+c+QeufnhT/ZVWD0gwbHU/KUV4mZfwT6b+3IwyOLQgz8+Tac5Mk793E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJtr+9b3zaXdUDf6UJEAZpPl22qABcH2wRgNNbIWwRG7c8hZKM
	sTPiTFOOA/vnDcgZ9z0Ar3B2pNqYnieEXY2743upmpYzlPHSaUXv6w+cWRdoHh4p
X-Gm-Gg: AZFdTZeDg1Iu8F6lo5voQts0ARbfy0Rkj9cqTi2DrJCvjZnzCybV/Lh65iPklhKcTHo
	AIz7jcSsqbTTioBFPgwrfLqqBmycCboV7Q8jNdsPYXOykJ5Vy2Xi9APwztBq47RjDrKv+QUIq9f
	g3nuevMDm043I4StZCCzx6HcEv8qYJAWWG6aefT9fj0zSdjBxkyIyQt4QgiaTxp/GTRbGAU/HLm
	0bTSxNURQ1JPr+5F0H4DQMzvd70Muq1MNh0cwJHh8KmaQUNLGRijoOCN/87K5s3ZYMycobbCIob
	FzkloRLxfDbuGXvWuB2sAAoHXlusX9Xowf2CdGDK4Xl787Kq4C22cf+7fsIg7xD48rt2G9yekdz
	ifHtd+yQdDmegqVNVVFH5NvluTz2q8QjVPN7vxsSg9pX0O29RkUCFbIJJxCTfFmCCcU47rGCZnF
	EkFwUQWG73FG77uX//xaoloGA8NRPOYbMdplTAxY6fRk30131tecSxP9tv7Y2qGUfVWxnqZVriB
	hXv84TDY7VQ7y1W0lTif4uEbq/vbRzyiGPhn63bKyWfcd3p5MZmT9SXqyxdghIBnw2s+FQGbtle
	ToJ038St+6D0E60LOp8cC+ymb0gp0w0sbwJ0A0RD6bV4kdsuJxxfaugl+9Q7
X-Received: by 2002:a17:902:ec83:b0:2f7:337e:cfa6 with SMTP id d9443c01a7336-2f772128b9fmr319586415ad.26.1798813804162;
        Fri, 01 Jan 2027 06:30:04 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm27214013b3a.57.2027.01.01.06.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:30:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: kuba@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH net] net: check for queue ops before using them in netdev_rx_queue_restart()
Date: Fri,  1 Jan 2027 14:29:58 +0000
Message-ID: <20270101142958.895497-1-vineet789thakran@gmail.com>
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

netdev_rx_queue_restart() calls netdev_queue_config(), which dereferences
dev->queue_mgmt_ops, before netdev_rx_queue_reconfig() checks that the
pointer is set. Before the blamed commit, restarting a queue of a device
without queue ops returned -EOPNOTSUPP.

netdevsim VF ports have no queue ops but do have the queue_reset debugfs
file, so writing to it crashes:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  pc : __netdev_queue_config+0xa8/0x338
  Call trace:
   netdev_queue_config+0x1c/0x30
   netdev_rx_queue_restart+0x70/0xa0
   nsim_qreset_write+0x230/0x2f8

Return -EOPNOTSUPP before reading the queue configuration.

Reproducer, where 128 is the devlink port index of the VF:

  echo "1 1" > /sys/bus/netdevsim/new_device
  echo 1 > /sys/bus/netdevsim/devices/netdevsim1/sriov_numvfs
  devlink dev eswitch set netdevsim/netdevsim1 mode switchdev
  ip link set <VF netdev> up
  echo "0 0" > /sys/kernel/debug/netdevsim/netdevsim1/ports/128/queue_reset

Found by reading the code. Reproduced on an arm64 KASAN kernel under
QEMU without kernel modifications or error injection. With this change,
the write on the VF fails with -EOPNOTSUPP and the write on the PF still
succeeds. Selftests were not run.

Fixes: fc1a78a25c5e ("net: use netdev_queue_config() for mp restart")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Setup: net a3aa9c4fb370, arm64 QEMU, KASAN, NETDEVSIM built in, VF
    created and both links up with the commit message steps. Port 0 is the
    PF, port 128 the VF.
    
    1) Bug exists (unpatched):
        # echo "0 0" > .../ports/0/queue_reset ; echo $?
        0
        # echo "0 0" > .../ports/128/queue_reset
        KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
        Internal error: Oops: 0000000096000004 [#1]  SMP
        pc : __netdev_queue_config+0xa8/0x338
        Call trace:
         __netdev_queue_config+0xa8/0x338 (P)
         netdev_queue_config+0x1c/0x30
         netdev_rx_queue_restart+0x70/0xa0
         nsim_qreset_write+0x230/0x2f8
         full_proxy_write+0xf0/0x158
         vfs_write+0x190/0xa58
    
    2) Root cause: netdev_rx_queue_restart() calls netdev_queue_config(),
    which reads dev->queue_mgmt_ops->ndo_default_qcfg, before
    netdev_rx_queue_reconfig() tests !qops. VF ports have no queue_mgmt_ops.
    
    3) Bug fixed (same steps, this patch applied):
        # echo "0 0" > .../ports/0/queue_reset ; echo $?
        0
        # echo "0 0" > .../ports/128/queue_reset ; echo $?
        sh: write error: Operation not supported
        1
        (no KASAN report or oops)
    
    Not covered: hardware drivers (they all set queue_mgmt_ops, so their path
    is unchanged), selftests.

 net/core/netdev_rx_queue.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/netdev_rx_queue.c b/net/core/netdev_rx_queue.c
index a7261fedd5e7..3ab06c4cc940 100644
--- a/net/core/netdev_rx_queue.c
+++ b/net/core/netdev_rx_queue.c
@@ -179,6 +179,9 @@ int netdev_rx_queue_restart(struct net_device *dev, unsigned int rxq_idx)
 {
 	struct netdev_queue_config qcfg;
 
+	if (!dev->queue_mgmt_ops)
+		return -EOPNOTSUPP;
+
 	netdev_queue_config(dev, rxq_idx, &qcfg);
 	return netdev_rx_queue_reconfig(dev, rxq_idx, &qcfg, &qcfg);
 }
-- 
2.43.0

