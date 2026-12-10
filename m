Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942263;
	b=0Ob278UpNG3U4Kt75PIyKrX+qEIoAEw0BQtDqjZgfkYBUxSME6ZdDSv9PrZBContjWyF
	 YZepqTt78AqIxHgmGVsdDNkW3S6RonpePg/0lP9Sq/gwOiYG6Mlvp5/meor1PyQ8a0h5J
	 pme6Htr8A4wrt9OHqDzMT1V3RzrnUyb4pGpgNKm402VytIM+3xd6e52TCCc6i2vSYNQOv
	 vHx/x4i/ClTKbF5/3y8KSvccxKUDQjzs5ZWEz7UGTfV6nWHLduqP4h5OvpsQ16iFhvfRb
	 T3jk8KO8cX4UhkF20apqGu+2dIBSjMgNBIKJAJvYX7Bddn9uRGKcmJyA05l+QqJ2Vpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
	b=ibo1xOLLwirtnIvNSKLYdx5t2j5J5Xan42UV123WJxnBPkhZ5ermZW8zGwgf3NcFoSL0
	 hk6MJqJOsmRT7X3hu8/XJs+lvAAhDr/4lKYrsZ36xFZbnt/A08ZFwcRn+cY+c8qYoCc6C
	 QkR0kmk1M9DAf7QLU//3j+kPuCsQrr4uKvMDbzLFLaRwi60zbjDf4Po1G+sa7kOzfcY8z
	 FifJ44ov54rXW18iRV62P63LYKeqlMomijSOdqLnPJNdRFRoc1sN3eOGvgMjh9UsdaWJg
	 35Ejsg44Tdyxw/p/QguLwBx1gJ0ChqC8pZXFLUsNS7vzkZDLkGtGzbry7YpOy8CMeBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703E6606A685
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703E6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso940585e9.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942262; x=1797547062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=nIQhWumjaQJ8WoksYjHNgPVt+vh7qIQQ0nSDYAWiHE9yyp8soQ+h6CsVgpsqpRN41E
         REtc2fOkt/bzjW9MDKwo5vWJYoPO/8k968ksLvxfwFKvcGuMNpO1EVZFjfcnMLyDxrRq
         toFswkGk/bUI6uYj8q3qlkH+uRUuSxxgod+TPzoF9gWJefGcU3TyPJYmWgdcu9DCz0qm
         zLoE21+zDZyUjytNZcMoVAvJIakiO3SFqYj5FOpQmnaqcmBb6ZCb8QPxP5dGlB/ljyuB
         GP04+pbtyB09NHpfKsw1sw+wB4iJLaoY4hFVSNe1Na8edqRH1+YdHJCYEhqTHYu6Umea
         pzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942262; x=1797547062;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=y2jqaODA0t55XpXQeEKezI180RsITaQDC+j5IDTfAJeFLAS0cjIfeU1ekZuNf+d/oh
         k9gKp4/TNpxSFOCoA+AWbqhVtZLDRhXDUU+4weVcoKG395P4m51fCZcyDlTyp24if749
         Bhsq7/1OIZI3xoo3uqEMxB/jMbfdYwGYX35DH4PZDXDLsVtteEO9Tyx6g9pnQn5cN5ay
         HP1LQRvDkFT6F6EpsD8XdxXsExMyOU3VEpXp2Oq5WM+Uc+sa6q6b8nKxNrPObzrSIbIQ
         zdLrJ41ukhKDUWnEqxXffnRVfRJbjITho1X5Z8YHNc7nNw0yR+O7AvTDhkbn0PlgcEAc
         K/Sg==
X-Forwarded-Encrypted: i=1; AL+hErGX3TcSGnREZHES0u2dNIh3CBZoJf/oDEb/GXOEGTHuilf0btlFp4KKzby+orsEpfT+0ocv+xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qjLWyBL8PhfjDE3ab3HikHDR94goFC59UD4+wzij3RgX3twie
	R0i5G23E2ciqA1N4lqMk4UGWne8yFQDPBV/DWLEXyIgmhxo4Uz7qcce1
X-Gm-Gg: AZFdTZf1VaCWqQmipUg50+8re0F6KrTDDiUwMGGfKFnTJecC3htZ//Z1zRipa/No5t3
	KHuwRbMzSHsrLvp+EbzK8/1YBH5ruwxn+8Mt0d22Y+rgXwYvHgaY73pcx3lhfx91TdVQ+3SX7dD
	siKPoPPgkS78XUrZPzWUy7NDHb9kLdan/7fbb1kdVnW6YigNupaHdpuCn1tzAjDCSPiLz9tuuPj
	xY+E4IlrBbs35/ncIjwg8Mms1AccmTm6rtSCvKmDUAiKOLziT4A01RB3wrvcp/UYT/IY8ESY0Lm
	VudF5p/vSWyUG1qLQ9FG3Dz5Oc18X8G2qrTqhM4AY7LEt6zETmny36HVkM4Ml63tZK5m+bkrUFS
	IFGh0ibgFo7VjJFwnLJvgPFhsDRmFy8mcsxCs47fUz/XisfMbwv3xxeo3EqIsXBBbTmCypipMFc
	Nd3GHedX8av0uvzMvsDuRN78JWbGnGxWWBo6quDtoZ/GPsy1yxAYR60kf4GZatabnosUwMrdpH0
	f8A5QAAhgr9WJ/9+4bpKTa74v4IcChGLuwRRgO9cufDpzRg1/xDNu+3DRtZW2eIo/RoGXl+FkL4
	gC0+radfu99DKvnDePAhzHQzOnZz3gHAjGZAtl0+SJhLxwWVu41leVveWZWlQy7Rnp7rJARzW9c
	6T+S3HAKyUHLm3iUFtPYSohUVhUY6Lot2VEObELTK9TA=
