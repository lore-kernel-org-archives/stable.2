Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555480;
	b=lPjzokI/Nd0Xxy22LJb/NgGfRtgAPGi9CkSDG3ehUZ+j4FUzGPkn2x677KzGAcxqNdQu
	 r6DajmkBLs9MqIkRU6fkz8QbJcOgtcnOpKWdpI14OzQhoF+oKBG5awQ7r/fGmBJgbX68v
	 3KMsv7pJU5RgH2YZ+FV6rTAw48BzoKOoxp8J1F+DjSx8ao4EocoG6HdOtRrRxTciQdhqe
	 CzasMU7R+EsJkBYbthXkDHUNdfYDAShWBLontS1yJRfjl12GI2Ex3DI4rxr07g95p88k9
	 Rrx7CgyOEV4SdewzcrlebUf5vAxT059CE6J8lPLYgFX+FwO0Ofa+UgkWoZMXA+Gne9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TZ+jStLgjKfi7cA0/rcwpu4QGerFEcH7bKcyZQBsEo4=;
	b=gwrT2Def6jOmMtmBVIgrPcszfeBGdU04J5eKwmXN0ZNyQj/u1sKLPG74F0izTVQ8ILFS
	 f+g0K7E/dAwLqjLC07JfzpONd1skBJ9ncoxNFiTMdgmFIbNp+vl231k74Hm1Kah3PpU/j
	 9gGLgn2SS6m66+ZinOaJrpnB/EYrI6r8010QEOiT96nrVah//DwjDSad41qqTpHrdRogy
	 J9bjUlsCeraXRJEcXWNmEWS2mbULTRxTSZORUAlqxERNlEPVoTFIaDnatGvhMPFAQak8D
	 NW+mR+LgHfUJiX2kUVNW8vLWgSNcjf4mjdHNMbWQlGlHzgoqzjVLpxPJQDDtjaPvSew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgLrmhQJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB89606A335;
	Tue, 29 Dec 2026 14:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgLrmhQJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555480;
	b=f5/64mSrrPFIYR7KdG332sHCIeWezTHMpYOxrz3vWti0AwC1wNX9e+PmyRjRr/wyvjUZ
	 wb2uvoWDpWCc+XJY6PtQe8dbNRBfkaccRd0ikFenwq2TCCaUydjEan+epCfi0F6CeYgdg
	 W11+GfZC7AJYvldrgSJrq4ojxya/xvPygO8Z4tSkDYtLT4D/cQC0JKWrdR9RbcXM89yW2
	 cg0uI1aBR8AC2i/Xyzrcwhtn1KJbH4TOMsZsSh/ScQs/FYdWD9DW0ZVZQypV1G49zKUSR
	 0uiF1ucJOXYx0ga/c2wI4LKv1FWeRmbjR019aItQ2mQOGS+vPZmdElemX5qwdUP51uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TZ+jStLgjKfi7cA0/rcwpu4QGerFEcH7bKcyZQBsEo4=;
	b=HOGoUjKSqd73zFeHlY4CKqO8w4eqqbRUUyQqyRuuv9K+j55LiQ2eOkYb/iJFQhWM4aN+
	 Bl3QHFfyeM+doC7JmIID9JNg4eNZ8CQLLc66/2UMgW5Z9TCDk+clfvttiWfyGGa42r7G2
	 pfvjqN6xWGeo1OUZSsQoekTbXqJHJ7+FojcSrD7qUy5uY+z95oqdWYx/qVwkmWqaUdTPe
	 snFCUD9h9UrR5D6At+tI8aLmAMHIXcm/GuW/L0ZfrWbEbIyWkIlSzm0mGJSTRi90SWyxv
	 N9AvVMwFR+AQZffcOp63bo+campD1Q3/KSnWKxaIOjdfLJWPAJai2e/MimTWkYJtR7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10A561F000D9;
	Tue, 29 Dec 2026 14:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555480;
	bh=TZ+jStLgjKfi7cA0/rcwpu4QGerFEcH7bKcyZQBsEo4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WgLrmhQJAaMyKtTQaLUkxol4kQ95bTHoO4/ag1QiA9LNAL/mXOgaVv681kW/ZkxH+
	 hvqK4nKqCku32OP96JYpI2f/rrZjNPQElnY7fIbMfVNvbEPnSf1M3wuykV30camLLt
	 qQpBLQAZKR+mKnM9ge4x1JTFpot40QKQ6tOVbK+3zFV2b2rkVeDvFSV1fVDBGLrKy2
	 QTKxL/AimzpF4HQwybdoF+3V4BZnQeZYR+CbpxaWMZ2TjU9wgYch4TWAK+uNQfoZw2
	 6XC6gkkpixXGjeTDRzo5OInwyBuBueyxKWuTqpZ2nRX2F3WI7FevXi80XR9QZYkOyN
	 /SDF7vQtLRlsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9511A586D9;
	Tue, 29 Dec 2026 14:44:39 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:44:37 +0000
Subject: [PATCH v2] usb: gadget: uvc: do not make configfs attributes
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
Message-Id: <20261229-usb-uvc-configfs-perm-v2-1-c2dec0c803ae@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0K6toQWRHHlPQyLUn/hY6Ckn1YJ4
 e4WPICZ1Utm5q2MwCEQuyUrcxCQ0I4R5ClhulNjCxyfkZnMZCmkzLmnhvugubajwdYQn8ANvMn
 BZJmpzFVeWNxODgx+jt9H/WPyTQ963s/2Roc0W7cc4iD23j9HEDymKotCq0Kdhbn3agAi9V7Ap
 dqm/sXqbdu+JQhf0dQAAAA=
X-Change-ID: 20261223-usb-uvc-configfs-perm-b3ef00f9f827
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Keisuke Tsukuda <tkdkei@outlook.jp>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555479; l=2491;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=5jSrONUWnIac9gM3jTmUmXKohkukWuxXXzfaoVsHaYY=;
 b=RoF1in6AhV99nvCrCMmXnQqypjqLXRLSUaAso7hURjqjH8pvMhOtFD2ouFfn0HAiXubGUGCdc
 ZY1g1xnI9SWD7SPMkc+yG/tYxRfawZ4291jsRqyhCPBOtar1a2uKk7D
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
fields, and the format, frame and color matching attributes. The host
sees the result the next time the gadget is bound.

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
Tested-by: Keisuke Tsukuda <tkdkei@outlook.jp>
Reviewed-by: Keisuke Tsukuda <tkdkei@outlook.jp>
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found while auditing other-writable kernel interfaces with LLM
assistance; reproduced as uid nobody on a stock 7.0 kernel.
---
Changes in v2:
- Changelog: the streaming header attributes are read-only and not
  affected (Keisuke Tsukuda). No code change.
- Add Tested-by and Reviewed-by from Keisuke Tsukuda.
- Link to v1: https://patch.msgid.link/20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk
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


