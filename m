Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721753;
	b=CbW9k8xGhSkleQ1e6z+sgndjt/ExoMVkwv+rUeeom5qDKt963v6gxZzlkSkr+SWcCldR
	 EBoF9MlJQ2bYlFmTxXBwi96OyAzkkI5ZNjqDMKmG94OJiYuGRyIIGmwvhpkwl+rtJAAvE
	 CI3nTIljIjf0CNoD1MZDwtNhvRuZqPJT8eZvafIEX1WhqJxrVOM95w+l7Yt5vQCmFfbPD
	 UG/6Q6aCD0W4p/LAu/EWAUvjOprnoO6QwGkaJdm+xH7it3lYWDdMNWZg9Xl871qo4cR/f
	 ir2J2xqysLIg/zsWAodIiY2Qxm6a+boLxtlDjOhXc2n15i231u1fuQmPDUsuze9lHDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
	b=gKd2G61aA+mLq943Pvvs5hOf0ZcLXiA7JWD1+XjKfySVv1qYhHmqPUE7CrhMmlTaCtD0
	 oM1CTPXwJA697BVF8xhDM8K7VeE4GlOIktnsiUqT8vt7ywcYEYyFTXXAq5pyrcOdbdDjX
	 7Eu0AyvI5CNO6UOVdBMRwXMyK74A8ZRluls8vTiP0TLl3oSaXES/0BcwkSF24Ko0EUQpQ
	 LbIkv6wGvJJ7AYkSgEiG2F1Ll79U3dos+hPdFrXEYoxzHlcQPvRcl0vuBmh0+IKLje7Kp
	 4JMpsmWBhfiqyiTFjbRONIocnEh0JmZp25lS7ZXm2NHU7rB1Q4Ik9gVJ9/TTFeb6L7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECB8606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECB8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681d486e02cso863706d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 15:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721752; x=1798326552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=WkydVtrskULoRKlE4iZHjBxilxfWlqISY8njVhOyuB72wpZycO+GWSScFxzJSEu76k
         8fp7P2x6J47pAx6muA/ZYto7Q08U3U2Q+78nPjvv2pzVi176FWQ33hZ46akMLL5zCByu
         TKGMz4WlkbPRGKlF4gOo3BDNeGR4fTl15oX+I7/eyTbNJ/IMQDpXCNo5b3etFzD2RbkR
         EHRG8Aex+iFmHbDptde9wAtXMxpPTY4P1uIEqMczM0pFm0ytn9WIJEfNRNxhtVNEiXBW
         j90UutjPVDrXRm9qHuInC8gtAOTtMZrG4IBlzSoP+RLv7V2rmAXYPQ2/Sv/WTONz6uwR
         Al/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721752; x=1798326552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=ev1os+ZxAL6SvbnK6c5FI4TD2pUGI/mVsMT50gu5ocOoudrZt8xNV/GztLhkesLCxF
         Eldf9S1lgUUySR3uB7z1QKLk7noM9TQ2Sf6zfQzyM9y1QKeaytW7zuP/TvJt48mHzbQQ
         2SEJO7O5mxrg6LB+FgwIKPaSvuS/BYmleU1MbeCpnRPLHxtl1BlrHq+LEWMDgaZnfxi5
         cpY+Iu8hr9NTkAT0SDnn1GCRXmBIuNodXkj5dbfKOY06F7jprXl8+Fv7P5eZoL9NY91x
         vaThNwiwRYSRG7Qthq7BUXpEx/DTtCDd1YfTZ/KZqaZC8wgwkL2C2avV96G17//bAumD
         tTtA==
X-Forwarded-Encrypted: i=1; AL+hErH9631Z9gE+MORxqs/DD5czV/wGMrjGiaJ0bLMBTx0y3OkFC9pm5B1GWbImkNLEmRz0qFo4DKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlRAaYNularRk2ZbCGN2fsfmcl7gVWyCZu8EjNQ4FkclAAZFt5
	rRrqMV2GJUrgdvTjiKtIN/7RQ9eGmsNchYDZvppxr7hSCgmuAOHStkyC
