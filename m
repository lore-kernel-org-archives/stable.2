Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745435;
	b=BreOj4rcxpHTGWIwONgnIGxUM6j6jMtkJHT/AkBWk9CvOJJlbqPwZsh6p/Mpd+R+iEPB
	 ydO+db1vUYZuh22mStVcG+WJsQQzbruXCsuLx07PGC+TGqJzRRsGXHFxwa1++/8qt0Cls
	 peC+FEqpgsKcwuzSCyKcwFTREhddOav9eHOvlftFr1393T34Fa16ZG70E6N4W2YA8heCO
	 0sHOmOXbdS4U0gViDTNvUHw/vZhA9k5fPHn0IuuwSjqeBCkG5qlnzKYESLL73247kULz2
	 RtFdwH2EaV6euhLfLZRz/vla/s3HuRPVhSXT4SS0vfEUAJTKvvwMitiwrtPodV6Cp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1SOBW4UHiWrpG9hy6ibaSHPh4EHbVURbWdrUEpL6Re0=;
	b=hJH54mFw6PEnCvzgTFIv2X3Yt+BezsGUvrrzIlJBt9P/vB91gbhKMuj5yF4TB9BhBTBm
	 Jj+0q2QOSDPs4UhDtSqC8kpv5/hB8BF54t7w8MBQ/FGIwqskLL9V41mNXheG2c1hgDixg
	 Tk+63A6e9PRdeNYsMH63wQxwzf6kX6okpvxR+5foQLGI8RO2BJ+DBhb0hgiDeAhI+MCAa
	 VlFz4drPgROTa+VqdBqbJiRUHIQQORMAEDyBN+G9SXt2fnGS2jeGJlRuvuRiMr+OYbKwQ
	 cGXc4evpGBgwKqt/BSOn6PVbwFgVbPThiUORNCWBhJQR5TuayKCgqEc6avdWT9L3HEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alXrDtWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10055606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alXrDtWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226F31F0092B;
	Tue,  8 Dec 2026 15:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745434;
	bh=1SOBW4UHiWrpG9hy6ibaSHPh4EHbVURbWdrUEpL6Re0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=alXrDtWIIM1mg1HecbxtBVDGJZaQeBdn8dP+zvM+txKB4euivsF5DgUPasoeQVAhb
	 2VVHDPxpXGj2hKgTwL+zOgyQp+cM45ZhVvbu3BRBeMVeqXym2FQidsqJHVZc12gDoC
	 nNjm4dHY/7UxgfD0vsZEtYteup4QSSIEL7Qpv1i99aqZFEaUE3Aiehp/RTr3DfiWeg
	 aGDRhDJbuIUz+miGBLdK9NVlOIBbSqA9uTdsZbIZfHuJmLk9LhZdg5D1buHHEPSqr4
	 PNxq0OVjptJptWJeQBjZVE4DjqVEIhOAjvDtccpeYGtwB2d4kZ5egHS/w1U8uUnkWA
	 1e2ImNhllxwCA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Tue,  8 Dec 2026 10:57:12 -0500
Message-ID: <20261208155704.2730915-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120732-consult-saddling-68c9@gregkh>
References: <2026120732-consult-saddling-68c9@gregkh>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit da4d3b7a809a62d230d05aea80272f7682e890e2 ]

The show callbacks for the namespace attribute device_path and the
host attributes dhchap_key and dhchap_ctrl_key print the stored string
with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
store, and the store side keeps them all, so with a 4095-byte value the
show writes the string, the newline and the terminating NUL, one byte
past the PAGE_SIZE buffer.

KASAN in a QEMU arm64 guest, after writing 4095 bytes to
namespaces/1/device_path and reading it back:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff0000127cf000 by task cat/4329
   vsnprintf+0xdd8/0xdfc
   sprintf+0xb0/0xec
   nvmet_ns_device_path_show+0x44/0x68
   configfs_read_iter+0x284/0x46c
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region

dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
bytes give the same report.

Use scnprintf() with PAGE_SIZE, as the passthru device_path show
already does. A value that does not fit loses its trailing newline
instead of overflowing the buffer.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 077055558ffda..8c94f675cb00a 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -532,7 +532,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2212,7 +2213,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2245,7 +2246,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
-- 
2.53.0

