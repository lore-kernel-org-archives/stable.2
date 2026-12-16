Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397191;
	b=qkO6UgpmuP3skXB7u9ioMCEcgT3ROwb3YmEiT117AlpgguovB1bKSFvZnTMDN5vWoma/
	 A/QQbiRizEu764Xi+Q8iAUgLiPY657Ffgfi+LkWm/qhknhmgNC6MV4n9jjoNok21pYmfZ
	 dQimeGSe+JZ5Zp+bTtwUe0DHDh/UEMAf5AqcLZD19+BvsQQBSP/PcPKbxwFDlOli7bCZv
	 LZSqCpy1Srk/lgW+cmsXUpyzVvCpKEslWgY2rwQuzvPu2KeSsSnkqU5zkKBFnaixAhD2Y
	 R74mITYOtjhf3+7pYi6yFkd55AFo0WNGO6PnXTla2+VZ5kJtPJxXgVIzPMFoaza3DqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397191;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OJJJXJBNriCHTZXgk97Xi4Fk1ehv9JBtnVm2jBl8qEQ=;
	b=xuhHL0stvAGs4abHXF5LhN+AnlVEYepRGvWDC7Y4uN3vZFn7TcfG/0QyGZvCC21VHpcb
	 ekcMY9SAPDz+VodYRoFrE/KnW0SYPR3dKECZljirYsrjDOeDSthRgavi6x4x+CANMPXgG
	 Ssu+BJw5qm+GOFDEPF5OP4raOw1VuldgF8OcXwvir2+REZSlZKVjsKV/G5Zp7y5VntQ+/
	 lEPXu+C35We46qQJMiqplIrrDTVjJlHFmZYNmpvulWA7qYlJRG2Ti0mhpWYeETI2bCr61
	 Ada//NfzcrnWJt73hVCQzJmNFMcg5/wcnIY/iUw9A8PpP3DD6/VaDFWo+OdPbA3EjNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWQda5cn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083A3606A31D;
	Wed, 16 Dec 2026 04:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWQda5cn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797397190;
	b=a7oEtQyNkBev1u37cJZg60jAbx5dp+HYqMtp0mmX67SxpKAOQeObDsjXCZsfWNGToySp
	 eBeY1b0hrIVvSLsOl+uT+v9LlwPSahKM9P1y902GUsyG2N+zDWo3ZGQ9+rMV+c9xouUsE
	 Ei7VaiIG+YaQpJFT49wAp7quUWmm2gBndJUtwu6h0Neo80eTonjj1Dh+QkfcHtOIYvlSm
	 LpECBGxnFwuWRkxrtnQ04WeLDJStAAwsLrUcRJxpnYglEgkMDX30blYthhGbSoPCZ0Bx4
	 pXDDNo0AKsKWvUvoZHxpc0N/bDpB2p/MljqWfeeLR05rlW7yUwOQCzZao9SkdH+IQVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397190;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OJJJXJBNriCHTZXgk97Xi4Fk1ehv9JBtnVm2jBl8qEQ=;
	b=LNzeq9qlpxeEaEQ83X4IXX9hBeDQ3KkJ9P7mir+P6VIL0FIhcOk4v+CoIZpfakUPR61Z
	 xLgFl6SbjF6sB0t6+/tZTfnpDKDUa3Rai0+yfDgV/WmouoZ4gYEh6TQj6OR3qL/lqUulB
	 11gp6aFS/uX6ppSRjJUXyV22ljMPqWfyvSQJKvhUNnZXG1Uk6YnzoAZlY9u3dzUuMVS8T
	 yCC3rSBn7Ra/1ph8AWfDM3kzkGKuxCso7MJCmVJ0jwdhZ6GpkqPq2sDAiZCpTNgcR+/Tu
	 PuhbNNZosDr1suvvRDqtcM+F7JORbgYg54CfezXv5tvbYlAbYpLfNGcPQqR/OUi/A6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 501D51F00936;
	Wed, 16 Dec 2026 04:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397190;
	bh=OJJJXJBNriCHTZXgk97Xi4Fk1ehv9JBtnVm2jBl8qEQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iWQda5cn6oZQTqxmMGIieWJJHVtwWfc9+8+nGAWFbynp/xHkcHYOPV+yDVkWLMuHJ
	 Na1wc1FRmvTHl147hSnPm07LivuOEksjHXPHgPLFS3QK2rxLvapWzBaftZFLW21v8X
	 5fWFhBY8CZpRbnf4bQhlCC6JLihGtPyj4acgHtg8j6zuWI6wAlvyjcTRM2SlgF+f4l
	 LoeK+7o5gR/PJ10Q85t6IU9gGZ06hnMQO7Hb1nbsO5R17CUBLqopWpam90/fNyM35e
	 3zUPiWhs3udM+7cMilWw+GdMspq1PSQIZuGl2YUA4v3oHXffLB8abdjjoJwY/zEidg
	 0443RX5AvVHjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A388A544E9;
	Wed, 16 Dec 2026 04:59:49 +0000 (UTC)
