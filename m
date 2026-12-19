Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686953;
	b=KEPd7K2LaenbEaYIQwkrXixbH0EPYaF+TlzWgvzuM4RJhIVL31dNnhJqtaFPbMoHJMbq
	 rZvz/SWh/Da+B7t/cYmB8Hw+FHZhET1kcOX0kFlx9jjFX4taWyHa1bO4XeTr3bxErt9GI
	 N1bgvASIOeI8JM22xBWuQmh/0XKCEhaxK2UczkgAkz7hSx3+nsjuE8Y3zUcimZh8w6nRm
	 okOzVYaZhIh4tsNr75qppybKswVa9FCGOvKXCXNEp78oS2hwCPCFgcL5sHCR029fE61+m
	 PDwxRBD+HXvrMH/kEuAR4HzUm+DG8TyA1K6Gizc/BlGbcKomg0JGCBEIsyq5OTRlTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
	b=eDu7rRzToKSmRyrWT5EqE4wepcWoGDM28LO7e+lfY7Hx048EV5jXlBX0X3DbnX5ZKGr2
	 rESc9NVAr8SBUhi6Eq/CApFHJkPyS9BDgFtg9+E2GEePn65N11uU2+26uP9+9EaTrQgFJ
	 B39g0phv/6WxOGXbmCxIjoXQoU67a9S1bsLwfD6ORST+cUPcfpvhHwZ6EJMdNsuhG8sIC
	 RTTrZGiIHuReE/FNet5WXGVhwPphNs8TZ3UB+PRnpFiSiSrjdBNTCiKfl5I7gWUA0XvJ3
	 rKTtn8blJ/MEriMqWS5tNWqRXaWth01Zg0ClrkMcMFHFDZrNIttzb0qsULNCETjEG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A604A606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A604A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so16610805e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686951; x=1798291751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=BGbXxHL0pfdY3tn2LFA81NpdTxifIIFGL8pX0ngi/ZZmH8C7FymP/HW1WOsqDo81ok
         8QqtKe8EVHC5tsiKUdU3P28xiYxJN/0gpwFpFf2XssyZey06ms4bYxg6GtgpZFNA+EXF
         iyexI149jKmScsYofMGGVPZg+Guii01qn3wUViP56W5EdvIn89R8jyOhSrjDUUJMUhQM
         b5+JQX9+6iilS6yL+hZToFpTeDF7+OI0baapNOrm28iFaRj91KSdvFVyiVMLDiosQAr5
         v0h9UwIxMUYGiROgW2hudl89+uUuDae/LYg5zZM+SjeFDAaM0I/WSJ3AOxbUDKEYOEx/
         gxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686951; x=1798291751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=A5yqG18dYaA1zT98VH7sahuxrVCh5wBAUg4IlDWXzqDdHyqYQ3GTnBGdraNxtqDeGM
         KsSjg3aKzlIR7rYUglvzRo33uoyqeiVrjknTV0aI9ase9fkMtaxPhCuGHw2JoARY4Sdh
         NdnXzvM22uU6QCsVG+USIqtfCJozCpI4oMlWT/Vk51WFfFognYg5TMwzeYUg+NLQqoHO
         eUEhsYaf0XI0odtWZCil3Lvy3telUXVg4/XV7uy0kX9pNkqdh1ZURBOg9EjF3FMOTyYu
         CLb93SOrt6zIE84/c/MuEtwGLm8kP3pZIkdTJHYiRjB4RzOGdkTzUA/WPid4/hCJGIZJ
         Y85g==
X-Forwarded-Encrypted: i=1; AL+hErGV5TzUiqqHOBycEFzj9t9VLgDzqc0u9FnZI8DA964Mb4tWZFWCi2HzdH6dXGOBPtmkugkRBBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0fJImGHwqlaWXA5XrIMW2tywViWIkHkL68022DU3WJtQakizK
	CUrwHYw8S6Rz70w7puryf35wyiTCiIHOu0URdIuqDyEV2vnCSrh64d0K
X-Gm-Gg: AZFdTZfKsd5VdO25Y0W82NqGcLSU6Aiacp93SnY1hDkRaB4utmHZDlvRQp0lB1z/S+v
	ZACXgbpwrBVQ95Hsj2yeYIomDlA/XdBHXbRAzNV+Q91SXWf8/qJPJB0B3f8Yz35hc+N51bT+tgk
	kd+/LigzkfqX2zT8XFCrse1BVoLUam3tXwWz6Vnz6wQthojppoJd8U1dyEls1vV5Nrz7MVBBO73
	RXgZJyyYALxvLy7+dYt6H0qx1yZn8+lK7LwM6lEoeUW+j2qdhjJpDtN/eqEQV4uK9wG4aqNKJ3d
	iSMflS5YIj+XFF14Y0pMsvVeoQZpaOMSsv9hSqUFZfBwqE4yQE7tRaAbMY4jnTygBDX5TIOiP9s
	3bEcPJ/MuUl0VcnSfo1dz9M/INdE9j32/MT0KSadyS2UhKTls/bG0CglJozeFpuVyD+SQpZshuq
	Wvv71HaJx3h5yPrMCMqUM5TRgiFlno0UowWQ4u7xdRyyOmppMh2hsZ3G7ay61IierXuoDFxp9Sj
	SOsn4eQTfcZqDS3jcj3iEXPzgNijQ/M+mt3Qy8LuZeO07Lnfj+0gVUFFInKmZ3WjkKe1Vx0bRol
	yel+3Mbe3qin/oicslyiKQ/0ptMLHDQ8Su9ssQAzzaE/Y1ZoNgnx0BHmnD7ieLWgiiD7dYJImhj
	pnOEMji3DFJIYMno/NYZ5sCeT9X2bKpyRAAM=
X-Received: by 2002:a05:600c:4f4d:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdb28c2766mr24194295e9.34.1797686950780;
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm3156504f8f.17.2026.12.19.05.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Drop the buffered event ref when removing a filtered event file
Date: Sat, 19 Dec 2026 13:29:07 +0000
Message-ID: <20261219132907.132188-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

remove_event_file_dir() frees the event filter without dropping the
trace_buffered_event reference taken when the filter was set, so
removing an instance, a module or a dynamic event with a filter set
leaks it.

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index b7246a0c6edd..5a22e449173b 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1364,6 +1364,8 @@ static void remove_event_file_dir(struct trace_event_file *file)
 	eventfs_remove_dir(file->ei);
 	list_del(&file->list);
 	remove_subsystem(file->system);
+	if (test_and_clear_bit(EVENT_FILE_FL_FILTERED_BIT, &file->flags))
+		trace_buffered_event_disable();
 	free_event_filter(file->filter);
 	file->flags |= EVENT_FILE_FL_FREED;
 	event_file_put(file);
-- 
2.55.0

