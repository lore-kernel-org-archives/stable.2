Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233533;
	b=lYXIaUz3x3KKJWc7zTlhT0PEIMMe9nBkSg7M3X0TOZaEuuIwjFoutkbA/t4ZnAMZ9+nh
	 efNpBwtj1KJ9uhwspxlXIkPGpm2SHDX68OnLn5LN/RbdVJ2AU5D2Peq0uPLg6Y+7bRqke
	 366uBrF7hmSgSEH6qFc/BqarsMwwgWswvHUDP+hl8+A/ZhyY+zJNtYc8N0QdvwW5uHc5+
	 nEnX1GxrMH8Z38lvf0mX2f7mIfl5HMvHUXX7SUdmttLJKE/tBh4Lt1z0PLoiOt6on63Le
	 AGFn5sLSVFBsQ+pwM3upjPYkwe1czWF0OBkQLsO9MarsiMjCXdycwRJ5QMLG1ddpjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZEhftUM2VtIsROk4ESl7OxnQJN4P1xpgSgw+jX0c30=;
	b=A8rhVj+0zQdvUJ2Xurkr500klC3C21d574rAKutSlbYCuLhH4oHpMkx9OYb/tfQqFPp7
	 wrgpPmneVDaeBQmkqnfTruA1uWP0LORQpcbroCQjUeNdE6H9IIqijxYn1PkR3dE9SWUkr
	 WhJNzXUwVfNwTyljfFMoA1v58NJR+xjRmflSzSMiP8Rla5OZlVEkz18kqwK6WAwXpPSCR
	 DGa70uRyDQjCUCzPU5AjzFCLk88tcvBZORA8YTf7l4L6u2EPY4vuITqLg/T/K5Ni7f3Mk
	 6zdxRH+A1Ig9L+WQO0fvKLUzv8Uip2kP82So2dPWiEJdfP4R6K/wQ25AvRceMLPuRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfUl0sfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2105A606A697
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 17:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfUl0sfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E851F00893;
	Wed,  2 Dec 2026 17:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233533;
	bh=sZEhftUM2VtIsROk4ESl7OxnQJN4P1xpgSgw+jX0c30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hfUl0sfVDV0PPmc+H29nVcsYA52XqelN1xfOs+XVrMOwt8KtkMeCf7q78Wi6CnsmD
	 +y6K7vKa4LDSpkkJy0DpPSr3pb2g7zEQkqWHX2v6r0UPVq6gYUjhGoWO8ZQp1Jtx8B
	 nLlBAzxq9CT1Fy1OWu0I1aWm9+UaUACun9bQN9zhv9Q/i+V/Fgg0rMA0VLRdJia7zM
	 LXub8iA/odRsdtQTCRUVILpvWczE99T9xca3ZDvmnY2ZI0R7dWI2ZOdv4/7q9e3+3m
	 IHEh7fgBnQq6f0HAf1DTbkVAm0bi+JXP1rHuZPTrI11Kc7zna8mKuxWilFNPNZir8P
	 BojkI59CpT9+w==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: kuba@kernel.org,
	matttbe@kernel.org,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.6.y / 6.1.y] mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
Date: Wed,  2 Dec 2026 10:44:50 -0700
Message-ID: <20261202174449.2109291-2-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120202-autopilot-december-2be2@gregkh>
References: <2026120202-autopilot-december-2be2@gregkh>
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

commit 728a2abd15a767f662a44030931ea7b2959b4e88 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in mptcp_reset_tout_timer(),
which can break the build with CONFIG_WERROR=y / W=e:

  net/mptcp/protocol.c:3044:20: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
   3044 |                         tcp_jiffies32 + jiffies + mptcp_close_timeout(sk);
        |                         ~~~~~~~~~~~~~   ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.3, unless otherwise specified, side effects and
value computations of subexpressions are unsequenced within expressions.

Add an explicit sequence point by splitting the addition expression in
half, eliminating the undefined behavior and clearing up the warning.

Cc: stable@vger.kernel.org
Fixes: 76a13b315709 ("mptcp: invoke MP_FAIL response when needed")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2193
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261114-mptcp-wunsequenced-v1-1-707a73a6c172@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[nathan: Fix conflict in older trees]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
 net/mptcp/protocol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index d2ffd3b46de2..f742c89eab88 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2803,7 +2803,8 @@ void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
 		return;
 
 	close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
-			tcp_jiffies32 + jiffies + TCP_TIMEWAIT_LEN;
+			tcp_jiffies32;
+	close_timeout += jiffies + TCP_TIMEWAIT_LEN;
 
 	/* the close timeout takes precedence on the fail one, and here at least one of
 	 * them is active

base-commit: e2bb30811e063ce0db964484357973b855b06572
-- 
2.56.1

