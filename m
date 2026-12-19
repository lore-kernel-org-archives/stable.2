Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708098;
	b=oQTjlEqYZ4pcwoXKB2G5hhTPrMNVhfGQg/C0k5qYKvvteOlp55dzG+Vc9gsl1jHcxX1f
	 jMjrIzWQX6QtZ7cgt0rtodXI2xdkMT022wQdWmAxf42QQ2UREekIvrlopQCW40YPHWl1J
	 lAiMGSsXjHO7ljykZPGVU+sX+5NgjxhuUecrVlFrinwgKhkC3SE51VOoTCOe2076+DSbY
	 oUUszAHySTejAs9WhS948RBRkem3O4b0oES4orfvhGHkzou8Id0MFd4ndVPMCidx35J4c
	 VBzCGvgrTsqAwQOaLWDsjJTkoEJLulsk/+goknJX5KelynQxD2b31sAslN1pJ1IQlbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
	b=YRY7NJys3ql0+JkDHzWMGO+lhK2lueIGO/mrzSbn992hvyc16ATEIcEUab4AQxq36PcV
	 t3pSQj7Ozw1vkWdm++BSgP6uefO0FVy+YrMOA7WPdR/EvfcZXVEAyyY9J/fKeo3vEEYDh
	 pXxppghI1MXVObdcnLByfzTVlesaD6gdcIJ2A9QjBKHJFo1qa3HJSnr7txobV8ZSCfzb4
	 /L+f8Z+loRhTKdi/7VJwYE9GRRv59A+IeQ2QXUerpl36ObSwCA2AiuQoA29JXjSTzBWaI
	 cS+nrVFRBQUtOn32HK+G7yG0C3A2LM+uWpsN2BgJEEb0AZMtLQn1Q6ZXUIL/tmxappA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MThTzRA2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16F2606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MThTzRA2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so16551695e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 11:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708096; x=1798312896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
        b=MThTzRA2CLBspzL6EuF1TWtEdGLN7f93PPZ8/kutJfGonKSb0kKN6tCdEUjem/mRn3
         FwMDIPR94Pf10Vwv0lH0+O1yxPUdpJt83yS6jCCx3jbsdT6vNnDU9sETVhZ/CBuOTbDW
         6XdIJb00xPGdDqytdOboLUzFwuBSS/Dm4CKqZcKNDgEbJpYL9+JEVrlHnD8lG+tIeysB
         TB/CbvskURHC5eTEOaZZqMCDekatNeT3mSGoK88uJl8FBL0EcxD8PRzcy4kc8YCXJqNw
         ZFggAnjevW4gAZH0i9Lpl/4TI8Xc5Y19OyDmzBIPedYsOThRuZdCzdI6j7mni+mOqeI4
         zdZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708096; x=1798312896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
        b=XzUZ9jEo71R7MTKGmHM+t1w8pt12himV/leTrggZ1IO9eEiTGbD41ND0IEXfMgsozE
         Jck4QkflfNVwKkoD3ET2MiWjG9XxgkMoECD3ru8jwnATBZtvi/qltG5xI1jbmkqAXMR+
         BbFxIUPLL+6aP5+92AxuijZ7YIuMNkuIOKusfy2LOeZK8m9VNxjn32FizlytJKhQ5A+U
         dBgKuhlOUCNm7vejvMnmXWciwwbvmPk7MPmu9zpJ90ufxwf9UuNgOpLWH6sPoy22IFBl
         Rdeg6s8qSgRHDVlFcnwqfG82/s03rAtDYjx9RcSK4/HRkyWdikpSgyCwT+FaY+gwrBs8
         I5gA==
X-Forwarded-Encrypted: i=1; AL+hErH+EZfaMR2jQd+2IWVgKTzOPRGlfuI+TCm+XHCa5U3scnw8PXCOykHMZ8M9bAungdbgg/2LAg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs4ff+l5pVkwE9NFSEtsboXvB8t3LjMyt6zOT+wX/q4WyoLrsT
	nOn8HZBFRmzoP5XIjnjRwJ/9owq7+QNUaEJeqMYJXrhNK7M7pot+ZM+g
