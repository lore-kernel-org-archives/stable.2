Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773511;
	b=VXq2+0TKXt+UO46pVgLjWG5YeDIYC6YLKkoGhIN4NRv8ZHvYy9U8Wy5b2vRbVbjlpnpI
	 94NVKlLLndyAAA+ckSKyfkYknINVSRFNZACvp8/qFRwAZ03T52wFWijEztuheONiddGlI
	 bJP+PLoIWTiMgTge1Yd6cucqss8Du56qpZWOjFAJ4jfgoN2jZrYceNATY2R8LcXb4Rr/d
	 3+cq44X6BgHA38sCYk87+Nhhq/EC9ThOjpscF0MMIyv0rr5RYp1zoqra2y0T/uydN1sTh
	 bNd7bQ0L3CEwHpVobefIW3HvG6iN10r3MxUf4pc3cN/KhKixjd0cfMq98ZFeK1jgArw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
	b=xXZ7IkyrI69Vq2ATJuNJHlqXGONM8XCGPmWwUUFAfEUea5yoNSFfDIDEEiZwpoDTNwDk
	 k1zWbUJGMECzpewVJrSsUAN0C25EHymBTCkFkOQkNWuJ8Cs/xYaXNJTWgsnbE29RQMZ7J
	 rAKY5eie3sa/Su6uTdPZBq1Yj4YUGqE5hAkZN8vPds20PEdo7J+GEjetuUwPUnmCNgMG2
	 MqJRUskGdz6ttuHtU4AgkOwMyWyu4B9vP7CGw1IhN1dMe32mPmgrY0n3YQHxwwubRmxui
	 7qqk4sjerS+lnLISn4hXtvyERIuwCm+7gv2LFsRPOD+8MifZDO6jDYglZ8Xkil6b9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xrua4Dsp;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F67606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F67606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xrua4Dsp
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso613245eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773510; x=1797378310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
        b=Xrua4DspCwD7T2bwvmNw0e9vbuF28Tv1GlLYQJtTuMIEePQmgm5Y1o+5NTL5m6FRys
         7tILPhnlvsfyesvYHZsSdG08pgsaMpYomxgUr92YPK8CBfvBDRKBWGfePMYHKAguhVob
         U+cZRQsJoMf/3TPQvAdu35oQQKFdUwsQ2DFbq8cNmtmiSiHf75N8CbTFNjimpDMjkoYW
         Euw6VO5su4Ag9BTIEKQqb4Qy8rr+MTYwwb9gcI/MXV62elQbqgr7szy2xxzb7A5cJh1p
         LCnUBYL43hw+pLk8LBozR2ljlsqnXfFB+W6jXC/nD+PFVFDVgToiX5zpd6l1HSz0+SfQ
         EwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773510; x=1797378310;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wKmsNhj8k+xXK/aa4Dlhc9izm1uQH9ZOaF/WWymAa3Q=;
        b=zDXycxp158mdo36PSTelMQScyO7fpaeEwUHnE0FznIAyu/ciYBS5PzM0/iqOqNuQlc
         tFvfrN+1MLY5I5Xtfgu1jktHv/lWxDuEOPgZujhxIEV1dOXffwRepObZkLOKKet1QZk5
         c0hwbMcnd5Gx+iWDWpADxwMNwN1O1RKYLUJPdPI49osqt1eOZmX9vNs7+So/Zpx+T8SY
         cf/tyNFMRJIhqQWsr4CmEvggdMgGiHYDxcMWPvknW7DcGtEX4ggzmfhhViN4UmZDn+hY
         jyEanezOab158dJg+uXMN7ICz4vDw2X8LSNopxTZ6kyYpjS6JPvyaEc5/B+pRdsDkOfR
         NohQ==
X-Forwarded-Encrypted: i=1; AL+hErFU5BiC2p8XsWorhPUOt4VAUnHdGObYW45a4kbWy/qd0XehKUbnnezY+dy9TfvVxexsXThI/a8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnnTo4tRsdvH0/x6y47K19lSEBQBoVI3nHRHVLE6yq8uDJJAqO
	Xhkfcfhbotb/TLAuo8uIx8Myo6MRJTRQ9nI0C0SfqFx9qdbXI8p3sv2tcuGdqnFeopewz92a2tp
	QzA==
