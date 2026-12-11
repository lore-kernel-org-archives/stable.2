Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978649;
	b=KlqjwRqPYnORyVM5l1aGO7UKAGRZUsEbU3zeuDczT3jtDe4tbGETbSTTkuas2LiY/8Hw
	 eOXXLsUZWPBCF3RyBhV017EGl3eBAtTRo42ebyc0R66qoFv7EvlptRsokD18LUmoSjk/W
	 xj8AaNe41X8R0DbRkVml8k1ee9wsiHTpQHAqZD5SuaPeOXIejRWprJpzqn0ujwaErsQGi
	 ZqsapVtT6hUe85W5u/i6eJfmnE33XPGDhcd7+UyckKM6MSiLKYnY2B+NWDQ6BxBG3cDev
	 itl7AUoQfpeHJmnd6MfhRcnJhqLV4K+XDppUdqZaGeSNTrAsTZ5bYAFHnZbYRgG+q5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978649;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=V78umXki/QIY1nt/bm5YybExnRF+0cKUKq7WzsykL08=;
	b=W6eS7VALVqgTajnoibvzE6WnENGUIXc9vreKer5F7POFxkhmZfF9fNs+qtYy8i/jr3p7
	 ESppuvn/aG4zKRRDam/MfXBXi36gHPguqz8KV4mPedNh1SP9ZNJ7Z3YIEU0/XF9HoDAvY
	 9EqRlQ6OmukJ4VDadYVFx8L6Y5v3KCtnHqDUC1DQaU9SiVsxeQtnbzPV/rLtROwx3ZQAG
	 u/IEK2WsyWxP8b+aIKcgSC1AGrOmJc4GwrWoFSnRTBeaDsuRX9rWZXD9ekebkAQI28M2U
	 3Rj2oJnbE2IN7Z9mnr8Y0Ot/wtfloXLneLfqszYl9IrCYAiAXXAExAtmvQ/tdZnqoRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0liqhPQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4F7606A692;
	Fri, 11 Dec 2026 08:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0liqhPQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978648;
	b=tOg22kNtqcK+5iDuQ9yDQ0FoWtFewhj1gt5KG/Plkixy64CmkYL02uei0IpIoXkPVvJd
	 RZtOEvAGNTuLBmQTPFTxKyKGqdo95d+AXAINuOPwArPyoZSUuOiJQa0VxgUeGAOPo0CRN
	 zbv02ac8k7Xue/S7e832tAHEYNpPCDn3REatodnfmKfmr4IQVzhHx+dV7yRSIcTbHHIFZ
	 Ht8I5oh1EYNgL51eCrKliZv+/xw20NGY6fGgaV+RfBNEC8vB0kMURexP+5Cu6/M+BjEhf
	 1rfOk+gulvND8z2UVCvjJraLwh6wA6vz705etIWaCH+oXY6aIPl6KAfIMN7M8+VJRzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978648;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V78umXki/QIY1nt/bm5YybExnRF+0cKUKq7WzsykL08=;
	b=3jeYUqHuiofZ8lPCUeIK+3nPhlgKV57Ni4t4RxPw2u/dRQW7Qx2qZofG8YzZdP8m880s
	 ZU2CaViD8r4Gf7gzoTRTAQLNP1qa4S0oi5S7v8SIC1YDIf8A3PDlaxZ+tftb6AC0RBJ1j
	 CTAeNNIEPK9PPDu5H+QAmi6BG+5VBJGZyuBccjx3uGZV2QOhj2CbnIPVKxXkZ3+c1jbsL
	 D/vdLwX4t/zwrarlmKLCOlNbwwxbypTbDafs6zwzicHzllFuH4Xs1b/ErpebhYe+1oKvL
	 U6o5EmPOv5bxYPo5c4o98IF4GRho7jDoYVf1JyDBlKhBd3w/F80JcBPhR/N4dkGQ8zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39EDC1F0093B;
	Fri, 11 Dec 2026 08:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978648;
	bh=V78umXki/QIY1nt/bm5YybExnRF+0cKUKq7WzsykL08=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=W0liqhPQVFKRcLk1CeVUs1CKGMyIpIvmwZ1HBTgcJtLkF1GBi62JdzVodv69bAahy
	 et4cBHoJ+BIjkvRy41mOekmkd3p2qHcslaVGBOvJV+B1urwFg5NUhU0YFPpvtFrOa8
	 vpO8xWHvDkAwjlXF4O0A4BrB26M0Lrka0NhUhxp0hyF/mprVeBNFlwOxKD6RKsn5WS
	 Tgk7FEs0q0iITNzNDncDBeDYcl3vRP6WJ8ayWoeJvXz1EccAp7IeFvDzMWxkU5Ynkq
	 Z4/lEQrZTw73bxDeKjjBsyPUSS6GmLawJ7YlD5M+jjOv2V+bNm1AN1huPXR5l4cT03
	 LH2Vmxb5QCwPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE7B2526FE;
	Fri, 11 Dec 2026 08:44:07 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 08:37:28 +0000
