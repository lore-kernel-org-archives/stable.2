Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048932;
	b=YVXJ1MBIZQzzS6QifYx8i7doWTD4719EtBklM8QVFi2saLUVxmpjQjEY2OEQBESYP1ow
	 L2UnwIi9yeCRGXy009wPzn/dsg2DvZNtFX4+8xBIGiyqQz5m0UoHPHxO+YpD/ru3c2u27
	 6f95XNmkx64+PqxCQaTBpZfUkzjDZP1t2LCLepzyoyuGrXv2rS95zmgH9vacNWOgckDUX
	 ww5UQf1yBU/bWjrbx+pL7WXGgSByYg3x0AYRbXAAgPazSwqM/q4Gl1MCMwEfavWqy0qdy
	 h5xUEW5DL+xlcRDEUprteu5YFz9iMH722Pm25WswEjC8Jn9pWndBbmVKJIJS4XeN4Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048932;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=FKSdSAz7MQFo6x/ZYQgl9TH3EmWi9aLwsnkEmR1IvAM=;
	b=yOds4aFjsJ07lGuGlaBH3VdIurpal0AlziGP2gGfMtz+ZbfpcYgAg7YdWS5t+tXPPHDi
	 4FNm9+hdNIuU/uT1tnlVIkdbyrgBvoLNplNb66hejSTbM4Q4QK4v0J+mY6zMvNg76PJV0
	 IidpngY4UBcwlxKeq3//xod87dmM4QXG4B10qjtsTjNjD0DE29wPVufV+TBvfo2sygJhy
	 7YsHNkv588yGOGN5pclro4j2XDVmKQxbeI1uGZ74FndwZrZP+Q6LfL2ZkJmHrYXFo8JPQ
	 fT1pPT62iER8/j5065+cEwxsmOfxbiMokde9Mgtb3XEajLCtM8jvzLFdAdUGBzG3gCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=MxCtTdh0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
Received: from sender5-op-o10.zoho.com (sender5-op-o10.zoho.com [165.173.182.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCB9606A31A;
	Wed, 23 Dec 2026 18:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=MxCtTdh0
ARC-Seal: i=1; a=rsa-sha256; t=1798048916; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ATnAld+HRSh9wzBQfdupAPJUTdcp2G+5P6Tbg5Tj5qkPk5ykZr+5ZDlSXk6UEYiOEkjBv7ewe0sByTmOMfAKX6teU2T/wlcX0VSPrLw+9ewF20DmjqDC6JofWg0xT2qh8jYk4MARU0rLfT2EjlYLomo0BR1Pm0Kr/ccooEfJbo0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798048916; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FKSdSAz7MQFo6x/ZYQgl9TH3EmWi9aLwsnkEmR1IvAM=; 
	b=ZaTcuAJ9QojPPAxektdfArjcIz7U+OQ9mHUl3ZQEuYtNpOmN/hRXoWRT8smH3U6d7hjm9XRzQF3ypjgru3pDCcH0j1oK7wSi4cygZCGXUulfN0zxLdtpDOcuY5fViMsSzkUFNuj9VovnBuohU+kWtZllBoiXEx1KpS0EGW7di3Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=MxCtTdh0k6aIIfvmb3RTo1VczKKAvE2XON9USr0LaW2Q8KG0T1Ehw3kDTcJojpfW8xEYcVTggEVPrHui6htA9dt3PxtOSMKIS0i7o36XEmXNEiEDThZRuuxTwW8qolj8Jx4Qwv+39ZkYe4+5FWrkRm+17F6/Z5sjM8JcvYc5rtM=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=FKSdSAz7MQFo6x/ZYQgl9TH3EmWi9aLwsnkEmR1IvAM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798048914802498.4182032649571;
	Wed, 23 Dec 2026 10:01:54 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Date: Wed, 23 Dec 2026 19:01:30 +0100
Subject: [PATCH] nvmem: core: allow reads and writes beyond the device size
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
Message-Id: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NQQ6CMBBFr0Jm7SS0CkSuYlhAHXRMWrRTCJFwd
 0fr8iXvv7+BUGQSaIsNIi0sPAUFcyjA3ftwI+SrMtjS1sbaI4bFk0fhN6H6FBNaZ5pTWVdVcx5
 Bd89II6+/5qXLLPPwIJe+ob8R6TXrWcoaDL0Qusl7Tm0RaNVqPjTQ7fsH1tk/LKYAAAA=
X-Change-ID: 20261223-nvmem-size-revert-2c174065579f
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sanman Pradhan <psanman@juniper.net>
Cc: Chia-I Wu <olvaffe@gmail.com>, venkat.yadlapati@yahoo.com, 
 linux-kernel@vger.kernel.org, kernel@collabora.com, stable@vger.kernel.org, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
X-Mailer: b4 0.15.2

This reverts Commit ae35ac13e1a5 ("nvmem: core: reject reads
and writes beyond the device size")

The device size is not equivalent to the size of the device's
address space. A 128 byte ROM with the 8th bit of the address
bus always needing to be high is still a 128 byte ROM, even
if it has 256 bytes of address space.

By specifying that nvmem devices aren't allowed to have holes at the
start of their address space, drivers such as mtk-mfg-pmdomain.c are
broken.

The size member is there for sysfs to specify an EEPROM's actual size,
not to give the kernel an excuse for misguided attempts at memory safety
fixes.

Revert the change.

Fixes: ae35ac13e1a5 ("nvmem: core: reject reads and writes beyond the device size")
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
 drivers/nvmem/core.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..26dc59545e76 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -93,9 +93,6 @@ static int nvmem_access_locked(struct nvmem_device *nvmem,
 	const struct nvmem_keepout *keepoutend;
 	int rc;
 
-	if (offset > nvmem->size || bytes > nvmem->size - offset)
-		return -ERANGE;
-
 	if (!nvmem->nkeepout)
 		return nvmem_access_chunk(nvmem, ops, offset, val, bytes, write);
 

---
base-commit: da58f0caf497f17db1ef075a89cf22f6f66499dd
change-id: 20261223-nvmem-size-revert-2c174065579f

Best regards,
--  
Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

