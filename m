Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887979;
	b=rj5/LhvhJn0S+DhxEG+Uk1OpZK/C5VRCz08Rx+RWJ67OeLFhYvHvGZ35/vy0ULLU7l8S
	 nJ9OcmMf0+p7LQfQV8/FwZ6R1Y9peR7P8wgyj4Qw3v/A0MbByqbzFGX3AaJeEWpZsV76v
	 mtycyzD2/XX7QCgjP2y+R2id4DusH/W34BKBFvLH3tI5enDlBwL/MtN7KJ1sQOrK+OLsP
	 7kxcQYwsmaLFDIiyRwI2QqmAE1FvqJIkg/vGFEVBGi7KMbBfPA+mCnLtz+D/C1P5L+ZTF
	 ZhVEcB9j5izN+Z8uU3/RS3ZEQTbNI2Z57gDTssrRt+PGsOWdLvmP/MATPwFdsM7AwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887979;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5PrKx41H4m5OFkEOcbcA2jsOzwYhIGZGaSPnZ7l+Hik=;
	b=3Muw1ZGt+vwMEmtsyoIhqttu0fKo099Zgqlrm8itOeznvhJvcvYpwm7T2Sn7EYZYsww4
	 dWVJvRAuu7QN75rGvaZE90AP88vUduBFVVVpcgqOV3j70JJdkBSuziCQ50ymjC47Ncs47
	 ye/J57uHbpPv728tvvStFMn9CYaYa1DX4Rm0Uwt0HbARGXTwSsN5tkoLKbw+kQG673brT
	 LkvxRouOGFUHTPAnGV8Ol8AbvgWcup4JLBlAhRvUEaizw/456nsfakEcOIYJN0p0Wt/jI
	 Cqs4uDV3lfUQMgRbluC7Z9w8NgHF7FtyODVZW7CgCdTBEWQdpZXgMU0JGNTsriZ0B8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b="rREz/X/a";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3DuDs2Jf;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F71606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=rREz/X/a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3DuDs2Jf
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 182C3EC02E3
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:06:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sat, 02 Jan 2027 06:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798887978; x=1798974378; bh=5PrKx41H4m5OFkEOcbcA2
	jsOzwYhIGZGaSPnZ7l+Hik=; b=rREz/X/ayGx9/CFyehOedyk+3PbbINcL1bUGG
	tFBBb9edh2kAyHXa8ZM2hOZzh6KnNFmduWaqKKYYkVxoHAgQ4e8TvVD0BZvEECLK
	hfBLwdxpJADII/zLMILquB7hixFlzok3w9hg2+uMkPOenl2HcrGIT+8uA4pIGCIT
	BYB1GOtLcM2faXsaaFOYYMgwzc5Btfh48qw9a+1tH5Jz6CXmRhGeOV/BkR2ANiUG
	rLatS7w/mPfQ4ul0V0Q9LA2rtvoQ4IBFmyGg93gjJMj/wlobXwkKQPD/UKXqik92
	s3b1rM7trrjs+Bw9+hYPznf/uaCvUa2FR3ov3ILC1FYRWL36g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798887978; x=1798974378; bh=5PrKx41H4m5OFkEOcbcA2jsOzwYhIGZGaSP
	nZ7l+Hik=; b=3DuDs2JfVFDigqnYmJj8DvfoUKgiWJ+TPbzhUtZ+//b3MPeQPh5
	mhg8mHPFIIjviOTktL7XtgJ8L+cv/vrImwWT4alW6UoBLwuBufMUZxyDh9f+R9Mz
	NePHZ0vXnMExWTeaisWBqdD6aSKADMk2N29ihFjo4i0CeyrIt+pDnyFV+/pJGQ9a
	M76wtfwHpAB+8d0C8rvrkOF4wFhXVk4XbA4+LESqzfYcCbp/gOUx6vnOTNJAcC/h
	d8Lun2A5Nh/MgL8oo6JSCcPPklhjQ0l+qRKCKR6/XTVHC8wx54DpZT5HsJVYhaur
	zaovYy9FOBNzzTUkWqy71qlegkThRScee/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798887978; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OK79dgJK74jFUSk+Pn80vTh/xdZT3aV/WwEAgp+aeylEfLZ
	InajsyIfVjNcQ3aD+x+qtdgkDuKmiXdw+n0jGcj+g5Uv9hMOb5yNhOUq6FpcErFC
	jXfTgM3uX7DXzuSUB2dNUxcK67xzfwzBRx/vuwrsyEFLgz8XFiYTeV4G2/j6qnZh
	R/5dcqt5PzTXz69tx5MFG6ZzuT3pqk9dpWa3CgxQqTZW8jZbgGjG7FOF2gYlo2J9
	hijmTC+v/6HLaTVg/AttQOaAEPtqmb4EnBLUCZbUk0lB2zAczJoL34PCdlxcqGxb
	TdsaxzNBFx8e7PrRqC3zQiYzFHwDfsoD2UqehwQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:rkjaP0dPVoK91JEqpGCK70eHavj7GMTBCji7ZxlCKMg=:RIChVURi+S58IQb7IRAnMbp+S95AeWV8kD5JClAk3wY=;
