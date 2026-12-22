Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905982;
	b=jGwgtBDWpkkVBS2TNV4BUoDDYG7ui8OteeyR8E+ltSyvIW0ZZDDEgllbGUPdww+REytk
	 jpm04VqK68THqggA+5ggFADPfpUZnLXKdx5hNPFcGaf9OPusqA54p1gioHfxMN6tlZVcp
	 sHHAkbTuom8+g80I7WmyxWs5HqN21+wv85/dRaOfcFKhRMSNO5fh4H8b46FmR1MaWGgqx
	 x/gIfBW9bBGr+Qb3kKUt6pOKLQG98qKcvmnyIhzLEpYw/IAW1ubnBRQTROIgf8Mggi4DW
	 r/4lAXfNn+KgEGxuKdZIjs7XhOU6ZavrJlUlppkdeqdIjX6R1sUNoc2zVoZOVWiyVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
	b=djFw7LpvcDbhHWECZGlXerPn4AczsnZqoCtieLz8qZUVpWXpS9qaIb2HgX5CsK0aV7el
	 9SQCSwaYxbiPmJjLJId8kEfhv+qL3zLFGJuBqQPmdjlLfIY/96FfD29+0geH1+rVtBa03
	 EW0Lp+gXH5k94DPx2k5iSFCFmkQyrHl+Qu4l2WgOfJTGGIE3atsNuptu541AcKI2cbm8t
	 Lxh/hZj+QN+IStrNtE4IxOT0o+NMsmn0Y2sOgNuj89O9BNtGBsj0SMPJHoZQsYR3ZS7s3
	 2ZBW1y2Ao3Gj5VVIYbShbDs/a6BzXxN03solZcnhN0kNVXlOph0HXkCaZ7/O9qgbDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIray9fL;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B8A606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIray9fL
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so141536a12.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905980; x=1798510780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
        b=FIray9fL1XricIQQy/TTBdI6Um5ho922Cd2r+1WfvmTPbEesoVy1EQiCvdJKligtBK
         KC6mz4MQERTREZAG4O+duUnQyjlOkSi+TOSC2Y74UWjLw71byWFokgxl5sOdMTAb0Uam
         Ut8uTkSFnSYy/X1be3GDSh+FJ6/T89/y1UYvOxHN5lEftRitbqPoOgxDQHJ7oAEONrOd
         TgoT1PR6g9Gg3qs8/u4umid0MrGTU/cwTJgpmbWoFnm/J49W+wywlEuXXOmHnAx2EZGO
         XvkRZqEeZn5nDv1bWLDhXZW1UW1avrSGTK+2pgVOQo0UB5/A0xPaU2f8rClO528vNFtf
         cLmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905980; x=1798510780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
        b=PkdOOjihFD11sUX3E4o0I548FGAczyvYgfNcATpyvH/oSrYEc/XYD9SwiA9G7hFQ09
         bp1VUPpQnfijw7AZWTMZ9KsV4+d4GUs5N5DPdPK5xOERHOC3JUPTUUE+sTBxrzDzvaip
         LCrUuVVEE3XjXO6e1JPUikG7kDsIMQcRgNVz7VoEou3RWJ1ca6MrVsO9VLhwTpDk/EQ7
         15qk+JIB154UewkN97mh058b1HfHNW0IcPlu5I5PhhTU5jsUD113Hyq4kXKCzRccy4OZ
         2KYFrtgirh5ynnhcVmbaBRtvs166ezkvNloWr88qFdLZy3bFEuHIUXOawJIr4hZcgu6C
         bR3Q==
X-Forwarded-Encrypted: i=1; AL+hErH/znPhsuQcna2xuZwkx/rH5RaxuS+2HLNrHEmbC1x4gwMM6pB3QyQ1JPqKaaOolaEDNtF66SI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoZBM+YtHyJy/y9Sc1iF5ZVfcB7kzx+NZxRM8fs3q5RsfDptg6
	4iN4CghxkvaTcozsd+CER8pq+c/BSl1a9AdKk4/3kefg+ZoTbFZG8U95
X-Gm-Gg: AZFdTZftACQdfXYQ9JfrN2+eGL8NojuR4M+ePmfvhK5+sc2VOLKGmPAQ2uyjOJj+VVL
	LTqPvRzjZyneIgXaY/S1AnPnH+Geu6wF8gVS80DOCeMGtFBAtE7Pk2EuBIcFvTp8Srk0i3FMIey
	rHKofj0tLQeNppAFxpaBGFLfFhshqiwX7qPD0j34sHVWdnkBX70KFzcjMRAZ1zhMxAWfU9mS2nX
	JPCEpzdf60RKhXEwHmqkdnntoK2Qz88eWgcvskDThWFhLA7AcrL7ih9Wa41WxCr5N5SFwLTQoPm
	WwZJ0z1xl3K9UCmTZXkMWf/c7EjUXU5U/SS7rPA20KrUw9AroI6IQ/UFIq+MM3Kbz8xiCBFnGxj
	fTK6vYQzR+U6K/SdTgvjjFLwiKTYdOkwgw4xmK4Et4WrojRdoXSS0CYLW7ItPEL+d9RlW20JKqA
	ytrKZ+eGM0pFsHD8NeD+EB0u+abREa5Eps8SVetZk87qhRYo7C9xtI6fJsBNP9sl+oTUldRQZD8
	nlHHZzQbtI5bYPtsiHm6Ojui2F/lhw9hWXJbRynaWJmHk03mo7tMMBPqJAVszUrk9XmJLrnEqBK
	5gQCWJJcU/La+QKKGwPkatN0ytrKI/AEe7rrMGBOEyNs+ove4xSR7/XTWZ1z0dpD7fgReTyzgUZ
	DeVmb2ixuIZEQ52u1ZewB1J8KUAAIwi755KtzvZM1FWP7VCO1wi7buL4=
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr632805a91.35.1797905980190;
        Mon, 21 Dec 2026 18:19:40 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm2173930a91.4.2026.12.21.18.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:39 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 11:19:25 +0900
Message-ID: <20261222021926.503-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222021926.503-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
-- 
2.53.0

