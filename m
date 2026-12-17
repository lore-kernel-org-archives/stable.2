Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512296;
	b=ADkojd29wwd4LXiUMkHyvOoWL2EEsaYM1XjGOqP/qM4ZyA6fPgmWAjlHyYPqlHlriHbB
	 15m+ZPTPF5SjhzAD8uvYREYNAIABEhw4xbGjuL4lHGmqojO+6s9ycQXKh9n4ez8aGGZeT
	 1MdNGZnXbJVH+vMeGn/WZUDGDEjiR1b8mTEb8uASYRtPQJ8xN73wYRH66IzNVQDj/CDrq
	 B6k5MSeLXPQkjBtiBleiAGFstYcjmbhx3lrAoy0h51oB70GLkATY7WyoERxRAfU5fznnp
	 vXlBdAcOwVKQkwWKfrZKtLoweW48fsZkQGF4PRp7eohHA7fzhLkwT6PFvg5UV2sOUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=geGB51Qol1ynv3XT6FUgMnrNGMFTrogirMDsoX0b8GM=;
	b=XCkcQ65R5F40/PleCimr6mwyEhf1T6Ms9wzszh+l1CAcDByIJiKlMZmL/p/ZaRPzes7D
	 uC3jBDoKGyBbSQ1/mlhSeEv37v91h131dVjKdk8ckdE18nivOCz3g1va5+jC3MSa3UyyZ
	 UqgFFO7H1f4ERD63CsPlnsySgEYKYUKneiYgjA7yfVPkEczWwbdFdDkeQajMGe+fi5ydW
	 f8K09MB4ucYiyb4XbYyGfXV7UIRdcrCUMJIULJwbAW4iy5acdL5wyXumB1p6KI7mRF3cJ
	 F19PCAHWy6gWq5Lk+yNOLEsrwJMR552JeosIEsLoVAacxYU8eMpU+WTHHlYYqmg+U9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxAnrnJk;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32E7606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxAnrnJk
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553eed3da8so105910866b.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512294; x=1798117094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=geGB51Qol1ynv3XT6FUgMnrNGMFTrogirMDsoX0b8GM=;
        b=JxAnrnJkndd3s72Y1+XGHbaU+RqpSU0o+iRzKD2BuKgWTKZpvUtp277d6Ai8j/INBX
         Tx5GHJeSO/rknTHBuONMWs8EFip+rm6iQiGTh4dwaG6hNsInsT0SG3mfhXqD1RL/dqQP
         4JmhX+hffHR0pAvXe9Evo/tA+v/qftH3mfqUXxqweGnZ0HKwvPmxUOYKsqZCeKdHCAJb
         dr9C4PcNQhgnbDPzaEGwk22HL8wGFS9vRZYTRPVJa1E+u7zn+u5hRGnnkRyF7PBn/MJj
         Y/6/vLNznmUSEUJ437wAq2psqJ3lkYQj7TwKxW/DfP7UQTPjKSeasQLWgCrNhP6+Z1Pj
         I2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512294; x=1798117094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=geGB51Qol1ynv3XT6FUgMnrNGMFTrogirMDsoX0b8GM=;
        b=0uPkYls+G4dtU6NEq5N9X/1mL1ZKlPSisX0KWzuNEtwqyV/NRBNnqt4wGDcLVs+mS4
         AoMaFC/p49YikG7YIeI++8NrZCbGKUmBINaQlHvWEblsAMwFjHlTiT9ZrKhsRGt8+bey
         jFHnht0Fl4PrnJJsqRi8XwulvMkgaAe1coHL0Jyf0GwVWq7I1YmNAeCfnkFykBPAZYdp
         hbevjvKJ0D5Tza1bLDK4OvG4EBM24vUMxP503haiAnt6+9W4FnPVy5dV+LJgvG6SvSiv
         OX4OMXo5qtKxHwLon9S2qOQC2HX2FJ6Q6f3/bCUbE7HxNHuhTkKY5oTYO+Pn/roswDg+
         nvcg==
