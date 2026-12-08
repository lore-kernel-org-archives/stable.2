Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755690;
	b=wdo1lviuH3bVVGgQNojcDgQyty6IETQYR214+K64wXhrxaGfBe6IU5+RkOsPoqfasUud
	 F3doUOsabsouIGVd/VtSEC4a0vkDA//hcf/fOoqb8RV7kKLRi5mOJ4gh9EYZ+ISMh03+E
	 A/jxK8CBIl1Q5JE82QS3HblnFE0TXDQsqkUr7CRkpoOZJ6MB/BpLd4BjL4+u8hHEaeP/7
	 kd3lOgdM7367gG6xTGS0IJJGDYesT+Mh7teEboL4hgSZ1K7z93qi73XvwQJSSzROCnlSf
	 nOm9vJqmXXQ0EBgcazNPpR0Kpy7iJsA1todV1AuAUs1RImkATE7kivzvjXo1965bjWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g6v1dINtGVsw7/FiB1CNNq0jr6oJRiMrvYhyQxgCJaM=;
	b=UXC94BtI7RlGhnV7njUV8ytBrV1mpj2coEMgpg/VfOyStEFj1JrGES/sEXTzRhB3fiYZ
	 7qXfuEvMssWstrVZ6rhNSu3vZUrUfEirw5w9iwomVyOmiKfUIn/aeP2eYUR1xHgRJGNxI
	 Q+NophlmLnMkzDunVGllOBLXBLeQlL1r7rFSMyXRpS7LCKbPuDCJbexwBAarv77pMLqqs
	 lQ+hl7W59ztApjT64V13C7GFUP6lBpmCsyxkXy/87sVIysUqVCuNRsgcdnQYANGSNdHxt
	 i/e/oD7FkKTjpcgmgDDR8guUnWbyrjK3BAXyyt53sLA6jgUQLJu3fHrOSTUlz1WOJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEEarSLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839EE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEEarSLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970861F0092B;
	Tue,  8 Dec 2026 18:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755690;
	bh=g6v1dINtGVsw7/FiB1CNNq0jr6oJRiMrvYhyQxgCJaM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mEEarSLFj+kGiBC0efmcemdlvQqeEb5GJxFXIzEi9e4wvG+FjcfWea1v56IeM/YML
	 wN+Uf3E/HvimZ9Eo7cG091ATsG2cqUTEbH/W0IAjgqkm+/QDIEO9qxAAsNP2TFmkoa
	 6h1X99vFdoLmGy06WQIRpat23Lm3fQa+eicLbUiOIa6TeLfzJapLP+9AOGKy1ADEdn
	 4rs8+BR6QFYAUoRWexQDgGDKiScUdeFvhSdkfVsyOvRlRQcNvx1DcalotuPNmcMWqq
	 S8wbbNYiD+kOI1iLb2CKCwUfWjE03ridr8ghOLlz1QutwhryOW8p0SEPGz/ZXomkg9
	 J1mB5Ad8fj8LQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] net: don't leak pidfds through a short SO_PEERPIDFD optlen
Date: Tue,  8 Dec 2026 13:48:08 -0500
Message-ID: <20261208184745.3438083-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120802-glowworm-pandemic-fc59@gregkh>
References: <2026120802-glowworm-pandemic-fc59@gregkh>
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

[ Upstream commit fa827805a62967723f5a962da1849c627f8ad509 ]

sk_getsockopt_peerpidfd() caps the caller's optlen at sizeof(int) but
never checks that it is at least that large. sk_getsockopt() only
rejects a negative optlen. So with an optlen of 0 to 3 we still
allocate a pidfd via pidfd_prepare(), copy zero to three bytes of the
fd number to userspace, write the short optlen back and then
fd_install() the pidfd anyway.

getsockopt() reports success but the caller only got part of the fd
number or none of it at all. It has no sane way to find out which fd it
has to close and the pidfd stays in its file descriptor table until the
process exits. Calling it in a loop fills up the table.

scm_pidfd_recv() deals with the same problem for SCM_PIDFD. Since
put_cmsg() doesn't fail on truncation it checks the size of the control
buffer itself and sets MSG_CTRUNC before it allocates a pidfd.

There's no point in handing out part of a file descriptor number. So
fail with EINVAL if optlen is smaller than sizeof(int) before we
prepare a pidfd. Since commit e10899b2a098 ("net: add
SO_PEERPIDFD_THREAD to get a thread-specific pidfd") SO_PEERPIDFD and
SO_PEERPIDFD_THREAD share the helper and the latter inherited the bug,
so this fixes both.

Fixes: 7b26952a91cf ("net: core: add getsockopt SO_PEERPIDFD")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-205984@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261117-work-net-peerpidfd_short_optlen-v1-1-a93f56288501@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() to the inline SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 39be1b7243e94..4bf919e6aed32 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1867,8 +1867,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		struct file *pidfd_file = NULL;
 		int pidfd;
 
-		if (len > sizeof(pidfd))
-			len = sizeof(pidfd);
+		/* Userspace can't close a pidfd whose number it didn't get. */
+		if (len < sizeof(pidfd))
+			return -EINVAL;
+		len = sizeof(pidfd);
 
 		spin_lock(&sk->sk_peer_lock);
 		peer_pid = get_pid(sk->sk_peer_pid);
-- 
2.53.0

