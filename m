Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286504;
	b=Db+CZcA/HYpWcPs2AnQfK66HX2yLBtSDRQJevjYC4ju2giT47gruhEUK87zv/rgfXCjD
	 42zbzkzbp1qI/9xt5oePp6u376P/daBXHMoLEGudMMAl1ya0GDd3he3Q2aLUykJ7+scfu
	 aPeizu7dRNw0u+/ZdxHjH4XyybDvsqQB88GOOAmOhT+gKhTYRo720HAdRQxZpj1eEUYSW
	 s/FUC2uxCSYAEhgMPzxbg0QsDC1iziQGW65kfzY9NcYk9lurxI7N10V6av6KQTAiwHbeJ
	 jfZeXuGQQcrT025qXSr6dkIHD8bfLqUhiZu8oQZ/AwqSLKIUds3IIPf+i99zI8CCKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GYE6u5ncNadgpt4setYPx7NVb0fD67ZSwkrEk65gOVw=;
	b=S3Xgqp32Ji4zKMpMYXra7pVwEKccJH7pkOh5GzyuA/mtiTgcmdHwE1q1YRO6VmepYrOd
	 USSThF5q42rYot2wIrmsziubhzM4GjGuii9jTNjjcbT5qWH51RVIMYcpk1g/qA3PCceaf
	 p5gjj1WEUX1kFwkFyhmLgLWGSJMbgAQzBu4Yyd9k05/NgyZ8wKZ7J7ETGS5H5v38KabLc
	 1A6+BN59gbkRdDqKG08rtQKRYdpd2v6fxa3n7VPLXQDQej03VPtynD1OzWVAZnLCZpXej
	 zFdbHP4wTIU+DYLA4Q53C5Bk5EKwIqpuIa3uBf3PL6eiNfmuJu6rUR56l5zmnBD3CXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGS+0tQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EB2606A686;
	Thu,  3 Dec 2026 08:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGS+0tQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0DD1F0089A;
	Thu,  3 Dec 2026 08:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286504;
	bh=GYE6u5ncNadgpt4setYPx7NVb0fD67ZSwkrEk65gOVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGS+0tQFpZEmUFlFsHAwO5cjKGheVixtCWDEsnSJexIkcdeQNDqTd03vDp/iyg66V
	 BFV81GBYGaClibBa/CjYivj0FM7dYaCPUg/xjTCMf/Bz9TkG+Hm/0QThQhNyjdC4wg
	 SQ0JWzRqReov4wKGvBq3Rdxa+dqBDyCFmZjP3wloAplsiaxSxXl84RBleqhxCj94Td
	 aOVF5prE4mLGVIPH37Tq4/pA4icBbDd5idjucEhqNF1ujbUtuS2uohhrTxVu6vALGv
	 9BdAoSlcWRbD3wy74zYZ6Jm1+6Ch2PjeEp+odvzDdV8oD1sGbOqHqhAT2m6yqR04mX
	 1xE3wDIMCYyEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <apatel@ventanamicro.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Rahul Pathak <rahul@summations.net>
Subject: [PATCH 04/10] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Thu,  3 Dec 2026 08:28:04 +0000
Message-ID: <96236f960c12610380ce44ada543508670a99b0f.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither mpxy_send_message_with_resp() nor
mpxy_send_message_without_resp() verifies that tx_len fits within
mpxy_shmem_size before copying into mpxy->shmem.  In addition,
mpxy_send_message_with_resp() checks rx_bytes against max_rx_len but
never verifies that firmware's returned sret.value is non-negative and
within mpxy_shmem_size before copying out of mpxy->shmem.

Reject tx_len > mpxy_shmem_size with -EINVAL in both send helpers, and
reject negative or out-of-bounds sret.value with -EOVERFLOW in
mpxy_send_message_with_resp().

Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-3c3c0397-a448-41ba-bb19-e7f98ccf265a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <apatel@ventanamicro.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-riscv@lists.infradead.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Rahul Pathak <rahul@summations.net>

 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 90b1972a42ea..8f0af2e3eb94 100644
--- a/drivers/mailbox/riscv-sbi-mpxy-mbox.c
+++ b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
@@ -249,7 +249,7 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	unsigned long rx_bytes;
 	struct sbiret sret;
 
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	guard(irqsave)();
@@ -265,6 +265,9 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
 			 channel_id, msg_id, tx_len, 0, 0, 0);
 	if (rx && !sret.error) {
+		if (sret.value < 0 || (unsigned long)sret.value > mpxy_shmem_size)
+			return -EOVERFLOW;
+
 		rx_bytes = sret.value;
 		if (rx_bytes > max_rx_len)
 			return -ENOSPC;
@@ -283,7 +286,7 @@ static int mpxy_send_message_without_resp(u32 channel_id, u32 msg_id,
 	struct mpxy_local *mpxy;
 	struct sbiret sret;
 
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	guard(irqsave)();
-- 
2.56.1.911.g883d8bcb20-goog

