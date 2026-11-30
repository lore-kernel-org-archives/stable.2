Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025262;
	b=vghhPujq/yl8+y/GpL5CgJk6QMMZ9M0hAVPH/rsLJ6TweqnViLwOC0RfzMWkw1xXseWH
	 lQ39bHgRrOfETRdlFZdnWzwLnnABhLWgLKk9bFwC3mwVfvZBWdgNbC6e06lcdACa75YEK
	 fWL0m35wPBAHWvwyX1CeAQXKfRMR9JUME/2T+Yhwp45RHxSFRttY3X6Aaby4OJCFAw9nr
	 W1Xb2+p2IXIL/UXUqEcCpuJidnzEr+iuA4UtNwxpvR85N5nm0c8b14sAW4LHiAN0xPFUq
	 mWxz3OWBQRtiL4Wi5cIDGRtbFh0IVjn3tYUVJe1X9IVGEYudIEHldHP06sXAz9D9ejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025262;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e63YedW3Xc2vJ88ByiC4wyuaXy5AzJAOdNLQfduCVNc=;
	b=1UfRwQnrRdPb8IEvX38AHmmgme6MY5MAegYGql5tngKQecisbinQ4EkPrEllZPGRIuz3
	 ejd6J7h6irHptjnKc3MaJ2VPnDO/FIR8MHb4qyyIqNDLVUJwQkKAjcEkuWM7KjnpfhA3F
	 l2nSumbomyaLyVj1KL9qFXbUt3yyGlL0hIrW9jx0I0nHmv6wXiz1lvnr4k2Kg91pIYCeI
	 QQrS0r2GiRg6Xw9OuPy07HP5EaZTospJehKkegCCj41ekU2iphOPR/9JMXD25eq2XFzMF
	 5BE+cCL2PjBONWLNmHaRBPYn4TM8VoeRAMZvIvwGd9z9iPgXsHOJcuRFshpvX4/jOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WWR6C8Xj;
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FC4606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FC4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WWR6C8Xj
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9hi2CbqvKgxkE+j3BUdxg/0x/LeWpq4qZtd9qM0UHBk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796025259; v=1; x=1796630059;
 b=WWR6C8XjqfHarqzilpATwSl3YBSbktEneQHzyhLEkuxUpukiwjqOYr59MdOsXAyExXRt6jpF
 34KHRnoB6cFAi1GyBsNTWXNS90XdfXlSQpJ71Oau4COXcbf4slEB+S/tBPbJ/Q9uHjMdgx14D2G
 F9XgMngJzXKtySJ/YE3pWUQ4=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id b22b5d239a365b9a;
	Mon, 30 Nov 2026 07:54:19 +0000
X-Mizu-Trace-ID: b22b5d239a365b9a
X-Migadu-Flow: FLOW_OUT
From: John Garry <john.garry@linux.dev>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	bvanassche@acm.org,
	stable@vger.kernel.org,
	John Garry <john.garry@linux.dev>
Subject: [PATCH v4] scsi: core: Clear cmd->flags for terminal queuing error
Date: Mon, 30 Nov 2026 07:54:02 +0000
Message-ID: <20261130075402.113855-1-john.garry@linux.dev>
X-Mailer: git-send-email 2.43.0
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

If a request can't be queued in scsi_queue_rq(), then we error out with
a blk_status_t code. Such a scenario may be the scsi_device has its
transport offline.

For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
in the block layer. For other errors, the block layer ends the request and
so we won't see it again (until recycled).

Normally when a request completes scmd->flags is cleared in
scsi_end_request().

However for the error scenario mentioned above, scsi_end_request() is
not called and so scmd->flags is not cleared. As such, when the request
is recycled we see the old value in scmd->flags.

Fix this issue by clearing scmd->flags in the error scenario mentioned by
calling scsi_cleanup_rq().

Fixes: 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd that did not complete")
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: John Garry <john.garry@linux.dev>
---
Differences to v3:
- stable tag and fixes change

Differences to v2 (https://lore.kernel.org/linux-scsi/20261108204733.557995-2-john.garry@linux.dev/)
- Adding same handling for BLK_STS_AGAIN
- Add fixes tag

v1 was sent in https://lore.kernel.org/linux-scsi/20260911075415.634921-1-john.garry@linux.dev/

diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index ab39514cc0c6..3d9ef83d3d10 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -1976,8 +1976,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1989,8 +1988,8 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
 		 * we hit an error, as we will never see this command
 		 * again.
 		 */
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
+
 		scsi_run_queue_async(sdev);
 		break;
 	}
-- 
2.43.0

