Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735442;
	b=Af8k1s4aWWObcVoH69InJGPWwOLd8KdmfWsQcL/bBgNsReDHt4qjTFAArxRIsujvAzEY
	 GqSODmODEBvvJXvHlW0HZT0FpW7b6ggaWoq8SmT5JkVd2Nh77O/pwqYaHPNnWtu+gyP1n
	 1ECWvRKeiPlqxcO1hH28NxKmgTv3dplmk7/QJPnV3bvw3BTATOf/dsr9+HBIFKp2Ld5nu
	 adws3r1luiUxCcWmbLTpz0z3uwPW19OiiqEs1GQzFCky+fh15W5V1skj2bzD9XDgA19iI
	 hmaSDt9ft1XOmAex+FV8oMh/86b7opQtIR7l6yToZshHjiq0jn3UJ6wfL+K4D9J+PUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735442;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JKh7vFET6gO0mfxP0W0S01CQWUecHE9ZcasNOu3Qrqo=;
	b=cF3ttnF4gdmqJODpSwRy7HqNqulvUZm6I2NWnZRuMj5qrkIatZH3wrTN6/70Se+O2pQt
	 03GivxEYKB9Xu05yCVc1kOVUU3EpTtkTo+X4q+3kJoKJU04KCPj2WdKUI5uORtH8RQqYv
	 QB0eRfIU+YlH9RmjSPEy57hLmJ67RdQucD+w3edtZacDuEK5OLdD4BF4zCTj+BSCQm/4q
	 glwWnd1XNBQQJWLEHGnvpT+OHhl+1ndLRKaR09VEjrO9U0PFBH4aZtfuHFtLGjkZ68Enq
	 ovhpbjG09T72T94xZPO4FXq+PuYsShVVqzzCOzUXu8nM+10bD9sy5/H1YORR0eCPBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=ofcnEDxv;
	arc=none smtp.remote-ip=185.70.43.98
Received: from mail-4398.protonmail.ch (mail-4398.protonmail.ch [185.70.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18365606A31D;
	Tue,  8 Dec 2026 13:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=ofcnEDxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796735434; x=1796994634;
	bh=JKh7vFET6gO0mfxP0W0S01CQWUecHE9ZcasNOu3Qrqo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ofcnEDxvMQd9ttjnBRhEfWA4ELopGKtBh2zMJCwoCvRlloi3yiYbVTfDgT2c+3Fln
	 TLsOrNb//g6/NtiTSZd+IzxXAWDLyy6Yt5c/7ovJrea+KEf9ZuztGkLwVWfzSpK5Hm
	 nggttBXrHvEg9Yn09/suDraB1hFewyDfFHs7jZxJY5rKtqQTI+eHExf3FwwYsGFNdn
	 l+7P+QymsbWwJmMbmKCuJyHJpHtw2Lwmn9vRswD2xjlWja/tmYWXic5ros3ab1EBhH
	 Crwexv0qkzwoZ9goR9hVwEZRlCX36Yr19UFmff75eWh4fSaZEtBOs5griYKFPubqrT
	 TzLJDnIiUFURw==
Date: Tue, 08 Dec 2026 13:10:23 +0000
To: Steven Rostedt <rostedt@goodmis.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tracing: Reject filter commands in perf function event filters
Message-ID: <20261208131013.ftrace-mod-test-lee@jaeyeong.cc>
In-Reply-To: <20261127130346.2caf63af@gandalf.local.home>
References: <20261125060411.445-1-lee@jaeyeong.cc> <20261127130346.2caf63af@gandalf.local.home>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: dc9c6628561042d5b3ef72d922c42b7a8efe3913
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 13:03:46 -0500, Steven Rostedt wrote:
> Does this work to fix the problem?

Hi Steve,

Thanks. I tested this on v7.4-rc4. It preserves :mod: filtering
for a loaded module, but it only partially fixes the crash:

- An equality filter with an empty hash and a missing module still
  crashes in ftrace_set_hash() while dereferencing
  (*orig_hash)->flags.
- An equality filter with an existing hash and a missing module now
  returns -EINVAL without crashing.
- An inequality filter with a missing module still crashes through
  ftrace_set_notrace(), since that path does not clear ops->private.
- Equality and inequality filters for an actually loaded module both
  continue to work. I tested these with ip_tunnel.ko.
- Plain equality, inequality, and OR filters continue to work.

The first and third cases both hit ftrace_set_hash() with a NULL
filter hash and fault at address 0x18.

Also, perf_ftrace_function_call() uses ops->private as its CPU
selector, so temporarily replacing it does not seem like the right
way to distinguish trace-array users.

Would it make sense to mark the actual trace-array ops with the
existing FTRACE_OPS_FL_TRACE_ARRAY flag and allow pending-module
caching only for those ops? Other users could still match functions
from modules that are already loaded, without changing ops->private.
The same distinction would then apply to both filter and notrace
hashes.

I can prepare and test a follow-up patch along those lines.

Thanks,
Jaeyeong