X-Received: by 2002:a05:600c:8590:b0:4bb:cc50:1ff7 with SMTP id 5b1f17b1804b1-4bc282a1f6emr8002405e9.2.1796942261734;
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1c6csm1190748f8f.14.2026.12.10.14.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>
Cc: Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] OPP: Don't let opp-level override the required OPP of the same domain
Date: Thu, 10 Dec 2026 22:37:15 +0000
Message-ID: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
required OPP during genpd attach"), a device with a single PM domain and
required-opps in its OPP table is its own required device. _set_opp() then
programs that PM domain twice: _set_required_opps() sets the level of the
required OPP and _set_opp_level() sets the opp-level of the device's own
OPP. Whichever runs last wins: the opp-level when scaling up, the required
OPP when scaling down.

Before that series, _link_required_opps() handled this case itself: with a
single genpd as required OPP it copied the required OPP's level into
opp->level and warned if the DT also had an opp-level, since both would
end up in dev_pm_domain_set_performance_state() for the same device. That
code went away in commit 0880d087c98a ("OPP: Drop redundant code in
_link_required_opps()"), and nothing replaced the "required OPP wins"
rule.

That became visible when the Qualcomm PCIe OPP tables got an opp-level that
holds the link generation (1-4), which pcie-qcom only uses as a lookup key
(sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
linux-next). After link training the GDSC of the controller is left at
performance state 1-4 instead of the RPMh corner from required-opps, so
the controller has no effective vote on CX.

Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
8 GT/s x2). CX only stayed at its corner because of other voters: with the
two USB controllers runtime suspended it dropped from NOM to SVS with the
NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
their required OPPs (256 and 128; the DT of that kernel asks for NOM at
16 GT/s on pcie6a) and CX stays at NOM with USB suspended.

Skip _set_opp_level() when the device is one of its own required devices,
as the required OPP already sets the performance state of that domain.
This restores the old behaviour without touching the DTs. Devices that
use opp-level without required-opps are not affected.

The problem was found, and this patch and changelog were written, with an
AI coding assistant (Claude, Anthropic) while debugging the CX corner on
that machine; the measurements above come from the device.

Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
Cc: stable@vger.kernel.org
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on X1E80100 (Microsoft Surface Pro 11) with a v7.3.8 based kernel
    plus this change (same code in _set_opp() as in opp/linux-next). Only
    build-tested on top of opp/linux-next (arm64 defconfig, W=1, no warnings).
    Not tested on sm8450, sm8550 or sm8650, which have the same kind of PCIe
    OPP tables.
    
    The other way out would be to drop opp-level from the PCIe tables and change
    the lookup in pcie-qcom; this patch keeps the existing DTs working. Konrad's
    RFC "Centralize the ownership of power rail votes for Qualcomm clocks"
    would drop required-opps from these tables in the long run; this is meant
    as a minimal fix for the current code and for stable.

 drivers/opp/core.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..da9ac18f4c36 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1196,6 +1196,28 @@ static int _set_opp_level(struct device *dev, struct dev_pm_opp *opp)
 	return ret;
 }
 
+/*
+ * With a single PM domain, genpd makes the device its own required device
+ * (see genpd_set_required_opp_dev()), so the performance state of that domain
+ * is set from the required OPP. The device's own opp-level must not be written
+ * to the same domain as well: whichever is set last wins.
+ */
+static bool _opp_is_required_dev(struct device *dev,
+				 struct opp_table *opp_table)
+{
+	int i;
+
+	if (!opp_table->required_devs)
+		return false;
+
+	for (i = 0; i < opp_table->required_opp_count; i++) {
+		if (opp_table->required_devs[i] == dev)
+			return true;
+	}
+
+	return false;
+}
+
 /* This is only called for PM domain for now */
 static int _set_required_opps(struct device *dev, struct opp_table *opp_table,
 			      struct dev_pm_opp *opp, bool up)
@@ -1332,9 +1354,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_opp_bw(opp_table, opp, dev);
 		if (ret) {
@@ -1379,9 +1403,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_required_opps(dev, opp_table, opp, false);
 		if (ret) {
-- 
2.43.0

