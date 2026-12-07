Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677791;
	b=WubyAb9FlIALK8nl/3uZIvQdAblJFtXpJ5kfpW0QF5/Ld3ReroMkNL//si3zoDo4cZgG
	 y4BB2/QHw6PW3jNjj8UnB1rwshm9YZcDq5KjrzVW29Dt97ZQ6UEMs7UASpMMePgw1v+Ex
	 br90wQyVeJESOTc3hYWWn8uEOl+Ytvo7JCnmQbr4aPDlACKRr+SSD2a1AAnuQE7jmbiVW
	 DMm8KyFklWFVtKpmh1zmbXDn/aB+fScIMWeI5rXdRVCcyxwiwjuTdyoiZgj3L6gwjSyq9
	 QR4x5ntPz755zlrtlRMiuWn5G45e89vGQLixkEfLdclRFUwOKomrFePJ/6yjkSYUnKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/NzH1rhZXryKqAIW3xYaYmK2h9uNsZm4h5YpkrUrUOI=;
	b=0vAe5OcAE0N5PW2i8fOQrcw15Lg6fwNMbxTdAyG8KOH+n//dOkUWTK/hn4F2RPu6mK5y
	 fjfR6Iwi4Q7M20gTlULMAYIc3X64jYbXQI3MSsD0depXQb15M0utAu875C+2xQm9ekZzg
	 2b6LNKniJf3B/XgXGttu/SgQIFrlghbPZeqsyqusqNP59J4iF/8yX0IVZDxyIyJJ90Xrq
	 JbfgSiDH1bKwMLiZiRfeLe4kosSqFnzX44sxrTfKpS+OQgH2B+eHZxvDsTArxeJDOzAd+
	 6k/Kywuor9R/A+nm1IDGZ9rJT+ZLdeVr/mRrybNWsvfMirz7bCeNZtyOa1bx8zLBVVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCbPheOi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D04606A32D;
	Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCbPheOi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677791;
	b=BB4Jm0z32Lj896RiidMhYmwiX6BcxztCjr5gNatTmz6BFV/6hx8zlAK2siK41uUtAR3m
	 zAlmnE+EPKdDDLrxn2B/FcvPS7wmB+ZESWdgQ24OgtsvElylpOilJxy3sBeo/ljGAQv+c
	 M1QolO+Vu8afL6JIidofR8BHLHC/ZNEdtdEUjywD/gTRCtLAcifaPmGD4qEj+UTuK1LSE
	 ozXopCBBJg6rfZONnd1sbHxQmWRl3LR6ezx62wabHKTB4/Srdry7dzd6io4TiYp1R0fsW
	 8I6kwyyNaxDQGLTvQJuKBxmXE+nAu4IlO4OhKPoEmJrbKdT5Koo2SneiTRoam/q019A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/NzH1rhZXryKqAIW3xYaYmK2h9uNsZm4h5YpkrUrUOI=;
	b=o0mY6PgYeyxcbmoH7XcimHXdMX5JsubKA/Ro3LmVI1VmjGUyUB6Ugen1BLBcFOyyx1wQ
	 UWNEWsW5/E5TYZDswxGEEbKHx4uir3kPy+IbLDQK6cWe9QuFKvU8JbzZrLOy8qytHBgzB
	 STFf4yTB0zyGLRYLm8tB4NGnq+f+M/xbEVKXh5NHpFguZhht8dLIUlpvpl/kE5VpLQ1ci
	 rBcEgz90Mzc2LG0EXJ03LvIgfteagr2lxIrgcgaYdQA0W8mp3kvxg/MVGYQZJ4u0kwzlE
	 555Mhf5UTjOOiQNjye+3o6hxCnWBra0gcuRN1Uim2fsfdpCYLpxmAszMCsQqrso8bAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1A161F00A06;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677791;
	bh=/NzH1rhZXryKqAIW3xYaYmK2h9uNsZm4h5YpkrUrUOI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YCbPheOiOsBWb5LQ/8vKg+N+IrDGMim6NbsfTLZv4fxmpCf9oeVUdNi/YOVOBv8ZO
	 W8ucsbmsgP6BiDru1qMP1zk1Eh4s6n2RGz2XBcqhofeeS6EwCOR2pB5FiDxvnWQcir
	 Lf4A0fFer4/v4Rrsk7YxjQqVZJtCNCjDsAOUMuuCVcOCrWuYOxvn2DRL4TdeUHo6Zi
	 25SQGuDCS9kMKGwNG3nLb6vvAOtHFj22nHG3kRDD8ECUMkviHFN6+zgINRWtmQrTE+
	 HiJLKvYyXsq1S/+MJff0KquV0eZIEjNA2qH1+fkkrpEI7B5uHboGOPVr83rxeZ3Hmm
	 3t5W9uKByPIfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32C5A50F0B;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 08:09:46 +1100
