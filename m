Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898066;
	b=seN4pN1dRxe4T8uHVhfDazP016QRLZUGhcbsIRYr8gfd5x49qUnDgPGJ/zeud2K5vMj+
	 Xbqj14+p8A7uRynPwfjy8a1YY9nngHAuWcbZcC9qmHmUH0wReatIJ20GF5wY9L/vQguTf
	 bb7azHKeaH7daawCXEuJTi7aMVhOu9xNuaPStxnO+iJqW4Ch5uRBGh2MF550Cfica/vV9
	 MMJRxtrZLbJItZOcsmA6IM4ApUg+6UulBIeSqGmq0AvqCJZpqhGLLuJAc1jgUORQXf1OO
	 /RohbuIwU2lb/H9JN0k0YOgQyY12bvRLoeZ4VoAgJdJaJxgLOUL1JhW1memGEXVwiMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898066;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nFrD5QFIfpXr0SmmkYoPAAgTFo7/lMBEAfBZuCHk0wg=;
	b=GJ5Z1aZwWvn/kld2SLG9BBmZAJ+NRc5a7lpt+m7TuXFYk6+9suWPiSMJaWGljYc1sGqP
	 9DmTY6WxGNyQJikibuDqTGeeCF3I7Q6ZjAhRRlVr/zyBfBEqNE6GQgiryMQ5+6v+WiWRp
	 lHDWbXNgSUn7jUEu0HKFV8D11QxBui1KpJcU4AkYBmOQNSllBVfoDJmSOg+yotTooFJKA
	 Ubl9pTgq5ChbC/ls9ONQBW/XuYrScpWLv4L1NyBZMSlrysznM+R6S81pjMAlr/Vlx9RA7
	 mjma/oYUw7pHsl73mOgqq7ZfS9Bz1RiXeR8rzFyEk3qSibjuK9E9Nr2dfWpde1hCJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RWF8gJ0u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3EA606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RWF8gJ0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473F61F0092B;
	Thu, 10 Dec 2026 10:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898065;
	bh=nFrD5QFIfpXr0SmmkYoPAAgTFo7/lMBEAfBZuCHk0wg=;
	h=Subject:To:Cc:From:Date;
	b=RWF8gJ0uxUudfurugfXuqB+7HIaBbzKOCshni1r6ujMUXZyqHyUGqtpgTK01FjtbG
	 rlvpKZknk+IMC3ZbzgA7LWr6Eu4PSII1zhldG1tw4B7BmcUujWxhx204j/MQd0OD/8
	 0pqhNnrmOVdV14yGIJvIfrM17J1L7zX4O1s+7ET4=
Subject: FAILED: patch "[PATCH] usb: dwc3: host: fix dangling xhci pointer on init failure" failed to apply to 6.6-stable tree
To: davidcollin899@gmail.com,Thinh.Nguyen@synopsys.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:20:55 +0100
Message-ID: <2026121055-list-skittle-06e7@gregkh>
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
git cherry-pick -x a3fee4e3cebe7094864b0c9d0a6176fc7941ff45
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121055-list-skittle-06e7@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a3fee4e3cebe7094864b0c9d0a6176fc7941ff45 Mon Sep 17 00:00:00 2001
From: David Collin <davidcollin899@gmail.com>
Date: Sat, 5 Sep 2026 12:44:47 -0400
Subject: [PATCH] usb: dwc3: host: fix dangling xhci pointer on init failure

dwc3_host_init()'s error path frees xhci via platform_device_put()
but never clears dwc->xhci, leaving a dangling pointer that
dwc3_host_exit() dereferences unconditionally on removal/shutdown.
Clear dwc->xhci on the error path and return early from
dwc3_host_exit() if NULL.

Fixes: d07e8819a03d ("usb: dwc3: add xHCI Host support")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-1-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index c5674161b2b0..74117cbb2f42 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -219,12 +219,16 @@ int dwc3_host_init(struct dwc3 *dwc)
 	return 0;
 err:
 	platform_device_put(xhci);
+	dwc->xhci = NULL;
 	return ret;
 }
 EXPORT_SYMBOL_GPL(dwc3_host_init);
 
 void dwc3_host_exit(struct dwc3 *dwc)
 {
+	if (!dwc->xhci)
+		return;
+
 	if (dwc->sys_wakeup)
 		device_init_wakeup(&dwc->xhci->dev, false);
 

