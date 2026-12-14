Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237264;
	b=LRZzS1eyifqPvibzdmJL1hDprUPfBN9cnsrJik8J55vjL/ZZMiBPbNZ/V6HQhI+gbG1Y
	 SHKwVjkihCAN2jlPZDY7pEfR04pRsRq7yhW7efF+0AA4aHnm8bjWvJPxjf/93iLaBgmT8
	 tLVlO+aj4nGnVbmntlky+xKfFkvqmjW5OctFT92PZ7r1A+H+uP84cdDT7wRjUa7TbO1n7
	 nIIyfUPg2N9kTc3TisfAnBZE5+CElmU4Vlk4QrtFDLzbyl+k8e3J05SiL5lFwJvlvAlGJ
	 sDJnPD2LuGUIuLODtthmmMRkotS4K9rEtZ92oJEIi1uS6P+AggLjKNivIcHNXx2+1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
	b=rvi2G7CrBzZIO775G+UI7oxCUyUfK0MS1lQmnqMPpuY9/45GeUUqREoRazagDLLq5mE6
	 1X8cyuJhrz3qKHDu+iulqpgukqdjCApiD0YWcmiVs3RKLVku+XWI+tQfvjdipE/7MIR1m
	 355QpDiPtIMXkEz36AaKoSInvhpb3arg/mPTvJLEUvGznKLWZ536QkRqsiWmixb4DQK97
	 ZQk4yE7Wt0iurJng40zueelo9SslObidXPjhBxmQtky9leZEWFPHtgBtPiRY4QPW0tavv
	 +iY4RSGmbYAmwwHx0s5iP+3m82rxl9/BBAr1plvowfbBSv1fmRjzMlRFEBIgiVaTTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299D2606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so7747387eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237263; x=1797842063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=MybKogLBvWk+xTGul1n+v7YHpAOZrTNyvBCwQbB2cC4fWzdhzl1JI0bLh7qGvM6LxI
         5TKPKDxQ3GfB4AFKUbT8VmgJLuG4aIBP+K/A8RjOdQ1hO6uMScKKSmzQFO8Gh5cA61Vf
         X0v5rlWbBsX0fj6Jc0yZ1Qz7eLCL52dLXGJZ6F1bJMp/1Y4scAlGU100WBCcrTXsEjTA
         67N4XgUwpEPO2Rh5LZkoEXqCP4tXmMVqld5S02bOqnzTxWiQbpoqKhRi2kG5KQhtoGcp
         k4aKzqAiKGQS529aKwIobS2a3K24AOgb3QiYse0UMSAKtjcmMYvBL6+Iswn7N2KQ/ew9
         E6yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237263; x=1797842063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=QMRtHV29bnWkreYuM2D9Mtmd31KorcVrirN8yKsyQku9zg3ep16SErl50n1AXM/4PB
         pIdfA4qLpr/fyhxAXLbPkLm4B3bBiVpkPYt3TxO+EReY5KH9YPskDn1nIDOhBQyzxwX9
         BkPphRlSNBys9R3a8pv825hprgZwfptsW+POzJI2D5I/6I188QxQDMXgbHzLrE+g9cOa
         j/F2JzxS7vk8hCv3v/6LspptYD3t57Mzz5TgeoFgsoMG3262J8O2iPzEZbmavAqLR+u8
         rtNhxYjpnlkBuPQ7w/q1qmrbiL7U5ue6H+1XNV0AmdPQNHf9RzWumLVhNiC6LZHDT28A
         hUGw==
X-Forwarded-Encrypted: i=1; AL+hErFYkCHZvOTjiiBA/JaZdN2vqQ5FN/eUVmupCxh6iDiTFM9AF7PMopXbVD9AGZon67mz/xOX1eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kwwu3VPmneEgNmaqHhTv5anph3mxhDqOAq9LFYiCj3yuKGTp
	kHGEndg70e4+OScb6jTxLH7hGuKgIiZb4DOX5dMvd2aDrcS+rMkaRXQ0
