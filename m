Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533430;
	b=oQrX55hwFBwcmtbT8j45XrMaFweA4Lyx/DqZlVPBJ4s8hZC/gNKHTXtkGBN2pvOw6LMs
	 xLhCzSKT6ZFq2Eltc8YNDDT5+f2gCuj5Owu5Hv2MBLeHPtdjjPIQI3T7PAVupOP5rVk/o
	 SYv9Kjy/E4Ic9mw7P6mLWQrjEFXXbEmr1ZoVEPC3Ho4BkiiBr/iEy2ZFIFtkUY7VKvvmx
	 CaVkZJxG7n50rxdiFJb3vgJcLvRQRSx8BPzl3NXUlCMDQh0X2bGYZY7HO/9xWiS+7nfHx
	 xZ1uK/Jxp6Z+b9hohcijswBAO1TmLAZqMjp3qAsybTv3yZwJbZhU9pKtpBzkufOBZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/s3lVcRXltroLRPshxzSNoWZccqxnXvb70TVoj5e8+A=;
	b=Ukzp1JW3BidRZZD98pDvfvT1i+qFC31oduppaKIyFUNCLSZoj4g7zz308GB3V5Z9LCTB
	 PVbsSvR9or+kevRadTHc6hKfUnfR4zOfYSeGsSp0HWKjQn+Fw5sqMcwmiwTQ815rCjDr1
	 t2aL5kTGY+NrVzBQ/B97Nz8wKgtDJ/ifO1gotBYmIhjlEUvT355c7JwgMUZeOD0TdgEc2
	 sHhsGmrqe0Z5WHUDup4Cg2NwOFer2S4re2J0CL9Jfqm3LMVrQvkyJxZPjcJXFgcmwhaVw
	 lfuIPqAMNAXIWX1aMAGzv1IWdz+uRNI9BSUfJbenUqTFj/fkiDLrKfi7mhoE+CSUtlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGD5vgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE05606C9A2
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGD5vgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E39B21F000D9;
	Thu, 17 Dec 2026 18:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533429;
	bh=/s3lVcRXltroLRPshxzSNoWZccqxnXvb70TVoj5e8+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UUGD5vggciCzdVoHZAyUnKmoUUavSinECUGYZhPOBnDKQG50FnIDGD3BEYuEycZVd
	 s82dUvOqW6JMygRrXepeqhP6CHFVd8EWlFY7RGEGdNkHiL6cyh/nwYb9ekdmzXXVBq
	 //0epTTK1bJXWH1z4sWyema69OTffe6/2YBdex72MAxHEcKx0XRgUh6qEDLGmDxoCK
	 vUiIYu7EBZVI4e3T/9uFXmW5Y4lR/Ory56RBzNMPAg+ZvOjLf7AmgRk05WQiwlSm3m
	 tk6/ZYk1RyqCw4u5/JfrFXW87RBH2z3GOt1B3EjPqTZ2MNpm1ExCGt2ZPRJjaWyBdQ
	 cWr7EDN44sKew==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Usama Arif <usama.arif@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf/core: Don't let BPF programs read an uninitialized sample address
Date: Thu, 17 Dec 2026 13:50:27 -0500
Message-ID: <20261217184929.3612452-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-vibes-snowfall-a587@gregkh>
References: <2026121650-vibes-snowfall-a587@gregkh>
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

From: Usama Arif <usama.arif@linux.dev>

[ Upstream commit c9ef606bc68a7bbbaa5fc9cef968a5226c12a283 ]

A BPF program attached to a perf event gets a struct
bpf_perf_event_data, and reading its addr field turns into a load from
the perf_sample_data the sample is being assembled in. The verifier
allows that load no matter which fields the event samples.

perf_sample_data_init() used to store the address unconditionally, so
the program read 0 when there was none. To touch fewer cachelines, it
now stores the address only when it is non-zero, and
perf_prepare_sample() fills it in only when the event samples it
(PERF_SAMPLE_ADDR, PHYS_ADDR or DATA_PAGE_SIZE). For all other events,
including context switches, cpu-clock and hardware counters like
cycles, the program reads whatever was left in that stack slot, often a
kernel pointer.

Kernels built with CONFIG_INIT_STACK_ALL_ZERO, the default when the
compiler supports it, mostly hide this by clearing the struct on
function entry. With INIT_STACK_ALL_PATTERN the program reads the fill
pattern instead.

Clear the address before running the program if nobody filled it in,
the same way the SIGTRAP path already checks PERF_SAMPLE_ADDR before
using it. Events without a BPF program are not affected.

Fixes: 7b0846301531 ("perf: Use sample_flags for addr")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261119211235.99805-3-usama.arif@linux.dev
[ sashal: Adjusted context in bpf_overflow_handler() because callchain preparation is still inline. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..05a306e302439 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10302,6 +10302,9 @@ static void bpf_overflow_handler(struct perf_event *event,
 			data->sample_flags |= PERF_SAMPLE_CALLCHAIN;
 		}
 
+		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
+		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
+			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
 	}
 	rcu_read_unlock();
-- 
2.53.0

