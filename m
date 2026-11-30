Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034545;
	b=y8VV8VF1MfZ/6nQMqL9yOI0TPs4/+23yqtJNZH2y8U2AhguRqE4nJAXL9LldPEKiWgjn
	 BOd+VBweUPX5WSKNEbBED08lSHfc1E9IA87qyfj6sTs4M8O3O8m8znDW+SQD/n65LYg8R
	 h9+7rVqwY9J4MFMtjH8dmBDjdAvI7xH0ciam61GV3VbpQItUpBiq9clRy1erod6euKAM0
	 ACHbBoB1v52QrAF1Sxx4znzXjNn3GaGE9dbZvSaYJbd0TFhqD3wvsGDNFNfBAPVLc+SaK
	 8sB8WWwImddAvglxcMebPU0twfhi1kFBEQs5kIJWSnmHavt4hwXdB+DDC2aaDwUMwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
	b=SP7U2ZW3zWrHmLN32Nf4+qQY+j4xtb+RtuAtBYbSI9vlnMCnZELBs9zrCXHe7VTfVEfW
	 zUdCW0d6X7eB9f2WLwgmZ9lN9AbPTqp83jqLN3lUZ/Y10HBJpIDIItApezvYDuaZwDfs9
	 ufuu7fvxiAOPu4/XLa9bt93vukfsho2DwatuREYVRteMPOrA2jGrgQcI9eJumxxksmXnH
	 bkl19zmw1mPtFqNIbiLjsHxlNhOKWzxfV8MVKyujjAyWoiTYxDNKwlZNQ7dg+HK6O/AX8
	 ETIeyzhlyTj1wgro5KhHLCfJeqGByK4da24l4Viu8zQECu/JZJiNKqRxeJT4ahPa+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5554A606A33C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5554A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso8550764a91.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034545; x=1796639345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=J1O2sEdIrb95X2s8VX8kGA7fUvWcqU+qG4FOWoPdJwCt4ah6DsBjmzEBmKanwWIZBr
         P6VWot8baScZvCp7PmjrwTJl3BF9U8MrdzRBXtd1t+otZ4GudL2MmDBciGOWqyXs+Ntl
         BqiLLXg06x4SVrLVyh2fI/D5wNMNylkBDih9packmj4/Y8Wucj0caPIH2h96Gp417SHE
         175JFdWArFvXcIjq6UpismfouYJsWDn/pKmHIA0urWfb+ikw/IAhNuLUF0JvtkuLsDPD
         cYIQRdaHC+Zsn49eDLSOXY8b7IBHmGxc81r0z9iH2vtDgAxx21RnJ50dtJnVPL0iDQV4
         fnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034545; x=1796639345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=n/1260dI/w49Zh12myt7dwTVGCz8HlRtRKhy6ZcD3CWoemBdcmMBi3yMcnGjW7pOvf
         WYaA04+xvGh1gG3Ez+6Z1wvzVPxXFGel0F/qOczVTfray5sH06QKpHtZu1tkQ9UOvDfK
         0NtqIJpyhZTw/k87qkqRy4avLl/f7z1HzqQBvmjOlsjTcm3T9uq8IXGHHYhEnvQqssth
         fdwaOhJEAgYA/3/G4MtKaKqRwsIfRmDe/IKdj9Pldy3QZ877KPtZGDjwz8WMy+PByqTv
         w6kHDlqeBiPBm+HRDSEt1hQrxzRcYc+44ShxhNOauO8UOOVBupurpgIf+8H1Zyifr0en
         KygA==
X-Forwarded-Encrypted: i=1; AL+hErGua0FKlxm+ny4F96+5oEep/CWmCiPj+sd2dlkxPfr8oqekbt5wbGPEy67JGSvJ3buyIICHruk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g65pnuI5yXGyvnOqqt7nKLjKh2zSPcDy6B/PFz7wIzOdr39ij
	Fcb4I0VG1mCzRjBnK8ojY0B0ae0mAikPGcnkzPr0iAevK9j7CqFTl5VkAC5fOKF8oBWtLRz5
