Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385804;
	b=1CJ99NHT1Yx2x90vwcENKhnQL0lhtSKKyvlnfHCPIx6sM9cGUGxpN9tlSTRiIJ1Zy1gX
	 Xa9pd3mPz1hihyh7s0bkAv1ogaGkdpNz+DDVwNJpdi2aNTNeRX1Y4qsZ378yEKvNdcnzP
	 ElydFfAcYXkGv+LaN0TnFl26q53VTTiMrTghl4IyZsQ4y9jtacV6JiYWyGFQGkZ5Oh9JF
	 L19aTrrkTH57C3z1ZYDL9UCwnogYHjYwvxwYq0q7XfqQPdcU5pD0E3TTW9NCEM/vI24c9
	 MIxP8MSAmuf2E1YPMtnzKSV6Wmx2RZqr0dyMJQ13nhsy48Ga1t8atDP3ffkbAXTcyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hEgYh8qrdgEiJpp9Y/kjvc10rdxkrGR+qF07HUeCUAo=;
	b=0y0aC1o2BHTvdsYWnZFMp4xOPBrv9w7qeqLYsU2Sb1oPNX1YdipK/Tx28XCRMi62EleU
	 u9H+6w8wEEgDIJog6feqtm5iRKbAt9/YFGE1lGePNMS6uG5S00+OX83XfZjErhomFFr5X
	 WO5pOyHMDFo/yAkeuXU17Lm83rftIS8ptGB899rYwTevnd9L7OUNRiUqtIefaDnCyqFgv
	 p4nXm3HsjgsfElBLZaGmQJA1Yw9uh5A23yL0ebFzL3SqsSi17GlqvYNpzLgc+immY9z1D
	 SE2rmQ3co4wcKGxWhFcsL+VfSl9ze8gsEg8Q5YmAeXfaHVO39vUGYudAjVW31y+s+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJKNxMbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921EE606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJKNxMbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6AB1F00936;
	Fri,  4 Dec 2026 12:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385804;
	bh=hEgYh8qrdgEiJpp9Y/kjvc10rdxkrGR+qF07HUeCUAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJKNxMbmLLBw3RdyXHAgLLQwwO9VXgG699vwoAuAU1VI9/9ZqrO99juMsWTIOlWgS
	 +sl5wR0O4hq+AVk1srouASkIABZ+BLk/6kxnEcD3aoljFaNXWYPGPc/HWHP2wiHN7O
	 /iTGFsoqyIuTzG6wM5DYbhB3k99hEf0FBvSxAbzpsdXWvGCPuoCEHWypmLmgqMPtWt
	 9ewqqeLjZ6FWX7ShrlZin3BuxWgSBn1KNWP7wVEetlxrvcgF+OK6LypP/2tma0SAvD
	 W80Watd4cjqxvdUqmWNKo5HAfDlbrKV7Tgu/Y2BKaVplXZ7aDYww/mo3tbD+M1ZoSv
	 roPphHmOmUVFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing: Do not allow user events to add a system name
Date: Fri,  4 Dec 2026 07:03:22 -0500
Message-ID: <20261204120302.2908551-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120251-derby-ogle-0d28@gregkh>
References: <2026120251-derby-ogle-0d28@gregkh>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 761a77e09577bc7e5fdaff1d11bbff3486a87bf9 ]

User events currently do not support the addition of a system name, but
the parsing does not check to see if one is specified.

A kprobe can add its own system name with the following command:

 ~# echo 'p:mysystem/kprobe_event schedule a=%ax' >> dynamic_events
 ~# ls events/mysystem
 enable  filter  kprobe_event

But if one tries to do the same with user events:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 ~# ls events/user_events
 ls: reading directory 'events/user_events/': Invalid argument
 enable  filter

It corrupts the file system as the event added had a '/' in the name.

Until user events support specifying system names, just return -EINVAL to
prevent the corrupted file system from happening:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 -bash: echo: write error: Invalid argument

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118122520.4a689710@gandalf.local.home
Acked-by: Beau Belgrave <beaub@linux.microsoft.com>
Fixes: 7f5a08c79df35 ("user_events: Add minimal support for trace_event into ftrace")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Adjusted the final user_event_parse() call context to the local five-argument form, since reg_flags isn't present in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_user.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 6186474c027fa..d259a0e3d9d32 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -343,6 +343,9 @@ static int user_event_parse_cmd(struct user_event_group *group,
 	if (flags)
 		*flags++ = '\0';
 
+	if (strstr(name, "/") != NULL)
+		return -EINVAL;
+
 	return user_event_parse(group, name, args, flags, newuser);
 }
 
-- 
2.53.0

