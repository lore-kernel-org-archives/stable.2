Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350544;
	b=OZACBqhUObPylTKaVf27YjfHhRxkHH7x1/lfDc9kx5Ln13GOrsUPKkzGqztHp73GWtOf
	 FZlgAcILEFRzxEgP8NS2hb0ynR3taVqAurUkukTH/0O8UdTlMrW9yoI42mf/XLVL8odjO
	 CIEnO1o2E3gOrfgrJ72qQP0H1P5WVnMxape/uHlATtUtVKlcoJ42Gb9LS6k+w/RUmjVVu
	 dW6fgZxV2/J+7FZeJwdQr1m7ZopNe90ascDGUtweZ2COJipvFqzjfBe24FI8vseSKdeDY
	 VLKDEFb9XNzcWvYpbsHDxKgsRmJyc3hux59AJKEB2pud9OuWMLt32NIp0IQ2BygXLsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350544;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jGz+0sFkY1XqKjtrc6Z8fXvoOgFlEicLg1rZv/XvovA=;
	b=R85XsMRkmfo7tUS+O5dUG8HVBvW2IdUa/tvWun6ipXZP/vlJiHRaCK5Anz2/rioNC2YX
	 FaRMh8/co1Mwlo7RFMNPpNfBqaiBS0LlfjIkLM3O6rCvOwGLud8EBI1ed2ICKetzqHVMO
	 h3sSLgAaIR39E1FK0HyLjo7nio1D0h479ntbTMxWZ8DkChl8Lxnw4NRG8mH55lBqBMzCO
	 eS3gQcGpbhhiNlCnJfI5zGE5fJFT+sxsm+e6aZzrbmJ5sKLLZMLU1eTYPofjo71EuFGcY
	 kSw4hVHwnKXcKPQwjxnIYxK+ZoV4JtIRIdk24FMK2uW7Lszvn8f29jZQFEFvisS6WqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2OMLZfn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24531606A326;
	Tue, 15 Dec 2026 16:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2OMLZfn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797350544;
	b=Mv96jGEhSJd1gMqfsgDjJfiTuJrKTYsJrDAWftudv5xjlrGwoiJMfq2Vv98zGYvtPeWS
	 7ftgJ3nfKN3SM34iTo75Bm9Q2WEqXZye+c3+3M7ZJtsAYO5m9HWMdG4Ekz48bpWgrBQ6i
	 pIpvFoCwKNukDXYHloZLNaQpekuI+Cz52ySapK17wSUPzomYaaB3ugXcdHDU6WgIk1FhK
	 EWfnvFBhdk9hzUWnxOyxXnZxrCBY7x0w5pgAQ0u1hc4k7D01azYFn+BHbNcDOBLdlGF3H
	 e663FHhq8hrbvI86kqGtMYHFq1R1SDCUA6eQAOHJCj0EERdshTZQCuSDToZDHO0tEgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350544;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jGz+0sFkY1XqKjtrc6Z8fXvoOgFlEicLg1rZv/XvovA=;
	b=FgCgkdnxHX61VtatowirbAKZRC+4G1U7Rnn1wn6if3rbs8mbkoeuUk1lgmId0iHNgt7K
	 qooYSg05bczbEuMdWHknKV34OfwtnvFIylvwcfVlvFj4H5pI8ov5SbusmXsyyikwKj1/r
	 mmDiRV8slE5T5Q4JwTHLjFt9VrYK8ZtvbOc7Dx70aodk8l4qbwN1HlBXAZgZNEsBLzPEd
	 Q1dvxI5qJaBJFoKb3ZYR2f2zq0Pd2drVI3XS2Sbm/CnwXVYxSKyZ+JfhcRvAMYMCuGHIl
	 ys4NREoZKz/0PUVM/Yq1AJeOrd8GyOUcWCdtAoj49zgka/f/69tt+RjeuGQlnwDMiSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 671481F01565;
	Tue, 15 Dec 2026 16:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350543;
	bh=jGz+0sFkY1XqKjtrc6Z8fXvoOgFlEicLg1rZv/XvovA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I2OMLZfnnOr/ZVYiDc8DkOKdXB380fYaC2/DMXhSC1Ttf409B0YSEVl1D36fwvzW4
	 xEuSG+f6MhmES7pCGMddZI6O1rT9OJa01tN9o74QXuc9TbVC3yTqFaVeJnhBpRxnmN
	 XzJyr2sawvMA810Xop1Z2xXIQ4Uur82q+8ljsjP2pSC+R+HObfUVrY/q8OT86UGrTT
	 36UYA9q3c93WOz7WfaxPFK2Y0+2m4x0bmd2XG+wNa3KK15yGjVhlzjGCM5Pbs52w2Z
	 Ajbx0IaqF8tO8V0WDbMFYArZc3aceinFvzZoDEyTS1wr074Cj06ZirGnHSyHGKRScg
	 Nq3qbqrYsG/jQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0B7954253;
	Tue, 15 Dec 2026 16:02:22 +0000 (UTC)
From: Serafin Leschke via B4 Relay <devnull+serafin.leschke.hexagon.com@kernel.org>
Date: Tue, 15 Dec 2026 17:01:32 +0100
Subject: [PATCH wireless] wifi: iwlwifi: mvm: fall back to non-A-MSDU TSO
 when no subframe fits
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
Message-Id: <20261215-mvm-tso-zero-subframes-v1-1-4b472c8792f8@hexagon.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2QUTSUF/RTzE9kVXTCO7bRVL/
 92ox2GYWcigAqNDs5BiFpMyVHCbhrprHC5g6SuT3/rWeRc4z5lHK/yGFrbpnDRmGEff7vsQI3Y
 hUY0fiiSv3/hIT1HcYUanv6nZDd34/dK6fgC+rRlIhAAAAA==