From: Ted Vanderfeen via B4 Relay <devnull+ted.vanderfeen.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 14:59:49 +1000
Subject: [PATCH] media: cec: core: enable monitor modes on an already
 enabled adapter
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
Message-Id: <20261216-cec-monitor-all-fix-v1-1-5d41269e7a74@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2eC6wRB/RXxoY7ZFZippJ4Oxf
 7fVx3O49+yQ2IQTXJsdjD+SJGoBd2qAZq8TozwKQ9d2g+vcgMSEr6iSo6FfFhxlQ6KxD6Gni/M
 tlOfbuOhf9Xb/c1rDkynXVF0EnxiDeaW5qmgyiZ6VtwzH8QWufBEYlQAAAA==
X-Change-ID: 20261216-cec-monitor-all-fix-ccf3bb3c81a0
To: Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ted Vanderfeen <ted.vanderfeen@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797397189; l=4245;
 i=ted.vanderfeen@gmail.com; s=20261216; h=from:subject:message-id;
 bh=Nc3CufqLLmucZPJTKQNGqhM/kAGxLw1RLCe1uXONk+Y=;
 b=CKh8I1q3AEb+5T8DP1oB3jZ5nY38rEPwWledjbPSLqysHut3dbWdHUHxmrO2B6BP587IAuje7
 8eMwdYGSJgVBTT6i6iRMH0PyL5m79oSX1OS4Aq5ofucGixFBMCE96K9
X-Developer-Key: i=ted.vanderfeen@gmail.com; a=ed25519;
 pk=fvoGozrfo0a7B0aHSK0BaRLzkdOoHlmdukNjBMJugqQ=
X-Endpoint-Received: by B4 Relay for ted.vanderfeen@gmail.com/20261216 with
 auth_id=1895
X-Original-From: Ted Vanderfeen <ted.vanderfeen@gmail.com>
Reply-To: ted.vanderfeen@gmail.com
Content-Transfer-Encoding: 7bit

From: Ted Vanderfeen <ted.vanderfeen@gmail.com>

