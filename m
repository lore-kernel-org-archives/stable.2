Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227602;
	b=hV+Kn9GQvObeWKSWfLCrqG5UdRUC27KQHj8ftLIXPefDiuDIkuYRpPvC7zo65KDWSSlg
	 dMR6+4Cw/S8PkGxFGY2yxkk7wm70JvbWEXSRHkCng/MzYxZWrN+Tb7kKGPEFhDrFlxevS
	 jDdciw9uDZfBqUQcyZtOROAOVS8lvA1mTzM/QTCiEngfWvRBxaVQ7t56GDEud7Rh47FmG
	 GOh2kLU2mzglHqyUuj4k5Oriv3G4iJI46cl/jF77T+dQLLKa/ijWzcopViuWc0kvk7Kn+
	 BifaOv9tFBsW5z5ZkojBFxFVV8jJScCGx/v+91YR/HerXP3k8BooxNSqidJA8b4OqKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8iHUe7ChB31v36x9F/Dc7IIf6S8pme3Ja5a6v5H+1VE=;
	b=A9MbZ2WkPSMTX6q7jebn5CIzhCMXeoy8SXP1hDVjNhBzghYdbJ5EsSoa73Rc0/kuBaGb
	 FzIFHDva/mOrL0qvF8vTaRlhReF3xuI2ISSIDFO3KkZjgiAjR8d3H44TsObyW78AWt/NL
	 vgKezmgUiUVRy/Rn8jhhOiKd/ihYW5HyTnYo+DzIryZINNqgsHR8MqZiMH8/GSncBkbPv
	 y5dgQngWJv2XoGWchQXnjpdJtkkgLDE7/l1NYLmPORHt4aVhoVC8/StrXavr+etdhMqYG
	 udx5z0VadFMWBNUjkW3D/JmdQRuLnrT1gum048Vo1Z4jV+QBvEiYX3zRhUqlk8K5CMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXCTy6y+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B39B606A323;
	Wed,  2 Dec 2026 16:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXCTy6y+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227601;
	b=JXC+iSQV8pZZrI2vVg5zVtiZjleiRvsI2Fd9eDMkaPYc6lupYesJw+cmIohU2cqJJf5Y
	 2De7U6lA8/539qybShKMRiQFQV1YIKg/EZ+SUWTdoMg1vfEX41yRvifygM6uP4i7O2+O+
	 cV4eGCRVh14oPtKaAB8hNZizJCqs2lnxx2Zd0I0VfV9ps0Hvj7kHANOHsrXBvNR5YAYLT
	 KyDWhpT3SCJUZI2gyj1DbQW2znXgqvkgsP0CSRcBdYZZ4O+O3duOQ6ogQZvkeNxgQMEFr
	 b6y2P0/qD8dn1kZXegmXHXCTFor6eXVNZdb0x6V4tyIIv+S0okxjR7qRgs2vNDaGF6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8iHUe7ChB31v36x9F/Dc7IIf6S8pme3Ja5a6v5H+1VE=;
	b=dUrpO1fvY6LdpW/L/lmjiERG1hrL8aPlnLElADR4c2C2SRNtUS12+7c9uD4avyIN84uJ
	 PR8iccM1kmDQvdUc8Man+wWDu2pgyRSqYuWPuszVolQX0UmTteWAKU8c63WQ8LAzRNjVF
	 eCO9lQbzljA51g1/Zo673pLJNm0j/V9RzzrnWjEWoymnU07U7485IFFmAWPW8mWNUreRp
	 C3Urb5YH6ZOvVIxiqmrfSMNgmqlnDx+BDvJZK9thtl9YIoYu4xidXO9gwbuBgVkBWmVWI
	 o5h5vH1zEeS+aW5sV2vmiSXBfNwiT0oZWziA0TLWay0OOJGk+7sL7y1nnqcMMC4STUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6E441F00899;
	Wed,  2 Dec 2026 16:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227601;
	bh=8iHUe7ChB31v36x9F/Dc7IIf6S8pme3Ja5a6v5H+1VE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QXCTy6y+Ru4HsDkhOx8dJ/77JA97APoHtOywluehEfBOl4M6evBy2zvIzXa3DfuIq
	 aIw0sClFK3TKXdVT4pKsq2x/SSyFCzu/sXKwqHpqdllD/qfHuioXAlVTm5W8nRN7iU
	 mK1ptJFqMgIq3cBSqtEJN6aj9byvPtiWc+8sRdYYh2Ktav0/OER7ZTDHcvgLVFSDeu
	 joVKAKxhM/wvISChuKgWDcfDwrttHnDifEfAXYK9Hsaln20J9rMj7mXEM0fHxYir7k
	 3ASPLwFOEHaMYKHIuvA+aSZsJCXiQyHBZRRz6MuUY5u0RiuoKXPJmI3DvzmIYiJh/0
	 Bq7+jfecL/02g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54A194F4D5;
	Wed,  2 Dec 2026 16:06:34 +0000 (UTC)
