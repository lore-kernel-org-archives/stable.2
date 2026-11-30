Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050787;
	b=KpVpOCWzcvpVg1PTXu1HnH6gVjQebgGJoOGh1Z/EaRzkJmEdHpChf2FOd4V692fIpDcq
	 y5vSYUloE0qwkhzn+WPPmaqCkai3w7PjaQ4loCnoWYK9JYs2LRPt/DETRWkb8GKu1JK1u
	 dOH1Er2agarZPBRwAS4ok8JIg0zZsTHqMpY1K+ArPEZRRfJ61qCLBDo8gEhGZ23O1PeC8
	 QUeSK47+WaVqZsSzP0WL8C63M+ARYFsvbkUL55yfxJWAfmCvCUwma8FbfwzLKNvBaAJ+C
	 +8s6GTkBMZ4fHDS9RDk5iGQH8/20yULK00f7WRG1bMRKKci6uu9MP2VM6o/tJFbyjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
	b=p0imS8UTvJVDfPAGRyLZVOxF4I0WF1VMhEd99v/WMzAFeEl2gsZzZ9PxtxNNazb+/7tU
	 gYc/xvRhZXuC9av/eoAfpp44Z2x3DHsmB1hUjPmFyhRxrWMGCt38uGBEbvxWhwXtscBHP
	 02TrOLV4FQcE1so3BVv/Efwa7jZqHW9I7sZnzKb6Oc8MyoAD2OAFDn0BtmmlVta2fzPa7
	 VIVuUQCtFPLyMSCWd4Zbs6eBxZbYVvo8ZsCBvwLAseGaAlV7JcPN2H7s+G1YU4YH1elcH
	 L0ye6rnET8pYS15jxBnL9f8FIN4hS4SjZB6r6MJkkJm3pDqJlK9kvxTlPrZVuizo+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PB69ANE;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE7A606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE7A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PB69ANE
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so15716821eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050786; x=1796655586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
        b=0PB69ANEvpqZ5MucQ9sDQ4/Q6H9YJqKy0cez+mVC1GQhR9OOCdOUyOFEIePk1jkruP
         BVWuhCKeFCBWNkVSYefrYHAAGdiDfSxdMTWyULaLAI8bCvLjcQDaR/Bv6o3NDmQoxCAv
         6/Y3EuZF4bqWEKgiE+vLzSNjHBh3Rl1NASU9bbaaFO59S2tV/EacIcmRbZiLAbA5/UES
         oKTaFg+eRJU1BcpRcqG4rD6Y0jiZZBKCQU2c1Cjz9z49pt2iC3aaGWjZstkPdE0m4TGU
         CHJqY99c3ei6S27OZvyxvXzGbJVtB2uMng5FKuthPfogwWA/mD70dN/LC3BVxewuSQiA
         ub8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050786; x=1796655586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
        b=LYSNruwphUF9Yj/HN1K8PZM/keRVTqjhxq7gDPLyM0wl+bZxgYlQNZ5EwCaaoBG/yp
         E303XkNnXNV0ILEvlgn1Q8x7xVE8N/9QvL3uuj+f1oAOPSiVi3HjfAVy9pilLVorQQ+U
         KhgPOcVzpEqPU++uSMH9EMjwlsBh77Z9GUPNoRrpN4fwFe1YDJYhE6vAChBTlhFjkS/c
         Fk90cE9z0nqkiE818sizBM2Vqw8EIRMd90C1JuUI8eIttwr1KuRdOC6pU66GvJEACI+u
         rZ9l1pRBnr7rf4LVFyWuDVV/iK+TGSsteqXe356iZTyG8M1yazSw9VAzB99pHwl6ALVs
         +vKA==
X-Gm-Message-State: APuU4Z/5qrlihrM28WQNyomPZyoR22eIMbT6262qM91nVNAxMkTZkW4a
	eJd0Yd8s60Ws6LEZ9pn0YIDru4MytrYEzAyRHSQiJWu2Y36iEi+1GhO4
