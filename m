Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171926;
	b=i+514TSsefY1scqfGNaU2CabEctAOhrhRAv4AdSg3V5dd27UA1SfamZzYWFIOxp1Gek4
	 FMjSjOTXnTT7538YrocIL59eS2EO/JpgvuvZefcMi2rgk1DS98CcUAPy33b57cttOvaPH
	 RJEJUXBjkmUvvlkGQT8SVnuTB02du2rD8cHpVhfr+KZ+m4b+nveo+7MZmFwdZM2qqA7vr
	 HgDxLHnpk9rKcwFTP79APYtT6sKLAcmgb4fdf/Mqdj1xJX2XqyU3MwrjwfaVma0LY9Y6N
	 fhekSBNvBlqWUM+T+rKepLE5LtZ6s/YfIDtsRDR3oIkpWM7JMNY+8gCUuHffn8jGUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
	b=Rrljz2lJgdNH9t3VN2vOojj5Mxp5zg8UPEri8s1WMu9lYrXUh/69VYh1yYOeA8fivq5q
	 Uqv3nlbgX8HCE/LZD1Hr2SYqWZvVhEherX9RHfrzBxX6afYTmbv7uX4pOrZWMWNFw7GFA
	 p2g04h9W2zbsb/HHJ8I6Kqjl98iLoRNj7q1YwmDfw3/2MYa5rMlvZ5jGcnJjJ7Z9mcrh2
	 W0Jo/1PnPW3IZrMkWF9YnMerSiVRFOZiFrtDt8l5QATrHIaFhoz4XY/mUYGVZ3BVSYLPs
	 7ys8lR7C8A5YLxC5zz1HGZTp3SUkvm+OrLuoWcU+uvwpV1n5y6lgwYWO0PmRzfTzo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D72606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 00:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so13141917eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 16:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171925; x=1796776725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=aNFqUKjnyzGZctmatH4yPHHoPnDB4QiCZyI9V4ml/w7nwh9ig7rv1VAj5ag2nj0HT/
         /EeGQhcCfMp+cfBiF78T5xlX3JiRumFi95E68oq/Qy+hGyprzesz1LyK+6hUVumNglrD
         9RhvMWGhqFxMOksO0FjqDTD6IeI+HRXzTnfX/CHVnwtUXweRrhIEVcksS3kcWdsvNbu1
         7xZxYebOatkAm2GAueBtht/eBOxKvXs8nPotEc5fcXFDmDk43HNX1kc30HGiI4pdtPeW
         L+SManZKgrVd7NV1J0EN15xceN+5mXl/kuaDjQSHcjaxP2qFx/Vdw2VwIK/6uBmnr6pC
         Am6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171925; x=1796776725;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=pHufC4nwtwoRYsxhRbsFNd/nkh5BXuULxIwU276VKlgqhNerf7GkRtyvkZeGYEZXRJ
         ZAmsOKN/sSfMm44wkeZ+AfPvDWNPSaND/rrca1bmrujbPpl1Z/gUvvUIDC6Ud5o0p/LV
         hHTUwFlkTzsGA0JMKZTs2Nyr/S6WP24TNAd2ZEo0mzRqkU/1EWSST9/RMTuUaNLP1zGL
         49aethLui7BoeNS42CgLVA0m+eKcNLFLW7oBikQHYLnauFESPcT92LPe1sMt8kCv0NdL
         MK2l3d1Q4Y0Msk6RDegSwhOHVZavZoxVrW2Jyzuw2i3gi10ZYGkk6ihA3LloFfES0F9M
         GJiw==
X-Forwarded-Encrypted: i=1; AL+hErGhlPqL3mdM67G8pN9Hod5EY8A7klp16Wp46+JIrQwmNscJQXICe24k2Wtr0/hAE6lJMc3gVqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GSPj67EnogKg5G4xUgjv0dVls6/5av3JGECKIanlZcwivaoiH
	uKMv2W0UNcjsTvFht1KOxhLAzdpN5mF5Ra1pPmk1CxYFPyrmErDFNyoOFgqMLQzPldDdH8XH5/C
	NoA==
X-Received: from dycmv8.prod.google.com ([2002:a05:693c:2808:b0:386:c2e4:36b6])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf1e:b0:36c:b138:651e
 with SMTP id 5a478bee46e88-3857093fd1cmr43853301eec.22.1796171924642; Tue, 01
 Dec 2026 16:38:44 -0800 (PST)
Date: Wed,  2 Dec 2026 00:38:10 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003810.3419327-1-elkin@google.com>
Subject: [PATCH v2] scsi: fcoe: Fix use-after-free after pskb_may_pull() in fcoe_rcv()
From: Elkin Cruz <elkin@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In fcoe_rcv(), eh = eth_hdr(skb) is cached before pskb_may_pull(). If
pskb_may_pull() reallocates skb->head, eh is left pointing to freed
memory when validating eh->h_dest against the FC frame header.

Re-evaluate eh = eth_hdr(skb) after pskb_may_pull() succeeds.

Fixes: 0ee31cb5df4b ("[SCSI] fcoe: Fix broken NPIV with correction to MAC validation")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move eh = eth_hdr(skb) right before the h_dest check and add a comment
  that skb->head may have been reallocated (thanks Hannes for the review).

v1: https://lore.kernel.org/r/20261125221921.1425747-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/scsi/fcoe/fcoe.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
index a2cf65fac297..2ad52241f103 100644
--- a/drivers/scsi/fcoe/fcoe.c
+++ b/drivers/scsi/fcoe/fcoe.c
@@ -1368,6 +1368,8 @@ static int fcoe_rcv(struct sk_buff *skb, struct net_device *netdev,
 	skb_set_transport_header(skb, sizeof(struct fcoe_hdr));
 	fh = (struct fc_frame_header *) skb_transport_header(skb);
 
+	/* Re-fetch eh as pskb_may_pull() may have reallocated skb->head. */
+	eh = eth_hdr(skb);
 	if (ntoh24(&eh->h_dest[3]) != ntoh24(fh->fh_d_id)) {
 		FCOE_NETDEV_DBG(netdev, "FC frame d_id mismatch with MAC:%pM\n",
 				eh->h_dest);
-- 
2.56.1.911.g883d8bcb20-goog

