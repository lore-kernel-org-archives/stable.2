Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985812;
	b=3y7MsFkLhEycDaMTP9PsTOXvLeIX0tpOuMuf+RKZYyY3Q0LgIW8dm140AglVxSQZQYzo
	 pAIszMMFrQZlygSWtpgtFjDkjY0bUpCveY+ZLjcz3ygfXb/FbhnvvcUXJZka4fC1sKLmF
	 7b2ptj69GcYuoovGhBqFpmh6QIS3KOszmPkxrAKfPrjqQ05NBMyXn54U0Tn+t0UmQkyQN
	 2RO/JRpM9nV7jM2ACpsNXkpd16+REHlHigk8vhOT1Zdu8xOD2+oVxhUTaNeZ5x9ooCukS
	 QDgGnScA+JbAJIK+ZxOHeZhyK09Fm1C7DnAEIqy6cJSj7dqtLzRNCzlRZx8BzEgPdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5aOR/t/uVyu4LJJqrwiGjT021b+nSfXsc6P518KU6mg=;
	b=lsD/7RnWra9ngTKCwLbnoOhjYcvWnqDmao3pF2kxzZFTETf7hCrIgmTlCipVsZwpEDGj
	 CKk5tZxp56PQ+ZRFnbiLglTkYWEbwyyQO5uB4tylDCek5O+4Bnik3JkWDHN/DL/W3pV2R
	 odhwv0MibJVBC/cqfG75iFVlQH3Zfm6VKIhNkoEtFws20fopXbHr6huHGxnPODdaJ61IS
	 Cc/hjKb/DGGkisMu4X5E9Fq2aEBYZDckvsjNGZ69S4vuxJGI99rFsSXBDLNfvHJ6XiPGc
	 8Bwg8Bg/aDfzJlF3KVvBPp44yWRejvAHhb75lK3DcSxbdvouXVJeXKNRd7hAEnfYxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C37t0Dur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72906606A33A;
	Fri, 11 Dec 2026 10:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C37t0Dur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE901F0093B;
	Fri, 11 Dec 2026 10:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985812;
	bh=5aOR/t/uVyu4LJJqrwiGjT021b+nSfXsc6P518KU6mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C37t0Durm3g0rBnsl+CNXhQrlbYZKsdPokzquZkNO8u1IvbjMHlcUM2XuxbCA1evF
	 clc39k/+iUgdBu+AEtt4Z66LlHxrqogGcSAuevfoDH0/FESoeOSJVHixVUbyX6GZeg
	 QBvOcmCovpXuHDK0kS5CKeERZM4IRCTmh7RsBUJ8hgsd0/VDugHHA8oD8801+fbNZP
	 TjUIiNNMiMEnR+GbxEnr4KglfQmpqDq4VEc5lSnQ17/r+ZGpHBWpSiOO8s9YfoMRd5
	 xcvtOf+OeKrtNuIPZf8EBfl946JmCtKSgt4WbmvFZNE2IjvveMOTO9PvOJOuKwnCMs
	 zLXqYYLPhrGVw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Gavin Liu <gavin.liu@mediatek.com>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] tee: optee: Preserve notification arriving concurrently with wait timeout
Date: Fri, 11 Dec 2026 10:40:38 +0000
Message-ID: <20261211104200.3403178-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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

In optee_notif_wait(), if wait_for_completion_timeout() times out and
optee_notif_send() delivers the notification before optee->notif.lock
is reacquired, optee_notif_wait() still returns -ETIMEDOUT and removes
the entry, silently losing the delivered notification.

Check try_wait_for_completion(&entry->c) after reacquiring
optee->notif.lock and clear the -ETIMEDOUT error if a completion
arrived in the race window.

Fixes: 14ca6401d870 ("optee: add timeout value to optee_notif_wait() to support timeout")
Closes: https://sashiko.dev/#/bug/linux-f8336f88-5583-4ce3-84db-1dd236ce0fa0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/notif.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/optee/notif.c b/drivers/tee/optee/notif.c
index 2bf5ce397233..a535858a04a2 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -77,6 +77,9 @@ int optee_notif_wait(struct optee *optee, u_int key, u32 timeout)
 	}
 	spin_lock_irqsave(&optee->notif.lock, flags);
 
+	if (rc == -ETIMEDOUT && try_wait_for_completion(&entry->c))
+		rc = 0;
+
 	list_del(&entry->link);
 out:
 	spin_unlock_irqrestore(&optee->notif.lock, flags);
-- 
2.56.1.987.g2ec0ab4260-goog