X-Gm-Gg: AZFdTZcOsTEqt6aJhovnkf8xHWmH2ez+b90FN52ZMTPx4JydhO09lLWjljYxJ/8Jeev
	0SZiCoQ14DQAwMsLc6P6fpSBNQmvpZBJ54LpE+AadXjeaYvLVP0y+321ib86ELY4IWpL7Tiz1iP
	G7XtnJuDOFc40FrTR6riU5XmBDL6phrKxuy18x2bU4umVA48UR1RPfcR6EJvzGxEP7pGRwKK+dR
	T3JfwUwR+GQ68ICPV+MlU2jaiIiaZoJR8doK0Q+3Wyz0CDoPkjCrf4bw+c/ccdg1dKfaAhiMQGb
	jkMzZYM+QK/E5QApzAfFsdFIappjn0LnB6bH6fjd2Kpor/R/R8qkMTqLSKPzdcrOpIynICXUaip
	C2VUyt+wIm2I9cmw+iBoIpRKClkrvOONKpJ7rrQk3ZzZcIE4DG4mRXUlCCXQDZUpFn4UAY/zCzL
	dQzQXH2jAFYLwcm99yO4OWZBd26XRNfaDeE2vXXS0utkj8uL/lNNK84SUOD1zXEVTg3g263GUY9
	L/ipWDb6dN1w4dqfR2heZQ5xef8B7dJRnRxu5aLx3i0748SCwjjvXoSdFncugKzf2nql5fYaYci
	X7iKsvJ0Pf4NIYOzo/x8PYbhjCme3zxxZLjZ9wtx9EGKmFsPRFKoEroywsfjWTEqiOmj
X-Received: by 2002:a05:690e:1202:b0:67c:11c9:2d10 with SMTP id 956f58d0204a3-681d9e7003emr1117755d50.89.1797721752071;
        Sat, 19 Dec 2026 15:09:12 -0800 (PST)
Received: from LinuxMachine.tail28ac97.ts.net ([2600:1700:42df:781f::1005])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1069388d50.13.2026.12.19.15.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:09:11 -0800 (PST)
From: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Garry <john.garry@linux.dev>,
	Jason Yan <yanaijie@huawei.com>,
	Mikael Pettersson <mikpelinux@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: libata: move ATA_FLAG_SAS_HOST out of driver-reserved bits
Date: Sat, 19 Dec 2026 18:08:45 -0500
Message-ID: <20261219230845.568664-1-frankvmacbride@gmail.com>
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

Bits 24 to 31 of ap->flags are reserved for flags that are private to
the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
that libsas creates, is defined as bit 24. Three drivers use that bit
for a flag of their own:

  sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
  sata_promise  PDC_FLAG_GEN_II          second generation controllers
  sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers

libata therefore treats the ports of these controllers as SAS ports
instead of regular ATA ports.

Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
flags where they are. libsas sets the flag and libata tests it by name
only, so nothing changes for SAS ports.

The collision was found with an LLM-based coding assistant (Claude
Code).

Fixes: 5067c0469c64 ("ata: Add a new flag to destinguish sas controller")
Fixes: 4f1a22ee7b57 ("libata: Improve ATA queued command allocation")
Cc: stable@vger.kernel.org
Reviewed-by: John Garry <john.garry@linux.dev>
Signed-off-by: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
---

Notes:
    Changes in v2:
    - Shortened the commit message as Damien asked. No change to the code.
    - Added John's Reviewed-by.
    
    Thank you both for the quick review.
    
    Understood. I erred on the side of detail because it is a one-line
    change to a shared header; the full description stays in v1 for anyone
    who wants it.
    
    v1, which has the description of the failure (NCQ tag collisions and no
    hotplug on sata_sil24 with SiI3726 port multipliers), the test results
    and how the coding assistant was used:
    https://lore.kernel.org/linux-ide/20261219034111.2047470-1-frankvmacbride@gmail.com/

 include/linux/libata.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/libata.h b/include/linux/libata.h
index f2fd0899c195..14ded0369f12 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -229,6 +229,7 @@ enum {
 					    /* (doesn't imply presence) */
 	ATA_FLAG_SATA		= (1 << 1),
 	ATA_FLAG_NO_LPM		= (1 << 2), /* host not happy with LPM */
+	ATA_FLAG_SAS_HOST	= (1 << 3), /* SAS host */
 	ATA_FLAG_NO_LOG_PAGE	= (1 << 5), /* do not issue log page read */
 	ATA_FLAG_NO_ATAPI	= (1 << 6), /* No ATAPI support */
 	ATA_FLAG_PIO_DMA	= (1 << 7), /* PIO cmds via DMA */
@@ -251,7 +252,6 @@ enum {
 	ATA_FLAG_SW_ACTIVITY	= (1 << 22), /* driver supports sw activity
 					      * led */
 	ATA_FLAG_NO_DIPM	= (1 << 23), /* host not happy with DIPM */
-	ATA_FLAG_SAS_HOST	= (1 << 24), /* SAS host */
 
 	/* bits 24:31 of ap->flags are reserved for LLD specific flags */
 

base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.53.0

