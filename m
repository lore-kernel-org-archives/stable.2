Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121395;
	b=WkbwAe1iiJqnDy4ltWvoF63e5H4uM+YnGtFr6g3BRnM5E52Xfrck+hEPV3wdblr51crZ
	 epQ92+l7ODhwuF7G97/fb9sPMApiR2sGiZLobdfKXUay5gY0bi3wlDqO4yzlC3wQ2TylB
	 XY9VRNp8jrAuHTU2MBsykX/KiR9LHwxkrFsIFQCSMRU54aHfw6OzfyBw0d2EV0BmS6H8p
	 m/rP12oSyEm/gu6m1r2uaTiut2iptE1/gFoW9WgkP/VE4e8s12QAMDXnPNlRXRuwdLSNT
	 /DIn2hVaSN9AioxVfeXjKnOgvldNVGtGGRtorTzN8+tFLjQCcZVNIRlYJ+5gLCct3Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZhYocPDJoIOynZ3Mj5t8e68pea1iwa0tA/jPbfLU0uk=;
	b=OTZQYZwBnrzfCdSJgPwEnAZ+wZwhOLlSXpr9lCTO/wcd6UdM1j5T1jyWmkf9yr+OHX+b
	 06R4jKjcbjqy3xxCBGgndE5BDIje6URveGA3zzGbWw3GfCgpZlqfsJL0T5Xa5UHwUntej
	 16Ce/zmkkv6wuihxsNqKM8/CqLsGYvnBGCUaGTcVbwhE4/QPm1BuZJE3V8pSch8LbShar
	 YgmzzTRg9C2Tn1t8Sprz6jU5C4KzhtDbqRRS8F8MGGEYQUFz9JthrRKDMa/tX/fskaD/q
	 gNZEEEbJH3kkGVJE5NHIpuccoEgTeVMN+RUtMzOctKhiTbnxaXTMTvY4/qGBdpyBggw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW6GbVkF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A0F606A31A;
	Thu, 24 Dec 2026 14:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW6GbVkF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798121394;
	b=KeZcgVfwUdOhreUnzh14G+9uMlXUsWrqilhsnn+XjksSsCZs56PdiEJ+phbsBfYilfjN
	 lv3RMcNWlQph0T0q+i+eZpqQEuegsM6cYRJ7bhNhDVf57yKzlP3dABKG2VAP6LNpm0nks
	 HyJHMqjjZtUCcKCUWaFqnu/GNk2tvDdPD3rYDR2ZusDxv8yMcZ8b+SxhlWbDcSxetzjw9
	 dnUgRADsJuetLBZXj/rpYVYYFwVp3TCszUeUtaGjlcHzdsiyucu/IWAuXMJX9vaYlBpdF
	 4C4ToE7SDGXvDx8MPSTbHhp/hOe5skwdmCu2zoNsdVoAqILD2XT9tewfazchfABdj6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZhYocPDJoIOynZ3Mj5t8e68pea1iwa0tA/jPbfLU0uk=;
	b=Tmm/kJjd1T7SPH7FjV8dW6NBrNlTOjma75wGhn1BANIUIm5RGfzPjokNb5lQ/uUZ4Uqm
	 S35fFBFVmmS22kbL8A6efNdpUyG/tQKfzHuAtnxqQndDSsWG4pbdxKAIjoy7Frs8Xxptg
	 uO6aMQE5CSSzo/9IrRsuuKvHvse2OFL+YianS/Y+bBlMFnFrY9jT+tOg+V1agRAKpxw3V
	 Dsgd+wxsG/NGLjCJN9tIGZJWg6RfeB1uLPbNhzFdQ0NYIJXRMGauISvVVG0ElCkWdCLrG
	 AJA/8pGXSYAzFRFqUbyVtF7ju1sm9dOx+E7hovGsQsQiUVttxHz8wop6lIWLjMPy0ZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F5371F000D9;
	Thu, 24 Dec 2026 14:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121394;
	bh=ZhYocPDJoIOynZ3Mj5t8e68pea1iwa0tA/jPbfLU0uk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SW6GbVkFGANS9KrgSVPwF6TRSF4N7H455kY4BPRrLdo0tExFP2r+8h7V++2MoDFno
	 UzZYrjzLbb1SETeqYiC2trcVTWzecNNGaOdipug2inIBKjYx7unI/tsMC5yKq6vg4h
	 A8JyaUBKCepwazmVxqkghHThkfndmbD6xYFoi2vYIyI7DMiJw7H5PfY0OYZspNLfr8
	 5y5QPzstGxX6pq48itgq8MjO1mIvFCKcSCRRLMC8mUEZip933K25A+4jJIJulgJd4Q
	 l34JF8etu11oqJD6tY66vzzoegfFQmVhuNvSksOoGz3rLH5bNpJE8MAecBSiOuIm/8
	 RcQfagYAUFdxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D33F5759F;
	Thu, 24 Dec 2026 14:09:53 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 15:09:50 +0100