X-Gm-Gg: AZFdTZdaj4NsO5/ZFfwLPIeKV0a518os92GcK11efBmNZ5ZRyxJ9YMBFQakAbw0Ny9W
	L2xXau+4NUbnSR8uIqQuIh2MC5j1ptCD6CssVLEMdagitRsRzlLt3NgQwxCJe1CF6ZgrCAkR2RP
	vZY2dxu5JJURomyH0EjMyvMhdUV5XVkih4sTvobwb9iFxuJDgtB/6oDZtm11wZ68eJf+xy1UUcF
	mkD3G2oK2clj1QjAZddbQwBeON7Y+l/MeWifmGWiQhihfIzvLmftrjvT4pw0PLCrSTtGfInbhGi
	Fse0vh0yFz0+dl5CNe4U3Gzo2kWJ/kJAvszhjLHiOP6Uq72jAZQw85xVeCj+HlfekmX/zdXxbGU
	i0sRhM83Rir2Y/DloFsPLJdXbkNROgxp3zKM5rf8SxU40kI7dhETtIzAfSWnGwB1x609msSD+/Z
	9bSpqcdfGyh2OF/C896jmrt4GCXvSLM7I1f1S6MTuNXDKeL6+KFL++9c0vOV7YUdNqVE0MsDo5l
	bI9qQWyH5S1i0FatyFjx/fh8H6UaFqxoU+yHBFGhRBbzPjlIbjpmUOMZ7NCA4xPheqAhda2hEeA
	If/XPb2d25tDC7+DDBNhM3DbfT1oNXU91vttwp9l5AFgCcewvTGu/B0DQfNqyDaKdJBCfseMA9x
	SxYEHJ++48JXnxIGMhVAO0ABMQB2Py/8vKg==
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr45119135e9.0.1797708095824;
        Sat, 19 Dec 2026 11:21:35 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm62519825e9.13.2026.12.19.11.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:35 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] ovl: refuse to create files owned by ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:30 +0100
Message-ID: <20261219192132.26827-3-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219192132.26827-1-amir73il@gmail.com>
References: <20261219192132.26827-1-amir73il@gmail.com>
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

With the override_creds mount option, creating a file, directory, device
node, symlink or O_TMPFILE with an fsuid or fsgid that the mount's own
credentials don't map gives the new object that owner.  After that nobody
can chmod() or chown() it through the mount anymore.  For a regular file,
open(O_CREAT) then even fails with -EACCES, because those credentials can't
open the new file for write, but the file is left behind.

ovl_override_creator_creds() creates the upper object with the stashed
credentials, but with the caller's fsuid and fsgid.  With override_creds
the stashed credentials can come from a child user namespace, which maps
fewer ids.  But may_create_dentry() and vfs_tmpfile() only check the fsuid
and fsgid against the user namespace of the upper file system, and nothing
checks them against the credentials.

Fix by returning -EOVERFLOW for such an owner with
ovl_creds_has_mapping(), as for chown, before anything is created.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Closes: https://sashiko.dev/#/bug/linux-d948d237-c404-45ea-8a5e-c908c05aa625
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
index 8fec18dc5fc75..6a60961857f73 100644
--- a/fs/overlayfs/dir.c
+++ b/fs/overlayfs/dir.c
@@ -613,6 +613,10 @@ static const struct cred *ovl_override_creator_creds(const struct cred *original
 	if (WARN_ON_ONCE(current->cred != ovl_creds(dentry->d_sb)))
 		return ERR_PTR(-EINVAL);
 
+	if (!ovl_creds_has_mapping(dentry->d_sb, ATTR_UID | ATTR_GID,
+				   inode->i_uid, inode->i_gid))
+		return ERR_PTR(-EOVERFLOW);
+
 	CLASS(prepare_creds, override_cred)();
 	if (!override_cred)
 		return ERR_PTR(-ENOMEM);
-- 
2.56.1

