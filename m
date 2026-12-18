Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572869;
	b=pRURJo2S+2mPGS3TFGYmgXuPjKa6ZHaFRLgm4tdDVkFhaZssy3QkWIlG8s6eHoQ777BI
	 NkiL+5Be8yIacYKjBblqYCSWtgypW39PElqjHPFjFeV51O/GVgUJifJlQ3DeScdI2SiSU
	 g/jx05mBU3ljvf41QSInThhfaMhNDCVNAlCAPbGtgrsA4nzLd/8NYVvAowOrCwq23377o
	 IhZr9JrrMutaoE7yFjF+qHDkpLbfOVNg1CLyAz8X+nGL6LoAphzjE7V6g+MDf8ojN2l1z
	 upHeEZ6GfVhRv4pDYX5H8J3ogARhjONpf9hQT2AJ2fM8TMROez4iiqTcaileUn+InQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572869;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=3oB3MvFOfsvf7DobR7UwedSnAVx/Ow1U+fmtJblZ0/w=;
	b=UNQXF6ueQPMYzsRvwilrmWWsJ0jJ2iKaDS07KCXxXYLMqX8hijw24WfOF8in3nCukAwa
	 TyH3cWoczRONQF1oP2Ki3cAYeL/VtpXbdCs97xVa69YmR/lMl/+4rL1RTGbcDeMHUkKUp
	 O3QNv2HPEwuj+UnH3+Ec/y1wHbwe3vzTTGJ9AKlKEsr1qePZEn2UQgTieFaY3FkegqxuF
	 uFVDX+0l140Mpt1fhDPaA2syMMyOnQm3oky0Xcd68yEMVY34gEoWQOgPX/G14xhkHul7i
	 i0/jJ8rc11/ga/Nv2SAOvreW4O/rlUpeDXHzxpMoWcM1uS5nL0vRISXWwDsZF+9joQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=otEN1tf+;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98F17606A31D;
	Fri, 18 Dec 2026 05:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=otEN1tf+
Received: from CPC-chunc-XHYUH.localdomain (unknown [23.102.82.14])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6AEC720B716D;
	Thu, 17 Dec 2026 21:47:46 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6AEC720B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797572867;
	bh=3oB3MvFOfsvf7DobR7UwedSnAVx/Ow1U+fmtJblZ0/w=;
	h=From:To:Cc:Subject:Date:From;
	b=otEN1tf+MfMoqC3/ptP16913v3Zb5SxpevUl9YROZZredeWHQjzjk7td1kdMhOd4q
	 DWCX2qQcHiDvKOMiMzgE2bEVrRoJKC49tagxqTJg+7KIg12KLPOTzclTnLBYYAiBYW
	 LBQ7ApvDackyZ2oz4x781YZeaksl8tUYlkT55rOQ=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only interrupt
Date: Fri, 18 Dec 2026 13:47:44 +0800
Message-Id: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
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

dw_i3c_master_irq_handler() calls dw_i3c_master_end_xfer_locked() for
every interrupt that is enabled in INTR_STATUS_EN. Before IBI support
was added only RESP_READY and TRANSFER_ERR were enabled, so every call
was backed by a response. Since then INTR_IBI_THLD_STAT is enabled as
well, and an IBI that arrives while a transfer is in flight also reaches
dw_i3c_master_end_xfer_locked(), with no response queued yet.

dw_i3c_master_end_xfer_locked() does not check that a response is
present. It completes the current transfer with success and starts the
next queued one. The response of the first transfer then arrives while
the second one is current (every transfer uses a single command, so both
use TID 0) and is consumed as the second transfer's response. The second
transfer completes with no data, and its real response and RX data are
left in the FIFOs with no current transfer, which keeps RESP_READY
asserted.

This was observed on a downstream 6.6 based kernel as a write
immediately followed by an IBI and a 65 byte read: the read returned
zero bytes, and the controller then raised RESP_READY at a rate of
roughly 230k interrupts per second until the CPU reported a soft lockup.

Only call dw_i3c_master_end_xfer_locked() for the interrupts that report
a transfer result, RESP_READY and TRANSFER_ERR. IBI handling is
unchanged.

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
---
 drivers/i3c/master/dw-i3c-master.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 34aa8f8e1..566090ac6 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1527,7 +1527,9 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
 	}
 
 	spin_lock(&master->xferqueue.lock);
-	dw_i3c_master_end_xfer_locked(master, status);
+	/* An IBI interrupt alone is not a command completion. */
+	if (status & INTR_MASTER_MASK)
+		dw_i3c_master_end_xfer_locked(master, status);
 	if (status & INTR_TRANSFER_ERR_STAT)
 		writel(INTR_TRANSFER_ERR_STAT, master->regs + INTR_STATUS);
 	spin_unlock(&master->xferqueue.lock);
-- 
2.34.1

