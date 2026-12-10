Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926045;
	b=n28bOwf2DYHMH0kHdL7ZnkCn4TQMlnuAh6Wd8ZzQoAqyrhAVV/2QdP8eoqbXNVjbB5rf
	 9ngKPAZBLp1gZB99yaWnzBUOsa+YQRDyfpwSwIRrh+ZJT6GwLMsGQ6ydn/6J72ZA/saQT
	 c3tWN+zcR+dLepGYlkMyt5wr4uUzthUl88+JelURyErsTCNrx17PC4jV43xV9YecbIwca
	 EE0BpUC3oAZgo6iFxNecjX4o67VbPD03/sf5i1a9PnBaJRIo2i4plJKdcGVkr3n5NloU/
	 gMi+SvQ/b7k0MgcYRlgq8Y/nx0HQMa9ZXZvIJB4V57kt/8y6169fe9Snt6tth0Sl4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CZH6HH/+Iw2l8dUVoUDiScgJanT7B5SHS7mioovhR94=;
	b=gZVqaHD5o6YwdiFXZT5GrvFKC6250p4v4MyOlTNdUg8zmjtqedSskhR4Aasuovsrtc/8
	 y+8jukk5WP7/jqsUbdW3s6IpMcRHtyKbr9M0pYnI+RS/vHFSdI3LywaHUt298SmPqoaDr
	 MD/lop0t/MCYwEI8ciWJkjrj71ogtMNJ6+hUnjZ2YH9yNkFoKfunOnLxQYWB9ecw8oiT4
	 XhT1laFL9JDYiUf9ZLHkqUlpfwwONlsinKBGhc8aWkGOa2Fux11B0WRG3vhiLUHm1m7qk
	 AgSpqzrp/MFU2jWSnEqwfjEH9HrnZS2/s9XtwOa9t58UCdPb1Wrpru15s3WfyYAh+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkEtSQjg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011D8606A33A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkEtSQjg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9531F00936;
	Thu, 10 Dec 2026 18:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926044;
	bh=CZH6HH/+Iw2l8dUVoUDiScgJanT7B5SHS7mioovhR94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkEtSQjgXM08lA3XQjeWWy+zXxVXQf0pZCIcJK9rX5vMSLXSxFA/W6WtqTewpv+zL
	 niR0and+vaVec0EqQCYKs6VTwuxbq5+ckL5agaMXuPeUxwfGOpeXxkcDcsfR9++yiP
	 zO4q8kZnc+/y/x2EqU4XKnTjeGMkTbQdUpmLtWtwq6k48KqEfJg6nY5XZjapZw4a3v
	 zPFzprbHhhciCDHzhDIQ8NG+gOT4rxWYx/ZLK2NMYjJjqgRowov8FKhHaaDW28yx6z
	 8PJOiY/AEOfnhOU6ie0UloXkXWxpWYg5vIDxQDrv+sVZNMAS4yVAXZwndttQWLyLrb
	 n5FWL0c1c1nbg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Thu, 10 Dec 2026 13:07:22 -0500
Message-ID: <20261210180709.3980522-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121021-amulet-opponent-4636@gregkh>
References: <2026121021-amulet-opponent-4636@gregkh>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

[ Upstream commit 69b3b657087f9e85ac6c50c36561bf6165f15f1c ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 190d0699a00b3..dec82ef1af06b 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -137,7 +137,7 @@ static void bot_send_bad_status(struct usbg_cmd *cmd)
 		req->complete = bot_err_compl;
 		req->context = cmd;
 		req->buf = fu->cmd.buf;
-		usb_ep_queue(ep, req, GFP_KERNEL);
+		usb_ep_queue(ep, req, GFP_ATOMIC);
 	} else {
 		bot_enqueue_sense_code(fu, cmd);
 	}
@@ -165,7 +165,7 @@ static int bot_send_status(struct usbg_cmd *cmd, bool moved_data)
 		csw->Status = US_BULK_STAT_OK;
 		fu->bot_status.req->context = cmd;
 
-		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_KERNEL);
+		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_ATOMIC);
 		if (ret)
 			pr_err("%s(%d) ERR: %d\n", __func__, __LINE__, ret);
 	} else {
-- 
2.53.0

