Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942104;
	b=kOKzR47GfaQW0synP9JL4HwpwscF99K32h+X8UAeOosbfzCUQ4ew0T5nyHhTTyzeOqLJ
	 KUZHJSyLOrNPtezEDstaClwZX2PgY9qMVo7O8P79XdWrBMVP5ipGI9lNm2IhNawNNGDzY
	 BDMtgWzbUkjLQNKxw8TIGOD1flU0FwIDF+d/VEsTJrVgvZZghuL0P5oamSogbSZhng6C9
	 u7mv+Mmtjcj3bAcEHlGvWD31QJUa5vFUz3py+x4i+EGRGFdN3mmiEMcTF2HaoV8yJV/0n
	 rJu7jtnnAyN3ajkiiItgmW0AleJHBF/5y7vx4Y0sxWl3P4hzr+mQvCjNvPpBcQPmKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
	b=oGWhAqT3BhGT9UrIt8vkhjUYsxTOQZQI0XUYNTJcfapKrh0hEfgeCjcjyKyvl8BxnGmm
	 QXcLOtXzao/cGz2HERRMzqHrOm7+vRhgSGfCvAlxx4rXpkKqdpRE9QelN8uQMD/357PXF
	 5WsT3ymernmyTH2fxkzbFXC0u/E9u28MIoZE0zCZlqD1l5q1rdCedVVuM2lj0CZidmY/0
	 F/OBx9S+LQOg3Enyt+Joxu2pZJTgcgpVVEExxmrUFDHJPiMaapeqt5+W91DCEvGBtAC7j
	 TgaAIdSmX80ynKxpEU7eg2A2I9dXlQ8k0p3+u6XQVq8VneOZhVVkwtHmd36BsdbDJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o7vXp6SK;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78645606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78645606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o7vXp6SK
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so584201a91.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942104; x=1798546904; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
        b=o7vXp6SKlhBDcmoqHvYIkxRdu9AKbpkOa/3Nhu7QjM8X7imcjUlevAvNP04FJJj4t0
         zjmAQVF7HKp+FHOFAYVXj1ddTmW1eXSrYqReMnpCJzKhH2xU01pNEiIP8JOSQ5gnzxDd
         yOQt39gS48HMlufN8F9GYo+yu+RKT7Uufr3uD7Ym6CbejU905UKNsG+2gUfOfxUXi9Nc
         b0yQW1YSR2y85uhVW5nEmUjDbRApMHM5wEjaqMJWLK6xs7bTu+S5j2onoql3KHbjZjad
         w9DqrwDneL3/Rgt7RwpjwnSZJcdxPE3KzIDtBC6rBGMGiScMPkl7AnZazrWPyoAkaZ0B
         2HTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942104; x=1798546904;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNh6alIJ2rHY90ytLyaSHgEG3JA6nuJJpoEtiOEYlZw=;
        b=v5suhw7/zseXLs1VExO4h14O+5KEGharwpEc+s4/H5pbfWk4L+Aj6Zd02LG13aHyXG
         e/LtLU0YPhEmgyXhuRS6kjUagSWjspJiW5+0Mz0JtrMjgPVzY8c80CowAga0Vbi3xAGV
         yA9P52Czp8ZWdD5e0QpV1tN4N+9pIzNA7NbBNN5WXPb/bdzMtrVvGxYo8WA5JastMvfh
         PcmjS3N2Bq9EUOjWsQyRHRlHUhs2sMmcviBsdSmQ0ZP4MuTYSlTUmcqhqHEdeLzf4ZSv
         a6mL7A60mXtzjsMvB5//7rwg+HRfr0Ea4n2aNCN+Z0fW++yoUxdREHeT+OUTjD6DNsIr
         IvZg==
X-Forwarded-Encrypted: i=1; AL+hErEXot1sCQj94zXkEcJlHZckj7xZcWG+VBB/yr0ZzfBq/PvrIIX8/oRfcTioWn92MH+6WWAQL4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwWQzCGzLDTAv4QLuMR/yqUxQDIAn2WcOyWlumunJYUS8UBIs1
	feEy1PsdkMjEpOKLiH0v3KIQfngPCyqUiFCc8GtRD8ho5bDEJvLOoTOkEwwVsRK/EH7v5Uan9K/
	J3U2OQBeni3Eawg==
X-Received: from pffl15-n1.prod.google.com ([2002:a05:6a00:c34f:10b0:8e3:2a20:cc77])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:dfc4:b0:3b9:73ef:d3e2 with SMTP id 98e67ed59e1d1-3bbbaed2c21mr1601538a91.5.1797942103546;
 Tue, 22 Dec 2026 04:21:43 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:55 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-4-powenkao@google.com>
Subject: [PATCH v2 3/9] scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Subhash Jadavani <subhashj@codeaurora.org>, 
	Venkat Gopalakrishnan <venkatg@codeaurora.org>, open list <linux-kernel@vger.kernel.org>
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
 drivers/ufs/core/ufshcd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index bc0cd8b674dd..829462a3e35d 100644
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
2.98.0.rc2.307.g244b56dba8-goog

