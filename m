Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589564;
	b=Sg0bBivn5YiQ+oXTMN+uRn+9r4UxPuXilhSEcnI6SRzsHjbIo5/YuYyfLu8AkQIjyocT
	 iG/mfsbl5cpkYD3bykFRJVYdElE04lMiY8wCqI9cgQLuLekLrbVQgSrzCPGOyjtC1D0n3
	 GON+FYp+lD9wTszzWIJJxSKXmq9JYxHpqfKHw+r1uzOM4LkdXZexxqeIEQT5upuH6WoHc
	 ed5boCVId5APrMnm7EVvQI0SYf3gXpmojctfYUQtfU5PRpRBqQRMg07zGlBGRE8ve0UpI
	 oGdzwYSDmDmFIvGduKO/EBtZwasEmTMFo7a5UkkfEhwY8leT9PlGv1E+/sIEr5J9Qjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589564;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b8rtB2JWMshsz2cJXFeqtjA5VVvlwgKDgrzuNupQMh8=;
	b=UHYnFw7Ie4gcImAhPlUpb9vaIIW3TmEDbCSncWoFDJv8q76hrp2BxzE9AcFFRMX4YlPr
	 rfii6fkl1N1KmJvHRduQDpzW52r5vdU6LvAKnWZqfSpBz0gUcv9XkPsYO3mN4GBqHi2K2
	 hHMD0zI2W6kxEt5kNw+fTY5PaXWwDLcv+5td6fUyKk+EXG9Jbj7KLVTrCziTnzsANP7U8
	 y/VTEdun0SwmYNYEqzwDno6hC/ZPtZ64Q5iFyonZXrL06nAEqY07+lQMXPA8ZzBRUbuW1
	 GhFJAz06CbDpDyb1hf17lH7ZRCF9l4vJnrdK2DLStmRefvxSvUb1/AVR/k4iRGdUpyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYVPFj1d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B5D606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYVPFj1d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589563;
	b=1wdOZ89z+C3ZA7e6q3rl9RXasVrPO41OhuLUfGeup9ZVEBFo7PvUJW6XcFg/sVKra28g
	 qyu2+GXgEj0/iRZaExICgZXtcXZWjP1n03Si+vOSPQHWDMhIvBfZDjBPCbRv36SVUT2sc
	 pqzCSiTREjq6Av1c/kn5gGr/jTa/fdovHSV3O5/CunErTh+6CDVcZSECI7+eWr/nhRNhv
	 mp9i43Q3NRWmedLUlEtvB4lpUgUBGWaA0X9coYoHNXsXEghf2JA19W95nqvnSrChQYWxz
	 6+1cEV1aqaijutX8b4xrEPXJGO2ZSrb/I0HLBrB8kDh/wCF5uzmctPVFEO80lPMw+HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b8rtB2JWMshsz2cJXFeqtjA5VVvlwgKDgrzuNupQMh8=;
	b=Vab43jx8QMpofiDTf0zDClzxTzVXl5YU6R3GeOrM65fGjue8EUcv3NX6PI013WhQK73N
	 edd8JTmxRFRURncfG/O3OE6NXlm3W5dQ8vzVHM3odgD+DmBSfdghwJH0/1jGrzgqTs52B
	 tWDuStDibgWr2LU6aeHaE1HfGPXlR0OOD4pgocMxRYzzlE/q8FghFu/iU9PWPcYe+Orln
	 WkjQNurpiegyyZQJyxs0fEcNdojm833Ts965QgCsYuHueQjzSZNLacfNY8u8lG96cUmZl
	 R4AfN1TPqV9EWVF+uvrifqcutGCejjhSrowHnFiyYRAWF5Jl3ZSLdpa7dX+RSRxguEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE8D91F000D9;
	Fri, 18 Dec 2026 10:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589563;
	bh=b8rtB2JWMshsz2cJXFeqtjA5VVvlwgKDgrzuNupQMh8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XYVPFj1dYLYeGfyMc25u0t8R/JX9JSVCcNVibHvglIDaAwXGuMsJhnghavAl7tNK8
	 qt4Y6NBCPHudqjqm08K/NswvDa/MzdA6bUJiLhQzYWU/QwuhcItW7ol6YTQQohLlFd
	 StzqKM7CMNaZYSQf90pL79IaGoydM86/ecfvYV6ImZ/6UvMBppVXJOt1+cDlWjcPXe
	 8UdzWtRv8eVuX1N7JiSy5VuRzFi4VmiZHD2od+0NADRyF0DFIzCGq5eFQ0CSzly1vO
	 Jb82y/P1itVfEzm6jrtEDergYUFvYlORk0CSgWWUb21iUWk1tbPL8/NE88kSucS9e+
	 +V5eLP4RrIZBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F0A655204;
	Fri, 18 Dec 2026 10:26:02 +0000 (UTC)
