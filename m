Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745214;
	b=uk5e2xGnbs2bSdH28dTWRyTczjqQOZKRgtPjkWiaAol5JO6R8FWG1E3VBM26OgDGaUF9
	 YQKA/Nuaqx3+Clm4DNkQyE1tQIk+Yl6POka4JOK+Ad5XL61vXDvtqRCbywKhZ1P5CfECa
	 ajVftvs9XRin65xS4V/qFNbDes9IltgspvJr32A1aFTXdoxj07/eI3CLgxWLQTaxrG3oJ
	 BDFsRDQs3+CJDcGE8P50X5ESqzxSRaVaBv7zXjh07eBBN6hIc9ulNQqYbAUYbYoj2Mqsg
	 P/Fgorhi9IOWeAV0j33fTQqYBcAkghWt3+xxm/rO6IVJ6cp67efwSXArsBkoOpcTXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uk4MtI+Pa9hsozm91AS5Jk+f9KuVa1SZ5kbgHO0bknc=;
	b=ljcl0vD91f7U8fxkV37FqY0TEQrDyHgCbfLv1KTV1L889v518nVNxZ7rglqzIcy7QD5+
	 0I/aCO2+IB7/dDBH2Yf83U0qLFRgyKsbRTnBWc10ew5uaBZuSHOAJxfW16elxyuEMDcfd
	 EwELwlnVfjgnwqIbFUyUqxtSoousvT3ivo0j7XgeSAj4JZseT9iwJjrGCu2QiSWMQmi96
	 pKrVlMM1a8JrlxOJeiSCa2ymom7XMvq4Sj5KEBVGs8X/1nFB/X+1CMO+5MjhpOPbQX7h0
	 0frJFBPsDIW7hYYBHIbLlPJg+G9h50D0tXLcmXZTU1plo3LXHmnWRwQB+anozB/Gh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HUb/6LqE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1EC606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUb/6LqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95DC1F0092B;
	Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745214;
	bh=Uk4MtI+Pa9hsozm91AS5Jk+f9KuVa1SZ5kbgHO0bknc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUb/6LqEsJzWMtlXPXg/tUL3WRb7YYAxXz22qDaNgSbOJIk8tKZdsn3xAiGb7XdQ5
	 Vo+WS3pgSQO+sogdYDKm3/f5pUsBSw9my3CkmVZ8kUJAddUTe6K5+e07VQZiRbBdiD
	 s5u+2RiAX3yNX/ZtnhyEptMX9GRBERFlliZ/kZ20LkVjtazX0UAcd9nwzpzTzErNJa
	 5QctrqqMvLRGeulGao3BKUmBdgc8PVasdSjeROZjzDrfKGjSUMU8QlYJK1OHF92rZi
	 CFxPWlsQhuRpsRstiWn9S7g4m6ZhUkZEWcnL7FfyBI4nSYg7dxtGu3RkjaJEy0arbM
	 TUr6vVTRuPAVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daniel Wagner <wagi@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] nvmet-fc: inline nvmet_fc_free_hostport
Date: Tue,  8 Dec 2026 10:53:31 -0500
Message-ID: <20261208155326.2719776-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120734-aftermath-displace-8a62@gregkh>
References: <2026120734-aftermath-displace-8a62@gregkh>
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

From: Daniel Wagner <wagi@kernel.org>

[ Upstream commit 88517565b5929436741012938702385ef885a9c2 ]

No need for this tiny helper with only one user, let's inline it.

And since the hostport ref counter needs to stay in sync, it's not
optional anymore to give back the reference.

Signed-off-by: Daniel Wagner <wagi@kernel.org>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Signed-off-by: Christoph Hellwig <hch@lst.de>
Stable-dep-of: e1aad0f1130a ("nvmet-fc: skip hostport handling when the LLDD provides no hosthandle")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fc.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index c8ca40bf030b4..02d11097decce 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -1005,16 +1005,6 @@ nvmet_fc_hostport_get(struct nvmet_fc_hostport *hostport)
 	return kref_get_unless_zero(&hostport->ref);
 }
 
-static void
-nvmet_fc_free_hostport(struct nvmet_fc_hostport *hostport)
-{
-	/* if LLDD not implemented, leave as NULL */
-	if (!hostport || !hostport->hosthandle)
-		return;
-
-	nvmet_fc_hostport_put(hostport);
-}
-
 static struct nvmet_fc_hostport *
 nvmet_fc_match_hostport(struct nvmet_fc_tgtport *tgtport, void *hosthandle)
 {
@@ -1201,7 +1191,7 @@ nvmet_fc_target_assoc_free(struct kref *ref)
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_free_hostport(assoc->hostport);
+	nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1459,11 +1449,6 @@ nvmet_fc_free_tgtport(struct kref *ref)
 	struct nvmet_fc_tgtport *tgtport =
 		container_of(ref, struct nvmet_fc_tgtport, ref);
 	struct device *dev = tgtport->dev;
-	unsigned long flags;
-
-	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
-	list_del(&tgtport->tgt_list);
-	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 
 	nvmet_fc_free_ls_iodlist(tgtport);
 
@@ -1627,6 +1612,11 @@ int
 nvmet_fc_unregister_targetport(struct nvmet_fc_target_port *target_port)
 {
 	struct nvmet_fc_tgtport *tgtport = targetport_to_tgtport(target_port);
+	unsigned long flags;
+
+	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
+	list_del(&tgtport->tgt_list);
+	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 
 	nvmet_fc_portentry_unbind_tgt(tgtport);
 
-- 
2.53.0

