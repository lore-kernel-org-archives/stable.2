Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896839;
	b=b8dEp/OTnUjGSY7+iAM/44Fgn6sPo0MOxPp9jiJS3ofVxx/wWKGHm6bZBQOTjm19V4UB
	 nAHbH3iDkjQ+1oRQVuY5StHPKmdXZ0iLlD8GWM87gLlTReJyVSUtWfc5wQr1KVbfbWuaz
	 OnD0jGxX2ZBgST7wFwz3tgC90jd6JTd68quICreDdKzsTiWgfieyGvkY+PDrJtuAogZbp
	 x04Fzvsh73/+cCV9fhCPKOG21+u+3nYCLXXtCq1LSqbDPcTyM/f//wxWruwiwFNYI1enS
	 dUr9dYMBbMHPzupLMZlPoksGxh8RyaSpCTEmGzysiwVOZYgr1l5l8BhjS2ozn21+LDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896839;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4uRaVllrMtBO+DKuPFTyKO7EhHA3A58Dd26B0zPRcqU=;
	b=11ovrvoEL5HGOlgNuCudV0cIeq7wFifdeaSD9pkWoOhrAlzdgmoaPQbnemjcwxxanm0Y
	 NENtOBqfhmudBXqsgklu/cFquo1oLGNXY5Yb+UIjHS066xabCcUSEeE+atn218AL1Cgq1
	 WjNWtoZiOo5097l47AvogwZLVz835gCgm8vlS+uaqsez5fYeQdif/gaNiFOP01JKvHa2B
	 CsXjAxBlSHrHIirbsNl3X7PJA1Ga0Z+n+EHgBZaructLzyZr0IjOZaYNQCvoO+HvoGMm2
	 8+KrhbSQ6ZR+mg6nmA2GYbON4eP9BfKf7doIoETxlVBf6VNyaOexUkjFD3wY0rGF/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OdsRQfwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D14A606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OdsRQfwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09111F00A06;
	Thu, 10 Dec 2026 10:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896839;
	bh=4uRaVllrMtBO+DKuPFTyKO7EhHA3A58Dd26B0zPRcqU=;
	h=Subject:To:Cc:From:Date;
	b=OdsRQfwT29BoV4K/YvkM7iAqAPRIiKBxup6VS9TOyKnbGz/oUAojRMocDWNNRdsjN
	 szvPgUChU/xIg8w7sYBKC2WRSLczZelLcxWLGSOZw4Kh5ayqLFRWEtQfSUIefEfJJs
	 KVuRBR7A0r/DXqmhe+tWGcjFhYDyJHwZIOqSBFdc=
Subject: FAILED: patch "[PATCH] mptcp: push queued data on subflows falling back at the" failed to apply to 6.12-stable tree
To: matttbe@kernel.org,kuba@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:00:36 +0100
Message-ID: <2026121036-countless-wired-0626@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 595b7d49d4f1295a2be554d1048d6b5cff8d81a4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121036-countless-wired-0626@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 595b7d49d4f1295a2be554d1048d6b5cff8d81a4 Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 16 Nov 2026 23:06:12 +0100
Subject: [PATCH] mptcp: push queued data on subflows falling back at the
 handshake

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives without MPTCP options, but only
when another event triggers a push, e.g. new data from the peer.

The previous commit pushes this data when the third ACK, with the
MP_CAPABLE option, makes a passive TFO subflow fully established. If
this ACK has no MPTCP options, e.g. because a middlebox removed them,
check_fully_established() falls back to TCP, and returns before this
push. The fallback case of mptcp_incoming_options(), which pushes the
pending data, is only reached with the next packets.

The fix used here is to push the pending data after this fallback too.
Not only for the passive TFO subflows: data can also be pending on the
client side, when the first ACK from the server has no MPTCP options,
e.g. if the window announced by the SYN+ACK was too small for it. Same
here, this data was then only sent when another event triggered a push.

This issue has been found by an AI code review agent (Clashiko), while
reviewing an earlier version of the previous commit. It has been
reproduced with a new Packetdrill test, where the MPTCP options are
removed from the third ACK. Without this patch, and before the earlier
commit "mptcp: arm the rtx timer if a push leaves data behind", this
data was not sent:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the test increases
its interval:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: timing error: expected outbound packet at 0.235869 sec but happened at 1.144189 sec; tolerance 0.100000 sec

The client side case has been reported by Sashiko, while reviewing an
earlier version of this commit, and confirmed with another new
Packetdrill test, where the client writes more data than the window of
the SYN+ACK, before an ACK without MPTCP options. Without this patch:

  v1_connect_fallback_pending_data.pkt:30: error handling packet: timing error: expected outbound packet at 0.251394 sec but happened at 1.195904 sec; tolerance 0.100000 sec

Two Fixes tags: the passive TFO case comes from the first commit, and
the client side one from the second one.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Fixes: 6f8a612a33e4 ("mptcp: keep track of advertised windows right edge")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-5-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index bcf3440d1901..617358ff7f99 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1035,6 +1035,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 			MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 			goto reset;
 		}
+		/* this ACK will not reach the fallback path: push from here */
+		mptcp_data_lock(sk);
+		__mptcp_check_push(sk, ssk);
+		mptcp_data_unlock(sk);
 		return false;
 	}
 

