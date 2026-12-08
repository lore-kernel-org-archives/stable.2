Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730632;
	b=KTmgpbPMEjfkraPjl/O2TpD0TPFjcxvMmHpbLqdqKxrgWCFBSgkD8bh5j0rhuGLZm69g
	 mt0UEW5/Sg1gA5/3pMlsv/KQd4fMNfmiQSvnDgWKakIQuHlKI4esPys8soktakioCzTA4
	 yk8RKODDxO7DPEGJ0W9QeXBI88s0H3EOuGWdRnQBgriFGiElM1FV7BwB152MAi0OX26Ji
	 st9pmGRC+lMD5KtoUk1CVBoolEFjDzKVX4p8+tfzxVn53ovlqTsgbh7Jpcc0ixpPXEf43
	 q3eHDqQe3VMeaazvI/nOV9zpCdUz2d+up2Qp6a3dedlm+Azxj5Cokb9bE4Q5gYpeQ9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730632;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=upikKtqIGgBrdr+hqJ5vmH52Dxj8jLxDZe8FFJjKBGI=;
	b=SU6/U9NGtY7LhF1v/mGPBY8qns4KK6fYjc8nypdg+bqpI/DBdCUSpQYaSZJO6Vnd/g4W
	 FMus4TBeco5Evro6bzGRqMDLGNIP1AxAiV5YXr4A298CDIf9JyTS97gTk9Pgq+CBA7+LJ
	 nWfmKvyHjnOVEG1SJVkq1mUlG08eRHE9kqAz+5NzD3ME4HsZNM5TgA200uIIBZy+DmgWi
	 cfWRzqI07RoNABQrTcoshQ7Ll3QnG9itCY6I8808lV6O5QXrq6qh1b0+1tur5Jy/emwJF
	 Ujgx5Kj/nqbEzIZOdN0eTY7EGmt5f68fB+X87GoP+jQXEpW5pF+mB8H0IL+CnwCZNtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPFveAfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E595F606A336;
	Tue,  8 Dec 2026 11:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPFveAfV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796730631;
	b=Nq7Y0h9mdmSdFSUx068D5jGJzPyN3U9VFafJs+sXuxD2ShC1Q7GiAzylFArZ9Twx1MLm
	 gO46nHNId/jthagMxjYnPy1qeKnF1zBVmNgPYsruV+3zZ73A4QggfogxWPg5YGSxxYnbR
	 p8GFmrk7+f9mttIPkKd2gr5FUH1gBtuQK1KtlKnshYmP1dpUXELtGqYylpV6IGYQQd0ek
	 VpR0GOndKL8kUoiC6YnOdKucG6CzsDxmh8wHYrmnSP6RgchAsjSMRwXNua5tiF/y7IIwj
	 k48EgKS0H+ctgGX05L01/Zwj+/61jkLMlxEFuZojbONBlOvRLK3NR62fdxTo0Xv2swg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730631;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=upikKtqIGgBrdr+hqJ5vmH52Dxj8jLxDZe8FFJjKBGI=;
	b=Uq5WXZ+kG2ndpiS+1ZS9MuKCbOAIhG7UCfZA3V90FBwTm7tVSF48IGVSEItay90Pe7g+
	 tE084gCGAYQ6xUO/XlRl9e/9ByIbtCPDkXbFCMHi5ZI1SYsRcsdkSd0hg3cXJbGNqgG+2
	 /81QATE0dqEjU3Ee4rDXcV3v55vlBN7GzANuD7aExFpjMfEkV/OrSIEV4OFL/FeQy2o63
	 f62afZIJ87KJw5RB1dLsrOe8mlHzncgYmGDK6HfWGQx2tNWSjtcxkIT+FdvKeezKGKB1R
	 jTB0KXJiDAhA696v8jMJEd0pk8g52jt5DIKYgVA/3l6N0/mZMpJl2hFPVikLrhTM0IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247001F0092B;
	Tue,  8 Dec 2026 11:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730631;
	bh=upikKtqIGgBrdr+hqJ5vmH52Dxj8jLxDZe8FFJjKBGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OPFveAfV0SBzkiRD2wv7igFIkVWTG1LKJuubsvSPzE53gWRpWN1vANHRwaji4ytLI
	 Bpi7phooY1ZJp58RWVGNYMWaMS8hFUeAHAt0S1dADB/IPYBm3NHKzfmX3ornilXNjb
	 ZtBzEEbgf/uOQEPCV5Lid1/7eg+q+FaJNvmGNv61Ce5E8CBTaXub6juuVSQTSQOIWB
	 Huaxs18hbYgo2XEmoUrzQUOCmylg26cOyx4eCmkwN5wl0nejqDKkwKsEqeKA9A9Zot
	 zU+oR9PG0nMnb/QBYSOdYjEsLVg8tOWozOFjRHCU6SLn9N50lMaV9ZZoPSRtYDC2Zh
	 E7OV3CczHANjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FCF7512E3;
	Tue,  8 Dec 2026 11:50:30 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 12:50:28 +0100