Subject: [PATCH 2/2] usb: dwc2: gadget: return to L0 on resume when no
 low-power state was entered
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
Message-Id: <20261208-dwc2-gadget-fixes-v1-2-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Marek Szyprowski <m.szyprowski@samsung.com>, 
 stable@vger.kernel.org, Malcolm Macdonald <malcmacd@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796677788; l=3012;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=3MWdi8EP8qJAuhUv7aPoVdKPkvykgVkiGRcg+g2Hj+8=;
 b=TUvTdbBtPEmMHt+k6Yjci8mCQMvEWEIswAfAlE5syg0pPhy7BWUiAdjLIcH8pEyyzeZXP1u3y
 rr0glSm+uBWAsmpltD87JdX6IvnXXeGjvKJjsILCOsTSJdH6eAJ+O/X
X-Developer-Key: i=malcmacd@gmail.com; a=ed25519;
 pk=lNfzs8hyfkJEtisQEVZrLloLvayK2UW73syodewlHPE=
X-Endpoint-Received: by B4 Relay for malcmacd@gmail.com/b4-relay with
 auth_id=1785
X-Original-From: Malcolm Macdonald <malcmacd@gmail.com>
Reply-To: malcmacd@gmail.com
Content-Transfer-Encoding: 7bit

From: Malcolm Macdonald <malcmacd@gmail.com>

Since commit c4a0f7a6ab54 ("usb: dwc2: Skip clock gating on Samsung
SoCs"), a core with power_down = DWC2_POWER_DOWN_PARAM_NONE and
no_clock_gating set (the s3c6400, rk and socfpga-agilex params) enters
no low-power state on USB suspend: dwc2_handle_usb_suspend_intr() sets
lx_state to DWC2_L2 and calls the gadget's suspend, nothing more. But
the wakeup handler leaves L2 only by exiting partial power down or clock
gating, so on these cores lx_state stays DWC2_L2 after the host resumes
the bus, and the gadget's resume is never called.

In L2, dwc2_hsotg_ep_queue() refuses every request with -EAGAIN. The
reply to the GET_STATUS the host sends after the resume fails:

  dwc2_hsotg_send_reply: cannot queue req
  dwc2_hsotg_process_req_status: failed to send reply
  dwc2_hsotg_enqueue_setup: failed queue (-11)

and u_ether keeps its tx queue stopped: gether_suspend() set
is_suspend, which only gether_resume() clears. A Linux host recovers by
resetting the device after the failed GET_STATUS; a host that does not
reset is left with a gadget that does not work until it is reconnected.

When neither exit path ran, set lx_state to DWC2_L0 and call the
gadget's resume, in that order, so that the resume callback can queue
requests.

Reproduced on an Apple A5 (iPad mini, DWC2 2.72a, out of tree, with the
same params) by runtime-suspending its USB device from a Linux host.
Also reproduced on a Raspberry Pi Zero 2 W (bcm2835 params,
power_down NONE) with no_clock_gating forced on, Raspberry Pi OS 6.18.60
kernel: the errors above and a host reset after 3 out of 3 resumes
without this patch, none in 3 with it. With the board's own params,
which use clock gating, both pass.

This change was developed with an AI coding assistant (Anthropic's
Claude, run through Hermes Agent): it traced the bug, wrote the fix and
this changelog, and ran the tests described above on the hardware.

Fixes: c4a0f7a6ab54 ("usb: dwc2: Skip clock gating on Samsung SoCs")
Cc: stable@vger.kernel.org
Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>
---
 drivers/usb/dwc2/core_intr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
index e7bb9709c..6af790acc 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -447,6 +447,16 @@ static void dwc2_handle_wakeup_detected_intr(struct dwc2_hsotg *hsotg)
 			    DWC2_POWER_DOWN_PARAM_NONE && hsotg->bus_suspended &&
 			    !hsotg->params.no_clock_gating)
 				dwc2_gadget_exit_clock_gating(hsotg, 0);
+
+			/*
+			 * No low-power state was entered on suspend (power_down
+			 * NONE with no_clock_gating): leave L2 here, before the
+			 * gadget's resume, which may queue requests.
+			 */
+			if (hsotg->lx_state == DWC2_L2 && !hsotg->in_ppd) {
+				hsotg->lx_state = DWC2_L0;
+				call_gadget(hsotg, resume);
+			}
 		} else {
 			/* Change to L0 state */
 			hsotg->lx_state = DWC2_L0;

-- 
2.56.1


