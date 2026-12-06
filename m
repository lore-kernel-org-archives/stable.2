Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544003;
	b=fp9Refjr/qpu3A2nJZI52QU3pre68gRBUEKuaqGQEqIHR+ubU13rTLWfXKoGB0BcS/W3
	 9RVrk+4xpQaDitNUpQ7yzayTMNX5dLOA1oaqG4oEsPw3ltkhVFneDnj0VS6ydB9b+5ds4
	 I0BsG/LIWKjUBvEKfcD3CQLIHtUEb3dlkN/X/cdorswazj08g5De1rJ0BVeybj4BLYDFc
	 0wlp1AAkxH7CaeOP2xk2SezaawCSIw4+lsvBwDBJF2NtXyaf4DzeQG5HaUgYWo1M5pp2f
	 ToAmlHu6tgQnXzXXBan5j2RWu0tAr/Vi+HqpqVu5lbB1/ZNbuWcodAFe9WJxKlhEuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544003;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Aera2QxTh6aLIt4URuMwdz6boOVnALv9NwtW3q0AtVo=;
	b=nk1LWmq2IAdn82iqfGsFOSJaeQlEaPnXQxu4qfezUVaCyKxY/1V4j2QdNpmXzRbxIp/o
	 yxLedkh0lvG2IgrKV3nm7Yqlcu5f0P3oYoI/mhr/qqAHr78iIkNsga696WJ3BV9rrKu3R
	 fNTJ2n89WtL0czMk+tARP0FqWGncnXaOz3ybgNCwf3ZHmRyw+FNG2IHUQdTp4gYwlvsfC
	 a2NxL/GDfDf+a39uUk162l5fXDL93BQuUNB27LufsgyMzzAB8x97YQyK7uLzLY/anHtLq
	 tmKlOgmlPEFdEbsz9a5G8/bOfUrVMNzvsjCn1K6hqM68Ss5ZSGk2h8Y87pAbiGmxL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Fl9iLWhQ;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F46606A31F;
	Sun,  6 Dec 2026 08:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Fl9iLWhQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543994;
	bh=Aera2QxTh6aLIt4URuMwdz6boOVnALv9NwtW3q0AtVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fl9iLWhQ1bLtM+wtKNA3qbtm4Icx05rIx2N2/MxrTkWK1vNs0UyzX9aLnTe5AX4g4
	 ctGqXU5iTmtEYZ4faJ6mL2zYtncoPIfj5W3miudIDqcG+gpIYHyMJo+FaLH5UjI8PE
	 Er/6e3b3bq1g7exA3/lkbFXdV59xUE0ywwGmelco=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id EF3B8A53; Sun, 06 Dec 2026 15:59:51 +0800
X-QQ-mid: xmsmtpt1796543991t2zmw7frz
Message-ID: <tencent_D08C537402214D4328B5AD2B6CD12C37300A@qq.com>
X-QQ-XMAILINFO: OZiGlmjmGvyhOj2YDbq0jhXLesTTP0MpMfDMx7P1XfozhSAHjgLi8q3wLhKydI
	 klQhZNpC+D0m3IxSqmJat3GJmRW4IQ+jL6Gewc1xnJq8YxKFoKK+YjEiByZBSGBk2GE8+RfARmgt
	 gCA9CEfPKpNNeMJoGOeDJNc3eynSsp1SL4uCRH06Fwo9pn2YaALyN9KisOdmqaSRul2iz+kE8dTV
	 /ETuv4FFBct9LQblaEVsNcxyvrQvXNqswfqJILP9bTfMcvAYg6GjEIIYHxihzyOWu2xWLaL+spG+
	 LJyFy8BHHAK5jt3CargZUwzTAhV+TFtQhQ+e0lL3hcx7lsSArRO2ZwhKqlxwATrUdH5GbLrgeaPL
	 OMXg5LSwK+XDXXOqB0FbbwHidMuvYTPOZ27K3DvlM3AX24ZFQA3xugfskOx/hBHDiv6cHx/ZQj3o
	 7ErO1DYTVrYpH+N7IiqrL5otNqlfJWSFYhytuuKixP451rS0udNWEK216jEQRRdiBd8VHCKdo3Zp
	 QjpfvH0lOg1rXMXQscPiQkl6iuylqWWcksYff/pL6UR+rQdjbYRbZJJc2+DkgGwMCOLqp+4Zqf+e
	 Y2kCZ+0osdEUzjvuIHASKWvSJ8beNEBZFH9yVkmZAj6k9CewKhsf8E5JknkNMs44jtXAdNPXVyrf
	 sV1etHrVsUxkvRyEjzp7Vga+LkQifTjMlX+oALrjyZDNJn2MmKs+pVtats6grlpAgn3zzxdp+lpX
	 eCZrq/S+be3xkeZB0rJBB6j8UNyefKTVz0uYKNux4bI8kXYsbk4jnpNs0wSloDoJR1kJ7vTZtT/+
	 2h86x51bztrNt6JQdeUmVGaOyWVyuRoHjv/r8pSlic5BoFkKD6Uc9VMlnrJvXSt5jM6GnliBpmVa
	 +RBAbSQe2XSufkvxZUbmXoE1BXyhgCVQ5Pg6H2UD4lHtGEsU6JBCRV42InEQKYEzOGA9JBvRfBbT
	 orNyh7toO3M5hX9RnGaD3lFPdpYHKzMoPofYDZIb4G/UcOBY6/8jyr5ed2HXUHhmC6WQ5TQxDWbg
	 l9jm44+fy+0CwtzwfpPNFTI1NTdT2Pk9YzNhHvLRJ9Af8iSl9hO2PBXgFqzoNNWhIx4vriGhN2sc
	 cJKvUfGWk19wiQft8=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 2/2] usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check
Date: Sun,  6 Dec 2026 15:59:51 +0800
X-OQ-MSGID: <1764988802.2.tcpm-v5@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <1764988801.1.tcpm-v5@foxmail.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com> <awBIRnc9lBkdVhEK@black.igk.intel.com> <1764988800.0.cover.tcpm-v5@foxmail.com> <1764988801.1.tcpm-v5@foxmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

From: Zhang Hewei <memoriaru@foxmail.com>

tcpm_pd_rx_handler() exempts PD_CTRL_SOFT_RESET from the MessageID
duplicate check on the SOP path (USB PD spec 6.6.1.2 note: a Soft_Reset
message always carries MessageID zero, so the duplicate check must not
drop it), but the SOP' branch of the same switch has no such exemption.
A cable that sends a second Soft Reset over SOP' (MessageID zero again)
has that message silently dropped by the rx_msgid_prime comparison, and
the cable-side re-negotiation stalls.

Exempt Soft Reset on the SOP' path the same way the SOP path does.
With 1/2 in place, the reset is then handled on the SOP' channel: the
prime counters are reset and the Accept goes out on SOP'.

Found by code inspection; a software TCPC stub was built for the
responder path.

Fixes: 6bd181ba60e1 ("usb: typec: tcpm: add control message support to sop'")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>
---
Changes from v4:
- rebased on top of 1/2; no content change to the hunk itself.

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index 4c161f0..1294442 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -4213,7 +4213,8 @@ static void tcpm_pd_rx_handler(struct kthread_work *work)
 		 */
 		switch (rx_sop_type) {
 		case TCPC_TX_SOP_PRIME:
-			if (msgid == port->rx_msgid_prime)
+			if (msgid == port->rx_msgid_prime &&
+			    type != PD_CTRL_SOFT_RESET)
 				goto done;
 			port->rx_msgid_prime = msgid;
 			break;
-- 
2.39.5 (Apple Git-154)

