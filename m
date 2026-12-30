Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655872;
	b=JJRmnqub02LN/Y7Yj82gk16DtNxskf2EalOrpI7DrYFfSSKiuQnxYtotd281T3mb6IdB
	 xIF90KhkOHJ9UR0sDkIsR21O/tjLyxmA74nEMYJWGZg7CQaKjtD11pK+eA3/45JCtYSKD
	 Lb1b0tpZPZ1MN/GaRwP5bZWv1Ldct6EAn5Hv21ljZa3lvvZvFHyZfoPVe9Koi0I+bYSPe
	 Sv7tVxC2PdymjTjNGjMlhKcf3S1Wr//Z4m4ZUNLGAWkVI1B468Wv03xV/S7L31Z+z0SPG
	 RsUcGN5rvvcz+kwOP/JBXawRKletUE3H17+CoKK4eN/4nCVn2AkhcTf1EGI+9Ot/rRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0MMYUU7HDbNdDTWLwxzVvQibt/ck5YumYfRRnYyzFB0=;
	b=1A1S5dSC8x3ixNqVj21JIcn9ohVK1ruU6uzF303XtLwYLVjrp7k/a9giJ5Pwo1Ph4AKR
	 3bHdBSr6/XzKj9HTrytPMObthCIU9+Rns5n2Qi2juWXVFuSW6RmtP0pY4e/sWEf91WaNG
	 bFbiElBZRH5K2ctq0SZGabU7hBApd78n1oThIZeYdsxEhRsUZnhjluFFaRbxTz84D2xF6
	 W5eAm7pEQLhN9E0HdDAWo9PYlJC0Lof9S8bpKSFCLx8wToMp/b6lnAFeAgxUFkY+Y6XK4
	 bEcmgwbFK6my/tTyC7bF8n3cv78CkCAGR2pudM16E0qjtJYxyfIGPM080CPr2gEvjUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGwZNKVP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8480A606A697;
	Wed, 30 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGwZNKVP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798655872;
	b=221gGckI/unZ0VAMSKxl4PWs4xq/CXS6NhIRBuvzVAocCcTLr28thIbzwNwrZX3+MiZK
	 d0pzJzeXuky10euQY4en2kbHbIxnr24ASedtPgbKB2L5TCn/yZxheujLti+1B+Je6gNVb
	 ENVVTrOpZ1OfN6pMdD9F8Z+xbfA97CwJYm5dswegiet06YlWaavMjE+xoNmv1ec0aysEb
	 gTBAm+hM5/Xcd7S+KYErit94FghDgOb0USBNX2qGF2KlsgB9eBGfw92kEACWmXgNUHmKf
	 c1y0dfxpHz/o4oK+Xgjdmd4YSpLv6NnZs3BypfexyfgK1Kb4Zcb5v033Q7h7hIZG4hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0MMYUU7HDbNdDTWLwxzVvQibt/ck5YumYfRRnYyzFB0=;
	b=sEo92bradJ2X6QMV+6rvRGVdGV+I/9v1zX2g/GwVHTVld+/hsyeh37Slen5FehT/cYjP
	 vpAzKo5q7rBjJdvTZwBwPIEKuD4PCnQqstwqrnlOxkXOdItcSY7WBVm86ZKgcBvCfpH0W
	 D4jbk/IqpEb7KfcK6tiJiax0nikfyKMlimh93izaCaEBTObap/aFVvTGoegF2XW0Wl5qg
	 0f2gBAGaKegheY7r9Xgy58yYa/IKeWQR305+DpK7LTz8K+QlSwzMSYr+MqbxdRIonvxCY
	 x8R9ZxMju3+uh6QrQGoIIocTB1B8TTk00d9cosoywLON+FaKR+tulr3hgw3GTk5usDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BC261F00935;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655872;
	bh=0MMYUU7HDbNdDTWLwxzVvQibt/ck5YumYfRRnYyzFB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XGwZNKVPL/yIbtg1OoOYRFaQIn1v+03WXbuycceiRvtLnIGkPgYL+TfiFXIeWG3KA
	 hpebJ52HbSbnMlcqSmTvctv5t7M5Wg8aT4q0KOd8o4waIg5ZU1mWDMJ4HSAcmoCsuJ
	 oiYZnfpDBflSmiBJyhXD4uCB36gKxIsI91S1wHW3wx6hz03hiImosA8xd9iY9dIfsy
	 yn1/DfsRxg2C6wHKpGi8Rtu0E/85/bz9klHXlBelSOQtOtYP0uPwIoKxW6Hhfxq0ct
	 HdH1SvaAuClQbwkE0FQ0vD9P8ueUzdrKxZL4sojLZmc79f4dAgNFFl9yKkygSv+5Vz
	 LMVuOTRrs0RQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0413158C19;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 12:37:52 -0600
Subject: [PATCH net v2 3/4] net: ipa: Make room for a full
 INDICATION_REGISTER request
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
Message-Id: <20261230-ipa-four-fixes-v2-3-b62d77b7ea6a@gmail.com>
References: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
In-Reply-To: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Philipp Weber <kernel@phwe.de>, 
 Amit Bashan <bsnmyt594@gmail.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655869; l=2130;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=owhXcAL8D0cM1LKxTTKtpMprRqbeTbvlDTDSGdtMCxk=;
 b=kyyumoVhMqx7crlodaJUNyiBsjg8g8yPBDdMn+8/W1Ysp0lI9y+tzcSh1M05yliKW7Ts4pTUt
 2LQVLys2qhXD5WzRZjZAFbBmbnbxm3YNR9b3dEwtTCbRYlXkNUFscYR
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

An INDICATION_REGISTER request takes up to 20 bytes since two more
optional fields were added to its description, up from 12. The maximum
size of a message the QMI server receives was left at 8.

qmi_handle_init() makes its receive buffer at least as large as a QRTR
control packet, which is 20 bytes, and the 7 byte QMI header has to fit
as well. That leaves 13 bytes, enough for three of the five optional
fields. A request with more of them is cut off, and as qmi_decode() does
not check that a whole field header is left before it reads one, it can
read a few bytes past the end of the buffer.

No modem is known to send more than three of the fields. But the server
does not check who sent a request, so any local process can send one with
all five through QRTR, without privileges. Philipp Weber tested this in
QEMU, with a simulated GSI, and got this report without the patch and
none with it [1]:

  BUG: KASAN: slab-out-of-bounds in qmi_decode+0x166/0x7f0
  Read of size 2

Set the maximum to the size of the largest request, as the comment above
it says. This only makes room for valid requests. It does not make
qmi_decode() safe against malformed messages.

Found by reading the code.

Fixes: 6ec7a9c2e8be ("net: ipa: extend the INDICATION_REGISTER request")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/20261229113745.322359-1-kernel@phwe.de/ [1]
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/ipa_qmi_msg.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi_msg.h b/drivers/net/ipa/ipa_qmi_msg.h
index 1924ac2df..d0fc73e3b 100644
--- a/drivers/net/ipa/ipa_qmi_msg.h
+++ b/drivers/net/ipa/ipa_qmi_msg.h
@@ -34,7 +34,7 @@
 #define IPA_QMI_DRIVER_INIT_COMPLETE_RSP_SZ	7	/* <- server handle */
 
 /* Maximum size of messages we expect the AP to receive (max of above) */
-#define IPA_QMI_SERVER_MAX_RCV_SZ		8
+#define IPA_QMI_SERVER_MAX_RCV_SZ		20
 #define IPA_QMI_CLIENT_MAX_RCV_SZ		25
 
 /* Request message for the IPA_QMI_INDICATION_REGISTER request */

-- 
2.43.0