X-Gm-Gg: AZFdTZfgebELajpbO5a28hGZKEctKL+h1HZ+RnRk2cHrBHWLk6/jx+QbGnfJ0qU4fiT
	F6tfUhng0/xby2xONNDRJK07sFemEQf9vJpOuJkB2vBYooMM8vXVGVvON4wYBnrYvErgxXGhgqI
	HrYXy0M8T6WhUEqr1rH6uiBCkSNt9oO3+yZqw1QhNrYuQjKZuJJpR0APhghWwV6431kgT5Sr8Oc
	kbV/lQYLYLmx5yzhgkWcp1ECoWkX/898dhMHaf9qt0L5GMw2PnbCK45L5Uw4h6ik4sDWlB7RmUG
	PGjwUAbkZBgnoFQOuhCPfxX7agIjsE/B4NojJmIJtaicgUar7Gc/o5dy8C/D9VAsCBk7lQ+KhlQ
	TxUJ5RMWqMio6xUP20FTHu9YtyLnqcqnhYERSCY4PMirZzB6SSQoGL1AD9UyVwPnBMVH4Yfbw43
	tgi22o44d2Z0mNFdDjKLJ1x3rR2ng6BDwaoTlQiOwcbt9sZ0hVq1xECRvbNlwxnndzoE1lFv7As
	asBrnmV6P7h/qgbMKQprQCq3ll6yjpFfDS18AXhSiB0XqDNZis/7un7NeFBqUA1mOZOqj4arRci
	kLFsGeQfYbk8SbNV4AEJ2cSCgSpiANv0G2dZ/52J6PHSDOh9OomEvMoud+2nW35bDOF5l6IcOfg
	9uLWFEehp0c3/QcT90fuPyw==
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr35825048eec.23.1796050785740;
        Mon, 30 Nov 2026 06:59:45 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:201b:f838:b7fe:aaf7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm64832988eec.0.2026.11.30.06.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:59:45 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-media@vger.kernel.org
Cc: stable@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sean Young <sean@mess.org>
Subject: [PATCH v2] media: dvb-usb: do not clear the raw IR change_protocol
Date: Mon, 30 Nov 2026 22:59:22 +0800
Message-ID: <20261130145937.933260-1-hjf3108@gmail.com>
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

Since commit ec7cb49871e5 ("media: rc: Fix race condition during
rc_register_device()"), rc_allocate_device() prepares raw IR handling,
which sets dev->change_protocol for RC_DRIVER_IR_RAW devices.

dvb-usb and dvb-usb-v2 then overwrite dev->change_protocol with the
callback from the device properties, which is NULL for raw IR devices
such as rtl28xxu. Without it, rc-core enables no protocol decoder
when the device is registered, so keys are no longer decoded.

Only set change_protocol when the device provides one.

Tested with a rtl28xxu device.

Fixes: ec7cb49871e5 ("media: rc: Fix race condition during rc_register_device()")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
v2:
- Correct the signed off by line.

 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 3 ++-
 drivers/media/usb/dvb-usb/dvb-usb-remote.c  | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d25043..218397cc68 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -149,7 +149,8 @@ static int dvb_usbv2_remote_init(struct dvb_usb_device *d)
 	dev->driver_name = d->props->driver_name;
 	dev->map_name = d->rc.map_name;
 	dev->allowed_protocols = d->rc.allowed_protos;
-	dev->change_protocol = d->rc.change_protocol;
+	if (d->rc.change_protocol)
+		dev->change_protocol = d->rc.change_protocol;
 	dev->timeout = d->rc.timeout;
 	dev->priv = d;
 
diff --git a/drivers/media/usb/dvb-usb/dvb-usb-remote.c b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
index 6dc11718df..f5f30d714e 100644
--- a/drivers/media/usb/dvb-usb/dvb-usb-remote.c
+++ b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
@@ -277,7 +277,8 @@ static int rc_core_dvb_usb_remote_init(struct dvb_usb_device *d)
 
 	dev->driver_name = d->props.rc.core.module_name;
 	dev->map_name = d->props.rc.core.rc_codes;
-	dev->change_protocol = d->props.rc.core.change_protocol;
+	if (d->props.rc.core.change_protocol)
+		dev->change_protocol = d->props.rc.core.change_protocol;
 	dev->allowed_protocols = d->props.rc.core.allowed_protos;
 	usb_to_input_id(d->udev, &dev->input_id);
 	dev->device_name = d->desc->name;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

