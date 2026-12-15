Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354238;
	b=tc/YmujA5d8x2D+5V2nrFLxyNWoFIfzaQ4MVfKI17mhRZlpTm2F8kK+0jiTQcHqnpyKN
	 J76MuymXOVBtBCKz7DjXTupiQO+trl8zU/LunAY3V7i9hr7VWoZDYRIhCJib+l9AsNFqB
	 bY5nIxO0tGRbGk4IVs7m+WaLBr0QCuIuuDIxptZdCWidEnbRgEjM7fSO/aP+AWVG4qqYa
	 V+cq1sKMEUnfHl96LigbISsGJON89VyRlzvUCQfQG9TgAycWDe+np3thmuv9+6/843m8B
	 TRmHklhg39G+baR0aif3GogppfhqVPziFaur/Qq7wakhG/UTK/73mX+EVFgmd6KCG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zxlDp1zVtU8ZHKqD8QL0691IpSyyTsuV8Z0ETfVWyFI=;
	b=Bg6SxGBLYMK+csm+sMlZkAlb9SUyCe/MK5x+ZscZkt9fgeayAsFKIWAzpIAaCWknLiyW
	 ReEa9iVmU9fd7NMeUqmfWRUce50vomN2I46adyyGi/1zdX9tr7kFJGHD2RtiFWHqakdwC
	 xjyIFMugHvepSa/tLkbk8S2mqNujUdHu62ijUERqNoT1aclFrs5BpiFR+rydJ0l+Lrc6p
	 m+jK/yfq12gvM2Eb66h/tjEr/rI9kxcUJS79Z278RcxAukU4WVZRMV8wD69bPKqHkZWlJ
	 h4tSRTj5P5cMb/iNsBSbhF4F+0OvfoahUN/t5+xHEItqMOfNOzXkMU07rm4zFe+88Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9j6iZoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54274606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9j6iZoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E63E1F00936;
	Tue, 15 Dec 2026 17:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354238;
	bh=zxlDp1zVtU8ZHKqD8QL0691IpSyyTsuV8Z0ETfVWyFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H9j6iZocNbwbXefTC31eSEdleRzqsnjCBe3fi7atsWb7YJ3csHaogkkgioFvzWdqQ
	 7CUvwQkzskY2FBpyIGHRsxtkLHtGiQWH4bk4AD0fh0582SMdnd1F8UsfnF2Gjsqct+
	 NiLiiNvUF1hcjNJTe8NmGkd8JJHKRFJhNDSI+xUU/8USLyUOrBKfLGwNKJ6AelofB4
	 VUPOYePEBPsVfsJ8MG1BkDgS5Cci0zvnLk+Waol1/k6VGeYUxppRdPYmxWL4y+xkK+
	 VSRb54r6S0zrcpyFSv7iAZeZPDjWf1vNmQUvSBxXAt1tpvEA9oz7P3kB5DPWirkMrK
	 S1AitqDgAlvUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Peder Bergan <peder.bergan@gmail.com>,
	Jules Mercier <jules@les-mercier.fr>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] rust: bindgen: Preserve sched_statistics alignment
Date: Tue, 15 Dec 2026 12:03:56 -0500
Message-ID: <20261215170343.773120-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121501-aluminum-dividend-e410@gregkh>
References: <2026121501-aluminum-dividend-e410@gregkh>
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

From: Peder Bergan <peder.bergan@gmail.com>

[ Upstream commit db75368a8696a63ba83b56ad8420f1e2fe3b32a3 ]

With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
still cache-line aligned. Bindgen omits the alignment of the empty
type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
fields, so fields following stats can be misplaced in the generated
task_struct. On the reported arm64 build, Rust Binder reads the wrong
pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.

Make sched_statistics opaque so bindgen uses the C size and alignment.
Rust has no callers that access the fields of this type.

Reported-by: Jules Mercier <jules@les-mercier.fr>
Closes: https://github.com/Rust-for-Linux/linux/issues/1269
Link: https://github.com/rust-lang/rust-bindgen/issues/3549
Tested-by: Jules Mercier <jules@les-mercier.fr>
Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
Link: https://patch.msgid.link/20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
[ sashal: Adjusted context because the CFI enum settings following the spinlock directive were absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 rust/bindgen_parameters | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/rust/bindgen_parameters b/rust/bindgen_parameters
index 0f96af8b9a7fe..122355e946140 100644
--- a/rust/bindgen_parameters
+++ b/rust/bindgen_parameters
@@ -23,6 +23,12 @@
 # warning. We don't need to peek into it anyway.
 --opaque-type spinlock
 
+# Bindgen omits the alignment of empty structs. Bindgen 0.73.2 also stopped
+# forcing padding before over-aligned fields, so following fields can be
+# misplaced. Making the types below opaque preserves their C alignment.
+# https://github.com/rust-lang/rust-bindgen/issues/3549
+--opaque-type sched_statistics
+
 # `seccomp`'s comment gets understood as a doctest
 --no-doc-comments
 
-- 
2.53.0

