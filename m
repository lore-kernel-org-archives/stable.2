Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385122;
	b=z4bD352JANC/AAShYgtFwsbge/hzQyaFyd+BUi1qETltkjZlKm6e9SjDXPyscCgrp8/6
	 4wHchhmn96qar8tDmV6AIlfaaZODxx8XlQJHoCMNKgT0weeBLmFwuXmdMTB5jl4PcUwBR
	 7sHX/iij1p7/6IeIMGwKABKZfgTuP13hqWYL0POiQlXfy2IxwTxYdn4ypkA6l3yf6ntBl
	 R2iL/pLMGLOwcWiLpGS85C6AxEdiX46w4yYcYE2JWwUU4vlqXHufxG8eFOT9RBt0eAKQq
	 PsABSTXsIwAtvluz8DIVIzQT6pK69jwx6asbYCaSV+K6/quuBDjHyAP57HYDEISogqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DO0Nu3OGAabXgXMCrqQiADTkslnnltBr4QBkfQof/K0=;
	b=itMoeVrySZePGUZry6Keum105lhL3Sog9rMFl5t6MDoq3vFMWFEFZqMoqKGqu1+cGOH9
	 i1whHALIRyIQI20EAh1/TaaN+GeWOJewSbsg4a8VZiPbTj1twq6Es7jAhLLDCIGePkKep
	 CW1wO1BVYOaChVgTz2ocYP577awmPGEVodMGaMHCAal+tZKqniy9rMHPCVGXCWBlH6E9q
	 hdwGfU1LSKHHLbSeJCuHbssI7mplNjTfdDyMoFuhkt3WwRiaia4JxdXZ59yADF1K/f82D
	 eLb4ahk4DdwocXg8NBYH0HeBIAG+XSsOc/3IfdELKdO8n/SpEG9V6+S1nD19dluJwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByPHl0qG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC709606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByPHl0qG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DED1F00897;
	Fri,  4 Dec 2026 11:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385122;
	bh=DO0Nu3OGAabXgXMCrqQiADTkslnnltBr4QBkfQof/K0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ByPHl0qGsNz2p+CDuYnhMNthhsCL5Je5/ZFwsNbQ/gQze/ltf1vUWMDALYe5NSX+1
	 46EQPJG19eyBABKTVQd6fEBaZa2heCH9lXOHdcQeBcPNbs7JeVO/LIloiyVMuJpDMu
	 7sk5EU3Y/ymPH0KoVgoVP56Dvq9JZQ+hvUKrIfrLjabh16QSLUhpss/cVmGSBJjFyb
	 6AMe45ISmhI25ILpgZTTNmicV0qTprOLZVQQaT8A4zRTbE+v2ZoDA4WWOkCuMFnjnb
	 Hw5kfl35o1pwVMB0mPzgSpFAqzhLg7A/yAZDSv6Oj7XVZreXNUKpcOOOaW5TxaEfjI
	 fEkg8jkKLkOGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing/user_events: Don't free an event that a dynamic event still references
Date: Fri,  4 Dec 2026 06:52:00 -0500
Message-ID: <20261204115128.2854821-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120238-surcharge-headed-0d29@gregkh>
References: <2026120238-surcharge-headed-0d29@gregkh>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 0fbdc293697a5d72dc985e533eef5155a1b264cc ]

An eprobe takes a reference on the call of the event it attaches to,
and kprobe, uprobe, fprobe and synth events all refuse to go away while
trace_event_dyn_busy() says such a reference exists. user_events never
checks it, so a user event can be freed under an eprobe:

  echo 'u:test u32 a' >> dynamic_events
  echo 'e:ep user_events/test a=$a' >> dynamic_events
  echo '-:user_events/test u32 a' >> dynamic_events
  echo '-:eprobes/ep' >> dynamic_events

The last write drops the reference on the freed call.

If the last fd of a non-persistent event closes while such a reference
is held, the delayed destroy now fails. Mark the event persistent then,
so it can still be deleted once the reference is gone instead of being
leaked.

Return -EBUSY from destroy_user_event() in that case.

Fixes: 7f5a08c79df3 ("user_events: Add minimal support for trace_event into ftrace")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261031212453.16116-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Dropped the delayed-destroy/persist hunk since that code doesn't exist here, and adjusted context in destroy_user_event() (no lockdep assert, LIST_HEAD(fields); int ret = 0;). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_user.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 6186474c027fa..f4ab091d2e6a1 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -823,6 +823,10 @@ static int destroy_user_event(struct user_event *user)
 	LIST_HEAD(fields);
 	int ret = 0;
 
+	/* If there is a reference to a dynamic event */
+	if (trace_event_dyn_busy(&user->call))
+		return -EBUSY;
+
 	/*
 	 * Detach the fields before removing the call. Removing the event
 	 * frees the field list memory (trace_destroy_fields() is run on
-- 
2.53.0

