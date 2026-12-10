Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898057;
	b=19D1TFLbTS2szqrTkj1Cxz1F9iaLTtFfyTDj6nw/W5Ccf6VgamVp9FJZB9dAd1vYjgmt
	 MtBf7hZi121fSqhZS6W9cF7fnrVvLDGfPEKDnmop3ikVPk2s1UJCq+Wp0pt7zD9cSptfh
	 N1K1BLmMqVOJUxYxmhbkLj0Aq0yoNj+uZMgAe+W2+V43Jje1/O5g9zydI32RFvfrWQdK1
	 1kk8H83cVbSFv+Fyhc9DaMOBx2IRFjxdqf7KBk8bNKvqWE+cZIUqYDYtFAD0ju0h1XXWm
	 I2MyJl8x/qcN9yFALjYUcS7QghoV9nxFFbjpK4tM3e5ccUBU+fShuKKR90cQ5yrxdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898057;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aXXeWP8PL8XohaWQEl+KKluZnHNnUHpnLX+Ns7yAhTI=;
	b=UTETiFf8Gy+20w0DQ4MHIeBDO/oGlOO+ZF0a32fCWgnnp6YCxRIRbeOMQtez6Dzm3F3l
	 VMdDTxGBr/blsyv/7t/+1d3vP/fp9WVhsjz7Ig8/KskEat+24oEAlP/TSjlLTsEkgIO/m
	 Sj0nkG+F1XV53pkdMHQcCx6CQhUwPqEjy2vAtgMHOLqXRcXyeGbDV1A0osRnBMgsWKKiE
	 CyMh4V8flOTfty/zc1kkr+s807VaRUxCnn0kpJ8qttnFkwImNjPCS5GsGadyVCtLmRFm9
	 QWZG8AgCGtha1kLrFVb0To4qjdS7ZV3uQNfqBZLvly0atM84I2UYUBc9dNQX0xHVGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DeTKeLQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9016606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DeTKeLQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D58C81F00936;
	Thu, 10 Dec 2026 10:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898057;
	bh=aXXeWP8PL8XohaWQEl+KKluZnHNnUHpnLX+Ns7yAhTI=;
	h=Subject:To:Cc:From:Date;
	b=DeTKeLQZkHevuEGIFkwspcfM0pf3jd+bkUgBfM8RF9tFgA2osC2heoLnAcpEeu/3i
	 Xc6NH6LTRZaSYyVkYv3LTgbXRPLRFkhqd0LBqGwfw+t7khcP/1WulUgmLlnYxQPitK
	 ogruwTsT0EGevlhLt/UU33+8H6Qi+bwxyNVC/iuY=
Subject: FAILED: patch "[PATCH] usb: dwc3: host: fix dangling xhci pointer on init failure" failed to apply to 6.18-stable tree
To: davidcollin899@gmail.com,Thinh.Nguyen@synopsys.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:20:54 +0100
Message-ID: <2026121054-unlisted-scrimmage-8613@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x a3fee4e3cebe7094864b0c9d0a6176fc7941ff45
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121054-unlisted-scrimmage-8613@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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
 

