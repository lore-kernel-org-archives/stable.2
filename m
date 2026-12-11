Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983078;
	b=cKXjacaUMDBpNS59D2i1axcGR2ETewuGCPpAb2SPz0vTTqo/d5JIz1bMmzoaar6huNE7
	 /0el2VNMgRZ9C/TU51eFoMImj8JqA2QbSN5171Yuba72UGKEzvP85soSAUhicXhmiRXck
	 7eYcZKVv/2+BIinejdnji47A5f5aoWlKBAxhLkD5EXq91oI2Fqx1RYWENL9tSoV17trtN
	 7g2LeI8xWPPOzgdZ6DBFFs4v3ohcjDMfrul5SEj/9t9uZER0OiJgxfsEp6XfWy7FotmDF
	 aFw1N6eypWYG35Sr9+2yLodfEfgUZbZCsqbJUYBMyRWNnyGVJnrqCJr9XgCLRAlF8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tJM3Xb/sspRBwu+fEF9i48QIQMYXAf/h52d210KMKw8=;
	b=hwj/urA4EpayAi8pjmtgMSdCs19DG24DX2Jvse1PMbVJE95HVOpSabRRoeYZOql7Mvmm
	 bk1g9GsrD9QHz2ZteNU95sF2QpcsUckOOtBuxxOifY/P1juRYGieT6EBDynmd/5VpLd2h
	 r3xP2QDYXRjFLKG0994TtavGdEGXEW+0BiflTaByqczZvgVWoA31g/BxIWBl1cRIFJ8HS
	 BZFASIMZWXgSNakSxHL2+iAZ0t6cIpCUjel+KwXL4rggU+sN7AlPa4cPqOZ1irBBs7dgy
	 wGgSAmar3r5YXE1z8NR28iX9t9G3woa+bH3U3aRJ35k8V4flAMjerFhQIgJT33p95xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRIldX2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128E9606A684;
	Fri, 11 Dec 2026 09:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRIldX2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75511F0092B;
	Fri, 11 Dec 2026 09:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983077;
	bh=tJM3Xb/sspRBwu+fEF9i48QIQMYXAf/h52d210KMKw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TRIldX2jQYmgzoZYB9pD0ouoZhZbZwQD+FSgyT9Q2Ee4UVj69dju5fUVSG6iDW6+o
	 9nEeOFZ2Z616F/2YINYm7BFbAbJ/s7EGXEvvjsTM5NIy0e7VRZkHQAGuywY5gAABAM
	 wg2jDUhpUuzOkeMb2RlGcMgJpmkOJVzUshZTVHKwEK3YbJdY6M7k+UbBCua+qOayIZ
	 7qOKiw0C5LWaulJuGIrhjAltMFEOJa50T1RzhNhe+cCtDQ2oNcNAZOfxsfWCdYyWpa
	 fOLSjz65Ul7AchhUeUWmEbyb3wYfjBi/yp1/EXNbKwKdruR4mmjIpoyvIaDpHYVzvE
	 mi0zjr3uPKfNw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] firewire: ohci: Cancel isochronous work before freeing context
Date: Fri, 11 Dec 2026 09:55:40 +0000
Message-ID: <20261211095650.3293141-8-lee@kernel.org>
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

Closing a FireWire device file without a prior stop ioctl calls
ohci_free_iso_context(), which stops the hardware context and frees the
DMA descriptors and header buffer without cancelling base->work.  A
pending or running isochronous work item can then dereference freed DMA
descriptors, a NULL header pointer, or the freed client context.

Call disable_work_sync(&base->work) after ohci_stop_iso() and before
releasing context resources in ohci_free_iso_context().

Fixes: 5390813c34d7 ("firewire: ohci: operate IT/IR events in sleepable work process instead of tasklet softIRQ")
Closes: https://sashiko.dev/#/bug/linux-0c5cd604-ac91-4eff-9f79-d0184ce723a3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/ohci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 5300623a6284..2b4452b3ac70 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3258,6 +3258,7 @@ static void ohci_free_iso_context(struct fw_iso_context *base)
 	int index;
 
 	ohci_stop_iso(base);
+	disable_work_sync(&base->work);
 	context_release(&ctx->context);
 
 	if (base->type != FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
-- 
2.56.1.987.g2ec0ab4260-goog

