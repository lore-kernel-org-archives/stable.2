Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435536;
	b=3ocQkmZA54N6CNcz1V8JJzBa5rGbGvQGw8GmS92CZ6ZQdBJLbtPT8MmRKcSalRYkLzLN
	 SDhbw8EdmTSWmRnCLQlDkc5kLdplOpLGXG6+C8uozcq1qBHP3E+eglAYF8/r6pjAJdusS
	 SEDwLvUsSHlbkG3TuoHvpFkqKh5AH9aAomo/FhK2EcU9dmFT0wydjvGdvviYOb5wqyLtf
	 XFRYUXSRTAA0gWwHAVnGDpXv7D8XW3h89yEPmQcDmnlBi4Qj9PXIFF0Cou2J/OEegT4gA
	 o4WrAoSJPGaDDGgfc3P8+grOOg+WarstFRfbFQSz6I6rOjoPoR7tx6yIBVOtDSLZerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435536;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WkkpkkCaqaUbDhEWXjp1Kz307FYsQ96oGc/IkRcXjY=;
	b=mVySyN+vJLIDMvIWQoDQSCvXW6T95h9B+mOKtkZ8r2e8iJ9+QMbKEl289JEfrNwlVw13
	 2T16DQDVmvHAiQ4Fugst7SmHXJauDjGeKZiRdkGYw33y0D4vl3QRVxyVuirNVKg+WlBuP
	 IHMLqVmUaw88M4eUXjUifMMg5TTfsRNzrHykjT4UwG9E+rAAWR0ZFTOYAwZOnosGGY+if
	 vfglQz3KAkQzJpVT7EU6/ly0xvtM5g5MDaUhfga4oc4rh+OrZFrMa6FnvtrEclW7ugatd
	 gtRwGN36fsQudy1MmLOcTlOYYrCK/2zCDNpnLcOmw+oMmQ4D8qFFlzgJAerQngfGn6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oNjAsW0u;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB55606A32C;
	Wed, 16 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB55606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oNjAsW0u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797435533;
	bh=2WkkpkkCaqaUbDhEWXjp1Kz307FYsQ96oGc/IkRcXjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oNjAsW0uWHaRmtvMB4wOgaUSFdP53c7YNqOwYpT30+Ne70kKTss1F8a/vse9DxVpR
	 sY30xs8jGTUpPBWW8H6DA8YX2ut8kLszqshzEKzZJ7kEgCN/Guu+0NJ/Bvf7bFYfEC
	 xWNBEJopwpM67pKO0I137ma9wUFNPnbk8ijjRiZA=
Received: from localhost.localdomain ([240e:3bb:3015:5831:14db:2b02:6751:383d])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 9B2A20EE; Wed, 16 Dec 2026 23:38:50 +0800
X-QQ-mid: xmsmtpt1797435532tld544rj9
Message-ID: <tencent_F229D6802EA6AF9404D699B6C89795183E09@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+jhbOxmN8zLCRz4ENqAGrVQHpmIGS7pUnY+62lvvHHKVXJk86iK
	 x5Qb1zSq2vINl81Pu/9ogTngzzZlHoa44R5jnu3/UPyPaf1K22exjcWkPOplIRQSrwFPs6sXkdZk
	 MWyQ23vGuKcU2LOx6RMCR2bZlTibGFdFL7jfi2b74EHSthRec/vD9PEUQ3elzZJcnq+EKqDCOPvd
	 6C3wj6egtLt1fX4C/fAwj7jzI4mLpnkgrQYzpjPKccyE66hv6F564VXnaXxc2csHrk4RXDh4pyIt
	 qeskYBhrWxVAAVEePNldvnrgb4sEy89PPebTNEcDI1HwUPv9qwIlzeHH99w8WBpYTguvtyUUJmxk
	 mnmBYq+/br6juA1SBola97j+OxaMhmn33plorYEuZtVsi//xZ4070NLRwEu8decGKhEkuFqKJOyK
	 F0cJp9FqcBUEbH5yjCnv1V6H/Xk3AGFKYOmn7MhjBHILPX0kyFM7qxUR9WEuMbLkKznfCeFY6KaU
	 HbBr0+0tdTlj+EhP04HJwCVbbPM0SAc6PbbyRK7Y2Pg/qRDYoGeGar1l+33hQ23N0A46URYiQ0bf
	 sxOvL4ga4ea0tGfvN9tTzIthFs6b6LnGEmpU/gdzbj5W8k+Ol2OcZ5l6UpCTOWDkF0NgGsQW15qH
	 JkV7C3Rcy+XgBtYpF+UcqToSWLJ6N8Fy0o7F8wVNYQlt2aPA1b61tgTGJLGtEropkUy34Ogb6cr6
	 VKqK8XCdsPo/oVgeDJDeTZxJY2C27loPbeoeTl26MHIlvVa2w9GuG+DYaU+a+0ybMPIsw3puiLAm
	 SDcKpPsGFwfOKH7R/N1aH4o9yQAtOZSzE+qTGtFnynWbeu23LheIbm1ic/8SJhcMSLB1mUiAKjkS
	 O1b+fxkIlDlPGp0e6GhVVPBzLwNX/7TMO/RqFloHkHWgU+98vgsJCzLJPL3TfwIH0hlaR50++Bwj
	 22MhmZ3iZyolXvJvbgnytjQeKYVSHbrB2jNK+PxTpkiYBuGkLfRWWxqq8ybrA5zW/NDDBSoMayEZ
	 tG1L7VfS5vArEcNsCR/Pnp9n37+HwFRqRp3VTRb2bYQABBSxKdQrK/OKwIgF6YrqbjxiElNdnPBC
	 /OBKYLjLNSnKuK5iY=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [RESEND PATCH usb v5 2/2] usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check
Date: Wed, 16 Dec 2026 23:38:49 +0800
X-OQ-MSGID: <20261216153849.45009-2-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
References: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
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
- Resent Dec 16: the first submission (Dec 6) was broken in transit by
  my mail provider (duplicated mails, Message-IDs rewritten); no
  content change.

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

