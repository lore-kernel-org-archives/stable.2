Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864422;
	b=RL2O8NPhw7VIx4LnsJ0babBEGZpUzLh5tTOzAixYV5bhpxVhkOcIMuFCSgbSWBbeXhKN
	 VVvjh1tH+YpZivlFL2iiTjUHhUmrzxdN9W4MxRUGkhB+L3tnI4YgnUS8kar5LUuSw4S2E
	 yoweFTEGowf9maNzf2Te+PBXghkCQlsLR64qJCUMCIrK+qDx8P7hM5qMbeN7hVXRgNRbJ
	 FKhuByfEIytKurO7lPwGFu5whv5xjT6A+Ume0TQ+H7ZcFq9oNL3tTrL54qD5VismnAj9h
	 GutjjiB9dZd43GjLsDlrYrm8L6U/C1XW2b6vjfDGe26lAd1sXI7HtcMBedQHGE5Me1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864422;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D6oWslVxJSfO+qRxFlgN8EIgFZEqBmurnJ2HbsVvNEs=;
	b=3K707qYph3wXsbDBAyOEAHti9Iz0Z8VTJMq5yYIQVf9btdJUQLUta4KxRMfiQ5PpK7uc
	 1+zFSU/mKyH1IiwRxrwCjGTEI+Sg6F2/F6L2QHnq3QCLoUUKcXAbueltYwxMqV/HxE3Ro
	 hwc8S4fO6y7hi+7HZEBls/M9pkXesn7m2KMNLznrR0W9ykj45O/7kS1uRs4oMBo2sUql6
	 N0TJiuXAgJgPywsi9MWA37IqCtwR6+em1bKN8DnwqSzx/1e7/fczZKz6Lr9XiPxgHTb5j
	 LdkBX8XrxCaMBo3aSTMYNWaP3rU1fjfbFCFiaIcK/e1QZp+GVY7NZrfECsc/oDwin8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVqU055S;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D245606A31A;
	Mon, 21 Dec 2026 14:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVqU055S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797864413;
	bh=D6oWslVxJSfO+qRxFlgN8EIgFZEqBmurnJ2HbsVvNEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVqU055SvS5JSEDvWOgBCK2Md3hY/oczcoxj7fSGftKGuVtsS2rAMPeDzbUevH0Jt
	 5bz31hCdj0+WnPc8PM6NGh8ueNphK+4KRYKncdobXXyKOqx1Jiavu3b+n52nJCz73L
	 Jt27WqBUHFwbO2sRFZRDmx8J1xpjLs1gqQtunLA4=
