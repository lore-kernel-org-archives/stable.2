Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027402;
	b=Eay73SStbfPdLEPb2tmZPNd5ocqYBFvJ4Zz1EZxYU0jMaHb+3DRbMnl/vnxZYtzDV8xH
	 2YH9t0Yb685bnEcU29hFA4HBljW7CNhmYWwEeYqcFHZqTuqd/e72Pj36mMCGb8F7z8RSX
	 hwYWf54TGel4CwlnZksm4bp4Ej9QZMyzFEVyT0RYGNgGzEMqp1zMYaWCk0TcD+tiPewzq
	 N0a6dvX6Fjft5ubG3da1To7AI7EdOE3UQJdQwom1HZMtq3LyY1/FtG9tdV5tezyFqCUFT
	 96fsfsf6KlQbDPwvpqvPOc6ieEidxg5XMCsv6wFIrcq2ZgYZM8wq///Y/iNl2sdh+uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nEmUB1Eth2a8uopL9OLJImwKK9Mg6lGMywaWq+3Rhso=;
	b=sDcBqpdMY01aC135lNymHobIqkmyit9Bgr+2vI+AvD8Wkz0U6lW6JfG0iCkWyU5hQUBe
	 4U7IA6i4VQ/oOHLljbxYF7N/1VxXHOuwLBHz6owMrnKRmd/JZU/UOkBQ2k/c10oIQVtr2
	 U2iUNS32JDkPketbt3Wl/ym5Y+sxHl9KgexQ5Djthz2VOOoVpqV0X0l8y7b66ftx6vosB
	 2vfg01F3pPweu1ga0BldCnHKVH8P4/M526InCb5/Gzn6LMHQE7C7xX4U6NLZ9yhpJI+Et
	 GpJ9O4F2jR0HzADZ1sQ0PeKLnUW5bD9eF2TRpf07eiixrxMutGY2dZ7rd0VYiFvPztg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oG+G6RSV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE2C606A31A;
	Wed, 23 Dec 2026 12:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oG+G6RSV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798027402;
	b=Ag5Y3JY46HqrotNM0p8bjHddwBjdxIcRy9MOQNeScV97SMrIhKs6bKc5wXQE+Z4RwYzL
	 SlxcK71/6eKXCkrR2omFYVlw3/Kv1mRwQUMOtxW42OYJCNfqGWUtcvIodm7pOua8tDfi3
	 TXpnbfZi6GTjaax3TybdR195IPVYnOhpK88OXp4CWUdvVlj6xxuV+Xj644o/kZBiBv8RR
	 SIAXc5EspNcWTX5kXD0kA0/w6tdvIwsKg3NEsM/S9yfkfCmP0kk50CjQp/mxn4p7RRyOS
	 UMgHYR8abP6gkEN1MVa2u4ArR+pCvDpuQUozS9k44Q/FYsE/MtMHJrBnJ2/TFlR5Gfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798027402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nEmUB1Eth2a8uopL9OLJImwKK9Mg6lGMywaWq+3Rhso=;
	b=TnGRMTQrr6+J7um85L6H5YQTxtx/op5k2X0+FK6oA7McU4711yB4X/+JkoKuVjMFpx7a
	 gCI6bR6tjIHa7bIBoAkb4ZfaeHNMjaHB9DXDVhZoCIwgY9CRPlWC5ms1REXnkxAx7up5d
	 BWWqe6vzEtVQI8Q+nM/OICnepFTKC8WBGSKvVLLeUyOqsSBXXvyU2VTjIHCsKUy5xGP26
	 7TG4NIl2XjSsDzPR4U7laICISzFxTIRIg3uTumEukDffPM6PnsoyNlJeRV6y1X7t2mvu0
	 wIqJSJ1SeriMonWJFJKG1dUBcgwn5E48sVvins4RS0QuEamnki/clab31q9eHtexaAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1E8C1F000D9;
	Wed, 23 Dec 2026 12:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027402;
	bh=nEmUB1Eth2a8uopL9OLJImwKK9Mg6lGMywaWq+3Rhso=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oG+G6RSVveTJzkFCLvf5umMG9pAVinD/fREyZX+gzNnnZxRwVd6ZoJ8MCbl6qL/3o
	 hzMKvPQP+9CX0OsRjU5mq2ufTDov3drzMlCI0MP9vlh4dBiufLGc/5Mut1zroVh+Uv
	 1iMowePaE8q+o5gSAlF4QaSAK4zs9VTj88TYj5v1MxtXx0FZfxM8fjuEMP50ba+QM7
	 q+AD7g215fCKlRnF56FgQURIFR5yleTo4kIcVVPl3sY6WkU0yvnx81B/nCryNkK5+m
	 uCB1ZxwaMOFkUsAKeXZHdA1wYNNLTpAqRh1BRYDxYTRLqy7rBKrYiAbvEQWUYPYCYo
	 0IT/E9Rivt2Tw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 222ED56F74;
	Wed, 23 Dec 2026 12:03:21 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 12:03:21 +0000
Subject: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBeoEZzuVcYOa5dohFVprAzEd
 1/njt/h/3cwTsoGt2qHxJuazrGgvlQQxmccGPVVDOSorYkazOYxbwHDHEUHMVw4vdE3LM5JLx1
 dobRLYtHP+b0//rbsJw7rbwbH8QUOA/t5eQAAAA==
X-Change-ID: 20261223-usb-uvc-configfs-perm-b3ef00f9f827
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798027400; l=2116;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=kCUGXd3hhsKe2uWG0mamaCetD8UToWTZmwI6IYpVqdk=;
 b=tpxmD24Gna+QoTxaeWGTbBBOZ/HhKo2lwgCtyypheFha3ZByZoMC3WxKPDAELbFhhCAkEnCdQ
 D994MKENOdqCwjb8/HXqz04UC7udVQPhPBxmFNQgaDhyyveOoxp7N0n
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

Commit 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs
attributes") restored write access to the UVC_ATTR() attributes with
S_IWUGO instead of S_IWUSR, so every one of them has been mode 0666
since. configfs directories are 0755, so any local user can rewrite the
descriptors of a UVC function that root has set up but not yet bound:
the control header, the processing unit, camera and output terminal
fields, the streaming header and the format, frame and color matching
attributes. The host sees the result the next time the gadget is bound.

For example, on a stock 7.0 kernel with a uvc.0 function created by
root:

  $ cd .../uvc.0/control/terminal/camera/default
  $ sudo -u nobody sh -c 'echo 0 > bmControls'; cat bmControls
  0 0 0

Use 0644, which matches CONFIGFS_ATTR() and every other configfs
attribute in the tree. sysfs rejects other-writable attributes at
build time with VERIFY_OCTAL_PERMISSIONS().

Fixes: 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs attributes")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found while auditing other-writable kernel interfaces with LLM
assistance; reproduced as uid nobody on a stock 7.0 kernel.
---
 drivers/usb/gadget/function/uvc_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 70a1415ea401..1f58291eb23d 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -24,7 +24,7 @@
 #define UVC_ATTR(prefix, cname, aname) \
 static struct configfs_attribute prefix##attr_##cname = { \
 	.ca_name	= __stringify(aname),				\
-	.ca_mode	= S_IRUGO | S_IWUGO,				\
+	.ca_mode	= 0644,					\
 	.ca_owner	= THIS_MODULE,					\
 	.show		= prefix##cname##_show,				\
 	.store		= prefix##cname##_store,			\

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-usb-uvc-configfs-perm-b3ef00f9f827

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


