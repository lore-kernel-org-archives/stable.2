Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605350;
	b=FvEZgxUStztPfAOinLPhcrBCUKxSnXpVKxWIrCI/ACTlsRgxtlU66SJD72mBjFzgZ1Bo
	 pLfZrBybEfgrql3EzAx7f0eH8NyswCZPQ+uXGF2kb6lhpX1IoFc+lDc18wll7VW3Lycs8
	 8s0JA8mNtAQ7vwzS4naMgWvqgoL/gdoDLxJLFpOTGnOj4A9WVgWxYyJsbTrxqLrNG3kW+
	 g8c6GQbIukoU5xM0OkCKmrHycPVUchkooOQEA0olWyk5GHg9SzKHVpwejesdIdaAWOm10
	 kE/X/5RQH1Go/fUN6JceZLte3Jvi8F9hSZt2oeEKHKuXrq6/IF0j+pqF0wLOVvFNJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
	b=e8nm7Jxqk/6xLNDWjh0chEM2Mht8obWdBpw5l0SLVLkuTiS32bM2yGI8zcGCA1mxOzY3
	 1ZaIz+UBWIrziOdhAT8HLX5FAAjqodEziOnwnAxU/niCIJ+L2lcPW+v93iw/DSxGmKFlt
	 gW+iDcn0P/YeiSsdhXMBZeVrGm922yvveZo8ZorwlAhnyalnRg2EBSLA2mv+0KaQI/qlo
	 GFdQKplVmxMvJGGc45aljF9OrWM6TR35MQG8y/Oo3A6m6H1ml5/q1y6WvIC8/LLg4MKxf
	 J83TWPsJbGr4YHjib3aEktRByN3mmhRrHLM16/E1T08VX6qsSY7F+DnWqs9iXMdNRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8347606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8347606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so464515a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605349; x=1798210149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=ThRq44PGE1zA4E+LsYfUAYCQMtpfv2CG0i4rVcKTVmreFJX4k1RDnsWLRtq/dYlMfY
         VUy37lCL4X/ckhypbAFvb0b8iNulmqLHcpDQukVajAjEs8tPBQzybSfYDFsCV+wKzNct
         f+sg2ySeK892sclmMasbthf7fk2uJxqpa8kfssbpIsFjH9bXIMXN9w+mArPcl0XTnE7g
         /6vZD+WdRerkjWDA11eD6/cKK0+EuDsMbU1j/I4erUBvqTTcS0LF53oHlXKkxdiTvtMc
         C2cYPVliROn4Nazz3OTjq5mvZ3H/djMTrlxcvF0Me4LszIfmlU5owWCBZplhdwepOHBK
         1xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605349; x=1798210149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=SQYTDwJvIwYXz4ClYbQq+U3LdecIgALglWc4rbsVDwd6PCKAhhnbA89UOYF+1OBu3W
         0PXGOx6wWqh2ypaxP+eFenM1M1e8+ol+q9IdgECF2ZVx2hcynz338Pfyte9DsA6Z8TBc
         FSXJ7Ukv2ymFaMxqAlDMSFcJnEYKOuWZN44G/+ksAzbh1XePQm9DpmFg9tvaphLoYywX
         ch6mhBvaphI7AEh7f54c6M7wxMQsKHi6IcFELgprZ/FeZWaqD6Gomfv+FtwEGIDYQbXb
         AyanRxMGtR61aH+FcKGbpCuZEGkPzYze5vPig0GFAE9z6Uz6H5xhxZeRHvQHENCi5n2H
         Xbsg==
X-Forwarded-Encrypted: i=1; AL+hErFY3T45YHX7z1HVM6Q96zpBdK3Aqrs/F2Np2b60QLbkpHEtEjbKIBygVbgInODaXXmDolt+BmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbpx/Z8LRZqq8B6xbyd6HolrvTDHVnnN/TiI0iPYnSCs39UsCP
	0lQ/tJALDOz8QnEQBspTftbx8OM5tcCqQ1QrhuYtQXvTN/FZ3Xa29k+1
X-Gm-Gg: AZFdTZffqsa2ZnC2lNqKAE1FLX6O1erwmPibJwQMxmyDFWkqqaXbaV0tBv/+Sv928fq
	EYPENFfb0oY0ylqFY5U4UXQT2Ui6Wc4zdzu02IC444GCF+hG5I0KaGR8ITRp8qc9mERi8Dg9ddp
	n8ZQ4UfFPsS+TOeiqB3lQ8yAXfu/kUW9A5WoHdMDY/JI3CLp75LOk9Cq33t308hr+hW/UG0I9AV
	Wt9y9L5F06P18/RCWGUcwd6Ek5IRSMaIXHx+7SjWPkN5JMf06cmn9nHNpuuu3LQle3Zu6GICc6o
	vNjkVXs4zvwH0+vORzRSkJK/9z75dwvzchnVPaV3MjKLwaStU28TC2hZaUhPU6GOdo71aDItXJn
	2psds4sxZxEJN5fePipaT/CN4YJf/4kLPmuJ2M6qbAZPeyy0eY9j1usSchrt78044KcLoO1x8ab
	T6m1gPIvzxhCTJppl/JhwZcU/XB8Xiw3U2GG8HMF2jAeNsg1xawh3lmyd7DwwKB3XoVxQ7jcQGd
	o6bkbEYHLpkxku38OWV2a0k15THFVu+p92ksIKvn8vP/o6ei/kPdmjMmw/plvQ7uXfXc9AQva1y
	SGV97zFcbbHtqMHCMiSTH4jCht/h2o5LiPMhQJpZRL5Jlxph1GA3+9a2hIE=
X-Received: by 2002:a17:90b:2dd0:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b97029eb81mr4840307a91.52.1797605349045;
        Fri, 18 Dec 2026 06:49:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3f8da9e90sm4364139a12.22.2026.12.18.06.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:49:08 -0800 (PST)
From: l1za0.sec@gmail.com
To: don.brace@microchip.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: scott.benesh@microchip.com,
	mike.mcgowan@microchip.com,
	Kumar.Meiyappan@microchip.com,
	storagedev@microchip.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Date: Fri, 18 Dec 2026 22:47:54 +0800
Message-Id: <20261218144754.3482528-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The LUN count in a pqi_scsi_dev is used as a countdown by the SCSI
device destroy callback. The device is removed from the list and freed
only after the last LUN has been destroyed.

A rescan of an existing device overwrites that countdown with the LUN
count reported by the controller. For example, if one LUN of a two-LUN
device is deleted, a rescan restores the count to two. Deleting the
remaining LUN then leaves the count at one, leaking the device and
leaving it on the device list with a potentially stale sdev pointer.

Keep the existing countdown when updating an already known device. The
count is initialized from the controller when a new device is discovered.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: cc9befcbbb5e ("scsi: smartpqi: Correct device removal for multi-actuator devices")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/scsi/smartpqi/smartpqi_init.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d93..31adedd 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctrl_info *ctrl_info,
 	existing_device->sas_address = new_device->sas_address;
 	existing_device->queue_depth = new_device->queue_depth;
 	existing_device->device_offline = false;
-	existing_device->lun_count = new_device->lun_count;
 
 	if (pqi_is_logical_device(existing_device)) {
 		existing_device->is_external_raid_device = new_device->is_external_raid_device;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
