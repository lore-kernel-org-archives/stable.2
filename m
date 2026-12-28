Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441014;
	b=u5Gtjjhma6W73b0Urae/IsQ1t4+SVzSOvmi6EaWYHgIMWirY/W8Of3I26Rmq6pgimH7k
	 tIXGxH0JZjEtRgeyf15Gg8qNwJ2dn8lKqTKy6HDJBlkn6Gx8frLMZspv9vlRr7MVO+8KX
	 T23e7ThGUTgu1J01dmXPLKILcRiQS+DBvQ1+7FlD9GIO6QBSXk1Icj44KLYdx0i8uDgHc
	 QEQBn6DwUxOhz9MViSDAFx1m/9FUU2oHSSXExZdYOQNquFHAU/XGVkCMSG+OMdK0EgMoZ
	 DCyMln79Omziya+GGPjqHGo/+KjvnWsp4qJpTBWERfepLFdkGMXfBCqloTRxvNogQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
	b=rtXHlICbknyJSnqlY6ZMulDteZhagqoyI6AgBH/qLrYoXpGk6qwCKCOv3J7LoY86L1b/
	 t5MptrWfkpSCS778KebVss85wO29n/fymEbHzOy8xsLHc7rjh+TS46aL4qlFeghnIHvqz
	 fzGQTLJnZLF9M4M9tmFhEBZD5oHrfaQ+0+iRWkEB+0Ppchht9ik5NYcxUr+YlcyAXo6G9
	 5haWp08pylh2EHEp13sxRzLZOdHI0KEi7YF8avDZgRl9206dGH3SeKmqknnd9mPnske8d
	 yQ99t7I2GJ9piiFRmD29+odDVOjZIu+7H9nk4g46UEwXbSn62Aw/3qIHwANdwZcbxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fm1/a7jh";
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B421D606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B421D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm1/a7jh
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681e52d248bso3280698d50.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441013; x=1799045813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=fm1/a7jhrGulLdoqJH9VkbT1dFSylQOaZv6veh1rO0YJGsTEWUbLebPMKFMYw1KHyT
         DAzaz/gbpL6a2X6ySbZ1KcbKPGWZWlX61eSH4dvbp4tOoJ6aBJvd9s7squ7cL30J7Lwg
         wTlP3f+XmYTZUlnGETb/hXaq2NwtrFjDCQZyfXdK5hVZg8xMoolSh7clX6xTAdvsviqT
         N+AQNHMdvGU8dj2n/XZ8JqwFjv2EIgSlTsJr8d6yshEX9xeCllvAvtDagpGBBvvExjDa
         Gv32zt2FKcOCcfs+jvgOMN1rTtJgKe37lvlsuCXaeAmo0qWne9LlEJlY1ZRsUwKFcL/x
         IWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441013; x=1799045813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=MAhJeQG50uHWk9rdkrzBh/kVY+Uhjy0lRiwY5mUClulOwhSOzaTzvbfexVv3AkypJv
         D9lRqeY1OTGB3NuJAE2sfB1AxF++5XSJjIB5gIIVK6G26E7Qy94jtfaZElj9OdZXFlUY
         3BHC6NJ+BlHFkciW6/QheY5zdJigpbgpIDqUnnDfZWUCFeLohaQcmvkmPguGcbN7ayxY
         073YeqkuE3NxZflrCjG5hfCt+joDilt7smTIOQTKfLqoYRc/E44pQ9QkBLud/xEqnhKC
         aJAaQnQXHbxBn4mlqGoZ5WR8h6WH1Rg9alDwypu0DKVLOp5wBZFae1gMzIeiiaCMoWGd
         8bhQ==
X-Forwarded-Encrypted: i=1; AL+hErFbOawnzcESljpUPSs6hsJAcF4dH9FxY482mPm4zUwu9uCB1YsKeOPA0Pw0d40eqfy7a+sXxpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvLPjLFqXF/zsLDYLmesXSR9CimT1zHE2JEVpsx8Wpkr5bvWlk
	zKKpHjjJFG6iySdQ16sPvX4I5YNgDCpSYOvoo9XJPyhIr5Jsxl1OLhZ8
X-Gm-Gg: AZFdTZe6TK8zZ5u0D3lut6vyMOpYQHpzh68V54Cz99Goz9dg+FNwjuZ5vRj8id3ZpoJ
	GWjphknzc4TCWqk97iMUhOGwr0Ls+YhaB361xy0pgZ8u5sHYvFOmQFlQJwLl3YGpDUY//wxQ/nD
	73h73c6EiM+mIS/YIsWvKJPmt0zDu+VAOJki3QBlzRW9mkNTLLbSUlBMGrCq1f7OIos61vd+IsX
	tmOyPiHR8R5BDzGYqIpnnaZeBDpmhYUOb4iivTc5bX0jo8DHXYmZ3JE1/NwVkeCW/xZxD74it48
	n9p3ygTCnThaayurcjrzJhGBeHkRAEkkmxXtKh81lo+VXfX8SpZEls9LXiFEiIANyxfYFDTJc+1
	BfkyS7QtCfd6Jx/ntrsAgmvJy/p/xwoN2AnEBT8yHoEiovfYeeW//jgR652aEGoz2JsgtaPd80P
	nVDU2nHIxAI9yp7wb/ORN25TfsIQ2P66x46bk0Szd+nePBQ/Hpx9xEMPuOqJw5ceBZtizaRm6Kr
	IhHHUqx9Xx/gSx9ekQCOmr4IltErD+/LwHeyjzpYaxltO9Qfw28kXPRoZGNqxrSk+5RcX4FRyJ7
	50FHNvRKwfIPR815g8bCAWSc30735IklkJvWzOZRX5cty+/tfKmGsU+f
X-Received: by 2002:a05:690e:1448:b0:682:2ee:6d54 with SMTP id 956f58d0204a3-6820eb6daa5mr5118957d50.89.1798441012752;
        Sun, 27 Dec 2026 22:56:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm11672780d50.13.2026.12.27.22.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:56:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	NeilBrown <neil@brown.name>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] debugfs: fix refcount leak of parent dentry in debugfs_change_name()
Date: Mon, 28 Dec 2026 15:55:36 +0900
Message-Id: <20261228065536.3742713-1-jdoh.kernel@gmail.com>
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

Before calling lookup_noperm_unlocked(), debugfs_change_name() holds two
resources: new_name allocated by kvasprintf_const() and rd.old_parent, a
reference of the parent dentry obtained by dget_parent(). So, they should
be released if lookup_noperm_unlocked() fails. However, commit d412ff9e26eb
("debugfs: Fix memleak in debugfs_change_name().") only frees new_name,
which leaves a refcount leak of the parent dentry unchanged.

Fix this by rearranging the cleanup routine. Move dput(rd.old_parent) after
out_free to release the reference of the parent dentry if
lookup_noperm_unlocked() fails.

Cc: stable@vger.kernel.org
Fixes: 833d2b3a072f ("Add start_renaming_two_dentries()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/debugfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/debugfs/inode.c b/fs/debugfs/inode.c
index d66a92d8e72a..c719d5371332 100644
--- a/fs/debugfs/inode.c
+++ b/fs/debugfs/inode.c
@@ -875,9 +875,9 @@ int __printf(2, 3) debugfs_change_name(struct dentry *dentry, const char *fmt, .
 	release_dentry_name_snapshot(&old_name);
 	end_renaming(&rd);
 out:
-	dput(rd.old_parent);
 	dput(target);
 out_free:
+	dput(rd.old_parent);
 	kfree_const(new_name);
 	return error;
 }
-- 
2.34.1