From: Sihyeon Park via B4 Relay <devnull+me.7xz.dev@kernel.org>
Date: Fri, 18 Dec 2026 19:25:29 +0900
Subject: [PATCH] nvmet: tie I/O queues to the admin queue's authentication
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
Message-Id: <20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MSQqAMAwAvyI5GzAV3L4iHmyNmoOptFIE8e8Wj
 zMw80DkIBxhKB4InCSK1wxUFuD2WTdGWTKDqUxDhjrUdPCF4tF5VXYXrnJj3diaFttbanvI6Rk
 46387Tu/7AZwUs2lmAAAA
X-Change-ID: 20261218-nvmet-io-connect-fix-36b31db9b179
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Keith Busch <kbusch@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-nvme@lists.infradead.org, 
 stable@vger.kernel.org, Sihyeon Park <me@7xz.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589561; l=5342;
 i=me@7xz.dev; s=20261218; h=from:subject:message-id;
 bh=rjsoLg3SZVSbp9tEdlB5AdBw2SXqRoNXNuMfkB6zgxE=;
 b=0CBtmK3olJxu67UZboy8WVNbCbVxBsvsWLkqnSCzB8RFr0ey170ftJ/BcbgaE+EN9ULC3dS8+
 Um4aSPuK9rNCm+fl6N08lrHvtoSXArg+MALwSyuh6RheGEYhCA/3bIv
X-Developer-Key: i=me@7xz.dev; a=ed25519;
 pk=lYky2gsIcPW+uVpKPuhniUu5fxwShp/FaNs+A+fIzIQ=
X-Endpoint-Received: by B4 Relay for me@7xz.dev/20261218 with auth_id=1924
X-Original-From: Sihyeon Park <me@7xz.dev>
Reply-To: me@7xz.dev
Content-Transfer-Encoding: 7bit

From: Sihyeon Park <me@7xz.dev>

