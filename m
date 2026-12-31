Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798688543;
	b=MkdL50RY8op3XpjriUSFzd3WqZ11snKobVLh1fjDoZmeRj6v0YzgwkwJibEHOtiQuOXt
	 lepf+yPjCIbw2QO0RBZNoLyPmJxJS6CaSRVJRPOnw1Ud8uGqWVO5eyn60MKwwUSeHXcIE
	 8xhdmnf7GVe1IgS74YOue+zkrtKwJR9kWtS/kw7d5lzMoXWYQUf6/5gSwgrA0sAlIrOJg
	 8wwsIAGyjZF5BoAGvOZGVMlZAtWAyK/DXry0C2I5htlrBAg+swpRc8tXgOiaRHZZoLH7L
	 2VnZF7E1V/kBOtvfnl94OQdbWn0AwkiMjhKj0nMudH6mZInncQPtKZze05U88G2aqSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688543;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PeVr8OMBU6w5m5S5wPxanXNftR0h35TTVL6bpjCvOno=;
	b=BdEDvzMsTGY4YOUZjUynm/J3Fe6RUqiUqgQL3Mx2aaow/u1Ou0u6W0Nw6SMxuWBffbWK
	 PXU13k12KvJs2jkMFH1W7LuyaYigKme+rdnbJZqCh8yP+G4ZRKPmzUZBPGY10naJ4W7tW
	 sUwvXEPU9GEhm5LgnKtQr7tljc39WOJe7KhAGxiG85juka1NzoStUnuZeBVJJu4WoFea/
	 kHb+48Fu8p7DPrGklkr9tHZXwdWm0RNnHsCPdSlOM+I/cE0dxWiM2jwqk4+RBtwwO0Lb7
	 ttxrb79bma61W78ixvYoi+7qKQN/qYGSgKICyDqvQxLnbMFERwqJTg6BMJl1FMw9sWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGwm5rK0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D04F606A31F;
	Thu, 31 Dec 2026 03:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGwm5rK0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798688543;
	b=RP9aq2UB0AaU3uckVTLPsRpoM9AMR3Gek1giOKv0ThXIRPvkAcMF3pGbf4lSaRxI1ZqM
	 T5ql4xWluegn1ruemXzgBmfWq70pcbeQfrseTFtSFAu3+GCi17mdgSLh4SZ3XRd7JJSWf
	 csBfsP1NvvqoWF1+KGgM/HJCtNyb+RZBA8tkKr2ZSpY9fRKCIjMmX68OA+nh077Kc6wKw
	 bL9jYoQVPQYPWyP07+t2s+o1BgfDSayPHXEfapkuTnbVjgmJsG1wu6CU9kibzItOHB57v
	 dXU2TDV48WjPY46B3h77HwAjTZj6jfN4YsL7OUGzVYFvW88xXzrkBTZPjMrZ9JhHPDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798688543;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PeVr8OMBU6w5m5S5wPxanXNftR0h35TTVL6bpjCvOno=;
	b=EoYz8Q1s0BupwdSHV188zPpLpiFdlB2aIFGjn0nr1c4TQ/AL1lqVXYfykbFDw2KGZlk5
	 8YQsYovn4NqRbK+i4UkzyczFa6zTJrsNWg4QBFO5QDGgm5T5btQSqt4BJKX88Pnp7L1g0
	 Xl3DKPGiHmSUptMGklpHRKEz8k3tPmdum6rcm0kUMkW1Eqd++ubO+s02H49J/XmIornAK
	 eQCj40RecGl+RWY4pZ+6fn6aUIXykoWyD3qJcNRw2XnCkdNYTvbW13PXA+kTqGqFSkBDM
	 TRfW7G0lMO95krypJxUsoIj005mnJia5MucFAhsJ8/As00jUujfC+vCb59/NOXh8WlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1FC41F000DA;
	Thu, 31 Dec 2026 03:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798688543;
	bh=PeVr8OMBU6w5m5S5wPxanXNftR0h35TTVL6bpjCvOno=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YGwm5rK0ih2hQ53NsXWOaYZRATt0tFUPo+fwB4YNTa3+81IMf9orqHHhGoAPbS/7O
	 4Vgt51Xnd0Uf1wzOEvQzMiZ/dEoQtuAogkoOx2gQAIqBC6LOjmwXqBC3TVe2YF1zBb
	 KFem+mKNg71yqdWszx5fyHxNDWgbgMcAWUXMjnXWoUp3Kzm9g6IAQYsM+tZ6Soif20
	 MzHzPXNZsKQBUwvseSEWnveFOkV3SXq5PbqFJE4ckTwzTF+k+j/ny6JT9EpiBrNpnc
	 RruhOHWU31/diYvT4QHE97axfJnV5KEuu5/Dyvx4qIfkmtJtc6yg1wTj07WxCD3Gtq
	 y9UhyTLbzKWhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BB5A58D3A;
	Thu, 31 Dec 2026 03:42:22 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 31 Dec 2026 03:42:19 +0000
