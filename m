Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897975;
	b=r57Qzy4zS+ZBnECKboylYg6VIjO6F+JUl04wU3Ptge+ip0LWu1eEkCvhBckoyF6c2uOR
	 ynfiXn2Rtj1jrV3GZtL6h8lRA+Fat+hqPgbcubvbBnmz9dKBk7eBL+wikl44lp/pxWExA
	 h+WIPz2WtOnRJIZC14/yqHfFllzMA8Dma9MsjDFl8c01lKtZvgntEztmm7PqoO3trrsL0
	 tnivhNoGoFVnrB3uTKIk0zgaMNcA/t8xcN4+SV5Lu5Q8cFTFPDThPjmBNuFY7RInbufbS
	 +RmGH1dTtjORd1vvHSThZV4gZrifclbxO51FW+nEnFWvP/PMW5J0Su/F/v0GZMiNIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897975;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bBTBPbhcEIXjnlCQO5z7joJ4kxJ99JctbgK4RLVoGng=;
	b=Wv9Y0BmhBS9Z1Er6jrjMiLBiE+mA1001XZwlggaA1GEjiAs+CWS0nMfE7lnWuKd1E7bp
	 rG0asUHA71b4laMcslAByTPnGR/Hr1oi6BODsIFB758GXiSvFGbD5pJMO1NkbQi5qle5t
	 NvQ36p5CFUFy93RG2shbnwo1WtprvQwGaOLXkymYQ5hn+VP/KyAKmvbPEYTSSeySFSWd6
	 w/9MZh9Ge0V5HLeh5x4zQ1ufTsg5smv5GJvlArvx34741JM9ivNQP9d4jDNsYzW29KLRN
	 Ia01oMG8zulqhthAkHcTM/2Gnqi8eAaz1utIvRvbRnKl4vUfuL5n2w8IwLAUdHAgcwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zZuNZMed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF6F606A685
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zZuNZMed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1371F0092B;
	Thu, 10 Dec 2026 10:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897974;
	bh=bBTBPbhcEIXjnlCQO5z7joJ4kxJ99JctbgK4RLVoGng=;
	h=Subject:To:Cc:From:Date;
	b=zZuNZMedamXd3jwkoE//Hy+NauE8Y9xwawKOCz4FkGfiDnaZYAKR73vo1sv8XcF1J
	 2g07NhkAga4ikoTnmtFfReMWmynEKgTo1H3bU1KmPvAShwLgJuzycxsB8JWmzth3R3
	 VhgDkEcty16xX4dU45ZprTS+OrYDVZ5HShbhjQaA=
Subject: FAILED: patch "[PATCH] usb: gadget: f_tcm: queue the BOT status requests with" failed to apply to 6.1-stable tree
To: yhlee@isslab.korea.ac.kr,gregkh@linuxfoundation.org,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:19:21 +0100
Message-ID: <2026121021-luridness-sustained-656d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 69b3b657087f9e85ac6c50c36561bf6165f15f1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121021-luridness-sustained-656d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 69b3b657087f9e85ac6c50c36561bf6165f15f1c Mon Sep 17 00:00:00 2001
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Date: Wed, 18 Nov 2026 21:40:02 +0900
Subject: [PATCH] usb: gadget: f_tcm: queue the BOT status requests with
 GFP_ATOMIC

bot_send_bad_status() and bot_send_status() run from endpoint completion
callbacks - bot_send_bad_status() via usbg_data_write_cmpl()'s cleanup
path, and both of them via bot_read_compl() after a BOT read.  Those
callbacks are called with interrupts disabled and must not sleep, but both
functions queue the status or drain request with GFP_KERNEL, which can.

Queue with GFP_ATOMIC, like the other usb_ep_queue() calls reached from the
same callbacks (bot_enqueue_sense_code() and bot_err_compl()).

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable <stable@kernel.org>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Link: https://patch.msgid.link/20261118124005.2428068-2-yhlee@isslab.korea.ac.kr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 9e6d4f39900a..12e2b20e33b9 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -139,7 +139,7 @@ static void bot_send_bad_status(struct usbg_cmd *cmd)
 		req->complete = bot_err_compl;
 		req->context = cmd;
 		req->buf = fu->cmd[0].buf;
-		usb_ep_queue(ep, req, GFP_KERNEL);
+		usb_ep_queue(ep, req, GFP_ATOMIC);
 	} else {
 		bot_enqueue_sense_code(fu, cmd);
 	}
@@ -167,7 +167,7 @@ static int bot_send_status(struct usbg_cmd *cmd, bool moved_data)
 		csw->Status = US_BULK_STAT_OK;
 		fu->bot_status.req->context = cmd;
 
-		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_KERNEL);
+		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_ATOMIC);
 		if (ret)
 			pr_err("%s(%d) ERR: %d\n", __func__, __LINE__, ret);
 	} else {

