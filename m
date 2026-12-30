Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591343;
	b=RzyrzqoDFcgJy366Utk9aNzxbNuVrTV0A3LZlH0/DbvgzCLT66kkYw4mo2v0MxXzpBBv
	 EPJuBKFVRO2AsN/BagI1TYUrHHij5rMxsd9L7l5Q4puW4wkjwylYVHFnAS1RHJQEOR3n/
	 M8WXqmqWxmONUE6oXhDWtYu3z14Vc/gdZX8qNGC/Anixg6vqTrThQC1BjuKwB0GnQZlbc
	 zIodrLU6yxjweJvtVCKkcV+/mbVDgVaYzYzIsDq4F16nm+kGPwT7DHj1KS75JttiONwfz
	 5m3I+nbMaYYlOXN9MNNzIlABu00+EfkOAyBmcal6Pe10bQ3/2gA55B6m460XfktMzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LtFJVAM8VcuMaqBNlUgGDen9MIZz9w17r98Hz/Lz9mE=;
	b=wJHnJEvDlBqZ2EONCRNLSxYXKzTTCAAe06q05FyWVVo5OcvQeEw/sIt73txmF+FaJ7/u
	 9q82NaWdnFPMby67676/zVCBe0dF69ZN0FCJRqPMLPAwgYOj/4W2+sY85JEf2pbx/nfe4
	 ToeCqdWYEJqxhvIzI4puJMPNT6is9h0zntFFI0Qme4W3tlbEMpRjviSmjLkjjo3rbkG1C
	 RHXn+2ET26EKX4TETZU5RKdtiK0nPMoEpapIB3DHzaGjpiinwyGwvYmkCjY7g+OIzTH68
	 3VpLVvb1o+pyGRj2VS8tz/XAoAdX96wHQ1adsCndoQ+0hbXHAZbxvtVCIiCMnzeeaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/b0JZWM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78D7606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/b0JZWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151111F000DA;
	Wed, 30 Dec 2026 00:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591343;
	bh=LtFJVAM8VcuMaqBNlUgGDen9MIZz9w17r98Hz/Lz9mE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q/b0JZWMWj6FjEirJjTpCAAUM5qnoAT8o2qBcZQQdcMFteB7KWSQH4K6xtdymvDWj
	 h61HSNRAvrnpAkqRo3Plv34wXOcxE2l4D9GWvzFwY/5Kv+JK/xYESj8jAYlPL97sVr
	 64MBgSL51uONdVKdQC8XTLQiollhJSbn/MqIobkfzfYnl2EMsDiiZNHgJPJwk9yGzd
	 XOG2PALYbHNeQwaSft37CTdz+NditbWiNfP9YpKzDEXpk+1CzPPwuLTUgN1LroGUKA
	 TF5VrHplMt6XDtbwS0zKJ1Sonnzq/U5thfnVW2lM1PsUQ9dAEkN6/AEcagYDIvMNJB
	 pMTE1r9U5lQcQ==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Justin Tee <justintee8345@gmail.com>,
	Daniel Wagner <wagi@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] nvme-fc: set up the LS response when the LS request is received
Date: Tue, 29 Dec 2026 19:42:15 -0500
Message-ID: <20261230004217.1613133-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230004217.1613133-1-sashal@kernel.org>
References: <20261230004217.1613133-1-sashal@kernel.org>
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

If a remote port is unregistered while an LS request from it waits for
nvme_fc_handle_ls_rqst_work(), the work item rejects the request and
gives the LLDD a response that was never set up. With nvme-fcloop:

  BUG: KASAN: null-ptr-deref in fcloop_t2h_xmt_ls_rsp+0xff/0x310 [nvme_fcloop]
  Read of size 24 at addr 0000000000000000 by task kworker/5:1/89
  Workqueue: events nvme_fc_handle_ls_rqst_work
  Call Trace:
   __asan_memcpy+0x29/0x70
   fcloop_t2h_xmt_ls_rsp+0xff/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_handle_ls_rqst_work+0xa5c/0x1860
  [...]
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:0x0
  Call Trace:
   fcloop_t2h_xmt_ls_rsp+0x123/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_handle_ls_rqst_work+0xa5c/0x1860

rspbuf, rspdma, done and nvme_fc_private of struct nvmefc_ls_rsp are
set in nvme_fc_handle_ls_rqst(), which the work item calls only for a
remote port that is online. For any other port it formats the reject
itself and calls ->xmt_ls_rsp() with whatever the LLDD had in the
structure. nvme-fcloop copies the response from rspbuf and calls done,
as above. lpfc and qla2xxx normally refuse to send to such a port, but
use rspdma and done if they do send.

nvme-fc-driver.h says that the transport sets all of the structure for
->xmt_ls_rsp(), and that it makes this call for an unregistered port too,
so that the LLDD can call done. Commit dd677d059838 ("nvmet-fcloop: Check
remoteport port_state before calling done callback") made nvme-fcloop
return an error for such a port, but only when its target port is gone
as well.

Set the response up in nvme_fc_rcv_ls_req(), before the request is put
on the list, so that it is valid whichever way the request is answered.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Cc: stable@vger.kernel.org # 5.10.x: 0164d1350a65: nvme-fc: do not reference lsrsp after failure
Cc: stable@vger.kernel.org # 5.10.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index c634172d931f5..0f828626fc739 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1589,13 +1589,6 @@ nvme_fc_handle_ls_rqst(struct nvmefc_ls_rcv_op *lsop)
 	struct fcnvme_ls_rqst_w0 *w0 = &lsop->rqstbuf->w0;
 	bool ret = true;
 
-	lsop->lsrsp->nvme_fc_private = lsop;
-	lsop->lsrsp->rspbuf = lsop->rspbuf;
-	lsop->lsrsp->rspdma = lsop->rspdma;
-	lsop->lsrsp->done = nvme_fc_xmt_ls_rsp_done;
-	/* Be preventative. handlers will later set to valid length */
-	lsop->lsrsp->rsplen = 0;
-
 	/*
 	 * handlers:
 	 *   parse request input, execute the request, and format the
@@ -1758,6 +1751,13 @@ nvme_fc_rcv_ls_req(struct nvme_fc_remote_port *portptr,
 	lsop->rport = rport;
 	lsop->lsrsp = lsrsp;
 
+	lsrsp->nvme_fc_private = lsop;
+	lsrsp->rspbuf = lsop->rspbuf;
+	lsrsp->rspdma = lsop->rspdma;
+	lsrsp->done = nvme_fc_xmt_ls_rsp_done;
+	/* Be preventative. handlers will later set to valid length */
+	lsrsp->rsplen = 0;
+
 	memcpy(lsop->rqstbuf, lsreqbuf, lsreqbuf_len);
 	lsop->rqstdatalen = lsreqbuf_len;
 
-- 
2.53.0

