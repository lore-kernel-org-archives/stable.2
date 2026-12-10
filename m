Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899270;
	b=qwHyQYfyo9abnFcnUfKnOTWBkN6ski4OBu2ARVPa8UVKXb8HMgbtIk5lpONPbx2eao01
	 zH0TAibbEKOMIz9lCw8pxs5SNcNaCoxRBl20oauiYE1FUo5WiiOHWa4RHGJUp3KNuATrW
	 9qfSRnNf5t1o3ISW6GO6ZuTwPaADKS6KWvnfQ1qWajJdK+41+mg7PMigo5raby6M4nAMp
	 Na4Yk9jWYVw6MIWiIGjmQKyrFWTyy/6Ldxhbdg7y/BLUwkSXh19EjaoS+T3k9Ejk39wsn
	 hNPrdjlz6RotJ+SeCYqr/oIK6GkMN1Sevq8/b4YqZt2+BoF12Uo6IKionCgOI3dG4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899270;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qQ35rUgY+L0t+UsUF+WR3gHJBvDV6LTS2kr2aMgNA28=;
	b=KmrBB/o7o/AhGuMoxl0NsAnHbptGhRLzjDtoktanySwsu2twlaOgr2bJWzBbAYKkaWfv
	 u1Dn4YOydRbI2rhdvzrK1k4N1yZWK30+8DkYNLn184wdYfrwXbxVmzD8PAHY3IIb3a2tL
	 /N8Pd40AKL4nIirIIywaXtt1p8sKwZxe06docJ6OQNODtVjLoxvBuRRFa6K7TmVXGxPNZ
	 AZWiyM0cgX4I6Yed5nClHxq7e0K5YNDxj+WVaBZy7upABKn+MFuX/92afBcDHbvxECOqr
	 N9aeYz+E+r2Td4V7txdEzyuoE/3oIKj77alu6yerVwjuP9UgxDrETuFQwpiG94V78iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZJOQL98W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B83606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZJOQL98W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC1B1F0092B;
	Thu, 10 Dec 2026 10:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796899270;
	bh=qQ35rUgY+L0t+UsUF+WR3gHJBvDV6LTS2kr2aMgNA28=;
	h=Subject:To:Cc:From:Date;
	b=ZJOQL98WDg1EUZGeLqZrq6KKzPmFL4R9qwPfrc7DkrKg+E1YggR9YOIFRh3Vp4nQu
	 U/diGX7HLRWktPPI6Od1JCvuiVAzMfshYw+ZXFzJ0VGt0x4HQNQdulm5mHYatZmRLL
	 30gANASjIErd5FbyVteDP1OY/YGTTwyEdn09515E=
Subject: FAILED: patch "[PATCH] mptcp: don't leak an orphan when the PM closes its last" failed to apply to 6.6-stable tree
To: matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:41:07 +0100
Message-ID: <2026121007-broadcast-rut-b017@gregkh>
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
git cherry-pick -x 78289c2e39ef95cccdf24873f92258830a4c95de
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121007-broadcast-rut-b017@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 78289c2e39ef95cccdf24873f92258830a4c95de Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 23 Nov 2026 14:24:54 +0100
Subject: [PATCH] mptcp: don't leak an orphan when the PM closes its last
 subflow

Once close() has returned, an orphaned MPTCP socket is only destroyed by
mptcp_worker(), in the run that sees it in TCP_CLOSE: later on, the
worker returns at once for an msk in this state, and
mptcp_schedule_work() no longer queues it.

__mptcp_close_ssk() moves an orphan to TCP_CLOSE when, after the closure
of a subflow, only the initial one remains, and it is closed. This
function is not only called by the worker: path manager commands also
close subflows of any msk of the netns, orphans included, under the msk
lock: e.g. 'ip mptcp endpoint delete' or 'flush' with the in-kernel PM,
or MPTCP_PM_CMD_SUBFLOW_DESTROY with the userspace one. In this case,
nothing destroys the orphan: it stays in TCP_CLOSE until the reboot,
with its token, its initial subflow, and its reference to the netns,
which is then never freed.

This can happen when the initial subflow has been reset or has timed
out, and the connection is closed -- the orphan then waits for the end
of the DATA_FIN exchange, up to TCP_TIMEWAIT_LEN -- before the endpoint
used by another subflow is removed, e.g. when an interface goes down.

Only the worker can close an orphan, as it must then destroy it. So
here, mark its close timeout as expired, and queue the worker, like it
is done for an msk in the accept queue. The worker then closes the
orphan with mptcp_do_fastclose() -- nothing is sent: the only subflow
left is closed -- and destroys it. If __mptcp_close_ssk() was called by
the worker, this happens later in the same run.

This issue has been found by an AI code review agent, while reviewing
the code of the commit "mptcp: leave an orphan's DATA_FIN to the
worker", and confirmed with a new Packetdrill test: the initial subflow
of an orphan waiting for the end of the DATA_FIN exchange is reset, then
the endpoint of the other subflow is removed. Without this patch, the
orphan stayed:

  UNCONN 0      0      192.168.0.1:8080 192.0.2.1:39933
  kernel_orphan_last_subflow.pkt:39: error executing `! ss -HMan | grep -v LISTEN` command: non-zero status 1

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-6-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1431e56b9274..d6a07fa4b4e4 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2738,8 +2738,13 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	 */
 	if (list_is_singular(&msk->conn_list) && msk->first &&
 	    inet_sk_state_load(msk->first) == TCP_CLOSE) {
-		if (sk->sk_state != TCP_ESTABLISHED ||
-		    msk->in_accept_queue || sock_flag(sk, SOCK_DEAD)) {
+		if (sock_flag(sk, SOCK_DEAD)) {
+			/* let the worker close and destroy the orphan */
+			mptcp_set_close_tout(sk, tcp_jiffies32 -
+					     (mptcp_close_timeout(sk) + 1));
+			mptcp_schedule_work(sk);
+		} else if (sk->sk_state != TCP_ESTABLISHED ||
+			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
 			mptcp_close_wake_up(sk);
 		} else {

