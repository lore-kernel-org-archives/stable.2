Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549065;
	b=xejPec64ysyI0INduDq6sKwbyHzdbWFNghTUhVxUlTfEPyLl2Tmqhrjma3j0VJgM16eY
	 YnYrodAeFVYqjz3Xa9hroj0HEMMcdQ0hKCMDAtLFRgDoCwZqXnwxE2tC91IMZMQwT9fpc
	 6duZmFKLkeJHgO1N32r0l2DBvNU5nLusa4Si9dQpvs0w+FMChQC0ZXoLn1oNLj9UKuaNm
	 y1yjV8dM/x0L1XCdUPEVBsYecwcnSa/rjcLY4IitAz5aTWjBrY99nFbm0zi9LcV05vgu7
	 ybJdCAWuu0EyG532mzuGBypQ1OCBMcxGQtjtHhWcgXKPC2Ur0diPIhDlt0r/f2nEsCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ni4eByFzcrVlBUfRQ9U6vnoHbDcAIqzdiRG4yifLynk=;
	b=qTX0b/JeELwDstRGHKme5Km8Syz9tIpededwF+D3cdRgu2qubmu2GyFGwNGomSsD5pbe
	 65yKwu9PwF3pGbjrDmQLTL8UCm8rQjqSAMHXYLi7X5LXXQUNjGc6dLtb896exHUJSOTyt
	 rwUKmT6mHLIZCW+Ol4WXG4LibqK7+FKGIP3UgNBwWcZAAh0wbcr/k5YajZboj0f3dE6hC
	 1Dw0x7+qqLeKk87Mcr0nqIYaRktG2ZPEaPkc+zBsTZorMN6Bq5dil2KvnKESYksXEPKqJ
	 LX5OjRzqgIZfDXP3XWmM1jnDDd6oNT5lyzcEPc+qA57YH1SA3hY4jTo7B3bCwkZKCZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ay/wkhf9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF969606A31F;
	Tue, 29 Dec 2026 12:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay/wkhf9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549065;
	b=0w82HPI5dPX5CB3gyjNOXel0itMxQOl45vp1CH/+8nigku5lcTxkhZ6IH8RLU4O3Xi/c
	 29H7bNBvCogp+37+V/E1gXHY1JEfSZvtb7OCzBgfnpgnxaMNhUzEn16gD69f3jMfrayx7
	 650rJkEZjGppbpFu25SIsggFCAZjcaPOycFQ6wTiwx5bQmD9AJ6Gf64ZdxDKtfcylzZt9
	 0j6CB9CpXfKFOrhwd8P7v4iCp1YSQCLEBgSneJT5LpgMs3TXY9n07v6q7aAWjxNDD92+M
	 qpEdvH3FmJ4h/ifuvFEIXzjAF92mWWE1sOAHTGB2auTjbSvQld0any5XjqAwwdgGT3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ni4eByFzcrVlBUfRQ9U6vnoHbDcAIqzdiRG4yifLynk=;
	b=aQoJVeoFGfmovI5RcExBa4368diDQph/w7JI39j/1U3AE4zo/hTsr//rxFzoGuhuLyE+
	 isV6FI1kJpXrEt0HfHjWKsbrJBZMvsEJoXwQQQNyEKiaG5LwpFCryZwyv2dZtmVLLtgPW
	 aDkpTy6RSw7PgP0nLmW70KiTizk8uFF6yD5+S7efAVbSvHJWYkD/hAPz3V9BpTKLRcr7a
	 wUfIGNgz4PD9fTqok12RhodXwKtlNJbHxhwADa80Ab6iQQ7FhEWPSeP4aGVDQNam8p6s0
	 zceaUncYLv8rPazD7FMYjPU6KgHgQkyIrFB+Dtn9Drhsb90QcRsddhD3ils0Oyqx5fA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8B81F000DB;
	Tue, 29 Dec 2026 12:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549065;
	bh=Ni4eByFzcrVlBUfRQ9U6vnoHbDcAIqzdiRG4yifLynk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ay/wkhf9J7uxIz5ciSNxCm9vDxShniq/2qB9PKcDtcjFDtLQu3MNhby7wZw0WXU9k
	 2DXJaEKqPZVT2aVHHCHkn2ey9WBHRlOnYzoIID56pyWd0GjOvrLBE1k+dbQbtjuCIT
	 2ECX+gymOwZyzcwuYlTbHuFMXnYKgt1TKflVQlDwWu8O6WDQgLy4XGW+sQ2rm49NtK
	 hgmPxT1HCc18THTzlmJdeIECebNke1ATDEMVbaYy7gfZZ+OlrGLPWfXpWdlLeVBygH
	 VWjYQrxfhhfJcAVIv4HtWtOwSAB+u5vBQLRtcBYkLpMtHywT+MgroJOVmgdz9KILvn
	 Akyhs+OB4RnwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EEE25865C;
	Tue, 29 Dec 2026 12:57:44 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:57:39 +0200
