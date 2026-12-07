Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626386;
	b=2WonVIzPp5GOXoNyrmN///N34mb/TtCaSCIUC6PrSMr4904bcysUif6DkOfGa6YrllPA
	 Ci06V/rLY+7C6cgrUKXZEuYcDWFAi/8A9yFz8erO7viGfDsEHnIPkhT+Cyy8FfGfvEVRD
	 6Yd52CV12ntIv5MZP3dJwD7KXVT/TgjMszEF9InUsTAAUcw6v0zm3SGX6oDSHpj19A58N
	 qy63CCYuG3+ther2t+qMFOjsP+bnH9Stf/KSO2oknkwMi5hvomrp+O9oUiEdCn95muUIH
	 YELwqgMrRskUDz1IB2Myn6TLsdXbzLn+tAp8vhwTJAsrbJs7xZ1Ws8m3sYKY1VfipQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1B8p+OUsv31rBB0xIEM/3v9VXmhMehX+cIUT7WSIUJ4=;
	b=bZUwZA3QiDvEFGyI07ypXQoEektSJvfVjZim7jw61WlsleGftq+qsrQAr5pmP9HFgnDu
	 aOwq/rR7MGSeqWG7CBXjj5/09b9yfpSUXYMes173w2HcZsfLWsOVb9sGoNuYRuCL0S2Zy
	 XSHDAyTra41GV60ewea8vCm7FAF5Xx9b6FDFfpzwNILolO8AQ5XuLr7eSaAtPFhlxWNfe
	 Aoy92ntjRIP9Qqz+LVRB6FrJaYMAHjz+VSp9OqX+/5hcKuzxGH2YW4bnODRJ7VlTH+U4a
	 rjrX84t95wcPO5QwR3G/eQO3r0yB480dCnkczUIU+pDeMLdUxThk7X8ob8Le7yuqPzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7IL0kTZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97072606A33C;
	Mon,  7 Dec 2026 06:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7IL0kTZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626386;
	b=DK389cEOc9Aoj21Q2N+0/GAz3YhVEKCrfngFNs8NMxChxIqu2Dk1FZHuN5NxR2BOd4xv
	 LVTFGG1QOQqbRQ9wsswB5AzC3LOmoU32L6BSc2DfPWy/SYW2nPyoUGh671EvrksJSlejG
	 soKrEsOwPVS0NrgrWT9IatmKzlPxUD0j9VTdba2nN/4aUUEJphFYmHcQligk0jEsdi3R9
	 1XvI44qhBrSRBSNx2Z5OYyXry/rCJ6VwTG7VPmBZ4VKGhbcm+mhOs2XoRKza6PyAlQj/F
	 rCO3PDVeVJ0Kmwk0bV91lQjefCREdFsgz/AgRn2jEP22cxm/HrOT3F/sBdTWtI7tyLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626386;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1B8p+OUsv31rBB0xIEM/3v9VXmhMehX+cIUT7WSIUJ4=;
	b=V5/FPfBnjaEBt7j8E7A/quf4UuVQ3RTqqwKTTy1gzTrHDAnd39KYq9NwYCNLvtidtiMN
	 uBL7uMK4TIrnytxxozSz3AgSEI3JMCgd+4xjF+he1ORbzg7tbxcK9tZRjN+2is0bPxydD
	 KApBHGL9x6qna1dSguIZmObY1N4J53bSE8dGt3qcLdqRljJNs0xvpSOZaMyyi5YrdTzVk
	 WA2clJkTZqNxedkwBKthe+7XiT1HBdEx4Dn6u8XclYa140EwrOFgdntd58Owwm8+9PZcz
	 nHEv9gH75yN4qKg/u8Cune3R4t5ev+uhzn3iRkeEy5o0dxud2cCemLA7yUAh6gj5v1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41F1F1F00A11;
	Mon,  7 Dec 2026 06:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626386;
	bh=1B8p+OUsv31rBB0xIEM/3v9VXmhMehX+cIUT7WSIUJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=E7IL0kTZg7SyVTDD9/GBWCgtUEb6mXSFhvuYj+eOxX86KTDm5+Zk7ZHvE8LXNqYqQ
	 ccliQRQOLqEo3qMNGduYu9Xg41VoG0xFCCdEAeUode7aiRpqSNJ7G3FafObSWsS4jW
	 V9YiFmiVsWIf/jH0tEJzVxCJPWPGgLUibkDEFFDUhQR1N2jMGjtA2wsQcuoH1InypJ
	 GrM+V6cwcHQm0uGSbsRu5jtm4J5X8wkouwMcnBPaebsjiHEEEsrRb7VOvQ4C1BuFcT
	 vNEVQN3Pjkpd06ADfIemMXQ4nueRRVg20ujPgO42XyR+h1JZ/QXAIDbjaHwEreTKo2
	 6J6ppilAgnaHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C77A050B35;
	Mon,  7 Dec 2026 06:53:04 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v4 1/3] nfc: llcp: fix work and timer teardown order in
 local_cleanup()
