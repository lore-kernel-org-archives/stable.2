Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414518;
	b=oKxdhnCuJoi50K8a3X9xRFQfUrK37fVyEhIBGIHI1o9y/ETjZCSN72TW+LYjNXJ325gq
	 01t9F0BjBggrUIhSlxecm6DP11fU1yGCeh9Fa8XElJNJWyg8YoaaDjnZJxYVhOmBLqoLu
	 +vuzGJxsgeauvijpUH7sPkOo3TbQ28e062gAx01gdLvsEXuETxYQUVlkhPnyJPAem9hOI
	 qbBJNnx035ZNnD0coA3AklG8nDCG9iSWWi/5s2qzPouRvpsXiOqE+7F0/RuYHRk3sYaux
	 SlDbq/+5fHV+N+VY7qF44p4tCzealK0RZJv06tQ/b+5J0EguZqGZhFrPolg/M27SKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
	b=KV4v/wgCX00UaXTaKV9OWY5xvPHm5mPIFWxReFyQJpbGwRQYcggPAm1dsJRlH6k+WtPD
	 7WgzxsgUsFGW6r4LDGdcyFcZarHpzi4KdVXAe41MdXbJ+9BRDgWB63vyCJJ8PGFNcmdYp
	 gXSe4tztYXrVhJD28EGG/ZWVQkuU4J2uC6wzyq5Pf6gZSKpZ0pocrHay/g4O0KInK08uL
	 ETs4Gd/CCCmYC0jgUaH/ZWQQb6JlVYgEgvftEdPPTsYAcK/or3hFvht8R3l0Jr83+Ixq1
	 8980GbEDT+E5MFQYFqJ82eBF6+Nwh69VTbVK3GxGMttdXx6adhiYQvnvDT54nqdAZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyKejGF7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FA3606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyKejGF7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13c94e364so2143113f8f.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798414516; x=1799019316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
        b=nyKejGF7Njd18k7VQnXtZ6IkbXYnsB8ZyKN03VaWXSMBMgi/rvPuvJbyWQ964/Fm4A
         aXNwt+UkZ0kI+NLnW1ZEGJ+NTPZR/dReSk0y5DQ7deMxyh7rd3Vagx0Z3/5GZaNgZ7CE
         q9K8TX5+kjextIjOq+c4ILEaqifWjldVzDAfvjHzq99nGO69Qt1MqAMNQJ/aCwrK56nU
         rLRCS+Y2Pp1/zpkqzRt0DfAkyyzKRYsN0LG0APO6IqnBp85Sze7/EmAABc+uViwEdS4Y
         zmsbHjrIoLCspdm/0rZ1rCQmvzU79Sppxv+JxLvgVFrgahRfmvLCaKDOkr+WkW/ZBYWh
         d3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414516; x=1799019316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
        b=golukXIFkpYREQPWUzrX7fJvApCb2ZgDDSujrinGAyEpNUD2/nvrAR9d9E8zSLHg5w
         vLMXdOE6gjSEKnyXoA2j8ubDXdFm+UyB0JSaFLdL8NLPB9LPNH5JVf892iW1/h9L077s
         vPok9PZvtLaPFtYPF3YkP0m7SkmHF2dOClYsCOKdPVpSrSpMobBJ4iRHQHU7gY0dj5/c
         5qB0nUcObsRXkFr2BVEr542FiYvBBOqn6LDLTrvc76ZlXQbQYJDze1mdTZ/SLdSyBNds
         P+DRyie0cId8XD110ZKotaRwiQp+GNyQfWHR4rucNGoMKs10RqG2pJVDYCw0tBKSUCLG
         J6KA==
X-Forwarded-Encrypted: i=1; AL+hErEhTjoOQHLR6pIKDcz5wMCZUHSSijkIrFVIUzHQRlvIQuoa+PswUpNjPTJVydoyYoLOpZgY5lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1tOQBq0Dk71mRiMiiExFMdXolb4mhmotla5Zey8HiK5JBFp6S
	DcjCRbfrHw8GHFyQZmhIyi42+swKkzMp9kqu1uczVlubP0QehEBz97NP
X-Gm-Gg: AZFdTZc0EpIkm8GXEnQguv9CU3zNOsyRcAwjm6JLsFlcKxyzO4BtddXKbc2bZOMaKE3
	3FuC+/500rlUY4B8FOmsGYOsSJHGhiVfhP3SyWdv8pfy7ZxoP09TFSMWGtsmfKT9C+8dGDRBxeC
	9MUstQq5YoMf/R5aJEMJ6hYOwzwRsjhHE7pBWprUpzEQONok2vWmeyA8PgUXzG94RKKfGkMiU2R
	FdjTKzOj/9fNGhTjckBCle45cQSxBVTr2b9NkrW6duOoQPqP5AkGn35iFXo65NJaZA6rCk7xtAo
	H6BVSynJwlWezLoRORxrHtGRbO0+l4hVuh6zVHG0lQzZNW+JonCb56KLuvz2yDLD3+5V0KZmZtX
	2YbziIgx/gSkZ03a+R0scJJPYbR43Snk/48zqNHmjFMD8TELMeypJOas95f9K/9TcjiiAyD7QqX
	ajurGINY+Riihe9zruW3ACkVAvoTIOnXaoDPCP2oQfe1KAN5uR1sUZDOUwJiJXs/S32+3CvxebD
	crpMN+vUFnoie5/FHQVH4TPQMphMHyQScLyoXABFiPojcNazIW7MEfhglJRRPBJwLQUqI8fkHK4
	ZTM1om6HvHSxbXgYSjzj5SVm+B2khuAjvvH2yXPzUexd3aQv/kNYyJ8yLwXsqSiR/rrdGAuElLS
	/mcci11fbt0yo9uTRuQ3I+4fWEAyeqoEqC4x88Ub3zRw51vNo2IoGKMDlSMdAHvjICrGg3w==
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr14373834f8f.31.1798414515965;
        Sun, 27 Dec 2026 15:35:15 -0800 (PST)
Received: from localhost.localdomain (athedsl-4449791.home.otenet.gr. [79.129.213.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm55309625f8f.23.2026.12.27.15.35.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 15:35:15 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org
Cc: ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] smb: client: do not reuse another user's handle for a read-only open
Date: Mon, 28 Dec 2026 01:34:52 +0200
Message-ID: <20261227233452.85810-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

cifs_open() first looks for an open handle of the inode that it can
reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
multiuser mount only a handle of the same user is taken. For a read-only
open it does not, and any user's handle matches. Before the commit below,
the lookup started from the open files of the caller's own tcon.

On a multiuser mount the server checks access when a file is opened,
with the credentials of the user who opens it. Reusing a handle skips
that check. While one user has a file open, or its close is still
deferred, another user can open it for reading and read it through the
first user's handle, even if the server denies them access.

Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
ignores the flag on mounts that are not multiuser, so nothing changes
there.

Fixes: 40e75e42f49c ("smb: client: fix open handle lookup in cifs_open()")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v2: correct the Fixes tag (reported by the Sashiko review), no code change

 fs/smb/client/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 15183235154..0b23395d625 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1615,6 +1615,7 @@ int cifs_open(struct inode *inode, struct file *file)
 					      file->f_flags, &cfile);
 	} else {
 		cfile = __find_readable_file(CIFS_I(inode),
+					     FIND_FSUID_ONLY |
 					     FIND_NO_PENDING_DELETE |
 					     FIND_OPEN_FLAGS,
 					     file->f_flags);

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

