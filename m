Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879538;
	b=G/YMyVES/k2pqhBx3URvH+2Af0MN3EfmrCjMHWpHfnJWu4ZXUcpmsawjGBN5fm3ql2UO
	 NMZ9LuI/aznnxlebjRArLqhXpYvVszf6BXsWrqUdUkfjGnittqPp0qNFbFTBi2nUN/q6m
	 bHKXde5q9U+R+SnINyD6x6YF1YFWwq892SrvOy2SXSzp0/dwX9aluRejUqEd6yFxUyt2t
	 MkNBinqA3fPOdHwpcfQLuHf5Vt1ibU1+XCoZS6fU74phYWYwJFRzl+uBYhesfDt/sy+g3
	 fmLOh7YMmJij+d7XzdC0+ynvT6kGDFG5Rl2KKipczFeJCWq9XnaGujfLhdQmx4HsOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
	b=aFmBqPu/fMYRr8MMkDBk/Fyiq88DarN3is5b8gjuzobfxwaKVA7P1VmNDGtH5HZP5rVT
	 JgQeU7KhDmjlu/sttMp7C5a9Ot805i2hI7uVCNl22LN+Rui+yuRjT8MWvpPQDOLOflbEk
	 UWA9gth4wSep+mhmgsKmiy8lMv4I1qUkuCKSB4yj6Bjdsd+OBtNLwKgulzx4HLTh0a24K
	 f0XvbizF/pBvLl8HMCX2VdzHNvEg4U8YT+VlTe2HKJH13utxDmCUF6P7bkmOvYzuLCwYT
	 jX7hqIBxosm/Urmp7NEsum4dpmfSqQaIqahW/O26/Ksx5/NklrhZp9earYJ00ZiRJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlbPZRbL;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E8D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlbPZRbL
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso166459a91.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879538; x=1797484338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
        b=YlbPZRbLl0+dsRHlvldEhqwFG7veyIrQY1t/WkJSavapgoclQ9hmtzZYqFGBeOi2sI
         lhhhm6eSNpwdqpTSQwSNHWUIZcVCLbGFZVtFR+P8OusuKyzW/UtTnAiuFQdjAXKkmZC6
         hIJjM79C6AHRQiEBsXBOJlnDrgcpaKFiXZ54Tqp7GHsDRxwKL2sPU9jZGV1odOyDA/pb
         1vZuuCXjEG4Jwc3tjbgjUxhWAVYehAbh+upx5ft4h/sYgkUoxH+4z/DuJsaHChybUeH9
         cTY4r4Ca1wsWvbtfprQhF8wFV25QNgb2QVott25pIpZtP4oojlkfNJRVkUIHNdat86Ll
         sROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879538; x=1797484338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP3legx12PhQJw4izFrEsnP1b/QLJhCh6Yl0t6TdVWE=;
        b=H5a6lW9/kM7tp6yKQApsX0CaXHJ8XKCFF6OGy1Qz2rvdc39zq8nhoioGRyRjG3EcWe
         pC3ovy5ixty30PIUmxUCp5xnwlwvw7SNgGUYladGgjSIu//eO+VZ1opMA66ZPcSCkYNy
         PHaqTturGsBNGlTsvBeKdGhs1IAF8SJpIdZgjnuiEFaYtQz7ApwiHHaKocJjHWsr0R4D
         Y50GaTvr3DSgQDmCPRpjqyBMbVSup8u+/sfxFxOEuUSWATkwPFngwoQNeVHzno12N6Fi
         horASg/iBqhvIL9vfq8gmbNhgNF5HJ64ho3JJS0qkHyy6jlmf2ZRUaU4m9lnzoD7W0sU
         +hVw==