X-Gm-Message-State: AB4q+uGlSmQnhfTJNYUPocmd6LYxdfSR3/WtBvH7pDW6fi+ACm7RMMLb
	LyBNq0bkQYxcBBKfpARa31192u/1P4cw6wdiFYDZkALVjRNmUyp+cz6fC6STnNkF
X-Gm-Gg: AZFdTZeJDdDMN2fBY8KxX/LQdtNhVXkN68vdSlF3TPMDPFzuhtITGC7cWqZ6cQcgEe4
	PAS+ZhF0CbCnJeQ80MRXRPyrNDwfJCzNGGP+FI+U2hipaAMiUqfYqIaXfOmOxUUpo+0MQIaZuiW
	Eb9IF+yFp4z/kTPJYdEcoBW0zSaJgNIFy9DIS31I8bQMo6j58dD9sXB9h49fHL1ejOJcn/+otG/
	Rl/wlfGNppcTMTZxDhun3SCySjlE2JmDRUdNut456RT/6tC3yQ2PouNZ7myaPXaAYJyNDGGQSc2
	8prIHGcVu76+slSi3ilcW0dQmWfnZbfHc063Q9nseSotxsxdj4k283PGjNjj5s/Stf5hqgnHdft
	OajCfQZQDBX5nuR5cMTsb6/7pyTu63app1faXkbZ/O9u1oc+mtfT+yan+ENIcSNtaCxGG20K8oH
	mWoMs6TQJJUd4EVEpcc0GrCMAxiqVnloaevLcEoJ7xMA31L7n8XROZg2mjyhOGLEyJmONR40IOY
	1qs2YTZeO8uGKNNoVtzdi5lkJIcXu5ddO2oMuQXVQDdVg9hbunNp2lhxkEWh1DSejxtxQASu2PT
	cQjwFOjvIphV9ecMEOxImN6ajEBfABQk+CTMAQpQjSIWRJIQkBXuv35BhnoFMLINLjnSz0gAxtM
	zxMhR
X-Received: by 2002:a17:907:2d21:b0:c55:90dd:4ab2 with SMTP id a640c23a62f3a-c56a3279ce6mr127577966b.3.1797512294383;
        Thu, 17 Dec 2026 04:58:14 -0800 (PST)
Received: from cherrypc.astra-monitoring.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm148434166b.51.2026.12.17.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:14 -0800 (PST)
From: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
To: stable@vger.kernel.org
Cc: brauner@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 6.1.y 3/4] proc: block mounting on top of /proc/<pid>/fd/*
Date: Thu, 17 Dec 2026 15:58:05 +0300
Message-ID: <20261217125806.194853-3-nazarkalashnikov0@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
References: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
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

From: Christian Brauner <brauner@kernel.org>

commit 74ce208089f468db26eddcc5ea58e50f5bbbc291 upstream.

Entries under /proc/<pid>/fd/* are ephemeral and may go away before the
process dies. As such allowing them to be used as mount points creates
the ability to leak mounts that linger until the process dies with no
ability to unmount them until then. Don't allow using them as
mountpoints.

Link: https://lore.kernel.org/r/20240806-work-procfs-v1-5-fb04e1d09f0c@kernel.org
Reviewed-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
---
 fs/proc/fd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/proc/fd.c b/fs/proc/fd.c
index 105d6ce5b268..671a45884304 100644
--- a/fs/proc/fd.c
+++ b/fs/proc/fd.c
@@ -220,8 +220,8 @@ static struct dentry *proc_fd_instantiate(struct dentry *dentry,
 	ei->op.proc_get_link = proc_fd_link;
 	tid_fd_update_inode(task, inode, data->mode);
 
-	d_set_d_op(dentry, &tid_fd_dentry_operations);
-	return d_splice_alias(inode, dentry);
+	return proc_splice_unmountable(inode, dentry,
+				       &tid_fd_dentry_operations);
 }
 
 static struct dentry *proc_lookupfd_common(struct inode *dir,
-- 
2.43.0