From: Markus Haberlander via B4 Relay <devnull+markus.haberlander.rosenberger.com@kernel.org>
Date: Wed, 02 Dec 2026 17:06:25 +0100
Subject: [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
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
Message-Id: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
X-B4-Tracking: v=1; b=H4sIAABCEGsC/3XNQQrCMBQE0KuUrI30J6UtrryHuEh+ftMINpLUo
 JTe3aRuhOJyYObNwiIFR5GdqoUFSi46P+UgDxXDUU2WuDM5M1GLFkBIjlYjRz9ZxR+q4wbbzkg
 SZGTL8ugRaHCvDbxcvzk+9Y1wLkppjC7OPry3xwSl9xdPwIEP0kA36FpQI8/BR5o0BUvhiP7Oy
 kUSv0izQ0RGoFcAjYa+Btwj67p+AHCj4xEJAQAA
X-Change-ID: 20261123-cgbc-conga-pa7-dc67d3e2ed36
To: Thomas Richard <thomas.richard@bootlin.com>, Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Markus Haberlander <markus.haberlander@rosenberger.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227593; l=2774;
 i=markus.haberlander@rosenberger.com; s=20261123;
 h=from:subject:message-id;
 bh=KAchROYa0zYJuEtNpjS4I0umxFXNsd0UKjI1/ws+dO4=;
 b=ac+B+0P8mhlf6g5cHfmEGJ1zmDp/1eXGCMRFKlS8p41oyjywpDFpyukfM6oq+B6+IEdN/miOE
 81YMuMrSE+eBZirWhkIqr5D/Mkr76aB7EsSJZNWaq65CEQma+q3iGy6
X-Developer-Key: i=markus.haberlander@rosenberger.com; a=ed25519;
 pk=baNIWlZCf58g17gE2FS6ir0ymNwyBXguoQENSJkXdeQ=
X-Endpoint-Received: by B4 Relay for
 markus.haberlander@rosenberger.com/20261123 with auth_id=1612
X-Original-From: Markus Haberlander <markus.haberlander@rosenberger.com>
Reply-To: markus.haberlander@rosenberger.com
Content-Transfer-Encoding: 7bit

From: Markus Haberlander <markus.haberlander@rosenberger.com>

The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
the conga-SA7 SMARC module. Its board controller is of the same
generation and is accessed through the same I/O ports, so the existing
driver works with it once the board is matched.

Match the board vendor and name.

Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
driver loads through its DMI alias and adds its GPIO, I2C and hwmon
cells.

Cc: stable@vger.kernel.org # 6.13.x
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
---
Hi Lee,

sorry for the confusion, and thanks for looking at this. I am new to
kernel contributions and tried to follow the rules as closely as I
could. Since the Assisted-by tag was dropped (1e035297ffd, "docs:
remove Assisted-by references"), I understood
Documentation/process/generated-content.rst as asking for a note on
tool use "in cover letters and changelogs", so I put one in the commit
message to be on the safe side. I have removed it in v3, as you asked.

I added Cc: stable because the patch only adds the board to the DMI
table, and the stable rules mention device ID additions; without it,
the driver, which is already in the stable kernels, does not load on
this board. As a new board ID has no Fixes: tag, stable-kernel-rules.rst
suggests giving the first version instead, so that the stable team
knows which trees to apply it to. That is why I added 6.13, the first
release with cgbc-core. If you would rather not have it in stable,
please just drop the tag, or I will send a v4 without it.
---
Changes in v3:
- Remove the note on tool use from the commit message (Lee Jones)
- Link to v2: https://patch.msgid.link/20261124-cgbc-conga-pa7-v2-1-18a114b1801c@rosenberger.com

Changes in v2:
- Drop the remark on the empty system vendor and product name from the
  commit message (as requested by Thomas Richard)
- Link to v1: https://patch.msgid.link/20261123-cgbc-conga-pa7-v1-1-f3d17fb02e43@rosenberger.com
---
 drivers/mfd/cgbc-core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index 8a63923d1..cd68d396d 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -379,6 +379,13 @@ static struct platform_driver cgbc_driver = {
 };
 
 static const struct dmi_system_id cgbc_dmi_table[] __initconst = {
+	{
+		.ident = "PA7",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "congatec"),
+			DMI_MATCH(DMI_BOARD_NAME, "conga-PA7"),
+		},
+	},
 	{
 		.ident = "SA7",
 		.matches = {

---
base-commit: 1cb7268b6638c411fc32f373e965eb8ba9e9b2b4
change-id: 20261123-cgbc-conga-pa7-dc67d3e2ed36

Best regards,
--  
Markus Haberlander <markus.haberlander@rosenberger.com>