X-Forwarded-Encrypted: i=1; AL+hErFGLvzyw8tshJSRwQNuAlCUvxPrm/CGki+TSXkJoXe/in7VXLCkj8h3agVlS7vK/zD9M4ev61U=@vger.kernel.org
X-Gm-Message-State: AB4q+uExxnnfEsrpOL7q/r8W6gkkmMilyC/6cJeMXlCwbcllgX0LapU0
	SfuHUC6P513igGoku2nz3q5hjr2JYszt0FCSf4+uUBnkP0qD0IDc7KWE
X-Gm-Gg: AZFdTZfytWxQ313jH1/WWdbvYy8dXdbG51FZu8SmdifeN2/XN8KpkbLWzFkTtSlEPUq
	hL4m2iDVjs3f4h4eC3gINQAIOcBq8rte5jkIkut9VkV+OdrycDcD6doGuuk6PJfKEgRIsGs8ygu
	IfDi3KImmC4rOmd1L9CUw6oH5L5TU7pnmTytAQR8B2LvOCzVwwyaFaLjB8vgpu500ZS5nbM9epj
	g8hyd4dzL3AZ2a06tPu4bsTsQWSnTOjHxdQYy6YJDHeadP9eZEGDOQq5kQYQAOCbdvPfcqofX/6
	lubXMfdamzizn7+zjJXlW4oewenvUHVlcwbdFnMiGEq2KrwrHLSZYyEx+rAAdWrvyyuHbiY5N6Q
	BiiP3v09U3HF2j5zdDqgYPQCMlZPYoFbb3xLkQumoKLVRAPurB7ffCGR2HTeRasimPlwlsSBBjh
	zfA2RBFlHmsAEkjrpCqItTrzPClUtiBgADVTLGft3kmNnQQgkV+PbPFDXtPyzeH/c9Xrj108sEY
	PyZ83UV11INYwyvke2tVv+GMcU0m4VNikLfzaUvaz/Mdlt+ZFgt1whofueDsqiaBEY26aEx8tWO
	tGWwjFpeQFb+fmjXYZtJzVXMYinvtTVGqPHaYrK23fLYJEcUxSWxnQ==
X-Received: by 2002:a17:90a:2ca3:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b890462b66mr1837585a91.65.1796879537661;
        Wed, 09 Dec 2026 21:12:17 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065d800sm1466938a91.15.2026.12.09.21.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:12:17 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: mvm: Update net_detect->n_matches on match allocation failure
Date: Thu, 10 Dec 2026 14:12:07 +0900
Message-Id: <20261210051207.265027-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

If allocating a net-detect match fails, jumping straight to out_report_nd
leaves net_detect->n_matches at the allocated capacity even though the
remaining entries in net_detect->matches[] are NULL.
cfg80211_net_detect_results() can then dereference a NULL entry when
reporting the wake-up results.

Break out of the loop instead of jumping to out_report_nd so the existing
post-loop assignment updates net_detect->n_matches to the number of
successfully initialized entries before reporting.

Found by code inspection; compile-tested only.

Fixes: cc0c53f4fac5 ("wifi: iwlwifi: mvm: Fix __counted_by usage in cfg80211_wowlan_nd_*")
Cc: stable@vger.kernel.org
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
Compile-tested drivers/net/wireless/intel/iwlwifi/mvm/d3.o on x86_64
(W=1, CONFIG_IWLWIFI=m, CONFIG_IWLMVM=m, CONFIG_PM_SLEEP=y) with
GCC 13.2.0, GCC 15.3.0, and Clang 20.1.7. Not runtime-tested.

Drafted with LLM assistance and reviewed by the author.

 drivers/net/wireless/intel/iwlwifi/mvm/d3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 2abc4bc3eb34..1e418e985f0c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -2677,7 +2677,7 @@ static void iwl_mvm_query_netdetect_reasons(struct iwl_mvm *mvm,
 
 		match = kzalloc_flex(*match, channels, n_channels);
 		if (!match)
-			goto out_report_nd;
+			break;
 		match->n_channels = n_channels;
 
 		net_detect->matches[n_matches++] = match;

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0