X-Received: from dybmh6.prod.google.com ([2002:a05:7301:f06:b0:386:e30f:2e14])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:488a:b0:386:de41:be4e
 with SMTP id 5a478bee46e88-389bc61e879mr855484eec.27.1796773509647; Tue, 08
 Dec 2026 15:45:09 -0800 (PST)
Date: Tue,  8 Dec 2026 23:45:08 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234508.1912433-1-elkin@google.com>
Subject: [PATCH] platform/x86/amd/pmf: clear TEE pointers on init unwind and deinit
From: Elkin Cruz <elkin@google.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 93103d56650d ("platform/x86/amd: pmf: Prevent
amd_pmf_tee_deinit() from running twice") cleared dev->tee_ctx on
tee_client_open_context() failure and in amd_pmf_tee_deinit(), but left
the remaining unwind labels and shared-memory pointers uncleared:

1. In amd_pmf_tee_init(), if amd_pmf_ta_open_session(),
   tee_shm_alloc_kernel_buf(), or tee_shm_get_va() fails, the out_shm,
   out_sess, and out_ctx paths leave dev->tee_ctx, dev->fw_shm_pool,
   and dev->shbuf holding freed handles or ERR_PTR() values. During
   hibernation restore, amd_pmf_restore_handler() ignores the return
   value of amd_pmf_reinit_ta(), so a failed re-init leaves stale
   pointers in struct amd_pmf_dev that later callers (such as
   amd_pmf_tee_deinit() on freeze/remove or amd_pmf_invoke_cmd_enact())
   double-free or dereference.
2. In amd_pmf_tee_deinit(), freeing dev->fw_shm_pool without clearing
   dev->shbuf and dev->fw_shm_pool leaves a dangling virtual address in
   dev->shbuf; userspace IOCTL_AMD_PMF_POPULATE_DATA calls into
   amd_pmf_populate_data(), which only checks if (!pdev->shbuf) before
   dereferencing it.

Clear dev->fw_shm_pool, dev->shbuf, dev->session_id, and dev->tee_ctx
across all error paths in amd_pmf_tee_init(), and clear dev->shbuf
before tee_shm_free() along with dev->fw_shm_pool and dev->session_id
in amd_pmf_tee_deinit().

Fixes: ac052d8c08f9 ("platform/x86/amd/pmf: Add PMF TEE interface")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/platform/x86/amd/pmf/tee-if.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb6..d14215adcdf1 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -508,6 +508,7 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 	if (IS_ERR(dev->fw_shm_pool)) {
 		dev_err(dev->dev, "Failed to alloc TEE shared memory\n");
 		ret = PTR_ERR(dev->fw_shm_pool);
+		dev->fw_shm_pool = NULL;
 		goto out_sess;
 	}
 
@@ -515,6 +516,7 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 	if (IS_ERR(dev->shbuf)) {
 		dev_err(dev->dev, "Failed to get TEE virtual address\n");
 		ret = PTR_ERR(dev->shbuf);
+		dev->shbuf = NULL;
 		goto out_shm;
 	}
 	dev_dbg(dev->dev, "TEE init done\n");
@@ -523,10 +525,13 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 
 out_shm:
 	tee_shm_free(dev->fw_shm_pool);
+	dev->fw_shm_pool = NULL;
 out_sess:
 	tee_client_close_session(dev->tee_ctx, dev->session_id);
+	dev->session_id = 0;
 out_ctx:
 	tee_client_close_context(dev->tee_ctx);
+	dev->tee_ctx = NULL;
 
 	return ret;
 }
@@ -535,8 +540,11 @@ void amd_pmf_tee_deinit(struct amd_pmf_dev *dev)
 {
 	if (!dev->tee_ctx)
 		return;
+	dev->shbuf = NULL;
 	tee_shm_free(dev->fw_shm_pool);
+	dev->fw_shm_pool = NULL;
 	tee_client_close_session(dev->tee_ctx, dev->session_id);
+	dev->session_id = 0;
 	tee_client_close_context(dev->tee_ctx);
 	dev->tee_ctx = NULL;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