X-Change-ID: 20261215-mvm-tso-zero-subframes-a269d5aae35f
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 Oliver Facklam <oliver.facklam@hexagon.com>, 
 Markus Staeuble <markus.staeuble@hexagon.com>, 
 Serafin Leschke <serafin.leschke@hexagon.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797350542; l=3992;
 i=serafin.leschke@hexagon.com; s=default; h=from:subject:message-id;
 bh=vt31vurqPrVUf/EagS/9Cc9bK3Xn3JnhP/DnF32giJw=;
 b=MvE8f8VcWCd7O5mjY8gslqXCF/7wg0S2Q6hL5KNyrg1OhSYHqMgyhmfuKvw7cb5CvN5CKLvPg
 EoNc1Mca7x/CHSSH4+vWCZz3ukSUg52JFauIahOWg70jQpBVQmxOXaR
X-Developer-Key: i=serafin.leschke@hexagon.com; a=ed25519;
 pk=VUhpFzaCzKoLmKI05mS/7hTnJQ1MvWRS12QCwPOpIxA=
X-Endpoint-Received: by B4 Relay for serafin.leschke@hexagon.com/default
 with auth_id=1891
X-Original-From: Serafin Leschke <serafin.leschke@hexagon.com>
Reply-To: serafin.leschke@hexagon.com
Content-Transfer-Encoding: 7bit

From: Serafin Leschke <serafin.leschke@hexagon.com>

iwl_mvm_tx_tso() computes how many TCP segments fit into one A-MSDU:

	num_subframes = (max_amsdu_len + pad) / (subf_len + pad);

and iwl_tx_tso_segment() then segments the skb with a gso_size of
num_subframes * mss.

mvmsta->max_amsdu_len is checked for zero at the top of
iwl_mvm_tx_tso() and read again in iwl_mvm_max_amsdu_size(). The TLC
notification handler updates mvmsta->amsdu_enabled and
mvmsta->max_amsdu_len without synchronisation against the TX path. If
the firmware disables A-MSDU between the two reads, max_amsdu_len is 0
and so is num_subframes.

skb_gso_segment() is then called with a gso_size of 0. On a 6.8-based
PREEMPT_RT kernel, skb_segment() never advanced and allocated segments
until it failed with -ENOMEM, stalling the whole system for 40 to 70
seconds with RCU stall reports.

Send plain MPDUs in that case, through the same path used for TIDs
without A-MSDU, as commit 92cee08dc4f0 ("wifi: iwlwifi: mld: fix TSO
segmentation explosion when AMSDU is disabled") does for the mld
driver.

Fixes: 08f7d8b69aaf ("iwlwifi: mvm: bring back mvm GSO code")
Cc: stable@vger.kernel.org
Reported-by: Oliver Facklam <oliver.facklam@hexagon.com>
Suggested-by: Markus Staeuble <markus.staeuble@hexagon.com>
Signed-off-by: Serafin Leschke <serafin.leschke@hexagon.com>
---
Seen on Jetson AGX Thor and Orin systems with Intel AX210 (firmware
86.fb5c9aeb.0) in station mode, running NVIDIA's 6.8.12-based
PREEMPT_RT kernel. With the rate-control debug log and a kprobe trace
enabled, one system froze 17 times in under four hours. Each freeze
followed a TLC notification that set the A-MSDU size to 0 (395 such
notifications that night). The trace shows iwl_mvm_max_amsdu_size()
returning 0, and about 2 us later on the same thread
iwl_mvm_tx_tso_segment() entered with num_subframes == 0. On 6.8 the
WARN_ON_ONCE() on the skb_gso_segment() result then fired with
-ENOMEM once the allocations failed; current trees return -ENOMEM
without a warning.

The double read is unchanged in current mvm, so wireless/main has the
same window.

Unlike the mld fix, no WARN_ON_ONCE() is added: in mvm a zero result
is reachable whenever the firmware disables A-MSDU while a TSO skb is
being prepared, so it does not indicate a driver bug.

Reading mvmsta->max_amsdu_len only once would close the race, but
would still rely on no non-zero limit ever being smaller than one
subframe. The check covers both cases and leaves
iwl_mvm_max_amsdu_size(), which rate control also calls, unchanged.

Testing: compile-tested on wireless/main (arm64, W=1). The same change
on the 6.8-based kernel has run on eight of our systems for one to seven
days without an RCU stall. Four of them had logged RCU stalls in the
weeks before. It has not been runtime-tested on wireless/main.

The analysis, the patch and this changelog were prepared with an AI
coding assistant (Claude) working from our traces and the driver
source; I reviewed the result and can answer for it.
---
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index d3c2fe830477..2f19d62d431f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -962,6 +962,10 @@ static int iwl_mvm_tx_tso(struct iwl_mvm *mvm, struct sk_buff *skb,
 	 */
 	num_subframes = (max_amsdu_len + pad) / (subf_len + pad);
 
+	/* Limit smaller than one subframe, send without A-MSDU */
+	if (!num_subframes)
+		return iwl_tx_tso_segment(skb, 1, netdev_flags, mpdus_skb);
+
 	if (sta->max_amsdu_subframes &&
 	    num_subframes > sta->max_amsdu_subframes)
 		num_subframes = sta->max_amsdu_subframes;

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261215-mvm-tso-zero-subframes-a269d5aae35f

Best regards,
--  
Serafin Leschke <serafin.leschke@hexagon.com>


