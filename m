Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864422;
	b=JEIVhJSnLrCjA32Bfu+O2NhtkR0j7NfQxiDVGZm26ao2Cs9a3jZyNcJq05OkoxdUWuHT
	 KciIvWQ434SAybUIrqN6ejEKjnPaGItt1n1Y//7ETj498HeQ4rrZXJ3Bhrcgslzr9kqh1
	 fCaVX89JtovO0ae8FiD3wfZPLsJflzs0pCWdCgkPPaojp69IPKN9NDYC6b9H6bJ9y6FVi
	 9570d+yPLf93tHQyE6cjAhyNBwB068UF/UVoT8g959fMlkYMzCFxlwVtHM0mRoPBH2hlZ
	 p4Vo3sg0cN9JYc3g0+G/swcBvyddyQkNK1c23P5kdLaytC3P9R9eJtaMlijzKO6h/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864422;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XouL7M2XgICDFUGWGE5WiBPprJ6l6OjhK8Z4SAgDPG8=;
	b=FtNqBTrhoUDciySTzKRyAeqCrWMJbYfEMAEK3zfP2fwKbnhlCl6JVov0WVk+2NlD0OTP
	 pVosq5R7pQH3+zaV82qCyVomygx3b8tSmoszzjzJkRYJteDyvnevQ9f9LGMl2/OgNaE2J
	 YI5yIWAkT5pQKXdjEkUdDasF3FPxnIcGD+8H+h5bvpWUgclxMtPc1bNBc1fDvpt49ROvP
	 lasmwfi/RwIPy0+w7Qp8uz8/HKtq1uwpgaxRh6/kp+GZTRz7pWfETbOIF4N07lqontj30
	 itomCgHxq7tX43CQyVSu3+riuwcpGfjzKYnpMlOTJZUJDuxm0c4R7SlAIFC9PcOWxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=OKdRXarh;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D571606A333;
	Mon, 21 Dec 2026 14:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D571606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=OKdRXarh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797864414;
	bh=XouL7M2XgICDFUGWGE5WiBPprJ6l6OjhK8Z4SAgDPG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKdRXarht46vZEbwiV1Xg+yv5tXqpSV4JyWqBB/IZeRWuQgRPoIr5leZyJzBUGjQ8
	 XLNbPY3YHCKyMYG5d+8I+zdLH4a88T5aqT2Zhem88fb8N5HDxLPGL3YrU30+kURHna
	 S/UQRZlVyJN4QyD3/8ME6WuAjernMP4+mMvv6b3U=