X-Gm-Gg: AZFdTZe/462mR9E9ybaciIYfbrQ2PY6Js+ziMr5nbsbPDH6MX7lTOrqo5Qy1g7zvhHj
	P8QULajooWkqHtK572pJuog9sXAUe8jhZCNhoSeyT6TfGVLi7cAX8wz7DF9xxJiGd1//wjpdmJY
	R3dsl8W3hm9ES1Njt/Xl/BmNELyd1S5R0bQLPKIVMxaIVYAfva6OcnbY+MqulfTeb4l9Zr5+aty
	ILdR2PeX9hyFnv2P0C0SWceVj06sMF8EH+hPu0qSv5KCZ8BZQ7KXuIrjeyX84fJRKM4gU4Sit/3
	mFI/Y4MnKeMAP7sj2iQHk3BofVO57xj25bRHKyW3JUUytiZNcRg2LUVxk24bsMVfSrjuw3QxWeo
	9FmX0kWWylpOCxGwlMMw4uNLGBsorTsecoSonNnyRpHWRMzG5y4Eff2vlarg5yQmKEdnDXFNq5P
	JXNlEF+/qNvDGLcfqjTM6w6MYfgpwgq6ftx+y/NNvl8d69ll4EYSy5WfyZoHxzplf0mqGZGGDNh
	/gKDoiTA0jHtjX3LhQ/XR4KzSUxTvuHnBCqlwfGu/mq/JG64Aih7NZVUD48mQ2L5F9EG8bZwJ/x
	k9lJWaAGyOqMeyu1g1EXyW36Oj3DdSaVS/1xvioCbuXT2Z7QmvcwpzUgYTuMD8lxcFtd+ctiz5j
	LAYMj7722LTrE2aBjm3TSc43ZRfkXg/6HjJHSdcu59VOyTnZxpCvpu0y5oVPk7OXdumGujy8e+E
	dRkOXGtf4hjxV5wVbo0gikRmsvpcRDQmb03LxlRA==
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr22606256a91.41.1796034544691;
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
Date: Mon, 30 Nov 2026 18:28:53 +0800
Message-ID: <20261130102854.1553-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261130102854.1553-1-luob87709@gmail.com>
References: <20261130102854.1553-1-luob87709@gmail.com>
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

setup_netdev() adds (*dev)->list to bt_6lowpan_devices before calling
lowpan_register_netdev(). If lowpan_register_netdev() fails after
NETDEV_REGISTER notifiers have run (for example, -ENOMEM during
addrconf_notify/snmp6_register_dev), register_netdevice() rolls back
and emits NETDEV_UNREGISTER. device_event() then removes (*dev)->list
via list_del_rcu() (poisoning prev with LIST_POISON2), after which
setup_netdev()'s error path calls list_del_rcu(&(*dev)->list) a second
time, causing a general protection fault on 0xdead000000000122.

Publishing the device before registration also exposes an unregistered
net_device on bt_6lowpan_devices to concurrent readers.

Move list_add_rcu(&(*dev)->list, &bt_6lowpan_devices) after
lowpan_register_netdev() succeeds, and simply call free_netdev(netdev)
on registration failure.

Found by static call-chain audit and reproduced under QEMU/KASAN with
hci_vhci.

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
 net/bluetooth/6lowpan.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f4..96cb652 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -701,22 +701,19 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	(*dev)->hdev = chan->conn->hcon->hdev;
 	INIT_LIST_HEAD(&(*dev)->peers);
 
-	spin_lock(&devices_lock);
 	INIT_LIST_HEAD(&(*dev)->list);
-	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
-	spin_unlock(&devices_lock);
 
 	err = lowpan_register_netdev(netdev, LOWPAN_LLTYPE_BTLE);
 	if (err < 0) {
 		BT_INFO("register_netdev failed %d", err);
-		spin_lock(&devices_lock);
-		list_del_rcu(&(*dev)->list);
-		spin_unlock(&devices_lock);
-		synchronize_rcu();
 		free_netdev(netdev);
 		goto out;
 	}
 
+	spin_lock(&devices_lock);
+	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
+	spin_unlock(&devices_lock);
+
 	BT_DBG("ifindex %d peer bdaddr %pMR type %d my addr %pMR type %d",
 	       netdev->ifindex, &chan->dst, chan->dst_type,
 	       &chan->src, chan->src_type);
-- 
2.51.0.windows.1