Since commit c91a20129185 ("nvmet-auth: authenticate on admin queue
only") I/O queues do not run DH-HMAC-CHAP and rely on the admin queue
having authenticated. nvmet_execute_io_connect() however attaches an I/O
queue to an existing controller based only on the subsystem NQN, host NQN
and controller ID from the Connect data, none of which is secret. Nothing
ties the new queue to the connection that authenticated the admin queue,
so a peer that does not hold the host's DH-HMAC-CHAP secret can add an
I/O queue to an authenticated and enabled controller and access its
namespaces.

The same holds for controllers whose admin queue uses TLS, which
includes secure channel concatenation: nvmet_setup_auth() skips
DH-HMAC-CHAP on a TLS admin queue, and on a port that does not require
TLS (which secure channel concatenation needs) an I/O queue Connect over
plain TCP is accepted for such a controller.

Record the admin queue's TLS PSK in the controller and accept an I/O
queue Connect only over a connection using the same PSK, or using no TLS
when the admin queue did not use TLS. I/O queues without TLS have to
authenticate on their own again, as they did before that commit. I/O
queues that use the admin queue's PSK keep relying on the admin queue's
authentication, which secure channel concatenation needs because the
host does not authenticate its I/O queues there.

Tested in QEMU on v7.4-rc7 with a Linux host using DH-HMAC-CHAP and
with a Linux host using secure channel concatenation: the hosts connect
and do I/O as before, and an I/O queue Connect from a peer without the
secret, or over plain TCP to a TLS controller, can no longer be used for
I/O.

This was found and fixed with AI assistance.

Fixes: c91a20129185 ("nvmet-auth: authenticate on admin queue only")
Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Cc: stable@vger.kernel.org
Signed-off-by: Sihyeon Park <me@7xz.dev>
---
 drivers/nvme/target/auth.c        |  6 +++++-
 drivers/nvme/target/core.c        |  2 ++
 drivers/nvme/target/fabrics-cmd.c | 16 ++++++++++++----
 drivers/nvme/target/nvmet.h       |  1 +
 4 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index a4a2a5cfd8..e1dba6338a 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -281,7 +281,11 @@ void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 bool nvmet_check_auth_status(struct nvmet_req *req)
 {
 	if (req->sq->ctrl->host_key) {
-		if (req->sq->qid > 0)
+		/*
+		 * An I/O queue that uses the admin queue's TLS PSK (checked at
+		 * Connect time) relies on the admin queue's authentication.
+		 */
+		if (req->sq->qid > 0 && nvmet_queue_tls_keyid(req->sq))
 			return true;
 		if (!req->sq->authenticated)
 			return false;
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c..c384b334fa 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1740,6 +1740,8 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	nvmet_start_keep_alive_timer(ctrl);
 
+	ctrl->admin_tls_keyid = nvmet_queue_tls_keyid(args->sq);
+
 	dhchap_status = nvmet_setup_auth(ctrl, args->sq, false);
 	if (dhchap_status) {
 		pr_err("Failed to setup authentication, dhchap status %u\n",
diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 35d8c2abfc..43c13b36bc 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -253,10 +253,6 @@ static u32 nvmet_connect_result(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq)
 	bool needs_auth = nvmet_has_auth(ctrl, sq);
 	key_serial_t keyid = nvmet_queue_tls_keyid(sq);
 
-	/* Do not authenticate I/O queues */
-	if (sq->qid)
-		needs_auth = false;
-
 	if (keyid)
 		pr_debug("%s: ctrl %d qid %d should %sauthenticate, tls psk %08x\n",
 			 __func__, ctrl->cntlid, sq->qid,
@@ -376,6 +372,18 @@ static void nvmet_execute_io_connect(struct nvmet_req *req)
 		goto out;
 	}
 
+	/*
+	 * The Connect data only names the subsystem, the host NQN and the
+	 * controller ID, none of which is secret. An I/O queue may only join
+	 * a controller over the same secure channel as its admin queue.
+	 */
+	if (nvmet_queue_tls_keyid(req->sq) != ctrl->admin_tls_keyid) {
+		pr_warn("ctrl %d qid %d: TLS PSK does not match the admin queue\n",
+			ctrl->cntlid, qid);
+		status = NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
+		goto out_ctrl_put;
+	}
+
 	if (unlikely(qid > ctrl->max_qid)) {
 		pr_warn("invalid queue id (%d)\n", qid);
 		status = NVME_SC_CONNECT_INVALID_PARAM | NVME_STATUS_DNR;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81e..fd4f397c7a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -308,6 +308,7 @@ struct nvmet_ctrl {
 	struct nvme_error_slot	slots[NVMET_ERROR_LOG_SLOTS];
 	bool			pi_support;
 	bool			concat;
+	key_serial_t		admin_tls_keyid;
 #ifdef CONFIG_NVME_TARGET_AUTH
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;

---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-nvmet-io-connect-fix-36b31db9b179

Best regards,
-- 
Sihyeon Park <me@7xz.dev>


