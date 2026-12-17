Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497289;
	b=U30icew6FKSKbuDLX6W8ippdEWKffT/azZwAd+bQt1EnhtLo4pJzOtBEg6yflQnsZahp
	 Vl/E0i4bOrIBZpVsK4qgdlZhvDKv5vUBfKW41h7a04ECocfwfqkT2AzoNtG53/OUW5d7B
	 UptCunCKZRyQ6o95o7ETMAteFgtQLVJiBui/djOyjxIR+ZKUIMtGZqdJc26dZ+kzgWPp4
	 U79HiP2RS2BE2wS0vT68S+Uh7sUnIOSH0BrXKHRZiXvfX10yKFKPQXgtXh0xZlZxVCVl/
	 282TL3WYGHeHTsNy9qWuz1HICG7ONGOrnIwNoKN6psvTTqsiOoxls1XWMt9TWIai7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
	b=4PRamwsmKmsHPWrvwW2CUNRyPYrtpHC/Iw7M5LT4QnLvO5+RXWLWmWfpCh2XglA8bhqB
	 BN8yxKgV7zJjwCq+3Eg2WbMu97o4bVbBy2kVOtRX769YBdTYQ3D+spnHZ+JRK4hxTIo9n
	 EnWfF/OyYAzTux5k15Nu+0Czs1qB6IdqPqYKR4X+SWtd9Xg1nskXxRf3Q265lcJL4wwKI
	 RmMpOM4D4SyJrgXncryByaDv4G7Y63EjX17DjXwpYiAIUX8T9bYiV7hsdJf9b+ZTvghf6
	 3ammoYVDrjdONX52gdcbONJxK4QdVdJxfRKtUyFKfzq2VO2+nuRZVkiuALzCFDlbEIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c/eqCisx";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADFA606A682
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADFA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c/eqCisx
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so494402a91.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497288; x=1798102088; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=c/eqCisxy1tIUOGk2MPIHVG6Wol3JyFKJ4jeLTWHQjMZnkjr8MOMEI63L53XCqJwlS
         xkZwq+5FDCOXaNzwwaz216lPWt1GNkh3N0bW+bPLCHIWF4CPnT3ld6yrgoOooEI1isOu
         WU+fmYj0c0B1FZC+1lUBIlDoynFZnZa1gwcm/nPvovQTAWcRdW8UNu5TTlGbJ37CYFzi
         dNu5iu3RQ4KJmx2eV6xfIGNtEjG4BUsZEW8fsmB2rICkUjR/bPfY/hk+UwVgN9aotNer
         v62VFfjvQJxaZSi2I3FrbDpd7dka6tVtHNtSwZD2sqDfLNW9j0Vq8xt/AtHihoZ5Mk4u
         vNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497288; x=1798102088;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=J/0Ie0eyvAoQ1MFi0ph6iLcEukfY1becGljtDB67+S5STnSQpKboJlyoGHcJjqAMKK
         ykk4TpZsNgWOdkMVyq9gjKnV+8qjAoXTZ1CBsnyuZPB4Gy16HLvHDBSNKEh/yoDYvTiJ
         jNDlpjj6NCUCy9KkivE9MFLBBQ7pxOr76OuyEorEjsR6MFTIMbsx15W2sPiD9x7DbJoM
         JRrgFDQLRFykieZC7U+OBLpcqRhUBgKc0kFrjBk63kA36R0OHLGhjcbFjJo09pjTdV1s
         1XVPzeChwXqymWd93ulBzc229GsnlYXGJosE7KairFQvk5tK4kXCTCQP0wCNsPkU4CcF
         DIGA==
X-Forwarded-Encrypted: i=1; AL+hErF93vB8N6J9hWt/xAeWVh+KhH1qvlOrNab1o9MkRg7Ufql8G73f72GctdtdMcz1zaE7sBiQQs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/y/lqqok8c2gvIGmxgAn67Gq95cnhzKRAY+MtG7Fhk1gcsMzk
	paBatD+r4MMrzw0uqmwNnb4ri36z041pR0COBnb3/pbaZaFjAd+29DVj6LqpgWui7E/+EszsTxU
	NizLVE2C0nuOfvg==
X-Received: from pfnc23.prod.google.com ([2002:aa7:81d7:0:b0:8e2:54c:98a8])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3841:b0:3b9:52d6:6306 with SMTP id 98e67ed59e1d1-3b9702df42dmr660190a91.51.1797497288244;
 Thu, 17 Dec 2026 00:48:08 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:03 +0800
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
Message-ID: <8a75fe777238c16daddd254601e35b721208f53f.1797408126.git.powenkao@google.com>
Subject: [PATCH 3/5] scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Venkat Gopalakrishnan <venkatg@codeaurora.org>, Subhash Jadavani <subhashj@codeaurora.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In ufshcd_hold() case CLKS_ON, if hibern8 exit fails in
ufshcd_ungate_work() or a failed system resume clears is_suspended while
the link stays in hibern8, ungate_work is no longer queued and the
"goto start" retry spins forever.

Return immediately after flush_work(&hba->clk_gating.ungate_work). Since
active_reqs is already incremented under clk_gating.lock, the state
cannot leave CLKS_ON, and ufshcd_hold() is synchronous since commit
078f4f4b34d6 ("scsi: ufs: Ungate the clock synchronously"). On hibern8
exit failure, ufshcd_uic_pwr_ctrl() marks the link broken and schedules
EH when !hba->pm_op_in_progress.

Fixes: f2a785ac2312 ("scsi: ufshcd: Fix race between clk scaling and ungate work")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Backport note: pre-v6.14 kernels use host->host_lock instead of
clk_gating.lock in the surrounding context line.

 drivers/ufs/core/ufshcd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index f5c193292639..5b3f7004dac3 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1983,7 +1983,6 @@ static void ufshcd_ungate_work(struct work_struct *work)
  */
 void ufshcd_hold(struct ufs_hba *hba)
 {
-	bool flush_result;
 	unsigned long flags;
 
 	if (!ufshcd_is_clkgating_allowed(hba) ||
@@ -2006,11 +2005,8 @@ void ufshcd_hold(struct ufs_hba *hba)
 		if (ufshcd_can_hibern8_during_gating(hba) &&
 		    ufshcd_is_link_hibern8(hba)) {
 			spin_unlock_irqrestore(&hba->clk_gating.lock, flags);
-			flush_result = flush_work(&hba->clk_gating.ungate_work);
-			if (hba->clk_gating.is_suspended && !flush_result)
-				return;
-			spin_lock_irqsave(&hba->clk_gating.lock, flags);
-			goto start;
+			flush_work(&hba->clk_gating.ungate_work);
+			return;
 		}
 		break;
 	case REQ_CLKS_OFF:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

