Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566319;
	b=Q0nwAohiCtlgt5by4aHFcCGQzQ7fqK3yrd3hCwtqe4SxPTzRjXl1caVxRL1v3NC0vXL0
	 hW3hdW/LeJPUh0jx0GJrpbkzE2xFSzLMr4pKNzS0FLMmrppC1iSQ91IlmCUMTpWjDpfd9
	 vcrDeBduSOt2eUlXpDrrzoqpAqzAGUTuiYby79lK4rySZIduz/nh+DCjYWt8jc7JRo995
	 esNoKfUvHkA/JzRtsn3Z+E54ZeNwgHBOIqNsnlo22cILdwqGjruNmGMzvTHdPDQp3niDr
	 AsLas60bx3Sbk1jwxiq0lYYwNZUDtj42GQ/D3CTv0ZJfJbCa4cD6ch2CKr8KUrpW8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
	b=Pqfr8GmEwYHpPJIJz3G3jIauhuWN78AlZI/bX2zErnijwfbhfEFG9f/XiNA7HuUIH5Dy
	 NOk8659dyMmq0TKeNacTWYShe4+bkR3voflRRiFDvYHDPwn/kBn+ymHNvNXTiR9dEhZce
	 7uF/HGlv3VN2fjGR69OhbW7Ki9ma86lmIdr35qrVSNqBdIBPajathfH/dxjDHzAc6kpTg
	 JBzkR+H4yCik+bctw2HtXcNkpXX6AlYjQsTyhCgiAbCkMJnlCx8Cde2TLnO7ea5K+aoWr
	 AK3xKKmcXBUGoDm1WByhHq/5oE0dfkd6h9LAY28p6YxsNZwI/Aj+cpKw0LHWKmlVOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puEd6Afm;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D5F606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 14:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puEd6Afm
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce12248de51so991149a12.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 06:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566318; x=1797171118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
        b=puEd6AfmOsxTXvcI4LdOH6U/cqDEJvPIFaehuobFxJdzMrqg7ab/w3Zy5ERJwTk58c
         oPUId2OXCzC7ZPU/pZ1Qutm3cKdkJbcPW1IhfguZ2p3gELTWwZKfqkqK4fGavDEV1piU
         VKk3///Dkyb7F758a+/6BaXW1y+JztDrkGTIuaPbOTNXv8gV58EC++mZhycguWTBp9CG
         dqCOKoMK/nmgSDqJPuNfmLAM/7fupdd7DPTdC0M0MKTFM7szV4P/aD2ye4sI+bdKZE7M
         zHpj7pUa2ITqqWoY9o83Gzw2NU8WEMYoqCoR+9DPf02M/97mCdhn+elIyxZl5g3+Z6J+
         jc+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566318; x=1797171118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
        b=CTqaodGER49czJIMTz4lRxA00TwKS6dJFmygRrXkCZVhdUnbTKcrwGyo9Mx+w70Rcb
         G9F1p954I5RLbHG0BkXtQFzGnWmelrjajvij1+UPCvIcGWyvAVFU4qrmgj8FLxgPwW+l
         fir+4/Gih1pIDC3hH9dMo2a0nWH8qBzbe03KJXtB3uzbOfHkeDMZVOLRZAHi31Ersqcx
         OrKevw0W+bjj0heRKZFjSoSksynYF43A1FinMrw4X99fah90pNNSYVudYSsAq3d4CMXV
         nz5XFSOd0zsTyhLvwlc/OobSAWa4YIyKmrjOqdfktR1XYZxENimAON1cH3fo117RySYc
         lsRQ==
X-Forwarded-Encrypted: i=1; AL+hErFsjXuN/QYzDOgJ4JsZtN6tZzc4w+HEmAA6bbKRrnaMtFxnaviHUfgIG/lvdZIGgm7qqWEuYHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZEUQ6BJQwDWaud1Bhhji6Q4AVusb/j3KSjO8hCyDEdM02x0Er
	v8YKJVK1ifx3UC6g07c7rC3MKNtyLK/lrcX04y6Dwmdg6/dseRC1Mt9W
