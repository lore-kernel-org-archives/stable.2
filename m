Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692835;
	b=hHbnzSiKWlP3Ee3YSpNULPpC/DFH95xjgHfUKu9yGaxV28onRDLJ9IUO4HWp0gtVQ+pC
	 Ws6EQPVJuwptNjNzCWACSV9g8YOtIcrLaOQheITDTWPD1oMLS5GeHOTYIwr4wUQS13Wja
	 O0E5HPh7Vj+ULvxXB4JshwiZx/DeEblqA4p9+XSWR+WLZqExAroB4+lHcLauTwBQlDUZ5
	 pm+9VWSeHLv2nHDZwVy5LiJh+DbGUpwlIAnLlBVtJ2PIWwGlDo5ATAWDLe3KjHXCYZHdO
	 7citPmaHDQwDUz9NUbGTFtFaY5ocnBWS9XgsvmfZCCSdxODYCGYG12IGQ4ajT4wtBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692835;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qVqV/tgefjAdCnIIgHa+cHc0lIazKnR1bqhWiHARoM4=;
	b=AXvXBbQaC5jiwe67I9cB2LsJirUn0zDPDsu6MTTtKWUVGJZe18g5RknEuY4pvSTkpNlk
	 RV5CCpd74wPQcoimdwGZBV1O+/yTd5We6uCduOVsCBWd31crSrv5BxwqLDmYur3U9IpWD
	 DizQSPL/n1/23cVyE4OLgvVcUt7oxXqC7S4C1vBXQ5Lh+h2mgir1p1hCBInBFZItqu8Lf
	 IkGy8Xg0rKHeFZKhMhovtPluxR6tS5HCySnsWXNqfOmWmgX1ZE9p92yLH4Sc5Xf/pAfID
	 WGA9VIPataHQXlodgesp/zpOt8oTiYlAh5aobypEK7PAK4nDXi6rfajNd5UMHZoLO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VTQo9lmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93C7606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VTQo9lmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6F01F0092B;
	Tue,  8 Dec 2026 01:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692835;
	bh=qVqV/tgefjAdCnIIgHa+cHc0lIazKnR1bqhWiHARoM4=;
	h=Subject:To:Cc:From:Date;
	b=VTQo9lmyc0HGDFlevyUcTc4+CuHFGIt635Fnf5FIV+BDB6wqn5Vy88gx2whVfUAub
	 nDOvypJafuYdGjz0ZOX3nFm511LEK2LHEKmeuOeReAp4KoQmiObF8x+wb0bPYJlnbq
	 lFqvjbCKpb0APgyxTekc/q/5VG14Ry64zzv/9QPA=
Subject: FAILED: patch "[PATCH] ata: libata-core: Disable LPM on ADATA SU650 with firmware" failed to apply to 6.6-stable tree
To: cassel@kernel.org,mohammadsaniac@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:20:33 +0900
Message-ID: <2026120833-tarot-subzero-38b0@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x eca06bf5923526338291ef62501b359596d2ac9d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120833-tarot-subzero-38b0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

