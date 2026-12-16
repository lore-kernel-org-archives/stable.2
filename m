Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391003;
	b=KvrZ+AzXXHzYf5JnGnVz6ocElE9YFrTp2wban1cc0opA+xgUXJCr5T0roMijpZwvt9H+
	 YOKYcwnR/gbK5ETQ/QVTSWVyLxLN2zERK3xpljXNPA6UuCCyPRk862mWTmt2ehmSrimA5
	 UXoDyALPxgOZUPj9xZqoB2XM0E5UFx6ofniiT8YtVvri9A2DtjTjCV66dVjs2tB/1Udav
	 SNsW3+qw1f9WpuxS7c2k4uNFakPAtEnba9HdkTwRR0MMe6q8O6emOMORiKP4NuU64+NqE
	 gXJLyUGoJQm6XJNw8QrdaSPvfUgLTXABbbEQfpwJA+WnBicH+DLnc2IeV8o6XeJlpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KD2QJLezCHdKf4dhDN4gqp3Zr1dlMqbbUrTGcBPynGA=;
	b=Bm8ayLrH+B/yMHkofiDOOikf/jkxDlbu83FRBw13li2ha8BQkKFiD3mt+y4135jZR4pM
	 KehA94ocInHFY/UokW5Ftm6WL5squxZ7DlrzL93LiGeI7jXX8LXksh7hSHNgSKEb2nPgy
	 v6BKAjFbdUTOJ4HHihIJe6oVfR6vHNu/9d7yMM/XAuSUz3bcvtbG3N3FQeJ7p2sPIBqNo
	 fke3oD1TqKDlDMnXw7391Z2vS+DUC2J97TFrlAX4oCHoqp+a7TQcekSwHno1Gph4NOs3g
	 b8ekM8LnCLzhQEOcvqznLaRdlg91IdmGiG5fx6+ZA3Yge+7hSiojJ2RRdNXRWJq0tMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YytHzRd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A75B606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YytHzRd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570351F00936;
	Wed, 16 Dec 2026 03:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391002;
	bh=KD2QJLezCHdKf4dhDN4gqp3Zr1dlMqbbUrTGcBPynGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YytHzRd7gZ2LcSkuO1isCo/pek8iVtEcQzly2IFfHlNpWng8CKxxNjAkvYOidW9uV
	 XCe1oWF5VPgJsXLk/BTiRwLkv+oe7js3K1czBWdnSf+7v35NQ7NmJ4iJ5XNoVpUpxC
	 XrttyTL/jYSiXguwF6Pz0T0XVgM46s0bfA0slgg3pHwqDckdP0HgSiLZv7yWZjLoIV
	 VdSu65wgya9AIIyXrXBzCktN8VRHEXkhnlLH0xaYe2xCQKlHjp1m6Xx7ZZpP2id6C/
	 bChG4DzQ9fc0V9s9nLjQeLGtum7E8RGqZVYryJfpFhtCOX8U5C30GwtTE6C9SjmptQ
	 8vK6PhTK3bs2w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: hongao <hongao@uniontech.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/5] kprobes: retry blocked optprobe in do_free_cleaned_kprobes
Date: Tue, 15 Dec 2026 22:16:37 -0500
Message-ID: <20261216031402.1749891-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121515-passing-swimmer-7b9e@gregkh>
References: <2026121515-passing-swimmer-7b9e@gregkh>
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

From: hongao <hongao@uniontech.com>

[ Upstream commit f76d1c41b609b3e8f727fe681b7dd36bab71e3c3 ]

Once the aggrprobe is fully reverted in do_free_cleaned_kprobes(), retry
optimize_kprobe() on that sibling so it can return to OPTIMIZED.

Also remove the stale comment in __disarm_kprobe().

Link: https://lore.kernel.org/all/349359900266B25F+20260115023804.3951960-2-hongao@uniontech.com/

Signed-off-by: hongao <hongao@uniontech.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 49bb2f84fec0 ("kprobes: Cool optprobe when dequeuing from optimizing_list")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 9b4447879a2ef..89b06383c1ee8 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -518,6 +518,7 @@ static LIST_HEAD(freeing_list);
 
 static void kprobe_optimizer(struct work_struct *work);
 static DECLARE_DELAYED_WORK(optimizing_work, kprobe_optimizer);
+static void optimize_kprobe(struct kprobe *p);
 #define OPTIMIZE_DELAY 5
 
 /*
@@ -595,6 +596,17 @@ static void do_free_cleaned_kprobes(void)
 			 */
 			continue;
 		}
+
+		/*
+		 * The aggregator was holding back another probe while it sat on the
+		 * unoptimizing/freeing lists.  Now that the aggregator has been fully
+		 * reverted we can safely retry the optimization of that sibling.
+		 */
+
+		struct kprobe *_p = get_optimized_kprobe(op->kp.addr);
+		if (unlikely(_p))
+			optimize_kprobe(_p);
+
 		free_aggr_kprobe(&op->kp);
 	}
 }
@@ -1004,12 +1016,6 @@ static void __disarm_kprobe(struct kprobe *p, bool reopt)
 		if (unlikely(_p) && reopt)
 			optimize_kprobe(_p);
 	}
-	/*
-	 * TODO: Since unoptimization and real disarming will be done by
-	 * the worker thread, we can not check whether another probe are
-	 * unoptimized because of this probe here. It should be re-optimized
-	 * by the worker thread.
-	 */
 }
 
 #else /* !CONFIG_OPTPROBES */
-- 
2.53.0