X-Gm-Gg: AZFdTZfJJzDTYwV/8LcFfB+6ty1AGcNUAJi4cnwi1erSANdd7gj7X7EBrE+e/uP4jCk
	VNI4Pq1R4oVpXGRHtXU8ViOaM6C15NZWocFra/fNlDaAz2GUn4b+PxTlLi8Gqs/DIeWyInowXdw
	YmKrAmEmepcnZDmSFXkjGADkhI2JjN3gZZLSo7BBtmUQISRHn3T+FC6GG7CXn2wvx2601M7vLVT
	O0i5eNmTEN/O6sRCATeD/wer5vHtiPzMK0nA/A2ePl6EcMkOB+zfzYlK4swDMwv7VXUX4CbNmGK
	U2xxD/iUOCL/rJe6+cggIY+/iOdgMuvBHdYClhtZWPcnK/7GzVSm/nCmxMhKovXqBBcmGP43ZR1
	2KDPRh+sCYtkXZ+5YPnCdeQ99C5ByPhhH9gq3KR/eGD69PwI1paZ5aGILYbcRIq9dpg/pXRFC8Y
	UuAa2nz86tfNahkEgTz+qROBvi1dHv6+YTOabD2tyLOTExbG80bS4kZ+oDUEr7CSV9nJOS80p5P
	53Q8EiaNCSOcrnq4pYNmx3s4O+PHauBwNYfhTFVQ9NOC6oFfkcOQzIAtdvTOiMYkrR2vY214DQN
	JMP3zaQk20nn6WBa/BOTcIRi+Q==
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr6634713eec.25.1797237263138;
        Mon, 14 Dec 2026 00:34:23 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm29004811eec.10.2026.12.14.00.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd: pmf: Clear pmf_idev when input registration fails
Date: Mon, 14 Dec 2026 16:34:17 +0800
Message-ID: <20261214083417.3846607-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In amd_pmf_register_input_device(), dev->pmf_idev is allocated via
devm_input_allocate_device() before input_register_device(dev->pmf_idev)
is called.  When input_register_device() fails, dev->pmf_idev remains
non-NULL and amd_pmf_init_smart_pc() jumps to err, calling
amd_pmf_deinit_smart_pc().

amd_pmf_deinit_smart_pc() checks `if (dev->pmf_idev)` and calls
input_unregister_device() on the unregistered device, triggering a
WARN in input_unregister_device() followed by a null pointer dereference
in device_del():

  WARNING: drivers/input/input.c:2488 at input_unregister_device
  Call Trace:
   amd_pmf_deinit_smart_pc
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del
  Call Trace:
   __input_unregister_device
   input_unregister_device
   amd_pmf_deinit_smart_pc

Clear dev->pmf_idev to NULL when input_register_device() fails so that
device-managed cleanup frees the allocated input_dev without
amd_pmf_deinit_smart_pc() trying to unregister it.

Fixes: d7186dfd4192 ("platform/x86/amd: pmf: Simplify error flow in amd_pmf_init_smart_pc()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/platform/x86/amd/pmf/tee-if.o` (0 warnings).
  Reproduced the input_unregister_device() WARNING and device_del() null-ptr-deref
  in QEMU/KASAN by failing devres allocation inside input_register_device(),
  and verified 10/10 failure iterations pass cleanly with this fix.
 drivers/platform/x86/amd/pmf/tee-if.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb..7599d088ea5 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -477,6 +477,7 @@ static int amd_pmf_register_input_device(struct amd_pmf_dev *dev)
 	err = input_register_device(dev->pmf_idev);
 	if (err) {
 		dev_err(dev->dev, "Failed to register input device: %d\n", err);
+		dev->pmf_idev = NULL;
 		return err;
 	}
 
-- 
2.53.0

