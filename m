Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871411;
	b=0HRFfEG+J3diWej6m6hK6fjn4M4zj35qlPI587fc7gCn0N2bPEVxEAkusGhVKmugwxI2
	 t+xk8WqZE9ux1PdJL53Es2LG36ZkjHTTQ1iotHDH1aKSM2F3hL2pQNOsI9kQifx5aSW9+
	 jhC0DcjuMsPRVb1CNeEYN3drJd7IZWzn9kE7iy6mh6MnDFYhAyuvSIHmsl9SWyxrwFGSC
	 /tWaNZVJgd1+UIxtmLzyLU9esqdQ3rN9O5/ma+KbD2QvpjprvkNrkX4EK5JbW3EfEd2dK
	 gfyguhyvD+6dgvOI5QAzPqp/hbeEVrp0sM67iqDyP7/twQmDEPl48lHbnrwwe7w+gqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871411;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Oncb4nGXNu0J3sYbCR5EG/ee139rIm/foA9BdMFApXk=;
	b=HXxc8hTs/hTVML+npU3uS/Ni6yhJd/Ps9cz8zJoGBar1+CCSWU2fR7nVptCmXCj9ZscI
	 +rYWk+uoXrRVIZRi8SPGRZb/W/yFrpMAV9nIjHbYStmY8i8LTbMimFDsoPsSyGF9Qtuu0
	 ulK0d4D/qVoYkkTiBXIJa4JLD2ds08QD7Vvl/kzKc3khhIjPROAwbfcpnf7cOLtyxnZVR
	 fFViJNZVsan5+gXvWoQtPYHuQQzSrgiKkXtGWVJwY4+pFQUxVyIGNrob5yW3ZNuljCJps
	 5w40JWFT5WColhZzG2h78atfctGst0BkcdJN+4oJzSnkLOpw4KfcR+GbEOftchHvFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUOep1e7;
	arc=none smtp.remote-ip=91.218.175.37
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300F8606A33E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300F8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUOep1e7
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y3kPI2Bcg3c1TlGbzXbkUGzmhM3vHQf/tlajT9XmiaM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871409; v=1; x=1797476209;
 b=TUOep1e7BF/sIn4dmFMvm8f7wbHF5Paq33Frz+N3xSBZ40uvvjJeTMS5PiLUAK9nf09ehF5C
 6cRXm5jaq3DkH1F7cjqolY6fjTd2zZhyihC5VBg2XRA7Bw2/eIejA2na+O69y3/oWBC739n8YHp
 yttnMqTHqqsUdndTCmIWrr7U=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 44a3e25c9ca835de;
	Thu, 10 Dec 2026 02:56:49 +0000
X-Mizu-Trace-ID: 44a3e25c9ca835de
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is
 not hung"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Date: Thu, 10 Dec 2026 10:56:32 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lance Yang <lance.yang@linux.dev>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <F9016C28-1069-4298-A26D-BA12653D91EF@linux.dev>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 19:50, Jia Zhu <zhujia.zj@bytedance.com> wrote:
> 
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker
> task if it is not hung").
> 
> Skipping the blocker dump in debug_show_blocker() when the blocker is
> also hung assumes the outer scan will report it later. However, if
> earlier tasks exhaust hung_task_warnings_budget first, the hung
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in
> our production logs).
> 
> Since hung_task_warnings already bounds total output per stall, always
> dump the blocker in debug_show_blocker() again, while keeping the
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().
> 
> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