Since commit f9222f8ca18b ("media: cec-adap.c: drop activate_cnt, use
state info instead"), cec_monitor_all_cnt_inc() only calls
cec_adap_enable(), which calls adap_monitor_all_enable(true) only when
the adapter goes from disabled to enabled. So if the adapter is already
enabled, e.g. because it has claimed a logical address, the first
CEC_MODE_MONITOR_ALL filehandle never turns on monitor-all mode in the
driver, and messages between other devices stay invisible until the
adapter is disabled and enabled again, such as by an HPD toggle.
cec_monitor_pin_cnt_inc() has the same problem.

Conversely, the decrement paths call adap_monitor_all/pin_enable(false)
even when the adapter is disabled. In that state monitoring is either
not active or was already disabled by cec_adap_enable(), and for
CEC_CAP_NEEDS_HPD adapters the driver may touch unpowered hardware.

In-tree hardware drivers implementing adap_monitor_all_enable
(drm_dp_cec, tegra_cec, tc358743) are affected.

Fix this by calling the op directly when the adapter is already
enabled, and by calling it with false only while the adapter is
enabled.

Claude (an AI coding assistant) found the bug, wrote the fix and the
QEMU tests, and drafted this changelog. I saw the bug on my own
hardware and reviewed the patch and the test results.

Fixes: f9222f8ca18b ("media: cec-adap.c: drop activate_cnt, use state info instead")
Cc: stable@vger.kernel.org
Signed-off-by: Ted Vanderfeen <ted.vanderfeen@gmail.com>
---
Reproduce: cec-ctl --playback on a drm_dp_cec adapter (or tegra,
tc358743), then cec-ctl -M. Without this patch DP_CEC_TUNNELING_CONTROL
(0x3001) never gets DP_CEC_SNOOPING_ENABLE; with it, it does. Closing
the monitor while HPD is low no longer reads 0x3001 from the absent
sink.

Originally observed on a CH7218 DP-to-HDMI adapter with an out-of-tree
DP CEC tunneling driver on 7.2.15. Tested in QEMU on 6.12.117 and 7.3.7
with the in-tree drm_dp_cec.c driven through an emulated DPCD, and with
that driver (also on 7.3.7 with KASAN and lockdep); all fail without
the patch and pass with it. Build-tested with W=1 on media next
(7.4-rc1). Not tested with the patch on real hardware, tegra or
tc358743; no in-tree driver implements adap_monitor_pin_enable, so that
half is untested.
---
 drivers/media/cec/core/cec-adap.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c b/drivers/media/cec/core/cec-adap.c
index fec7a58aff65..5d936c848033 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -2319,7 +2319,14 @@ int cec_monitor_all_cnt_inc(struct cec_adapter *adap)
 	if (adap->monitor_all_cnt++)
 		return 0;
 
-	ret = cec_adap_enable(adap);
+	/*
+	 * An enabled adapter is not enabled again, so cec_adap_enable()
+	 * would not turn on monitor-all mode: do it here.
+	 */
+	if (adap->is_enabled)
+		ret = call_op(adap, adap_monitor_all_enable, true);
+	else
+		ret = cec_adap_enable(adap);
 	if (ret)
 		adap->monitor_all_cnt--;
 	return ret;
@@ -2331,7 +2338,8 @@ void cec_monitor_all_cnt_dec(struct cec_adapter *adap)
 		return;
 	if (--adap->monitor_all_cnt)
 		return;
-	WARN_ON(call_op(adap, adap_monitor_all_enable, false));
+	if (adap->is_enabled)
+		WARN_ON(call_op(adap, adap_monitor_all_enable, false));
 	cec_adap_enable(adap);
 }
 
@@ -2347,7 +2355,10 @@ int cec_monitor_pin_cnt_inc(struct cec_adapter *adap)
 	if (adap->monitor_pin_cnt++)
 		return 0;
 
-	ret = cec_adap_enable(adap);
+	if (adap->is_enabled)
+		ret = call_op(adap, adap_monitor_pin_enable, true);
+	else
+		ret = cec_adap_enable(adap);
 	if (ret)
 		adap->monitor_pin_cnt--;
 	return ret;
@@ -2359,7 +2370,8 @@ void cec_monitor_pin_cnt_dec(struct cec_adapter *adap)
 		return;
 	if (--adap->monitor_pin_cnt)
 		return;
-	WARN_ON(call_op(adap, adap_monitor_pin_enable, false));
+	if (adap->is_enabled)
+		WARN_ON(call_op(adap, adap_monitor_pin_enable, false));
 	cec_adap_enable(adap);
 }
 

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261216-cec-monitor-all-fix-ccf3bb3c81a0

Best regards,
--  
Ted Vanderfeen <ted.vanderfeen@gmail.com>


