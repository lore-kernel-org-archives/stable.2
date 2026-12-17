Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493983;
	b=CHhxpGoeDQBTppEjP91aQKOfSductlT+YhtNI5cWtUZTVVReRkOpPMAes3MFNxEZPxxK
	 Fe277k6JV4D54GG/AcCyQqcyfkACN9y5yoKjvVl2Iqvd23sS8HMiAFxvMTQRlmdOaMC2E
	 9PUT0H985v1jI8Tm2m30ycqjI5nDQgQ0sZZ/xYQpScLVyYhxeQMxNUenG6VqOVXkL3mdm
	 dXfivilBQU5adUXZzLfii1HaxzzukQL7kGwbFJqA4hLhJqWIrXfJqB9aAhq8ZvbWioYGV
	 c9sbduHsu+ohCPkGuaPYTyy/2wqlXtTGGPMJiiX5kTzcNKi4t7lBg8Ukfub/ThmpqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
	b=OW7LNZTO7xXZ5KMS7Vm1eU2kpnf40LKGZHvNI8TOCzvB+hgLv3Ah+qeNXCnbqT38mNa7
	 bqhsdE6/a+0MyMpKKWnLZpfbUtkJFiRSyDJZUQ9kLBGX2IYP6F8oIv+k+p2Pw3sm1ZPiO
	 lt3OGz+NLOOrABvs40X7taZCj6Eq++HfCjCLxvVpMF0f4NNnrokCmRFLo5pz4Qi2yvCnX
	 GwlgrtCuX0aO6Nt6qCdgWy24fPLZRLYg+xcFaJZi2iLhXOzo0ZV/sWnANyhkiQZ5DFAk8
	 LuzDLPoTAAEXtB6TX8sP6pD5wS6s9PJDRZOoWtai+SEmx76tluU0qRLj/OZSPNbO6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV31fKEa;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66B7606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66B7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV31fKEa
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b931543721so296254a91.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493980; x=1798098780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=BV31fKEaEuPnB07S9qu1LRbTuQzDYQGgR695NUMfwsbaFUoEOt9VR6qdswH33webA1
         nMNTEpw4SLkHUEj0z+7XN+0h3n4gOb6Ov5q6uANscIG1CCyy4l+/WwMOY5zWL5wR1b0T
         Byq98jIgyUik2mJF+RS+S+55b5CPfhR36KlHW/b3K3m8R4X6hoG4z/mpAaayZQ3hQDeI
         RWuMMNzVVQwm1VgIP6c9oU/wdOX/p0xCp8Hozy2l1vTQTqDNTqeHlfFGSo856hShDhMs
         5C9ab7SH7xZiNtubg193GRuAF0yW+CgSOHywVkdkCnTp1msijtZl87qcax6wV723buDR
         GsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493980; x=1798098780;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=WtWTmZ/nLTnijDvSdQ8ImY5IA63S/V5E/JFMAqiMtArHWPvz3Qq5x3M+bF3/a8JEkk
         t7c4Hr5KvfRFnBt3PGIXcIf9aKmIgDfQLJa42tN2lK6UgkIiQJv+zFtfXgLHysf/pPEL
         GiO8x3+yHMZr7vXxDjk8pqEASyp86VHAcXitliR1668twEN/cqdTkh9zIse4bmrLzrmu
         9ZrYzL9sr7BAxyWBTttnQ43eBIvQcJLvjPdUc/GUNMx+YWFVRUxG5D+hQlPMPpgpah+R
         JtVj+4Z+gLatpaGn/+CggZXhiYnNxtL+86pPFneJCSqOazqpOC5kcbyEN3UKMDJapX3q
         nL5A==
X-Forwarded-Encrypted: i=1; AL+hErECSJgx3ScyhywiliZa/r2xSemSh5NpRPU81n3WezQJPpp+EHVwn+O4SyV2CeYE02K9yXSPGNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEdWXEtwPlC7+iBgURWX36HPKZXkJjebm1D3+ozG0xAaG4hZff
	a3jrugwaoTgp13z2VmWkL+t/fEa5356h/CjIqg+bx/On+Yg+VUoiJSJL
X-Gm-Gg: AZFdTZczjsrVZaNPh4kNaClaASsP8VKMxY8Sagf0cZDUf3B2dpFqLzNEQu6/8IkC3TV
	rSJYLFdiSusFlhKL/WqauMdMVelfvfLx1ullMiWOMgUbaIlD00xeJYinE7qPa2xb80k5FOYXjba
	BvlD0gmu3YvPv60+1m1PXcqMlrY286R2O/tUayQ9SMwnR1cFGK1U5kVGO6nQh8vD45A+QV90RmA
	w1CtBv8ck6sxBBa+/QSysJw0oG2jxCjtxmBVSjZVq8SoZeceueL/4N2wdxDMsxNML0sgVUonI8t
	RWeWCRYqHJD+lSDOETG9F7HXM1Y3TyHSMre+C6zoSumXt/kp5CDQR4lFm5zgyd/TitwPcaEymkM
	1joDBGPelBG+yK8cdbPo72hOUr+sR+E7618CdFYjskRgwi9+eQCm+RfYFYLKbVVlAGYG6T2gd93
	DUyjSa/3EqdNSZ+KpCA5mMHrNpIx0Vv9+dv6XfaEmV3dngCSSP5gCLt9+b6GBw8hlQY7IYiT8uP
	M/6bYyN9ng1L4w6mZSrSR6+fEN3eEhABy4GalcRi1yTDtAjwNbOhpdeqHg/PqQjAtGjAP5iwFrr
	lplVogMy1KRy/IY4daeJ6t1J24OaxE51sSUSlDttemRvIUIhthzP35dKMEnTmcre3MIFBZ6AJqe
	kh/cgeu5cToqsY0dFFrW+rvKQfbMVIaGSwlu29n+F9OLeSQg=
X-Received: by 2002:a17:90b:42:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3b96f55c7c8mr795932a91.8.1797493979960;
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/2] drm/tyr: retain AS resources on activation failure and handle timeouts
Date: Thu, 17 Dec 2026 15:52:30 +0800
Message-ID: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-84233378d89f
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep address-space slot data alive when activation fails after hardware
may have observed the page-table address. Then remember timed-out AS
commands so repeated waits can fail promptly while the slot remains
active, and allow later commands once STATUS reports idle.

Patch 2 checks readiness before parameter-register writes and rechecks
STATUS at the polling deadline. The activation-failure and timeout
changes were previously posted independently in the linked submissions.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. The final exported patch emails pass
git am --whitespace=error on a clean base.

Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/

---
Shengqiang Zeng (2):
      drm/tyr: retain slot data when activation fails
      drm/tyr: stop polling AS slots after a command timeout

 drivers/gpu/drm/tyr/mmu/address_space.rs | 53 ++++++++++++++++++++++++++------
 drivers/gpu/drm/tyr/slot.rs              | 27 +++++++++++++---
 2 files changed, 65 insertions(+), 15 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-84233378d89f

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