Subject: [PATCH 6.1.y] wifi: iwlwifi: mvm: validate sta_id in BA window
 status notif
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
Message-Id: <20261211-iwlwifi-61-v1-1-5b8aac2490fd@certik.com>
X-B4-Tracking: v=1; b=H4sIAEe2G2sC/0WNzQ6CMBCEX4Xs2SJbYg++ivHQn62sIcV0QTSEd
 7fVg8f5MvPNBkKZSeDcbJDpycJTKgEPDfjBphspDiWD7rRBjah4HVeOrAwq7G3oeh1O0Roog0e
 myK+v7AKmxfYN1x+Wxd3Jz1VUi84KKZdt8kNFQinM0zSqyo//A9j3D64rXk6gAAAA
X-Change-ID: 20261211-iwlwifi-61-13ad032d5fa6
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>, 
 Miri Korenblit <miriam.rachel.korenblit@intel.com>, 
 linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978247; l=2260;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Uu+Y03gpWPBtcjaOoTZRPLguEkq35Xkl3r46bIdzquc=;
 b=JG/FIm+wLebrjGu8iQ8fXzD9Ku9/U/kqKzPDL+dXmhwy/zz8Neag4UD9c2KB+IOjxNQ9F7GVK
 jfZhqBRtyAkAIk9O9P/Jyk7186oG4GlopNwcQ3l3vWajiAivEROxr9K
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

commit 6aa77efaea9efea92e3090c35ad348fd759a3cf3 upstream.
BA_WINDOW_STATUS_NOTIFICATION_ID extracts a 5-bit sta_id from the
firmware notification and uses it to index fw_id_to_mac_id[] without
bounds checking. Validate sta_id before array access to prevent
out-of-bounds indexing.

Assisted-by: GitHubCopilot:gpt-5.3-codex
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260714141909.2e97f337f3cb.Ic3f0f404082ccdea13809a3c0b70e0f5417e1037@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
[ adapted to 6.1.y: use IWL_ERR_LIMIT without IWL_FW_CHECK ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y has no IWL_FW_CHECK(), so the bound check logs with
IWL_ERR_LIMIT() and skips the entry, the same effect upstream has
without the firmware-error hook.

Tested on v6.1.194: x86_64 allmodconfig W=1 build, base vs patched,
no new warnings; the patched kernel boots under QEMU/KVM and loads
iwlwifi. There is no Intel Wi-Fi hardware in the guest, so the BA
window status path was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index eee98cebbb46..cccbb6396218 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -1057,6 +1057,12 @@ void iwl_mvm_window_status_notif(struct iwl_mvm *mvm,
 		/* get the station */
 		sta_id = (ratid & BA_WINDOW_STATUS_STA_ID_MSK)
 			 >> BA_WINDOW_STATUS_STA_ID_POS;
+		if (unlikely(sta_id >= mvm->fw->ucode_capa.num_stations)) {
+			IWL_ERR_LIMIT(mvm,
+				      "Invalid sta id (%d) in BA window status notification\n",
+				      sta_id);
+			continue;
+		}
 		sta = rcu_dereference(mvm->fw_id_to_mac_id[sta_id]);
 		if (IS_ERR_OR_NULL(sta))
 			continue;

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-iwlwifi-61-13ad032d5fa6

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