X-ME-Sender: <xms:Kdo4a4ludveZCp5ZntbRUErc2Ce5LZKe49MmEDaveT8Bq9gvNI1dTQ>
    <xme:Kdo4azqROTb29BiJRx4uM0oJmFh-y08k3hsReyk0bdNAy58NDiildsu5sHqVJyN3i
    DZfN9MTVUtnEUzq27p1ju7x9A6fWQBwX1dFzyF3drjTq2slx4McwWU>
X-ME-Received: <xmr:Kdo4ayArxsS71ssxNJfWvgjauVlaWygLdvqOHTzBSKUaXDKdcN-OA1yR5RZ4MurVGnB2h7Iz4Kz3QQLRCqJDJA>
X-ME-Proxy-Cause: dmFkZTGqt5zlphJnWHBgLoM4idXM6z7WMs/V14jPatDUsjGSsT6HeJwbwuAf21i9XywRKX
    vJ8fGNtCKtz5jRoVFXo8WjCw61BbA0LJ/LftIZsiucm0V3159gCC6nK+lW8uXZtRXgZuV/
    SKCJCiM5I3szCO/HhFqOEkGqGAv2EvRfBBCvqEVVE+bdBXi+ombF5OqfpbDsKAzJi2AopN
    g7f2omJq1oskq/tlvcGDR85DBUJbokUKVwFAA8QtWM5U//Udl7PrsdB5+EehWM2SDzfgWI
    uejj0VkSO2DWCBC5x4DjcM8kNNAYhmKR0URp9ycdVS2AQPv52p18g+IbHvtIVMcGv2QJri
    +OUgVOPeQv93/S5E8bSYwK309fEs/8/gTh0dnenprWPtIDWUs7BiazKoLCrCAteplB5kHl
    SZdSEBriSqsBdNN6+zMGVpRqOFbxo77ds678AM3WlMCYkzUjG85XYlvP5T4UTTLKGq33zC
    z6OKkoGT3BoYpiAnVu3hZNmBvh0ZAAsEPBpocM3n3hui769hzZeY1O1vRbwWNRYuLCC7sn
    /1vvLEz8Gv1EIxKV9RVTx4pPdPB+IASGl615Dm5sF+rIwmg6n0sgRnl9aWrAC50yAUaYaQ
    ZLbR0VD7M4SE+mTKUQkTJp4gNV6seipMwaeuyYzEwF3jhcliARQ2XuVEgidw
X-ME-Proxy: <xmx:Kdo4a-FZTYcCHPk0LDNnJAleyfNlPS94nDc2sC4dRdAp0yjy7wAx3g>
    <xmx:Kdo4a00Bplpzq-GReSuwE-xgn8JTlqPzxAcBVes9_MssQ3NtriafVg>
    <xmx:Kdo4a3ON1OE9k-O_e8QkJQ3Si8ZoZqJQiiCGc69UOuZ109TnXmXbfA>
    <xmx:Kdo4a8aZMgiUKVIujQcdNc5deVpcQwI9q3snyIc1V_7OO5-0S1WoZg>
    <xmx:Kto4a83XEV6jobkI3oPNhHVM9hmH4MBAa-xaukQQabzgfwWWO3D_A6DJ>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 06:06:16 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Sebastian Reichel <sre@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: Satya Benson <satya@benson.earth>,
	Anisse Astier <anisse@astier.eu>,
	stable@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v3] power: supply: macsmc-power: fix unit of charge counter
Date: Sat,  2 Jan 2027 12:05:43 +0100
Message-ID: <20270102110544.354762-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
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

This unit seems to be in mA*s and not uAh, as it should be in kernel
uapi.

This can be seen easily with a simple test:

    cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}

With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
battery capacity, and charge_counter reduces by "333170"; if it were
uAh, it would mean I have a ~16Ah battery, while the current charge_full
of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).

On a charge cycle of 10 minutes, I see capacity increasing by 10% and
"charge_counter" by "1591643"; and I get the same result: ~15.9Ah
battery as uAh, and ~4.4Ah as mA*s.

After this patch, the reported unit is now coherent with document kernel
uapi.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Cc: stable@vger.kernel.org
Signed-off-by: Anisse Astier <anisse@astier.eu>
Reviewed-by: Sven Peter <sven@kernel.org>
---
Thank you Sven for the review!

Changes since v2:
 - added Fixes + Cc stable
 - picked up reviewed-by
Changes since v1:
    - fixed typos in commit message
    - rewrite mA/s -> mA*s

 drivers/power/supply/macsmc-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..d97adc89c686 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -442,7 +442,7 @@ static int macsmc_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
 		ret = apple_smc_read_s64(power->smc, SMC_KEY(BAAC), &vs64);
-		val->intval = vs64;
+		val->intval = vs64 * 5 / 18; /* mA*s to uAh */
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = apple_smc_read_u16(power->smc, SMC_KEY(B0CT), &vu16);
-- 
2.98.0