Subject: [PATCH] wifi: iwlwifi: mld: check the IE sizes before building the
 sched scan probe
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
Message-Id: <20261229-p-19-v1-1-34a1a1aad155@akamai.com>
X-B4-Tracking: v=1; b=H4sIAEKuM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQ0tds+Sk1OTEZBMzc4MUJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAEHtcJxoAAAA
X-Change-ID: 20261228-p-19-6cbecac4670d
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>, 
 Yedidya Benshimol <yedidya.ben.shimol@intel.com>, 
 Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>, 
 Avraham Stern <avraham.stern@intel.com>, 
 Daniel Gabay <daniel.gabay@intel.com>
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>, 
 linux-wireless@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549058; l=2311;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=f4jRbe4MGX6O1oELIUniQmmd5dPf5L6cWu2gEELu1Y0=;
 b=as0PQIQP+IuZCYxPg1eAJcsIr1N5MWtMYAPJbua04a+Oa2CARWFmQkqWxxE8I954/xTN1aNIj
 FFz4adKaLIeBVe1PRJbaUri3YuQfr+QP7D96hi099xW+yJTXt7EXrHX
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

iwl_mld_sched_scan_start() builds the probe request template with
iwl_mld_scan_build_probe_req(), which copies the scan IEs into the
fixed size params.preq.buf on the stack, and only afterwards checks
with iwl_mld_scan_fits() that they fit. The IEs passed in by mac80211
include its own elements on top of the user supplied ones, which are
only limited to max_sched_scan_ie_len, so they can be larger than the
template and the copy then overflows preq.buf before -ENOBUFS is
returned.

Commit 4f155d262b31 ("wifi: iwlwifi: mvm: fix sched scan IE sizing")
fixed the same ordering in the mvm op-mode, but not in mld, which
has had it since it was added. The regular scan path in mld already
does the check first.

Build the probe request only after iwl_mld_scan_fits() has passed.
This also covers the net-detect configuration, which uses the same
function.

Found with an AI-assisted code review (Claude Code).
Compile-tested only (x86_64); not tested on hardware driven by iwlmld.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/scan.c b/drivers/net/wireless/intel/iwlwifi/mld/scan.c
index 929a0bacfb8a..d0dd0621529d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/scan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/scan.c
@@ -1763,8 +1763,6 @@ int iwl_mld_sched_scan_start(struct iwl_mld *mld,
 	if (ret)
 		return ret;
 
-	iwl_mld_scan_build_probe_req(mld, vif, ies, &params);
-
 	ret = iwl_mld_sched_scan_handle_non_psc_channels(&params,
 							 &non_psc_included);
 	if (ret)
@@ -1775,6 +1773,8 @@ int iwl_mld_sched_scan_start(struct iwl_mld *mld,
 		goto out;
 	}
 
+	iwl_mld_scan_build_probe_req(mld, vif, ies, &params);
+
 	uid = iwl_mld_scan_build_cmd(mld, vif, &params, type,
 				     scan_iter_data.global_low_latency);
 	if (uid < 0) {

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-19-6cbecac4670d

Best regards,
--  
Shahak Morag <smorag@akamai.com>


