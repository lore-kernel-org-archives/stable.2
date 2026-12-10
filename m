Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897972;
	b=R+N8W0rU50YJdY3FDIyi3YEgAMnap5djBf9a67sYGE+tcz7tipKcw+4aqilrMT7ywftI
	 bdvCWAJffQQSoOoSv54m2wYRIIr1IKcouQq2wiTtGN0dw7R4GDC3CCUEt8aHt1A1Bppkc
	 drr71yydsrFl+WpM78aC6WKE9cswwRdhbKMHz3MvpEiLqXPqqX8CtNS4AQWZxtdIHQA/v
	 U+USKbBIsbA1Z75ZZPPmAgYBSxY2Om6t0i4x7iDVVkYcHMFlcOCYuXVx+aaokuWyEbYyV
	 ezYR6BTAqboldPbJXmUmUrgczDwSw2OTSGRanG8s+Oc9sm3VSRG41AmWIi/2pHxgz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897972;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/svFSi4W1wpEDOsbBYmrXfr6+adisnRvqfbBLjbAc6M=;
	b=Z3bJI0XbzOe7ZhiX/OaI1TMSH011h/O+ZhVs0QC6+fGiulzMOJrUiB7xysOyYFUZD9Kj
	 N05vvwI3hsRKtQ532FX7pQ5BvicxpXqE5isPNeNhIixX+mIG7iZBN9BbKcMA0OH9hXKqe
	 UMSMp1yJcNnsGCIKURnycysmaWN9ULWX6lWO9Rrdd6k97vFXpl5qkRl8vIYBS1h1TYfyq
	 KtU8UwuwKXfTZcPGh45wOII5UOPkqj1ssSLcyKd7l4CdoHCav3yqBam11Fuv3uWKIxCKw
	 gdVlKF0TxNqm8P3APsf0dXDA8vRedgtbEOaXzVjYr9dx0zP26TgOvC2TkRvHhrVa8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=akdA5scf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A01606A33C
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=akdA5scf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7431F1F0092B;
	Thu, 10 Dec 2026 10:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897972;
	bh=/svFSi4W1wpEDOsbBYmrXfr6+adisnRvqfbBLjbAc6M=;
	h=Subject:To:Cc:From:Date;
	b=akdA5scfDvfEON+tr4OyYD3DJ4L8HFg0qAlAbZ5bWY+GQW5+CjueSGjZXlz1oyKB/
	 ruzkS2dw9mq9H4AfJRWQ9GlsGCOiRwApnA0oDWfUveSEMbl1MD8x3t6JXgoRci6h/p
	 /S6GnaIcqAi30Kneg657bXCWTi1hz/zQ5AQ1QlAY=
Subject: FAILED: patch "[PATCH] usb: gadget: f_tcm: queue the BOT status requests with" failed to apply to 6.6-stable tree
To: yhlee@isslab.korea.ac.kr,gregkh@linuxfoundation.org,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:19:21 +0100
Message-ID: <2026121021-amulet-opponent-4636@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 69b3b657087f9e85ac6c50c36561bf6165f15f1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121021-amulet-opponent-4636@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