Subject: [PATCH] riscv: Fix loading of modules with assembly files when
 built with Clang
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
Message-Id: <20261231-b4-riscv-module-asm-norelax-v1-1-90d2f55393b3@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqEMAwAwK9IzgZs7Qr1K+Kh2uwa0FYSFEH8u
 2WPc5kblIRJoa9uEDpZOacCU1cwLyH9CDkWg21sZ2xrcHIorPOJW47HShh0w5SF1nBhbBvvzaf
 zzjsowy705eu/D+PzvJ3JJkBtAAAA
X-Change-ID: 20261231-b4-riscv-module-asm-norelax-d30991569494
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Ben Dooks <ben.dooks@codethink.co.uk>, Bin Meng <bmeng.cn@gmail.com>
Cc: linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 Palmer Dabbelt <palmer@rivosinc.com>, stable@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1976; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=g0f/FTBxkSfPrcokYFGfjRyptBPV1cobl1h1RT17QiI=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmm52VfVV14FLrl465w4Sf1TCyFzf9fsBRdevZPZq1C1
 +tZdQJhHSUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAiqlIM//RYGVNbHj0qZl7h
 WyFlvzwn5vm23xNnrGeem+T+ze1z33mG7yl1h5lnJt49qnxCPS9Wx7jgUTl7+c9/Ngm1uR8X3zD
 nAgA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

With its integrated assembler, Clang rejects -Wa,-mno-relax, so as-option
drops it, and the assembly files of modules are built with linker
relaxation enabled. The module loader then refuses the module:

  xor: The unexpected relocation type 'R_RISCV_ALIGN' from PC = ...

The vector crypto modules have been affected since 6.9. Since commit
5265d55b2146 ("riscv: move the XOR code to lib/raid/") so is xor.ko, and
with it btrfs.ko.

Fall back to plain -mno-relax, which Clang accepts. Keep -Wa,-mno-relax
for GCC: before version 12 it does not pass -mno-relax to the assembler.

Found when building the Armbian riscv64 kernel with Clang. Tested in QEMU
with Clang 21: xor.ko and btrfs.ko load. With GCC 11 and 15, xor.o is
built with the same option as before.

Fixes: c1f6eff304e4 ("riscv: add as-options for modules with assembly compontents")
Cc: stable@vger.kernel.org # 6.9+
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/riscv/Makefile | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/Makefile b/arch/riscv/Makefile
index 44f5a439741a..61af85afe03b 100644
--- a/arch/riscv/Makefile
+++ b/arch/riscv/Makefile
@@ -107,7 +107,9 @@ KBUILD_CFLAGS += $(call as-option,-Wa$(comma)-mno-arch-attr)
 KBUILD_AFLAGS += $(call as-option,-Wa$(comma)-mno-arch-attr)
 
 KBUILD_CFLAGS_MODULE += $(call cc-option,-mno-relax)
-KBUILD_AFLAGS_MODULE += $(call as-option,-Wa$(comma)-mno-relax)
+# Clang's integrated assembler rejects -Wa,-mno-relax, GCC before 12 does not
+# pass -mno-relax to the assembler.
+KBUILD_AFLAGS_MODULE += $(call as-option,-Wa$(comma)-mno-relax,-mno-relax)
 
 # GCC versions that support the "-mstrict-align" option default to allowing
 # unaligned accesses.  While unaligned accesses are explicitly allowed in the

---
base-commit: f6288ceeb7ead6bd9f528a9e4c7523ece423cd50
change-id: 20261231-b4-riscv-module-asm-norelax-d30991569494

Best regards,
-- 
Igor Velkov <iav@iav.lv>


