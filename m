Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942172;
	b=b9SBwsym3QR1dqQLUkhI785RQpyhZQZICaiVX3gUpbGBzmy813hmSw8mr/wCyFZyX9E/
	 jBxN58L+eERuxm4mH8oO+1i6tygiI5YzDABIZ5VjFEh6nSCPFkGtLXGxWyOo7qKqDzXad
	 oZMOCSHVbrwA4RcKmfG0X349ampa064V1rXJqU5xfMPheDR920KMRfAcvK7UqjfEHs5Bc
	 AZTNrOExbpDCGz9oNhUY2dmvTsZDTu4Q7hVwGXSSUpWuGLet6p1V28Z+xA9M8dDl/YHNI
	 O7ybr5tc3VIZBdR1cZ0eK5m/Ixzq/c2E5QouFJ/Q+yb0aVoEUtEZr+jZEx15SfXSt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
	b=qD6gQ1WfdFJxUzoH2HuIRUd+BcySMTgynZN4K9xmpI74I8TqMbfpNPOszpQAAT3nOuVk
	 E3H3q25eNvrGoXzAjVWSzPyLSvuRpUUtOfJSD6ERpXr2BknGdiaIvvKoF2X+haT+lzMpp
	 13tIqdVahEeieqmjdXR3MVkQx3xoZwIA+t6F2+Es7XaqgXetHKYN/x4DIarnERAHBOJL/
	 zPIzSk9kALjQb+gMuSMZ4GkLMFtp/yfkfxPAZ0hCy6u8DkhrRvMBIBN2yzNnlozgePaJZ
	 0SNkx+9sT+RSDA2QwMTPzlRxzCRZBtu9YnIbW7r224+FEkqiTioyHOg30spAcSnJIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f3bXjxjY;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44412606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44412606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f3bXjxjY
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso643267b3a.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942172; x=1798546972; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
        b=f3bXjxjYi6ScB4qB7hyEY9z9zosuPcHMsf1KwzzsCXzxO6H49uniggFKiLjIhlMh56
         qZyqOZKwcc8dkqYl9ERCV4cZcjJYJ2+ptcIAyQGosikuwZOwBrB7d/li1R4FNG5nUbV9
         qgGoFTvj5jZxYWlTR4meahh8uVyo5zAzWGBSnjlUT+KUHGUntgbOLwXHU7UHyfTBSfrO
         44QLlHWjR6bcjiEIFr1hCXJCVYyKNKqiHoYVUTNuXO9/ePDAbN6/nfqso624PXOoMl7a
         qNOx1AxLi5oXZ82WXi5IHGm3/12n97n4+dWxjra0v3gUVzNpfft9YiHYeZtqa38M35Z+
         bdGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942172; x=1798546972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
        b=MZMQejGgKEdpaPeaD5VTXzUbZO4q+Wm2n7ofn9rHCQsYctI9RYRBAH3IOhqXx/TY9M
         0FMdx4dzRrdGCtRBfZj+arDPz4DICtTA1+6uuj1havMrWrraIR3Gp88/QpFvp787zy6h
         0DM3G+5s9bg9+luBVLGwKrc7czz3f6rsEQfYCrlxr3F70FlBnVONZJuK5vXIUrkT5ix8
         5oGeJkcqDS+BaW21aeg38PxdJlzueEkN6J8kLtMRhUgPLTYTsa5BuFErrU2H94EFIHbI
         A+WhIjI6kFChgv5+VrhEnLLHNc+k8EsTm22mo7T84h22JaOiNd0VrXRmS/NtLkVI7RTQ
         mweQ==
X-Forwarded-Encrypted: i=1; AL+hErGyV4tkvRX770E6bW1RO57fDdbGbPA3rSpQn0y7nu8j4gYsaO9Px2Ifu52zpJ0AzTVz2Ygffqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNmOVGqgZo/O3gKF2Y5Ql8QOQUDUo/6xCsS2Guk2+ezGLuZRxO
	3bfjbct5iyXZx8z/Gq6A7fJLQLUcHfoHbgj4JxKSR/DME3gg+2kP6x0ZQLnmxlp0Sw3/mY5ybPT
	qSJr+5R5A76UKAA==
X-Received: from pfbmc41.prod.google.com ([2002:a05:6a00:76a9:b0:8e0:661b:2e5a])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:999:b0:8e1:2adb:635e with SMTP id d2e1a72fcca58-8f274e281dbmr1858397b3a.47.1797942171383;
 Tue, 22 Dec 2026 04:22:51 -0800 (PST)
Date: Tue, 22 Dec 2026 20:20:01 +0800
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
Message-ID: <20261222122110.689729-10-powenkao@google.com>
Subject: [PATCH v2 9/9] scsi: ufs: core: Schedule EH and fail retries on
 resume error
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed W-LUN runtime resume leaves
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because
__ufshcd_wl_resume() never schedules error handling, later retries can
mask the failure while consumer LUNs stay stalled in blk_queue_enter().

Schedule fatal error handling via ufshcd_force_error_recovery() on
failure in __ufshcd_wl_resume() after clearing pm_op_in_progress, and
fast-fail retries with -EIO when hba->ufshcd_state is
UFSHCD_STATE_EH_SCHEDULED_FATAL or UFSHCD_STATE_ERROR. In
UFSHCD_STATE_ERROR this prevents link-off or hibern8 resume retries from
masking a dead host, matching pre-eef1d74bf88f runtime_error behavior.

This depends at runtime on the preceding teardown, W-LUN runtime PM
disable, and PM recovery activation patches, plus
commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active").

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: Commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active") merged in v7.4-rc4 is a
hard runtime prerequisite and is not yet an ancestor of base-commit
e9eeb9739955 (7.5/scsi-staging). All QEMU and hardware testing was run
with 657d7c48b84f applied.

 drivers/ufs/core/ufshcd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 4df28d819ed1..78db909be710 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10646,6 +10646,12 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	int ret;
 	enum uic_link_state old_link_state = hba->uic_link_state;
+	enum ufshcd_state state = READ_ONCE(hba->ufshcd_state);
+
+	/* Fail retries fast while runtime_error is 0; fatal EH recovers PM. */
+	if (state == UFSHCD_STATE_EH_SCHEDULED_FATAL ||
+	    state == UFSHCD_STATE_ERROR)
+		return -EIO;
 
 	WRITE_ONCE(hba->pm_op_in_progress, true);
 
@@ -10744,6 +10750,8 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (!ret)
 		ufshcd_clk_gating_resume(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
+	if (ret)
+		ufshcd_force_error_recovery(hba);
 
 	return ret;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