Received: from localhost.localdomain ([240e:3bb:302a:80a1:1c72:9185:ece:73bb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BB21DAC6; Mon, 21 Dec 2026 22:46:50 +0800
X-QQ-mid: xmsmtpt1797864412tr6robem6
Message-ID: <tencent_C40B20D26911A5A375BD2D9E650A064E0A07@qq.com>
X-QQ-XMAILINFO: MJf32pulH481paTj7FqSn/rmBlLZyVOk3PSDy/jzZwb47EmwiL5vh3P3jKlgNa
	 YN1x6TJn9B4WwjfPZ3vfR9VKXNkxh9W4K0V1jc03KQ/76pQYGBXbLpKHgSVD256lNqareT9aNkZC
	 mogs+Z6EHhiRcymTlw9J4CGpfMJgKmEXJh4q+dReQcVktXARblr9wxrWG+VcSydewGQLfN43rE1t
	 0FShYJv+0eMZj2lOEdCoJrt2N22SPgnUhe7TSsta05C2IUOHov8V3N77ec9DLkCMhsfbBN1zx+5N
	 tP3cB2UFXCnZZux/OX48W/BDbHfbdqC8HC+jwLXfLV42ng7T4zSsELK1+2RD030KSd6oA0eNRmhK
	 pM2YMogMvoCeVGApXe/+/xv1ydO4xmq0TirqeyR1RI0IVYHWz/9VBV+S9ZegMeXzSaNvTzXzjn5x
	 hPYvS2eMmHKBXFMkNFQnmlukIxlye6nBVrxGb6xqN1viQGljgQ3xTo9IB5vk+9hFBX3QTfbfVDU/
	 LF+gEcty0HNWFOMO6A44KSK6qKo4jSFHx9H7nBm2ARqNzldI4dgdNjt1oz/ag9gM/idjCMcO5VFM
	 leRXnmpTQIBM0ZLTeGP+rQ/DCjWm79Hoxri8GG6j6PoEydx4L2f1bcmO1PH18LD5paVq98ze5bh4
	 EnHGvOJezGvWmwTVgxYfOKpgQBGNSfYiiwrhUL5tW1wXdxRGn51bNsidMz7yFLRHZI79qTNruh3Y
	 qw58u3gkh0wPRZ8hf/4DSkw4aayuX05ne5MIOd1SpS7URQazhU9Bbl1rN+hjkAfk57UGedfJeOo/
	 VJQVH0zzy49KErbuend2iwW3VC9wO5nr/HFpv9jgArtHPsx7qLZ1e3JiymY/hioLwI6fb30xsUO+
	 3baqApP3U9zP9AUTWxs/Mq0R3Fmu19SE+TNQuZMJYf1iwomKz9OuwulPgKpkO7C2jtDK6nTNet74
	 Fl7tOig6Tccx3pDpz6ISnvxkHeMZYgrdKfT3C7Mi/YTsNeDPcrJzAtrKzUFTwQLf31rQd/i4jd4I
	 UE/bw18CDJCzxjEGIQhiBOukH6hqum/9DbpOAIoR08Qpe7FocIX62fDw+Oy09B5LErQMJIuvy851
	 EJVulK
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v6 2/2] usb: typec: tcpm: fix SOP' Soft Reset response
Date: Mon, 21 Dec 2026 22:46:49 +0800
X-OQ-MSGID: <20261221144649.73724-2-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <tencent_210C2814C2409CD3CC4A40EB515BE8CBAF08@qq.com>
References: <tencent_210C2814C2409CD3CC4A40EB515BE8CBAF08@qq.com>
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

Power Delivery 3.0 Section 6.3.13 targets a Soft Reset at a specific
entity depending on the type of SOP* packet used: it resets the
MessageID counters of that entity only and has to be answered on the
same channel.

tcpm_pd_ctrl_request() handles PD_CTRL_SOFT_RESET the same way for
both receive channels: it sets port->ams to SOFT_RESET_AMS and enters
SOFT_RESET, a state which resets the SOP counters (message_id and
rx_msgid), sends Accept on SOP and tears down the explicit contract
with the port partner. None of that targets the cable plug. A Soft
Reset received on SOP' is thus answered on SOP, the counters kept for
SOP' (message_id_prime and rx_msgid_prime) stay out of sync with the
plug, and the SOP power contract is torn down although the reset did
not target it. tcpm_can_communicate_sop_prime() does not depend on
port->state, so this also hits a port in the middle of an SOP
transition, which the reset then aborts.

A Soft Reset received on SOP' needs nothing from the SOP state
machine, so answer it directly in tcpm_pd_ctrl_request(): reset the
plug's MessageID counters and send Accept on SOP', as the SOP' branch
of SOFT_RESET_SEND does on the initiator side. The port stays in its
state and a non-VDM AMS in progress on SOP is left as it is. Only keep
the Accept on SOP' from setting port->in_ams for an AMS which has not
sent its first Message yet; tcpm_pd_transmit() sets it after any
successful transmission while port->ams is set.

A VDM AMS in progress is stopped at the top of the function when any
other Message arrives, so the interrupted VDM exchange no longer
completes. In SRC_VDM_IDENTITY_REQUEST the VDM is therefore marked as
failed, which makes the VDM state machine continue with
Source_Capabilities as it does when sending Discover Identity on SOP'
fails. Without that the port would stay in that state, which has no
timeout of its own. In a ready state the discovery work is queued to
repeat the interrupted step instead, so that the discovery is not left
unfinished. That is done at most once until the plug sends a Data
Message: a plug which answers the repeated VDM with another Soft Reset
without having sent anything else in between is not retried further.
The GoodCRC for the Messages tcpm sends on SOP' does not count, as it
may be reported to tcpm as a received Message. The VDM discovery work
only exists since v7.3; older kernels have to use the send_discover
work instead.

Fixes: 6bd181ba60e1 ("usb: typec: tcpm: add control message support to sop'")
Cc: stable@vger.kernel.org # needs adjustments for <= v7.2
Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>
---
 drivers/usb/typec/tcpm/tcpm.c | 57 ++++++++++++++++++++++++++++++++++-
 1 file changed, 56 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index 51034a1..930c584 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -702,6 +702,12 @@ struct tcpm_port {
 	 */
 	unsigned int message_id_prime;
 	unsigned int rx_msgid_prime;
+	/*
+	 * The VDM stopped by a Soft Reset from the cable plug was
+	 * repeated already. Cleared again when the plug sends a
+	 * Data Message.
+	 */
+	bool vdm_soft_reset_retried;
 
 	/* Timer deadline values configured at runtime */
 	struct pd_timings timings;
@@ -3770,12 +3776,13 @@ static void tcpm_pd_ctrl_request(struct tcpm_port *port,
 	enum pd_ctrl_msg_type type = pd_header_type_le(msg->header);
 	enum tcpm_state next_state;
 	unsigned int rev = pd_header_rev_le(msg->header);
+	bool vdm_ams = tcpm_vdm_ams(port);
 
 	/*
 	 * Stop VDM state machine if interrupted by other Messages while NOT_SUPP is allowed in
 	 * VDM AMS if waiting for VDM responses and will be handled later.
 	 */
-	if (tcpm_vdm_ams(port) && type != PD_CTRL_NOT_SUPP && type != PD_CTRL_GOOD_CRC) {
+	if (vdm_ams && type != PD_CTRL_NOT_SUPP && type != PD_CTRL_GOOD_CRC) {
 		port->vdm_state = VDM_STATE_ERR_BUSY;
 		tcpm_ams_finish(port);
 		mod_vdm_delayed_work(port, 0);
@@ -3995,6 +4002,46 @@ static void tcpm_pd_ctrl_request(struct tcpm_port *port,
 		}
 		break;
 	case PD_CTRL_SOFT_RESET:
+		/*
+		 * A Soft Reset on SOP' targets the cable plug only (Power
+		 * Delivery 3.0 Section 6.3.13): reset the plug's MessageID
+		 * counters and answer on SOP' without entering SOFT_RESET,
+		 * which acts on the SOP counters, the contract with the port
+		 * partner and the state the port is in.
+		 */
+		if (rx_sop_type == TCPC_TX_SOP_PRIME) {
+			bool in_ams = port->in_ams;
+
+			port->message_id_prime = 0;
+			port->rx_msgid_prime = -1;
+			tcpm_pd_send_control(port, PD_CTRL_ACCEPT,
+					     TCPC_TX_SOP_PRIME);
+			/* The Accept on SOP' does not start an AMS on SOP. */
+			if (!in_ams)
+				port->in_ams = false;
+			/*
+			 * The VDM exchange in flight has been stopped
+			 * above and will not complete. In
+			 * SRC_VDM_IDENTITY_REQUEST fail the VDM, so that
+			 * the VDM state machine continues with
+			 * Source_Capabilities. In a ready state repeat
+			 * the interrupted step, but at most once until
+			 * the plug sends a Data Message. The port may
+			 * have been reset while port->lock was dropped
+			 * in tcpm_pd_transmit() above.
+			 */
+			if (vdm_ams && port->attached) {
+				if (port->state == SRC_VDM_IDENTITY_REQUEST) {
+					port->vdm_state = VDM_STATE_ERR_SEND;
+				} else if (!port->vdm_soft_reset_retried &&
+					   (port->state == SRC_READY ||
+					    port->state == SNK_READY)) {
+					port->vdm_soft_reset_retried = true;
+					mod_vdm_discovery_delayed_work(port, 0);
+				}
+			}
+			break;
+		}
 		port->ams = SOFT_RESET_AMS;
 		tcpm_set_state(port, SOFT_RESET, 0);
 		break;
@@ -4220,6 +4267,13 @@ static void tcpm_pd_rx_handler(struct kthread_work *work)
 			if (msgid == port->rx_msgid_prime && !soft_reset)
 				goto done;
 			port->rx_msgid_prime = msgid;
+			/*
+			 * A Data Message means the plug is communicating
+			 * again; the GoodCRC for a Message tcpm has sent
+			 * does not.
+			 */
+			if (cnt)
+				port->vdm_soft_reset_retried = false;
 			break;
 		case TCPC_TX_SOP:
 		default:
@@ -5181,6 +5235,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
 	port->in_ams = false;
 	port->ams = NONE_AMS;
 	port->vdm_sm_running = false;
+	port->vdm_soft_reset_retried = false;
 	tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
 	mod_vdm_discovery_cancel_delayed_work(port);
 	tcpm_unregister_altmodes(port);
-- 
2.39.5 (Apple Git-154)

