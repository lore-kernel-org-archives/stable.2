Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785417;
	b=PIzhkCfbRGusfwP1qJNq6ChTcIPQs1TARJIaZwaMkKXrvfWb9XkNTaP11EA2iQ40Bdqc
	 MFh62sXN1su0UVT5WRf5nHDqbhGEbyZk57I/HMg+bMvJHqPFXxS4vsx0vaZG+JIqXRQH+
	 tmDEboU2dYcQRn81ALYLJUc682n4RPcGiltr1xprU07sfTgcaUpa70SAJb58KS722aVri
	 gN05un8d9w0ogvKaIEEguPgWqcCnU2XdgkRMx06SNz8EAHuQ678BcrzJJGlU8s3YWDlYi
	 JyFCwkiNAW0g/Ixty3SNyv6flW0cWFuAnohlKTPUBr/pWNoRHko7rVbNVaUNHAUIpmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785417;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ag9bcBZJF2ltBU3tZNzD0hUxye80hmr+8pWForOXCb8=;
	b=jqntdLYbHxljify57PvDDGLG00fCBMwYRU1KE4QSOdY79i/v9YD/sObSLwAtHxIyGaMe
	 EzRd0x/E7VTRKHtKZeBbNdFonWjVqNmuGaCxOg7BhaNiJbs3ZJpcK05Z7Jgl++uqxLuxM
	 6a1LRHNLDYStPJFAqKKFul2xg9y6a5g4ycE/I7vTsan2SCWNeqpYkPIbGq5moKYptUYBI
	 EtUxTSFbwpYSg2fuqebCuzV9RhrjtaqUh8d1kVVrGV6uoKoO44GBD9klbSHrma8XGSwin
	 iXBIwunzoz+oDRw/HYwDqw1pMMaulQlEFnGqMD78pKe6AWp7Hc5aQ4XA4e6n+TakkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jqRV1zAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A93606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jqRV1zAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285C11F000D9;
	Sun, 20 Dec 2026 16:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785417;
	bh=Ag9bcBZJF2ltBU3tZNzD0hUxye80hmr+8pWForOXCb8=;
	h=Subject:To:Cc:From:Date;
	b=jqRV1zARBZ6uUczwKtuF0wuzjERJbOsUvhvi+aMV644Ze2sarrhEofNBQfgaLNk99
	 ktxkSF4GzcBd9ndMw23f1sx1zb9GJgxW5aO/BGxi9pVm0c/s4M4zDICSr4B8/qIVpo
	 2udCRebIkV7WUfLTBB2YDa/NgCWfipnNcj7IVMIw=
Subject: FAILED: patch "[PATCH] mptcp: close a subflow reset for a bad mapping" failed to apply to 6.6-stable tree
To: mason@kernel.org,geliang@kernel.org,matttbe@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:44:18 +0100
Message-ID: <2026122018-coasting-wafer-59f6@gregkh>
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
git cherry-pick -x 41cded202ca5568228236a121af8b3a2e3899565
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122018-coasting-wafer-59f6@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 41cded202ca5568228236a121af8b3a2e3899565 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 13:28:51 +0100
Subject: [PATCH] mptcp: close a subflow reset for a bad mapping

An MPTCP socket can stay in the ESTABLISHED state after MPTCP has reset
its only subflow because of data with no valid mapping, and recv() and
send() then block with no error.

If data arrives with no valid mapping and a fallback to TCP is not
possible, subflow_check_data_avail() resets the subflow: it moves the
TCP socket to TCP_CLOSE with tcp_set_state() and sends a RST. The MPTCP
worker then has to close the subflow in __mptcp_close_subflow(), and
closing the last subflow starts a timer that moves the MPTCP socket to
TCP_CLOSE. But the worker only calls that function if the bit
MPTCP_WORK_CLOSE_SUBFLOW is set, and this reset neither sets the bit nor
schedules the worker.

The fix used here is to call subflow_sched_work_if_closed() after the
reset, which sets the bit and schedules the worker. This also covers
the reset done after a bad checksum, when MP_FAIL cannot be used.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
and with a new Packetdrill test: data without DSS while the fallback is
not possible, here because of out-of-order data at the MPTCP level.
Without this patch, the subflow was reset, but the MPTCP socket stayed
established, with no subflow: read() returned EAGAIN and send() timed
out, for good:

  dss_drop_ooo_reset_server.pkt:30: runtime error in read call: Expected errno 107 (Transport endpoint is not connected) but got 11 (Resource temporarily unavailable)

Fixes: 40947e13997a ("mptcp: schedule worker when subflow is closed")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Add a Fixes tag. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-5-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 7e0534d91f0e..973024a1ff4d 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1503,8 +1503,8 @@ fallback:
 		}
 
 		if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
@@ -1519,6 +1519,7 @@ reset:
 				sk_eat_skb(ssk, skb);
 			mptcp_send_active_reset_reason(ssk);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}

