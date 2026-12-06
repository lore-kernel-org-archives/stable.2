Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543977;
	b=hiZ7e5pqvyGq4ttU5IV4RmfGYmW5517JK/71WjlO79XfWA4ld8BoxN9XyBH1u10UFRZR
	 oBNyEgmb+cMyD0kBwYdiyrDFFhO+O1i/TIvYCRQazq3ghgzY67XOz5CbmhSq/QgwE/YOn
	 m5UEhnu0QGipxFfcXwb/CdBjfquMCCZL9P/NhUlshlO+yoLrsQOiLGy0S8qHO0VlJRn8S
	 nheYA2lL2Nz5kkNh1m0Oddv8SnM5V//oWeHFWdYNf/FcCTWFCG7tgcHnOzs5kB5bpqPAE
	 3dfbOSr8760vri5cOkmYJzbnDt49L8CJz1f+kiIz22f26eaNvF1sReF6ADtkVuwIr3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543977;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Aera2QxTh6aLIt4URuMwdz6boOVnALv9NwtW3q0AtVo=;
	b=ElJ0Z0aufmH5Aq/jwFzMrq9xmFRuBrfvAHBtRnWOfN4l/HuQY2TwpaD0Kr2aCoM5JiFe
	 CsoL2t0S2u7zj+U+wVyWEDN7UM/ebYRJSASZb4OosbKMg+n+upeDLMhznA0AakE/J18y4
	 XMf9n2MUUkoVU+oDKq8en1HBwBU0pqK1pPCMdXR3qO55e95MxOj5Om9NfNbeTwFl+4TW3
	 JyY1/vy68t2FSU1g/wCQ6k2LkIpiXCK6gZxM7eIBdaTEL5N/cy5LjhIbHfeqMJBl81ogt
	 RkhUVxccI91wjda3asEOf9xSY98n/sBjLEmwL/Y9l4IzDOpXrDmaH6tN3mhCKlheuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=BaD7ug6w;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D868C606A330;
	Sun,  6 Dec 2026 07:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D868C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=BaD7ug6w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543966;
	bh=Aera2QxTh6aLIt4URuMwdz6boOVnALv9NwtW3q0AtVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BaD7ug6w4rZIWVcHhFxK/wKBMhRFXGcEDKPXmcKj2Oo4tiLaRT4ZdZqY4tssDvdXE
	 FGloHZiiye/EwI8S6406PdBnxJ1UI+UOizEw3g3XW1BEP7NjZSAbywv6qTSpYHnuah
	 LBv7bJipZZ2JFwGFYtLh46KNtt8pMz4yr/pPgtVA=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id ED781EA2; Sun, 06 Dec 2026 15:59:23 +0800
X-QQ-mid: xmsmtpt1796543963tds06zdks
Message-ID: <tencent_6161868206286ADA46C963FD662B63399605@qq.com>
X-QQ-XMAILINFO: N4zS2EeO0VckW38edxYTwipTH+dzFAvHdWTU/1WJbBEXXF7pcTSE5SZXyv3vyR
	 +vLNPximv0VnIstHRwVOLMs3Xvt4Whzc3OHOLk/8scx96cntt3jgb2fwJpxVnizvVbNqK5jer0IN
	 AGlR22dJ7qHIPj4JboM+KHTmUrioSU65zhYkuBtILfS8LOP1p0E6USWTy+knL+jecCtGg4dCyV9/
	 HwM/FbSw5XFGjiirtnTdkbnPfCXcWp2XfE/6wVfK/1g5Mvot1TbIV5Ya5Z376EK/qV9ogmMFfsiw
	 JIhvJvDoP1P5sF30IeGlwfrIsPVAodvwMKINkitE/Ay5PrcgewoIrYRKYjtY8L1BoiVb9ZDBMMAE
	 AivzYEbRRjcGR6Ib5qmd0eQXQCUsB1JdG3aUFp9uGxKtGJxAaSLnfZzPhTZxVC/+ejkQsxjMRkR6
	 60ZlqvAJY4fdTRnXG0NbzS2XiB4UiSFw9zSxaXDD8Fu8Lq7xe7RqWs0iTnhtj9AboNpRwm9a9VCI
	 +AE5H79a4Yj1STlUYfEirljFu42Dir84i/bivSf6bk1XzL5YEycG95oRaWlHN9kth4VDBmI7MUSy
	 nNzOOghYP2RnQcPRK3MfSTTCb0aGsswH5AbmDCysfZSI0YMlKq7BEF6PQPilnqj1LDYovO5QFUxg
	 KBDBMVbJIvwkWutqOLTNY8zXrXNmNLzzJDBtup0NAuAxMDrMvP+oVNi41+3XWvcIgOjjEsJ4zEed
	 GNowaoMStWNT+0zkSPzR6AyOxtpwOHNhdd5QfNO5AbrX/wviFCIuVjJeosvXOvYyoPjIwjqtH/8/
	 iNf6WzuP1Ez9EqZeCvF7dhXc8aepyAdw4QHB1W/xjEuMojb63d7O1iwMcsLld3hrLjYtpg4jN0m8
	 6+54z0e6qztsNhF5IYDGAbcbnR8CigJLYia6d/OvVkSbsm5dfEbreGFh8adKJweqwMLBCi82GJjo
	 nk3/FzWx9g41eYJFNl/5eEkX2rbphsfKm39z6Sdli6nV2Qcq+oK6RMC4vZb6IXCJWwXxwQQsjQlZ
	 abk7KMtuy1ovBZkZ1UntXnS2YuglnTNZYmOukYOoTZkibaQzlHcZDTEqmF40g=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 2/2] usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check
Date: Sun,  6 Dec 2026 15:59:23 +0800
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