Subject: [PATCH] i2c: qup: skip qup_i2c_resume if device is runtime
 suspended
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
Message-Id: <20261224-b4-i2c-qup-resume-clk-leak-v1-1-2fe332e4c0fb@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAyF4auQrm2UQkjwKsZFZ6xQgUFbMCaEu
 wu6/F9evgVcTMXhnC1g8lbXMW2RHzKILadGUG9bA52oyolKDCUqRXzNTzTxeRCMfYe9cIcFcZ0
 XXElNBWzA0+Sunx9+uf7b5/CQOO3i/gjsgsE4xXafRtNG03Fgn8RgXb+zd2bdngAAAA==
X-Change-ID: 20261224-b4-i2c-qup-resume-clk-leak-32a913a6e923
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org, 
 stable@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798121390; l=1398;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=Et5W6Lnfw5bDSWeJ/mE4G1VA71T9u+9OWsgjY5gDp3c=;
 b=ZAE+/enP4IR43Dgtb3e4AINWSqUMBA0pavE0Gn02MiB00nsG+hg0Ru8REe0Bpx0d9q/3aymLq
 Ju+kWlcwuYhBPnNTEWggG2MFmcCcQR8h3RwoYTtrLrXAcv6iW4zdoQR
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

qup_i2c_suspend() skips qup_i2c_pm_suspend_runtime() when the device is
already runtime suspended, whereas qup_i2c_resume() unconditionally calls
qup_i2c_pm_resume_runtime() (enabling core and iface clocks) followed by
pm_request_autosuspend() (a no-op on an already RPM_SUSPENDED device),
leaking +1 enable/prepare refcount per suspend/resume cycle and keeping
parent XO/bus clocks pinned on.

Skip qup_i2c_pm_resume_runtime() and pm_request_autosuspend() when
pm_runtime_suspended(device) is true so qup_i2c_resume() mirrors
qup_i2c_suspend().

Fixes: 331dcf421c34 ("i2c: qup: skip qup_i2c_suspend if the device is already runtime suspended")
Cc: stable@vger.kernel.org
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/i2c/busses/i2c-qup.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qup.c b/drivers/i2c/busses/i2c-qup.c
index 731bce9f9..998a0580c 100644
--- a/drivers/i2c/busses/i2c-qup.c
+++ b/drivers/i2c/busses/i2c-qup.c
@@ -2000,6 +2000,9 @@ static int qup_i2c_resume(struct device *device)
 {
 	int ret;
 
+	if (pm_runtime_suspended(device))
+		return 0;
+
 	ret = qup_i2c_pm_resume_runtime(device);
 	if (ret)
 		return ret;

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261224-b4-i2c-qup-resume-clk-leak-32a913a6e923

Best regards,
--  
Devon Openheim <devopenm@proton.me>