Date: Mon, 07 Dec 2026 14:53:03 +0800
Message-ID: <20261207065302.474-2-luob87709@gmail.com>
In-Reply-To: <20261207065302.474-1-luob87709@gmail.com>
References: <20261207065302.474-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626382; l=3314;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=gRtQaGcJpzqnnpNvpLOaZ0MIujoIZwZxoGnPI4f7nhs=;
 b=Pl6NrfKiAqD/EMYCmoHc8Zak4vlQUoE5z1kPunsNqDqyu732u1jDtWVitqgnn/2CSnAiaUDt6
 bLGPwQEGtRoDcsAPn35MubvKNdm8r1xasxqV32tLXs8jEQBroJdas1o
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In net/nfc/llcp_core.c, the LLCP worker and timer dependency chains are:

  1. rx_work -> schedules tx_work -> arms link_timer ->
     schedules timeout_work
  2. sdreq_timer <-> sdreq_timeout_work (mutually re-arming when
     pending_sdreqs is non-empty)

However, local_cleanup() currently deletes link_timer before cancelling
tx_work, purges tx_queue before cancelling tx_work (which can put an
skb back via skb_queue_head() when !llcp_sock->remote_ready), and
cancels tx_work before cancelling rx_work.  Likewise, it calls
timer_delete_sync(&local->sdreq_timer) before cancelling
sdreq_timeout_work, which can re-arm sdreq_timer via mod_timer().

As a result, an in-flight rx_work can re-queue tx_work after
cancel_work_sync(&local->tx_work), tx_work can re-arm link_timer after
timer_delete_sync(&local->link_timer) or leave a re-queued skb in
tx_queue, and sdreq_timeout_work can re-arm sdreq_timer after
timer_delete_sync(&local->sdreq_timer), leaving active works, timers,
or leaked skbs on struct nfc_llcp_local when local_release_work() frees
it.

Tear down the work items and timers in producer-to-consumer order using
disable_work_sync() and timer_shutdown_sync(), which permanently
prevent re-queuing and re-arming once local_cleanup() begins, and purge
tx_queue after tx_work is disabled.

Regression-tested in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS,
DEBUG_OBJECTS_WORK) across 200 nfcsim module load/unload cycles with
active LLCP links and against tools/testing/selftests/nci/nci_dev
(8/8 passed).

Fixes: d646960f7986 ("NFC: Initial LLCP support")
Fixes: 40213fa8513c ("NFC: llcp: Add cleanup support for unreplied SNL requests")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v4:
- Resend with 8bit transfer encoding; v3 failed to apply because
  quoted-printable mangled '==' into '='. No code changes from v3.

Changes in v3:
- Fix first Fixes tag to d646960f7986 ("NFC: Initial LLCP support").
- Normalize From:/Signed-off-by: author metadata.

Changes in v2:
- Resend cleanly via b4 web relay and include all three NFC teardown
  fixes as a threaded series.

 net/nfc/llcp_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817..32530a2 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -173,15 +173,15 @@ static struct nfc_llcp_local *nfc_llcp_local_get(struct nfc_llcp_local *local)
 static void local_cleanup(struct nfc_llcp_local *local)
 {
 	nfc_llcp_socket_release(local, false, ENXIO);
-	timer_delete_sync(&local->link_timer);
+	disable_work_sync(&local->rx_work);
+	disable_work_sync(&local->tx_work);
 	skb_queue_purge(&local->tx_queue);
-	cancel_work_sync(&local->tx_work);
-	cancel_work_sync(&local->rx_work);
-	cancel_work_sync(&local->timeout_work);
+	timer_shutdown_sync(&local->link_timer);
+	disable_work_sync(&local->timeout_work);
 	kfree_skb(local->rx_pending);
 	local->rx_pending = NULL;
-	timer_delete_sync(&local->sdreq_timer);
-	cancel_work_sync(&local->sdreq_timeout_work);
+	timer_shutdown_sync(&local->sdreq_timer);
+	disable_work_sync(&local->sdreq_timeout_work);
 	nfc_llcp_free_sdp_tlv_list(&local->pending_sdreqs);
 }
 
-- 
2.43.0



