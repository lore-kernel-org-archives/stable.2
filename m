Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897963;
	b=VytSd+zFyHEaeemaRqKQoBW+pFLdaxw9tZWE4plVnC4SLfmSIBZOPkNdEMyj8ivS6uvC
	 k/+5RiwxCFT8ci/SzUDFrifIXpxL9rm1XmROWVgRg0puPE6h+wpvB1Ao1Kajzh7Hv+Qnd
	 P7L99ChgyWZFjQWpEqRauv4d9/oh8hPFacjQwuaKkk2BmhBL1GkkpxR48LfA4dgGlWaEm
	 Gh7B10fbhi5eJ3sTt74CZvqNeDmMwoSYsv9Owd71tWjJVBD+W64ukNCt0ODYpiB1S2Q8G
	 JfDbHxcS30WrRcMI4nuHuev8wWrRBVn/TXCzWCNPh2aDfreUTUbvIBcJcyEVFgYZxHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897963;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MrnxKj3ndG6lDy9ZX9ghb4OXDsZ1MPhvbaLmstucwH4=;
	b=UiIVCgwHx3BDwofIVBL4M3t/DzU43OZBGwFp7a/bmYmO59pLhe+ChTsmFxD5ILniqmfx
	 JjZWgzme58tJDZzq8GP+oZ+1Gp7viA8xtiTCke4VwKKg0oqbqFHPMXIO9pbSQVoNpuH83
	 QUFnpQrIvcLfuCMoo/qyzxrJn0KYJQfwi5R+yWdd96KmwlYndg1G0W34KyJtMz1/VPUcA
	 67/n6NgfT0uWM3qAolskLIoa3P3EkCyUV7kMp1+gjlYxL7Mah4QMpr8flnElTNWcy2HBx
	 pDdAvHe06IDph/00r1IEEFSCu0dP0/BJem9AjS7JkemArAMXZ272kxiKWMKz0jWeheA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BJqWwjrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B13606A681
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BJqWwjrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1373A1F00936;
	Thu, 10 Dec 2026 10:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897963;
	bh=MrnxKj3ndG6lDy9ZX9ghb4OXDsZ1MPhvbaLmstucwH4=;
	h=Subject:To:Cc:From:Date;
	b=BJqWwjrFSiDHatqE0SoUEOjEBYtW2EVuNYcpgc/QU9012y3wIF27qQWJy4xcalQ0/
	 Oq0EexWSS0CgtXH0Z6/guW76nKqn2ghBKcyIldx1265j7uT7tqtTjMJ+Ov0MDVHxLZ
	 bj5ZEV/JIJ4UulWtIgaIKD5Orgvz+WBzc6xaXewE=
Subject: FAILED: patch "[PATCH] usb: gadget: f_tcm: queue the BOT status requests with" failed to apply to 6.12-stable tree
To: yhlee@isslab.korea.ac.kr,gregkh@linuxfoundation.org,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:19:21 +0100
Message-ID: <2026121020-smite-animator-caa3@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 69b3b657087f9e85ac6c50c36561bf6165f15f1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121020-smite-animator-caa3@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

