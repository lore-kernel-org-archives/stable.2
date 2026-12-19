Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685785;
	b=QPlisHV0Hifz9djb8Um0LSH/MTZYMwyemd5AqrNbaXdswhhd5GbZV/h39YOQhkNxlBVn
	 fFCeVgkfCqs8vOQuK7yl4iKxj1eNNuyngd9Kkh6BjztD/RcLq2w5MZFRfxCgRx9Z0895Y
	 GXq4M8PfWKsChjC9yDlx6kMFkTujJt6g/FdORwJTQ4hreqszcStKVMBx/9NTwQCwyzfX5
	 9MFEFgSKSvtKN1XQ7HJHo/AzSF4bXJKaR2mry8kgDEhxFbdScr5gb6TZJGHP+LGG7zm2N
	 tklgjyr+NVT3KGhEwGzU61dtUQsUbJN1y5Rcy7v9NUA0UNvxmggWa+wIuA3SbvRCT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685785;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gQ0m+LoX2zT2n22bDmSpeRGTW1KesMpydpycbE0Vw7g=;
	b=bO1bA96Y4+K+QXgsLILYTH8LWBNK0iMWexWPkntu4+CkIA/IjS96tT7HeIDxSOa2VzFz
	 giRKMzOz6qNMXuHh5HyfOWf5NiTJytOJDoTjb0OW3nRdHC1P+lyKAu4L35sd0dltXowoz
	 P1JuiF3PAtM9Qbiffn25acZeWmd/Shb+NPaiJFkJAlN4b02rkH3a8D284ckfamP59+qkG
	 z2Nz4ToqMTR1gPyS1gnJrd1j/pwLgOuRCekZvSfXDJKAtZcbU+G1Z4QUZ3SXbq/kTmoVj
	 w1MhoM4m/PJDe1IsEsNZpvkvqaGpBIrU0kWxVpAdZEiRZAR4SyeWzCttASciaYfz3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZVcm+Ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C38606A333;
	Sat, 19 Dec 2026 13:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZVcm+Ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14B71F000D9;
	Sat, 19 Dec 2026 13:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685785;
	bh=gQ0m+LoX2zT2n22bDmSpeRGTW1KesMpydpycbE0Vw7g=;
	h=From:Date:Subject:To:Cc;
	b=CZVcm+IkZAd6Ypsweoa0UqYYiXC7KnlWQrjng3u2eDpTRoSftoCgDKHPIBrpcyMMv
	 FLL4OD1mv5IEO04nVSTz/oItgBLe+TuG8xfp0vW7rlReAwqoPDfD1WWiMATN/Rtl4b
	 00r3df/sLPVBAT7PAJf/N38KC3R0K3lKojxMolDhTf7mmxFlQhmI/7pIRB6b4hsLjR
	 tGTu5UtWiwKRTMSOZsP9gDKJu1G1RFLtx6v6fByYvS/9owgBcgKKr6oOpTHTycJKFs
	 xBE0dVkPgUL9uNayj6DETVzD4oh79kY3dCR5+QiNxccpAEqt0Ar+BwMLmStMkU/GBc
	 MJz010g/i/Ryg==
From: Joshua Crofts <crofts@kernel.org>
Date: Sat, 19 Dec 2026 14:09:40 +0100
Subject: [PATCH] usb: gadget: f_rndis: prevent double-free of OS descriptor
 table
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuErA04IwrOVUoXTedbA2UsCRZBv
 Huh7wDv5IAbggud7Pha2Na4UOqIn+ujvSBWuRDnPk8pp1n2UPFWLaRuu74hiwPSDzqOAzTpBO6
 IP47Fjv97u1/XD34GdrlnAAAA
X-Change-ID: 20261219-usb-rndis-double-free-03b553eb1b6e
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Felipe Balbi <balbi@ti.com>, Michal Nazarewicz <mina86@mina86.com>, 
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797685783; l=1449;
 i=crofts@kernel.org; s=20261015; h=from:subject:message-id;
 bh=+flNtGMjQYCRkxtIP2UYE3iJ+Z3HeiOnjFQuIJLnjco=;
 b=eNGxg4Ig9UpDV9+VIl6cV87PZqsizFrKwHPWulH7nlflbz3y0Jx3JHW7hO9HM81J4nfvttui7
 pkL2KBH/RaDC/Sy4fdSFySiUKGefnTUlxFFm9qKc3SpQJmFJ8UNbb7V
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=RTDOoVwgeL4oFdASj9U+cxJuIjXuXk73zkjnGOJKbEo=

rndis_bind() only allocates f->os_desc_table when cdev->use_os_string is
enabled, while rndis_unbind() frees it and resets f->os_desc_n to 0
without clearing f->os_desc_table.

Because ConfigFS reuses the same usb_function across bind/unbind cycles,
if os_desc/use is toggled from enabled to disabled between binds,
rndis_bind() skips the allocation and leaves f->os_desc_table dangling.
A subsequent rndis_unbind() then frees the stale pointer again, causing
a double-free.

Set f->os_desc_table to NULL after freeing it in rndis_unbind().

Fixes: de7a8d2d534f ("usb: gadget: f_rndis: OS descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/usb/gadget/function/f_rndis.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/f_rndis.c b/drivers/usb/gadget/function/f_rndis.c
index 7de1c5f8e326..b9e4dff9a12c 100644
--- a/drivers/usb/gadget/function/f_rndis.c
+++ b/drivers/usb/gadget/function/f_rndis.c
@@ -949,6 +949,7 @@ static void rndis_unbind(struct usb_configuration *c, struct usb_function *f)
 	rndis_opts = container_of(f->fi, struct f_rndis_opts, func_inst);
 
 	kfree(f->os_desc_table);
+	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
 	usb_free_all_descriptors(f);
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261219-usb-rndis-double-free-03b553eb1b6e

Best regards,
-- 
Joshua Crofts

