Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617377;
	b=gRFvY3RJKirNhnhVUgfG1zj9TRHfdLaBAilgUHhkVX5rjjks+HVvdyRVFYFQ7Ep6/PG7
	 hxBrWpNdDT/eHM5LGdfx8aP3fM7JhdukME9Q2CxsJo7OQcjBHi7y5LU1unfW8m1BmbIBF
	 QLyETBu+4R6fjt9qdPxNyLi7o2u/AxECt4NrVdNL/LOWymBXG6W8Pp3hGdZdVAWE3NXnW
	 Ex8NfIel+NgrEJ0LAxXBiXPqYgD2vnJ/q/OVrrNLpu84mgVRbERyWGYmjqV8O6HMv3vk2
	 /9+YCLvkJO3o1jBapKz7OVyihuiORz8EhksJ0ztn0nAt127TQX+Kwtnbj0QBEm3iISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
	b=EMpZtU8TEyLjfyNOwTdb9KshSRuMnTU3BGFcN2FrJEZwowQJgv6BH+W484u76COjVaXs
	 L5P4fnowSWUATOYshuci5/ClJqenZn2rcqHZbfhtMYTYwio3CEbHyBOQRvLKOeifVcIsC
	 jJe+uo7BxOgl/riQ98jufLPPKbhrhkgxlJN0mF8jEn0HUIyqYZdhAB/TP8Xb9oTz+374X
	 RXd1h+sZt/cBA4HR69DZYW89CT8ghxLUt2PFoIa5lQoc5OolPxNfZ8puL0ZbWtVwZ/9bZ
	 FtAsge3loiW9xxzM8e5HkPeoVqKTFhA3WRNrC5QTsZSlihccjmeVtpHpiV9l+HlPyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNdy0kaL;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB38606A691
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB38606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNdy0kaL
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso3128865a91.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617376; x=1799222176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=kNdy0kaLE5lGx3Yu704lYYKkRrfJe/5QOszv6wGYLtZFt9PeJF+A9oQsl8qn4F7sX3
         aJ9kTkTu2tAzbAk0LUiwykjUBi18LbwAuQQgj7b6KIcTrDF4a4ZPDgNsf6YHzsD0ZlAk
         Sbzyqk0C1oF8+jL978fzQSVGwtW5mC8M7VTTetGGuOdZ3QWVZ3lXu3wl0b/2/i+m6S50
         J6ErR/cn5w9xj2AC5Ooyy0CB31fePuw8uI05Ybow05+xsJ3Q6HyXi6VN+dS6u5Mzo9+3
         kzhv0Ii8cim4aCJ0w4SCZBNzrVeGP3sOQFux1xHL731LUnWYs8vcYfKENHIo5zBDC3oC
         J9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617376; x=1799222176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=YiSk7+nWoLdgQ+fUgPAKsPgIsp1wLipNgF2cfUdPPgcZDy156Etj77HYIm5/9Bm6K9
         usDYztzWkrliqYKkuqF4f1c/XF7LBTEhEkwkgouhu+NeD9I+5Sm2Ld9zJRigbwStgo3P
         wbFBBoTGQUJpicJfP0C7XMzYLYVRhGIQaThhUyesbij8Y/cjI/Ilk6YoAbxF2JmJTpIp
         /4m3xLCut5aY14jM31caMrw+oH96bjPF53hPADXbLK2FPCkI6DWYQjAZZpbej2fF5CAg
         S373NIS1Snjt44RtphBvRjYa1M7X7lroZViZR4pYbUStBU9iYi/+vj2NQW8yxNtAWPUx
         ce7w==
X-Forwarded-Encrypted: i=1; AL+hErFVSwBSmrWu4zVA0AobJNJj9UeUDpK5nSJUW78+bbU7q72VEH42omLTCK2CfVcrrj/vHWGkZhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcte5UOUnhx/2dcfbYFA5Nk7LIwDI6mBhVnQALbVoNlVILgutr
	RMqApshpplNVAt6MpKYKZiOVRqm77/hQWCBye7J890WwExghYDJvzFOl
X-Gm-Gg: AZFdTZewFsBwPo7P6tv7eUGZfmiFIKGRpuOQ19EnzA9222W1Iewxqy7ijfe212gGWC6
	eYELc9r683U83+4jQ6oX1HcsL1QdXwFY06ZUyR+Uw8dv5Hq3IjSfjcCOkWacfomxDrKlQmYS38B
	kbWgf5GA+4pyBUqzIftAw+irebreTydX3QatcOB8S8T8IHyoK/TafaRDMCGjRBeJl0LKdrba+g0
	afJVVR+ETbdOa3pS2IoKGVOShH2AHioPkEdtjUGfeQiyHW8wLnD+wTxXdDpUcrSYlSzWDKorur+
	kCpJjRGRvMxRdNLqGBs1xq7jZPjXHbVxzdIz819g+clfRRCfxYOxTfpJ/6f58qlmfF5dpBx+vA6
	SOinD5ScM6scg/M7iw7TWzmeWRO8pep87T+O6LtJH2QBvofASPG9OjM8Gb4zOKA0eVjkQjSGN1O
	4z2Q6QOeEhknw5Xe0Fb9O74klEoOKOx81ND5IzwXIMvGHnBcI1D/PJ12bPWbzL0yWYvbOIgY5eu
	PUTk8lvJMktuiEf77tZsu7vs5eRS5TuPlryEzViZsU4kZrg0RGVu51K8jNbTqR9Ysk27nL763Fw
	hZrUoh8FVOIN3uo16uH5o6oy/3NQgscHjT5SKoKoyVksHHJ4DjuWSSbGlvE=
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr19386316a91.63.1798617375705;
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm52549369a91.5.2026.12.29.23.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix double put in the glockfd iterator
Date: Wed, 30 Dec 2026 15:56:06 +0800
Message-Id: <20261230075606.274038-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

seq_read_iter() can stop filling its buffer with the glockfd iterator
already pointing at the next file. gfs2_glockfd_seq_stop() drops the
file and task references but leaves both pointers in the iterator.

On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
nonzero position. seq_read_iter() still calls ->stop(), dropping
the same references a second time. This can lead to a use-after-free.

Clear i->file and i->task after dropping their references.

Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index 21b71fe286b7..44bd37c5be8c 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 {
 	struct gfs2_glockfd_iter *i = seq->private;
 
-	if (i->file)
+	if (i->file) {
 		fput(i->file);
-	if (i->task)
+		i->file = NULL;
+	}
+	if (i->task) {
 		put_task_struct(i->task);
+		i->task = NULL;
+	}
 }
 
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
-- 
2.34.1

