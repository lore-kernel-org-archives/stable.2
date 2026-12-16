Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425643;
	b=r0HA7IgJby/2HW1uW4/Bcz39M5goU9cBoQW4y4zKp2mptoNa/o5X1l3azxxMxbAfdpDJ
	 9f20CSHN/9gHgOTZ0BrzS7JCIGAKpqBvckeQvIpyQw+Cp2iS71dpqyyNC5DFrF6w6Ov4m
	 DdXEMYRO/C0bVH4bVL3h3Thzumcxu5d52K5MX8gtbRbfxYfnHscatTcL5b4opIqp7jTBS
	 57lFG1kmOVa+8I1SXkmNGrRm8l+Fonrcq3qidjgurj/j0tdpojIO7awIIF6OO8kfce9oY
	 bl8o4hdSfP3zpBOOe1C9WXH1CPkVyWubhHVBeabTo/JWlrNWH3zYEFL9s5aAlQXPVKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425643;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5kVR6+Vz1xnpdTmJ5grbs7iInq4BnOLMiVinaMPjmUw=;
	b=fTUtljsDwMTCS8Q5JOpdfVNCI6A/lkMjpJ52/KE+LOb01wu1XbgzoHAg2iqEcLpc8pqi
	 dxYvGs7pA7tg22zaikoU7u6J+3adX9lzieZxGixjWXPhYeBeZ5t8d+jlkVDRvakzoSOVE
	 XUFhH3TN5Y+9TS3EuwRwgJ/b2MmGP/ueBVjs0oZ+IPU41HidvAhg6+1nOqyQTCR0HJrEC
	 hArWAQk99/AKbi3YAvcDIiw1LOzgEd4KeokOkmLeIRlV+xT7tJ+haogf7DawJm0F+pKkS
	 Al807uGU4sHWW/uJ87KhbH0dEYv0tlnJA/EyQwypgsxjNxsqz2Bb0kXZ4Kx4knR2CWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="R/gLEqd8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC321606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R/gLEqd8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14BB01F00936;
	Wed, 16 Dec 2026 12:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425643;
	bh=5kVR6+Vz1xnpdTmJ5grbs7iInq4BnOLMiVinaMPjmUw=;
	h=Subject:To:Cc:From:Date;
	b=R/gLEqd8jHbiu6Dvpy4WG9z9abyve/dXkc6v5UimFfJvz0sfMTFi0SE+OdylljV2h
	 sNgrHzPL+Z6ibceq7Fl/OFqtXDUQR9d5N8/1VwCFmIVUund4H3oFR0n95CX3okyHU6
	 M/Stg1RvaFz6uDhe5hisYbtQ+RjDluNFVAQvJaaE=
Subject: FAILED: patch "[PATCH] smb: smbdirect: give back the send credit if waiting for a" failed to apply to 6.18-stable tree
To: metze@samba.org,linkinjeon@kernel.org,pc@manguebit.org,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:10:23 +0100
Message-ID: <2026121623-worried-hertz-2dc1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x c432ba0c7cfc60f36d26cb1740158b309b73ce0a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121623-worried-hertz-2dc1@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c432ba0c7cfc60f36d26cb1740158b309b73ce0a Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:01 +0100
Subject: [PATCH] smb: smbdirect: give back the send credit if waiting for a
 recv credit fails

If smbdirect_connection_send_single_iter() got the last send credit
and has no recv credits to grant, it waits for the refill work or for
the peer to grant new credits. If that wait failed, it jumped to
credit_failed, which only gives back the local credit, so the send
credit it already took was lost.

As it was the last send credit, sc->send_io.credits.count stays at 0,
so every following send waits until the connection is torn down,
e.g. by the keepalive timeout.

Jump to alloc_failed instead, which also gives back the send credit.

The error paths of smbdirect_connection_send_single_iter() also don't
wake up the credit waiters and don't give back granted receive
credits, that is fixed by "smb: smbdirect: wake up the credit waiters
after a failed send" and "smb: smbdirect: give back granted receive
credits if a send fails".

Fixes: 8cf2bbac6281 ("smb: server: fix last send credit problem causing disconnects")
Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index e375584ab447..c50096e605ee 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1184,8 +1184,9 @@ int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 					       sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			ret = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (ret < 0)
-			goto credit_failed;
+			goto alloc_failed;
 
 		new_credits = smbdirect_connection_grant_recv_credits(sc);
 	}