Received: from localhost.localdomain ([240e:3bb:302a:80a1:1c72:9185:ece:73bb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BB21DAC6; Mon, 21 Dec 2026 22:46:50 +0800
X-QQ-mid: xmsmtpt1797864410tfdolzzcs
Message-ID: <tencent_3F334309C50AD0E4F48D92DEBAD2D6FFB206@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25G6pktQo7VCFM+usn6gDQ6bOGVeQPzj1j9T9v25i23ne5bdKo92b
	 EXNQzx97kjiRYXezoU9vQgMAGb81iNf4ug30SzCjDuTGyBsPYuGQ3CJ5ZAoOE65N0koPy02eA7xm
	 iBpa9Vbi/yobNJZhAbWVqEfAb7UNj9Q50pMmZwIb8oX/VMfTb/HEjF/+Ipv92Gmg6SN6sDsE1H19
	 H1LFsp+tw2we7igl5Wo2FAbt4OEzjorw2iy5YV1KAAsjmGFclODkHTPSwH6xka7zkxipitjKXBV3
	 9MHwhsuaGVgMZqW/gR8jl2LZbXwkw+MAz5h09yD/SKOWgqeNEZLYZ1+jIxBFiN8oEA+CutArsYz6
	 kUU+WlFAcp2polMmNGkCrit/ChN+xLlnCaHe3Hr9+cFBqxXkxpCoypnMLQGUFxjTyf/7Kg9SwkZZ
	 BCCakJ/tuoSqY7Z8pigL01VLOuq+6IghlHO8zXD4QE5sqbveoANI5nPseWxTA2ZmW3evU+jS9wFL
	 w1BoMb5jBYYklCWSubo4Hm1l+VPsNnc1B0ASA69o25TQCPoLfvx0G2lXZp73CeDJvB5Luru7NJ+z
	 F2dj7hgkyv2iGc0FbBV/3LXYL/pogQ0anv644NIATOLdNR90z89XdSP6oXEsEjpqXh9OfFhM8s2y
	 BI4JuWCPxLpOeQd5QDgVr+LtAwWadV+FRgMnHYDqBwobP26hhby/EmfmtBi7cERJ1xKo+Q7Jg73q
	 8+X/yk0bJCpL5SsSZyLDjJA4nYgg5lza7o3ED29iy0r1v37Mqr24jLbzzwYOVmP50lPQzTgHK3oq
	 MVoFA9NeVhF9kzFDCZoLMyGk94gTCS/0FlG/RFykWJSnnDDUqVg5RF9KyFVgTNTyIx0WRbGRBNWh
	 XqytqGc/oUHNeD1Dfl9TmzCcVSAvZ0tTPZNLyS7QBXOBw4xtwlxHp8f6CdaQ+Ej9q96FCCDs/RQZ
	 uSGqzX9NtIkgz7dBjROnS3cJT7O0bjYFs/Wo8I4fcMifTKQ+yyb8KsJUG+QpznVJBckq/frSk/OF
	 m6RoifvIe/btw7sWffn5bij8Igm1mUi66ar/a3WipavpuT8oSVGckGrd96tLBuCZ5e00bGr19yZK
	 XhsIKn
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v6 1/2] usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check
Date: Mon, 21 Dec 2026 22:46:48 +0800
X-OQ-MSGID: <20261221144649.73724-1-memoriaru@foxmail.com>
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

USB PD 6.6.1.2: a Soft_Reset Message always carries MessageID zero, so
the receiver shall not drop it as a retry of an already received
Message. tcpm_pd_rx_handler() applies this to the SOP path only: the
SOP' branch of the same switch has no such exemption, and a cable plug
that sends a Soft Reset over SOP' while port->rx_msgid_prime is still
zero from an earlier Message has the Soft Reset dropped as a
duplicate. The plug never gets its Accept and the communication with
it stalls.

Add the exemption to the SOP' path, and gate it on both paths on a
Control Message with a small helper: the Message Type value of
PD_CTRL_SOFT_RESET (13) is also used by the Extended Message
Country_Info and by a reserved Data Message type, and a retry of such
a Message shall still be dropped. So far such retries passed the
check on the SOP path and were handled a second time.

Found by code inspection.

Fixes: 6bd181ba60e1 ("usb: typec: tcpm: add control message support to sop'")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>
---
 drivers/usb/typec/tcpm/tcpm.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index bf7fd63..51034a1 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -4169,6 +4169,17 @@ static void tcpm_pd_ext_msg_request(struct tcpm_port *port,
 	}
 }
 
+static bool tcpm_pd_is_soft_reset(const struct pd_message *msg)
+{
+	/*
+	 * The Message Type field means PD_CTRL_SOFT_RESET for Control
+	 * Messages only.
+	 */
+	return !pd_header_cnt_le(msg->header) &&
+	       !(le16_to_cpu(msg->header) & PD_HEADER_EXT_HDR) &&
+	       pd_header_type_le(msg->header) == PD_CTRL_SOFT_RESET;
+}
+
 static void tcpm_pd_rx_handler(struct kthread_work *work)
 {
 	struct pd_rx_event *event = container_of(work,
@@ -4184,8 +4195,8 @@ static void tcpm_pd_rx_handler(struct kthread_work *work)
 		 port->attached);
 
 	if (port->attached) {
-		enum pd_ctrl_msg_type type = pd_header_type_le(msg->header);
 		unsigned int msgid = pd_header_msgid_le(msg->header);
+		bool soft_reset = tcpm_pd_is_soft_reset(msg);
 
 		/*
 		 * Drop SOP' messages if cannot receive via
@@ -4206,13 +4217,13 @@ static void tcpm_pd_rx_handler(struct kthread_work *work)
 		 */
 		switch (rx_sop_type) {
 		case TCPC_TX_SOP_PRIME:
-			if (msgid == port->rx_msgid_prime)
+			if (msgid == port->rx_msgid_prime && !soft_reset)
 				goto done;
 			port->rx_msgid_prime = msgid;
 			break;
 		case TCPC_TX_SOP:
 		default:
-			if (msgid == port->rx_msgid && type != PD_CTRL_SOFT_RESET)
+			if (msgid == port->rx_msgid && !soft_reset)
 				goto done;
 			port->rx_msgid = msgid;
 			break;
-- 
2.39.5 (Apple Git-154)

