Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497283;
	b=KflYlNyObI7gYS1fMRQX1cHECto7Mtmhu2xogw1ZsnuER4gMMLVzNRIt5r12yseOSvyp
	 ZTYHknPQzdRJ7Mbd1VSJhy2UWFKbMZM++vdMw0eJ0VOTyuEoKnoIjpEtILWiM87Xjz7Yv
	 5qW55BNylB/+2RqA+l9DvHOKZ2EY6LuuziqY3ZS1jPdmhBhxSJ62uh25BRlgxCQ65oGTj
	 P+Tgg5JZlzRlHKELnYalt1oiJg4Th7FWjqeIZPlOVL6jxGOcIDZZbV2n0+KCsLD46tt/g
	 DB7hTj96R0w2y11034vKXNOCdT0DUQhuT2jnNohsnbCWGJndvtA+Qum8hCdTS/dpebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
	b=ZQg51bVjn7qwuq7lTpbVi2RwkebinpgWSEcAfavAvg6AyhNHzsln/vApL3D+/9gZ48IS
	 rfTM5mixhqKv3FkAngPQXCYuGnT6o6ELjhOgctsGOFGOS8T7+/oid280MuZI6Ogv1L3xh
	 vnSnPDqwLvq/oX7GO/99oo0JD8ErnWFBADsSRdAv8Abg3LiMF6urL1uN6WqQ+2vR0T6C5
	 gXN5etMzO09vwO2NUcgNGfEmoKRyzti5h8DqIFDcZgwXbfCzplJV5e5H51niQkmMSx40b
	 ZHe8+0MH6PvJLiKA2MEjCnRyHsb5cAd25W9Y6gz1rtMB+mDQYIUPulaG8gYJKYOTlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F079E606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F079E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so426240a12.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497279; x=1798102079; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=VtVIcNuGCoRKVYS0nAU5EJT7+0BNru1TFdrXjWpfVN/LA3mch/tLbAV3MtWmV0daPR
         2TROfnIt+0xaRpEO4/xPlZll5TxvjXGXTvMCR5Gd/XaXDhchXVpDFkrYdsxj30JGiKI2
         zBU4novg4YBGHG5g4mcGECHdNyDZ5TvmwhjH8350asnNPcRKHTL1oViqnfpBM+qVrrUo
         SyHhO32zt20BotKqaduMGmpP93UsQ5k5hSZlSF7bgPbl5w7QsFjQUGFyeo5OCaEn2z38
         oxEcizwDRhCFGryCwrA1Gctr70noGL61ckWSlrjeXIFl4fwbcR26x0kau3POXd7ILUfk
         uEYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497279; x=1798102079;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=hP0QmClZOd8+bWZjolY2skbp3Xb38r5Bjx8OMRp/Wqz58nNDLefN5TA8sj589dsFNi
         tk3s51/JvFfZhOEr/PEpApwNmv6EBluzP1nMFhmZyU8LqHUV5f+K7aWMXHLgQHicsq9E
         dXbZkQTZz5DW7MzV2fXkJ5R2U7CPyekD5CNQ1oJ6cKpPuMu+6qIkTFknoYHT1yR/ebbk
         D8nQjBec9QT1rG7/CeK20Ku9se2JI9GZJ/s/MJU6W/kF+GTAMokn1+BNrmw7HsdEq7BD
         OGQYGfBg7bgVvxWs4WL3UWquHEX94dXaRSiGev1N7gP2oNmv67BnG5tcQB/TMSQSkBn2
         I3Og==
X-Forwarded-Encrypted: i=1; AL+hErFOc3IxB+cio1rxEE3LtYPOgdhj7vw7oWBa531W5Sj1db2Cnqt++X5NWqeNcl5mxEdp00rr4/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uErerQb4UalVWTggp9FB+N6d6JelXfIiyQUdgpi6hff9Yp792Z3
	dGwgh2AFlC9kbKjd+njGc9MeCHHFsOMCfn2hrOYWeMxVKRDCz0hB8q92281Y3Lyb7uq3cUnG/4r
	AGFCAvGv3PQBdzg==
X-Received: from pgij18.prod.google.com ([2002:a05:6a02:8412:b0:ce2:e25a:dc2c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e081:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-429e58fe1a3mr1409419637.7.1797497279129;
 Thu, 17 Dec 2026 00:47:59 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:02 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
Subject: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Before host reset, ufshcd_err_handler() and ufshcd_abort_all() call
ufshcd_complete_requests(hba, false), which polls CQTPy in MCQ mode via
ufshcd_mcq_compl_pending_transfer(). When HCE is already 0 (e.g., after
a UIC_LINK_OFF_STATE suspend or failed resume), hardware resets CQTPy to
0 while hwq->cq_head_slot stays non-zero until queues are re-enabled,
walking empty slots and logging "Abnormal CQ entry!". SDB mode has no CQ
ring and is unaffected.

Skip MCQ polling when force_compl is false and the controller is
disabled, respecting UFSHCI_QUIRK_BROKEN_HCE. The subsequent reset reaps
any remaining requests via ufshcd_complete_requests(hba, true).

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Suggested-by: Stanley Jhu <stanleyjhu@google.com>
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ea5454b2eaf6..f5c193292639 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6159,6 +6159,11 @@ static void ufshcd_mcq_compl_pending_transfer(struct ufs_hba *hba,
 {
 	int i;
 
+	/* Skip CQTPy polling while disabled; hardware resets CQTPy to 0. */
+	if (!force_compl && !(hba->quirks & UFSHCI_QUIRK_BROKEN_HCE) &&
+	    !ufshcd_is_hba_active(hba))
+		return;
+
 	for (i = 0; i < hba->nr_hw_queues; i++) {
 		if (force_compl)
 			ufshcd_mcq_compl_all_cqes_lock(hba, &hba->uhq[i]);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