Subject: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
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
Message-Id: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Selvaraj <foss@joelselvaraj.com>, 
 Vinod Koul <vkoul@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 Amit Pundir <amit.pundir@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Casey Tunturi <casey@samaritansolutions.net>, 
 Alexander Martinz <amartinz@shiftphones.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2341; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=hdDFO5j7B1y6rg/r4OyOV0gMXwcfz+eVizpB+yWs/Gw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrF+8EErDU1Tmj8Hq0nOb88RBnta584ltLrOaWy
 TPBEkEgKHaJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxfvBAAKCRBgAj/E00kg
 cshqD/98T+cJyzh0yXxOI6MDsGjWqieJPzP/Y04ZPVLluWE/FGs7kShMZyiTbJsgVMixmY17DY5
 gZee+qXIth+BBBarMnxoyRbXBB2Tjhen8JX+mvyGa2yg22LOGPhU2noKhXLRDEY73OIej9G4bUk
 YQj5mEqqutSU1rys0QBkbnESwOo511YdnupZ3ij62QEmyCMjpf5/aAGdOIw3p+YZ0Hw4w6smvyk
 6SvDL9VHp3UsSgvIFlxd/6WfK3mn2HclhG21UkLIXBhPOEduQYUZlOMghDgVBPDMpi8s6bKKwFn
 CakND4Zph6cYdCRP5rvwPkAi3t2KGJRI46IXSkQ0qx68HRDxEnbnVwmDkJWHBIiQc2S0ZpAITxu
 2RdrS/+ucQu3adoRK50YNFz4yaTpFpFqbrlBoYnb6YDzMyLGD7rMqxM8dBiTc4Z+/K4lc8rRbM2
 cABecCpK1xVfYmL05g+lt6ABtAVHkNF4O0kcFnFnal3sCU2psn40zT0EQLqQDTUi+89j2wK+2o1
 mKIbM2UbHE/P2MxVbU4sX31tbDLu9P5kkqgZ2ETMohFp+yiPu4sowTfl+iyoSb8hvAuLUhxGC5D
 Qo1d/k52nTI4In0/umRG504jAt1YKo48SE5MDhX7ZPLc3sRPwXCz5qtRAun5qvgF1rPq2UB8hKh
 6LESTpGVBjxfyaQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
battery definitions configure the PMI8998 fuel gauge cutoff voltage to
3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
program cutoff thresholds from simple-battery to prematurely report 0%
capacity and trigger low-battery shutdown well before the cell is
drained.

Update voltage-min-design-microvolt to 3300000 uV on both boards same as
vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
here.

Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts   | 2 +-
 arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
index a000c75494f1c..9e811a4226905 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
@@ -6,17 +6,17 @@
 
 / {
 	model = "Google Pixel 3";
 	compatible = "google,blueline", "qcom,sdm845";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <2970000>;
-	voltage-min-design-microvolt = <3600000>;
+	voltage-min-design-microvolt = <3300000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
 &framebuffer0 {
 	width = <1080>;
 	height = <2160>;
 	stride = <(1080 * 4)>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 2a81ca1d00b1b..5a18290c7787e 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -6,17 +6,17 @@
 
 / {
 	model = "Google Pixel 3 XL";
 	compatible = "google,crosshatch", "qcom,sdm845";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3480000>;
-	voltage-min-design-microvolt = <3600000>;
+	voltage-min-design-microvolt = <3300000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
 &dispcc {
 	/* Disable for now so simple-framebuffer continues working */
 	status = "disabled";
 };
 

-- 
2.55.0


