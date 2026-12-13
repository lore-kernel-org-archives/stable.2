Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177805;
	b=dVlMHaS4uHIRFd1SrnhcLR4n5wAe7AjTnFkBLYfvsC+8w0Stym++iR7bZhckwl20xmYB
	 sIpJOmozodW26JZRSLa6sNAoUHxR6qGLFnsJXFufSZRXIy1iYJgzlgOglIRJazq7f99eU
	 97dvUvP5+HuX4ikhHby94xHCe0xUO38vQzdrq7/wwHHYEzU77bWNkecJF5BNNdNDrBT1V
	 NV8znwaOtamqoCe9ZBViuj1s7k8B2rLhYSS1kK7fPfv0TkTvdZRBhaHAd5ffuWeEku8Kv
	 yGEhhrwURDl0IwrHAVAV1CvlG5SjTcOARwzG65kxxxfYYDZPyLFs6fHSoOmSEYRjIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RZpCktZCSN+8rKmSkDP2cc6iyQ5Dj6JBah73qdAZZ/Y=;
	b=wDo0oT+zGhgHUQN6d2Tge3/1r17PyffZnrqu2pxvEiO9EAKJ5joufN6DnQakrAEfxM8K
	 fCapxA2io9kHrc6v0hfCm7hvzfjN4Wpcm/ReM5lWs1V3cJhtZE9/gr/fjAiOSgTLdJ1sX
	 WBZPaEtWJufc0xLo2jWv61kvztfRiZzCHKzXKK1980Mtc8pJWvqDQXwHFOOXjhCorH3AP
	 HFxoY3i85V13FRnp2bX4a4YnBlAUR+rurZpf2Lu2fJEzd5p7Bjb8lYw8qj7MgOKJR0txt
	 TJuQP8Kq2n9JNUEsdDd7es6MkYe65pWyQxamNQgzRIgv37lzME1vKW3rmUc5EF1S5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD9dtwcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21290606A31D;
	Sun, 13 Dec 2026 16:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD9dtwcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DA61F00936;
	Sun, 13 Dec 2026 16:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177804;
	bh=RZpCktZCSN+8rKmSkDP2cc6iyQ5Dj6JBah73qdAZZ/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nD9dtwcqvOY4Fa0HHHAZXxmpWEG/fmr7oa77OVUuSmbqT1j1B6Bz6o6DOFlcuIAp2
	 e7wbhjvdDKASrenJJyE9T+QLBbRkNSlADAbDacbRcQfl6WRLEYQgrQEM2mHWzsgPE6
	 /X4uBRmd1bSP6yxLscuSSsIy9Ri0sJgS6ox83/DszUWv0JWTNkHDVRSgSnMCRM/pvm
	 scBuWWUS1mzPvxGH+ESAYBUlZUxtDzeLjgLA0j31f73JTnt3bpvUlLBzAmsBYr+sMf
	 um7wfjDSzHP39q0yzAlVTKxagFJJgFnoOzCiFLGS2725rYSZg9iAE6Fl9N33HYpb29
	 YtVGFXmbSW+Gw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Rahul Pathak <rahul@summations.net>,
	Anup Patel <anup@brainfault.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Sun, 13 Dec 2026 16:01:13 +0000
Message-ID: <20261213160241.3094679-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 2134ceea1044..966992fceeba 100644
--- a/drivers/mailbox/riscv-sbi-mpxy-mbox.c
+++ b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
@@ -245,7 +245,7 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
@@ -257,6 +257,12 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
 			 channel_id, msg_id, tx_len, 0, 0, 0);
 	if (rx && !sret.error) {
+		if (sret.value < 0 ||
+		    (unsigned long)sret.value > mpxy_shmem_size) {
+			put_cpu();
+			return -EOVERFLOW;
+		}
+
 		rx_bytes = sret.value;
 		if (rx_bytes > max_rx_len) {
 			put_cpu();
@@ -280,7 +286,7 @@ static int mpxy_send_message_without_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
-- 
2.56.1.987.g2ec0ab4260-goog

