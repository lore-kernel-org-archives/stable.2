Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899347;
	b=31jRVO0Mf1yf/poCPTb7dHwFrewwr1JgLq6JbcULSHKrL1WZylJu1XOAzMelXp6/rjDk
	 3hYKwb7k1fLI8WiklObiRNlKrnrKWE9rnzjmhsPj6b4Xp96wf1AtFXvr26qaZgtv9PPCt
	 srf4zTsgEoae1SnuvQ90++leTUNeQ6b3abRl0xH/mfJBDPY0QL+WsVe6SfhkJQ1HST3Rs
	 dkeVLFnqD01NLQz4jzpEybqWcUd14Bc9pTLfy/W+JJ96hNMHuw134vH8hhC6bUKRPwlKa
	 k7Djdo1KQ+AH3gBCpLbDH9psGyZPysL2ZQZk8ZVDDigBrDaz6yiQUmR8nxvneA/217Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899347;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YajwvVLZf2JFPKNRQyyh1A9ChsN2JP6bkiVcr/64AJg=;
	b=a9keTYDBQV2Djod1LfqS7RCSBWI3QdqCtTZh8SFiyUwGvqxV1EHyiWUuuhZDnmJ9qSG8
	 +OYUZXdbKJZVKsJnFmkufOaGpG5I7hxFKETEgitYJyz2o4Bh07+YjL8awgqxxxspmP83Q
	 6KILQvDx5DRI42RyKPJ9+aOD7RwJiehT4Cvl/QJRa4njAak5MvsMd4GMfgF/nD95ki0ec
	 ANFmgl+ZFgkUKwt1UwMQrlEb29zcQheh1HuSoqdFDrINxXmNwgNmBCeHqblBoDqeLXcYB
	 WCc4FX2MnCOJBzUrb/cP9VIO9e6lV3gcgQH6GjvDqvQphS5ztPFbW7YpOuB75bRV65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zkyizF6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA5F606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zkyizF6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807081F00936;
	Thu, 10 Dec 2026 10:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796899347;
	bh=YajwvVLZf2JFPKNRQyyh1A9ChsN2JP6bkiVcr/64AJg=;
	h=Subject:To:Cc:From:Date;
	b=zkyizF6gRnFCx79MEUhF2COeExYaNM902eq/Z9bUBdscvA5tY+ZplUHAIwcd7+d+9
	 It8nD4MDL0qKqeUmkrMZvQnC4/u8rUJZwe3bRXrMdkdSbmyg19qKr3ff7vgkHXRGS0
	 ScUtd/oAiR52JUH/4vFsgY8g1gOqaTXkt8Mljp+s=
Subject: FAILED: patch "[PATCH] mptcp: push queued data on passive TFO subflows becoming" failed to apply to 6.6-stable tree
To: matttbe@kernel.org,kuba@kernel.org,petar.sakic@ink.fish,rameshkumar.t@phytecembedded.in
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:42:24 +0100
Message-ID: <2026121024-fancy-undoing-8157@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x d7c650916aa1db338b39aa527594d18d557436fe
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121024-fancy-undoing-8157@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d7c650916aa1db338b39aa527594d18d557436fe Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 16 Nov 2026 23:06:11 +0100
Subject: [PATCH] mptcp: push queued data on passive TFO subflows becoming
 established

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives, but only when another event
triggers a push, e.g. new data from the peer. With a request/response
protocol, the client waits for the reply, which can then stay stuck.

A SYN with a valid TFO cookie creates a child socket right away, which
can be accepted while its subflow is still in the SYN_RECV state. The
MPTCP socket is already in the ESTABLISHED state: send() puts the data
in its write queue, but this data cannot be pushed to the subflow before
it is established, see __mptcp_subflow_active(). When the third ACK,
with the MP_CAPABLE option, arrives, check_fully_established() marks
the subflow as fully established, but nothing pushes the pending data:
this ACK has no DSS option, so ack_update_msk() is not called.

The fix used here is to push the pending data when a passive TFO subflow
becomes fully established. Checking subflow->is_mptfo is not enough:
since commit e00b63056fb4 ("mptcp: fastopen: only mark MPTFO subflows
with SYN data"), it is not set when the SYN has no data, while a child
is also created in this case. syn_fastopen_child is then used instead.

This issue has been reported by a user of proxies over MPTCP: the
clients put their requests in the SYN, and the replies from the targets
close to the server were stuck. It has been reproduced with new
Packetdrill tests, where the server writes data before the third ACK,
after a SYN with and without data. Without this patch, and before the
earlier commit "mptcp: arm the rtx timer if a push leaves data behind",
this data was not sent:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the tests increase
its interval:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: timing error: expected outbound packet at 0.237174 sec but happened at 1.181857 sec; tolerance 0.100000 sec

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Cc: stable@vger.kernel.org
Suggested-by: Petar Sakic <petar.sakic@ink.fish>
Suggested-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Reported-by: Petar Sakic <petar.sakic@ink.fish>
Closes: https://lore.kernel.org/mptcp/CAFPPu1gU2Y-D+d4i3F0MoNkYK+e1U+=X3qf6QycjfKBw+8snPg@mail.gmail.com/
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-4-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 1c58468b985b..bcf3440d1901 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1047,6 +1047,8 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	if (tcp_sk(ssk)->syn_fastopen_child)
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:

