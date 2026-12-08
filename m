Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692844;
	b=e7go0Hd3q98m8RPTTfqc3a3tdPWuRQxai186ymSLJbCBLjB4XSdugY1ne2KEqQ4t628+
	 YiLSVa/V6WpfT9ASHl1FREBq+Pjvy953riuE3bhudzK8KeezCpurGOEL5EJpYuQK81N9y
	 4sb2UCdlGMSlzCxVQJK7wSVX/3142MrvhnyW2k9uPgx2wkI4gjXF6lSUTHCTubieTD5xZ
	 LmxYhLDlagw83gYP2qXPexJGqit3UkCKGvoljSN4U4kumdTzL+b+C3aLF2dKspxdeg1zZ
	 F6msVaP/rCgfikMl59hSu2gu1BbM0Zja2jvnUzZeN0F27YQdDclzP70E/Zaqn4CFfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692844;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lpBILv08hoKfeJiZEHO8Y5IstiYc1XMStD9GRwViSkw=;
	b=BFkX/YqMRI8Thmdeq8e9jIsI4SkYP54HLpSB9KjutK0H/ag1dAJs54oj3s0aFU3QSUnF
	 b7oVk9Dw29PpzKjvJ++1/QRdgQ75GU6xyxxMy7FPrdbA8Pcu90n8ZCmA/wwQ01RFEC95L
	 TGuLH4gxBWmOrjObyteQqp8npEfeIsyy3KNTLUHTo3bUPuC5KBmeFsSFSOVp5g3mUPMKE
	 edTTQhwcxdjwTt0x44RjvTengTwXW97e04n0zYo2cN6UoaA2tlolxD9bpyX8NIY2Suo2G
	 YvkSAqh/dQsVnJyN6yZT2LkU/WJE6FMARUG6d+XSgxwQnOZW5drjpVJGj7HrMbYGvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gz+Osnjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB62606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gz+Osnjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98801F0092B;
	Tue,  8 Dec 2026 01:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692844;
	bh=lpBILv08hoKfeJiZEHO8Y5IstiYc1XMStD9GRwViSkw=;
	h=Subject:To:Cc:From:Date;
	b=gz+OsnjbK0a+56T/j3yQvbxebBTHmrtCiYmCCX9U6zOArUA7LveXXQjj/5a3cWlNH
	 HHlEAzdTwOBBFjOl3sHjKLz9oU2eOU1eozIEHQkDypEqZCVhkFG/p3/q1Wclr0zXAS
	 WVnT29mqLQSJhK4nPma9aAHw5oPDcpszhKOdGLaA=
Subject: FAILED: patch "[PATCH] ata: libata-core: Disable LPM on ADATA SU650 with firmware" failed to apply to 6.1-stable tree
To: cassel@kernel.org,mohammadsaniac@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:20:33 +0900
Message-ID: <2026120833-lullaby-flint-7bc5@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x eca06bf5923526338291ef62501b359596d2ac9d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120833-lullaby-flint-7bc5@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From eca06bf5923526338291ef62501b359596d2ac9d Mon Sep 17 00:00:00 2001
From: Niklas Cassel <cassel@kernel.org>
Date: Thu, 26 Nov 2026 15:24:07 +0100
Subject: [PATCH] ata: libata-core: Disable LPM on ADATA SU650 with firmware
 XD0R3C0F

ADATA SU650 SSDs with firmware XD0R3C0F drop off the bus with NCQ command
timeouts when LPM is enabled. Disable LPM for this firmware only, as the
SU650 has shipped with several different controllers.

Reported-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Closes: https://lore.kernel.org/linux-ide/CACeOiPg=3_wY40upkFVkWQvJouomoTF6Ro+eL_DimkunYVSUFQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Tested-by: Mohammad Harsij Sani <mohammadsaniac@gmail.com>
Link: https://lore.kernel.org/r/20261126142406.2753290-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 2a5ca1b9ee5c..d234c83e0463 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4305,6 +4305,7 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 						ATA_QUIRK_FIRMWARE_WARN },
 
 	/* ADATA devices with LPM issues. */
+	{ "ADATA SU650",	"XD0R3C0F",	ATA_QUIRK_NOLPM },
 	{ "ADATA SU680",	NULL,		ATA_QUIRK_NOLPM },
 
 	/* Seagate disks with LPM issues */

