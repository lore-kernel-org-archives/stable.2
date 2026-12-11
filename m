Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983049;
	b=ZsF/CqHwXISz1Mx1iIFm1hU2y5JAkjbfas3RDsQS1UQhtP9hxfIUHSvecCP839+1bCyB
	 AwFUQMpLtLnxN6bHmkL2GjADNnZ7pVOZnwofX/K0FtwbfJIu3XImcUFkNd2yYx6sKSeLe
	 uLEF9+9udz6/RMkI4LbzJgltRhXsjTrxgMGcx+fPQxOW7Iqh3yFV/fX5i3ESmq9n+jF+M
	 RhrCdaaQrJMC62ZkY9+Al1sAPuq2QB1rtmUG7T+ZsTlkZDjZaVLwDANndbrz+GMzr4/CS
	 +TLeMBDqVlLQstZuNp/mzCSSN4/fhTnzZaeRseZzQYOWsHDjVvVZcnLZ6UC/8B3VI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9/nCsgaMS4b6NHV9TsHvxVVnkHOU8sQD4B4YmRxToIQ=;
	b=bhmZlI6skTK8EQrTqclwSPNzPoCeVaMwM14t190plq4YxGXLFmRALGWhX6OO/fyln/Uc
	 EU6Up1CEf5zFK5FLyQxub6ADEbH50xdT8BoAWf2gQxaSadSfhbBm3N2QSk+BYXu8gunlv
	 eWDVbQupA6uJ5t4nzGc1Pk9zZqoabUFTXWaRqEbCXujz9lX3ZX902dB5a405YhIAEsoil
	 ApWlN5xSyKHwgJ4oqDnyX6fUlpkhs1G4ouSS+H5ecWUAgT3tKsrXGvE+NREifuy2pxCpd
	 IHYwJmElrDHFvHjvgmDo12SxaaZInzncVyypNR0o7p1prZIVoT333WjwEFFQ5dLtuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n48cQt2G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0C9606A680;
	Fri, 11 Dec 2026 09:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n48cQt2G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A0C1F00A1A;
	Fri, 11 Dec 2026 09:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983049;
	bh=9/nCsgaMS4b6NHV9TsHvxVVnkHOU8sQD4B4YmRxToIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n48cQt2GKKigbIatJ7pOQIYomKR4UuzkMWA5PtV3ELkEH6hUyqLH/Y6uuOFr1CiZ2
	 NiOkZR4U8UPByP5xRGcKlhDkzfHzSiVCHAfRPKXgC+7ZxRVOpwCRuIkdLKWBARlnST
	 uFX14B4XKmQcGJr4aEuRYQgyOfs9vCjfaSsXE8qGG5/oePkfGkZhIadezGSuM2v/IC
	 OtYNIGxL/OvKo/RvubaB+tqD6UpSl21h5IZx5cuz7Q4Qsik5QPbcbo2y/agDiSl/g6
	 WF3P/a2qqtTL6di/4AV6ORweJM4ASuM/Oj9GNdqSoq/Qcx3sR92IRcnnnqlFeEvMU/
	 FcaEUpIdlHRMw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	"Jay Fenlason, Stefan Richter" <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] firewire: core-cdev: Check event pointer before queueing in iso_resource_auto_work()
Date: Fri, 11 Dec 2026 09:55:38 +0000
Message-ID: <20261211095650.3293141-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

When an ISO_RES_AUTO_REALLOC fails while the client is shutting down or
after a concurrent deallocation already removed the resource from
client->resource_xa, iso_resource_auto_work() consumes r->e_dealloc via
xchg() without setting free = true.  The subsequent ISO_RES_AUTO_DEALLOC
run then obtains a NULL event pointer and dereferences it.

Check that the exchanged event pointer is non-NULL before populating
and queueing the event.

Fixes: b1bda4cdc203 ("firewire: cdev: add ioctls for isochronous resource management")
Closes: https://sashiko.dev/#/bug/linux-a17378c8-f599-4188-8b75-ba81933ebfbd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 07584a880cb8..474afc6ecbea 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1446,12 +1446,15 @@ static void iso_resource_auto_work(struct work_struct *work)
 		}
 	}
 
-	e->iso_resource.handle    = r->resource.handle;
-	e->iso_resource.channel   = channel;
-	e->iso_resource.bandwidth = bandwidth;
+	if (e) {
+		e->iso_resource.handle    = r->resource.handle;
+		e->iso_resource.channel   = channel;
+		e->iso_resource.bandwidth = bandwidth;
 
-	queue_event(client, &e->event,
-		    &e->iso_resource, sizeof(e->iso_resource), NULL, 0);
+		queue_event(client, &e->event,
+			    &e->iso_resource, sizeof(e->iso_resource),
+			    NULL, 0);
+	}
 
 	if (free) {
 		cancel_delayed_work(&r->work);
-- 
2.56.1.987.g2ec0ab4260-goog

