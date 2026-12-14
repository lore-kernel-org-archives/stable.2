Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284149;
	b=QPu5UnM4kVTZ7f0pHHTRMUunqR0qSJsd7Tp2LMGelulVoF6hc7h0sOfM6IKZhAP1xtmI
	 /N87El9eQdLdXNo6yCyzLeBamrePD0Ad7N1VbSmDH1AYLhB2byMCrETgP1K47hOtn+kxv
	 SO7mXNldZ+8nFSWRkKtmLUlMbW98Z25rSDnnoqOf1PL4L21IH2MfaLVW/cbS4vROHCHqR
	 PdR4vfGxnREZrEp2vxLTC4RgYUBSrDmdU5FwrvEw/mUN0HMBWSp0e2RZNASlN3IxLR9cN
	 YrQYQgTOSt9o0u1VizIVXW7CdF0uUxHv243/aVHZuW4/niOWD89zhCUgQla89Tv7cRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284149;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ylVIwVRXJ55JjetuAWZffNsq1W87nnqY7CDMHhO9HSA=;
	b=wSlOdtp/9HNXoh6OKF2n8R8gj4odw2LXhWhGPzYe7F/G9YqejurOksL6S/ALK2XMV3Ps
	 A/6I/HHOOG5cKcLZZ1lnvnu2s4GKXQQmsMbH+w65gnVTIjLITrX+3FduL0Z830QwLFwhN
	 6FSre6Z7UWMLUSdEfiL4BJpJNrX/hvTyqbJJxOEokmk8GneTlxCUqQv91Q4ALCWLmBkFg
	 yDogOKVqXapsS55jhb/c4YYISVLwSv6AodfqWFIlS50saX/l8Ii4F1xCpeXsfjEt7Xpyn
	 BhF1UtvEigqFSyZUeSXgZ1XBAzoZ9pSaXQY2xYo8SR+9IE87IpUtiAPAzzPyvaV+xEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=C4JmUWcZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68D9606A6B0;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68D9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=C4JmUWcZ
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E7159201ACE;
	Mon, 14 Dec 2026 22:35:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ylVIwVRXJ55JjetuAWZffNsq1W87nnqY7CDMHhO9HSA=;
	b=C4JmUWcZZ5/DhSi2bmwYU0b/zuAwQYa6feOlhB6jEAn8mPgXLW+00yZepASVv6rI2Lr9dU
	ff4pwdXeQ5jie6C8DGJKiSHGXFDWMEGZFll9Vww+SlmdZ5K/nwNMJEwRd9QO9KilWOmFls
	f0S9wT/XS90MUyi89LUmKh3z39utEVVxuQ+VMnYOu4uYFIugohf9XQlOMvWLGzoNrxb46W
	V38vyeEgUcgLmLbWxlue61mx8ObMCtPoPBHYmRlE5pRZgoW/dGmhiJfqvdcXVrQj9kkta8
	j5rqBkvPlSwImgL4EBu67kM88RbY78HgeSDQp1SWDNLmUM7i0KsO9kBy/F8juQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ylVIwVRXJ55JjetuAWZffNsq1W87nnqY7CDMHhO9HSA=;
	b=CEkCwWFSnMOqU7EmJsSJayvLJsqwAakcf6GpLmhhtuVA0S6+CnqAKNd6oGx84l8cmx/TLZ
	oDrqCp4n3aguq0SZNNjD8xBqon4G5A3XPj8gMOElZ4cFhJdXcNPPCUVIxyvkb1+Y61awVR
	O7pnpW676bA36crl8nYQhy4WKPubuoxrsxlfEteGR8xbn5SlGuSRCazheL2hCcGFAKSvpE
	dclX1O00Qg//NKxv3RWyBxDTMLiiXP0E2qA9tUQNepxmeppnWSdwOYpF2vZGDLhYk8BnCU
	onUufN67dnWBSZMcKO2X5GmUa74i3rOMFNpD4dadmqKK/+UB7/ed0I9Ya+VVpg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284143; a=rsa-sha256;
	cv=none;
	b=Wh3UpccUypKvBSpx2weo0gWwlDjPvk7CNlx97uXRq9SHcYbPppzEDtqK3MhflMjd3pmHSP
	VIsZShPbzAsgTZnVMyQde+NLKrX6bxa15MRRw4CkSugS+IROspox3Q5//d3t6OckYvtB73
	3khbdXP3mmNpHFLxZFW7a0vt4qjAnBWl5Zf8NCTuC+zLfVtJxa0K2Q2U6YKu4ORuTkzFfQ
	a/zDo+QNCbY5+YHgMnaXjtre+equoWL5xRVLe23rLW4QZPB4fQbqXr53pILMc4//hubCgb
	vPOoYpuQnwo2LKc+Q//bYF/rJ9aual+RmRj4Xuf41oTSMw9KMYgtV9yKMCR9AA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:13 +0100
Subject: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2824; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=FWTIUIom8ogWtB1uHgz9civMSYF64ylo5EmbYhl5HmU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSJTpPjq3xyfE8MJn6Su31qZ/WWcd2fZA7PndN49+q
 dbzvM9/31HKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJCFYzMhz5tqL/CYeDAbdV
 6ycvkQruNts57ub3b6oHam76fYZHSJXhf+qG1PVL9WQXqBQXbo8tE1rzdIm+3MS920vaS+79UGi
 I5gcA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Add a new function gs_usb_host_frame_header_valid() to validate the header
of the struct gs_host_frame of the received URB.

Drop CAN frames with DLC > 0xf, print an error message, instead of
resending the URB directly; first check if the host_frame has the RX
overflow flag set.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 56325a38875c..7bfe043337ef 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -267,7 +267,7 @@ struct canfd_quirk {
 #define GS_HOST_FRAME_ECHO_ID_RX 0xffffffff
 
 struct gs_host_frame {
-	struct_group(header,
+	struct_group_tagged(gs_host_frame_header, header,
 		u32 echo_id;
 		__le32 can_id;
 
@@ -629,6 +629,38 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
+					   const struct gs_host_frame_header *header)
+{
+	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
+
+	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
+		return true;
+
+	/* check for RX'ed (non-echo) CAN frames */
+
+	if (header->can_dlc > CAN_MAX_RAW_DLC) {
+		/* check for max CAN-CC and CAN-FD DLC at the same time, they are both 0xf */
+		BUILD_BUG_ON(CAN_MAX_RAW_DLC != CANFD_MAX_DLC);
+
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range DLC (can_dlc=%u, max_can_dlc=%u)\n",
+				   header->can_dlc, CAN_MAX_RAW_DLC);
+
+		valid = false;
+	}
+
+	if (!valid)
+		stats->rx_errors++;
+
+	return valid;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -685,6 +717,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!netif_running(netdev))
 		goto resubmit_urb;
 
+	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
+		goto check_overflow;
+
 	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
 	if (urb->actual_length < minimum_length) {
 		stats->rx_errors++;

-- 
2.53.0