X-Gm-Gg: AZFdTZdRiPCXOyZpcQ1Ex6VLXbTNVm/cbrRIGbuQjAUj/aTDgL0SHlu4J9QSpqCiPBq
	Fs13rHqyCmKfvi8Kv2odR5Gakv02ITFQapligOsq9wikUiuJZtN9ieGP3KhYpoaX5XHyRURV6bg
	XfDLWWMTtQKMAiaKlHl1UJEzB9wzKOxUoCsfnZ3c/ywB/BYmhxW3FjtH2nWVpnXWxR5/PaGpGni
	2Y0ZncM6AUGVBnL7bx4LsN7ZvJ5nDnwuX2gDK7UAC4mlxw5sm9Q90G+B+F/5MJlUjxTC1lP5oPI
	TvHGJoB2vGxx92uLrr4qNsbs5pmUjwkdYWLLb1F0C2Tq0EmIqRWNrD8F/OICQKs8KMEomHFRdsV
	69KXoGCwGs6HPEJF2ZIlhodgYkC7h29K2OZqLSZP/aYenSztpr4ypWJr7BeqYQkKe1XZ4xaNG3Q
	IrWMkwW68On4es9ETD/FUTLRpfS3mEIBxHF6BvaYy86Xfz36UJ7UUZ46Onh4TTroK0eXLT7b4O0
	3aNC9D6g1AgivvuZoCfkRKWDEDnEriilS58cUGf8/KyhuwS9ZpobA9WCTtQSGXcUyVEw/YFZxPs
	KRht/EYoqR0aO7zdR8A4mHpN1axCQQbh0+DOIX1/tQ==
X-Received: by 2002:a17:90a:e18b:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b5e054af04mr7503071a91.8.1796566317562;
        Sun, 06 Dec 2026 06:11:57 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12750231a91.10.2026.12.06.06.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:11:57 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Cong Wang <cong.wang@bytedance.com>,
	Peilin Ye <peilin.ye@bytedance.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
Date: Sun,  6 Dec 2026 22:11:44 +0800
Message-ID: <20261206141144.713822-1-r772577952@gmail.com>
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

Writing "id port_count num_queues" to /sys/bus/netdevsim/new_device
creates a simulated device and registers one network device per port.
new_device_store() checks only id before passing the parsed counts into
device creation:

	if (id > INT_MAX) {
		pr_err("Value of \"id\" is too big.\n");
		return -EINVAL;
	}

Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
num_queues goes straight to alloc_netdev_mq(), which accepts up to
65535 queues in netif_alloc_netdev_queues().  Unlike rtnl_create_link(),
which caps TX and RX queues to 1..4096, netdevsim leaves both
port_count and num_queues unbounded.

With an oversized num_queues, both register_netdevice() during probe
and ETHTOOL_SCHANNELS updates in nsim_set_channels() hold rtnl_lock()
while creating or tearing down tens of thousands of rx-* and tx-* sysfs
queue kobjects.  An unbounded port_count likewise loops in
nsim_dev_port_add_all() under bus and devlink locks.

Chained channel toggles or large registrations hold rtnl_mutex long
enough to stall concurrent network namespace cleanup (ops_undo_list() ->
ops_exit_rtnl_list()) and netlink queries past the default hung-task
timeout.  Triggering this requires root write access to sysfs on a
kernel with netdevsim enabled.

Define NSIM_BUS_DEV_MAX_PORTS (256) and NSIM_BUS_DEV_MAX_QUEUES (4096,
matching rtnl_create_link()) and reject out-of-range values in
new_device_store().  Allow port_count == 0 so existing devlink trap
selftests continue to work, while requiring num_queues >= 1 because
ports can be added later through new_port_store().

Fixes: d4861fc6be58 ("netdevsim: Add multi-queue support")
Closes: https://lore.kernel.org/lkml/CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 drivers/net/netdevsim/bus.c       | 8 ++++++++
 drivers/net/netdevsim/netdevsim.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
index b792ee10b1c1..39bcca0cd2b9 100644
--- a/drivers/net/netdevsim/bus.c
+++ b/drivers/net/netdevsim/bus.c
@@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus, const char *buf, size_t count)
 			pr_err("Value of \"id\" is too big.\n");
 			return -EINVAL;
 		}
+		if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
+			pr_err("Value of \"port_count\" is too big.\n");
+			return -EINVAL;
+		}
+		if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
+			pr_err("Value of \"num_queues\" is out of range.\n");
+			return -EINVAL;
+		}
 		break;
 	default:
 		pr_err("Format for adding new device is \"id port_count num_queues\" (uint uint uint).\n");
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index fd5599cd3bb9..550681106290 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum tc_setup_type type,
 		  void *type_data);
 
 #define NSIM_BUS_DEV_MAX_VFS 4
+#define NSIM_BUS_DEV_MAX_PORTS 256
+#define NSIM_BUS_DEV_MAX_QUEUES 4096
 struct nsim_bus_dev {
 	struct device dev;
 	struct list_head list;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

