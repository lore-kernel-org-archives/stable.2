Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385888;
	b=G6yAwQyX9swRHQmv3FUsOfNgpSlMyA4psRpq4cUFNzo7BhAqtK+6fNQWxMUEXF9QJiOJ
	 WPTmaS9YI8eLEIXhlN+iy3Vq23izvLD07S+eXOPFcYuDEw7yvepWJFNU4Fk8HA+WLJuHm
	 DFETfzCszNDkQC18gFAdarQTXBSalXInGNP15MIqgTz3I3yju3sbBUE7V/1CpMEs1c/6/
	 iGMDkwQFyi817Sh57W7xRMaGQ3CaR5poPMgfbf9GBSJzimdeXTSRhHIQX8tA+Vbu44Rwn
	 Lv1CyBD2V2Uu/luFHl/np0qMSPGIOQJHDQtXsPD+l/qyUZJbhfWCAkBq0AoobErCLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9ob/SOGZqsVveKqYaCHhu3zDab6lD1LkUoLu4PzYiBo=;
	b=x7uvAPCW0q92LjDWBjy9bPiSCjmxgaEao6qofb864qcU8YdLwqN5LyFJ5q4OvWWhbWqD
	 fO21hOMD2Yp1fTyO+ej0VxLMoPDRbLoh7VARCDZzNypneOcg1+Qsx55fMvQpFqHO5cV+o
	 DwF2zVYaBQ7leNYS+FocjM0NKemHJDftdGbpOhTwt6oWOa/X8tvqUc0H4OXKcGvDYup7b
	 mEejIbgvadIkyrFXKeMDYzax2AUtJ1JKz7DGILolGhToBqIpXNz0bnKgdap/UuObpY6Dl
	 KZ2jqnHg0cVk5Wi9u4L0pqKsOn4r12/RXl2bYldqt5fHS3W0LzeAViIGtIKUAqSMgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDKkMmEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F009606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDKkMmEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F531F00933;
	Fri,  4 Dec 2026 12:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385888;
	bh=9ob/SOGZqsVveKqYaCHhu3zDab6lD1LkUoLu4PzYiBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MDKkMmEdZLl9YXm0+CfuSaYTOPG9fgZXwl1/h70X79PgpEnHCQJ0bZtiHM+/tjtQ3
	 oZfjOC0i6twB+aIxF2Uoszdz8TuKYk8NBh8DcKOQug9Q2UT1usBOCb0Z+68K3vEjw6
	 5nsZ8s8tt6MaOTpKJknnSVnC6rm+JUX4GXwSlALLrCRW0T+qgDOe1KvVLA7PpPnEGO
	 mObzDlHaIf/vZr3sefwE8/gvR9SU4D1DPuhxDhIYlp4p5iJ38y6985pi6LIClq37jx
	 piN2YGzHbsDCezNMzN+DeP/Pv9S/0mHgQDGT1WSBmzvJi3QEFFEVN+X1QfIi00L6Ze
	 aVzakovbckZGQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] tracing: Validate user addresses in faultable buffer copies
Date: Fri,  4 Dec 2026 07:04:43 -0500
Message-ID: <20261204120418.2912195-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204120418.2912195-1-sashal@kernel.org>
References: <2026120246-immersion-rebuilt-0b60@gregkh>
 <20261204120418.2912195-1-sashal@kernel.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit c62206dfe9c80490de8cc2d211fb28eea4958240 ]

trace_user_fault_read() uses __copy_from_user() when no custom copy
function is supplied. That primitive assumes the source address has
already been validated, but the helper only checks the destination
buffer size. A caller that passes an unchecked kernel address can
therefore cause mapped kernel memory to be copied into the tracing
buffer. The original syscall-array tracing implementation exposed this
path to syscall arguments before the syscall validated them.

Use copy_from_user() for the default copy as documented. Non-user
addresses then fail the copy and follow the existing NULL-return path.
Successful user copies, buffer bounds, and preemption and migration
retry rules are unchanged.

Cc: stable@vger.kernel.org
Fixes: 64cf7d058a005 ("tracing: Have trace_marker use per-cpu data to read user space")
Link: https://patch.msgid.link/20261110054411.75788-1-kylebot@openai.com
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 91251e41eff82..69db6ce1fb89e 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -7522,7 +7522,7 @@ char *trace_user_fault_read(struct trace_user_buf_info *tinfo,
 		if (copy_func) {
 			ret = copy_func(buffer, ptr, size, data);
 		} else {
-			ret = __copy_from_user(buffer, ptr, size);
+			ret = copy_from_user(buffer, ptr, size);
 		}
 
 		preempt_disable_notrace();
-- 
2.53.0

