Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796472078;
	b=TV94F4bHKh4mIkQGU5BWa3BB0FMi8YsCFIlECqyrHn4CLR76VrWJhQek+h44IkBk0OYR
	 CQZh/G0tHUiUeB9XTvsFxOxRq8Pw5Lf56CcnGQdocR6Zneiq1NVS9bGQ6wutj0RlJVRna
	 XPqb18COEKfQaH0VgeOrOowIVnXORrbKn29Mpms3G6PDkUpWeQlJAMFZKmUqXuNPNOFNh
	 whzLP047ZM/qpo17GgXymknA6a75hB3oR75mIgumTCxavbFtTzuSK9yXaeeVReb1yUBQa
	 bfr1W8OTI3SBxi3Vfqx0BShjETsyGr7QLNF4iY31GQb7mJwYqSsUtdk05vG+E36GI0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472078;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XdYwsD+h94BQrhympttLenJ69zCCRKU6TzoyC3b+gio=;
	b=mhXPkJPUMSAtk+g/JebZ/R8RaMSUws51bVC+bAN0wVaWalfXw8i/oEhKthcXtmgbhHzh
	 0w1/3YqGmBlBfNDLPRDwwuGDtdlWOn+3Mp3fVChh4YU3dj8PUYtSUpyhMT/RzDiGYkxVS
	 nGnKARDGDwGHSHtaawX6WQjz5a1K7BgEhO/4MQybR+XUuSEnpVRjq8IMlxaWDtXld1gdx
	 ThtvjlwspCiN2rRJN2LhahoTp821T19dQWEFCq6yK4jztCe9qbfzilsUDNwpVSSAuEOLz
	 fLYLcq8hdudUhwuGW9OlpIlwn04XoGr5Z1Cwxl0zgNMd9+NfStCYtR6Vxfh3X80O53g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN+Ea4Z9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD59606A32F;
	Sat,  5 Dec 2026 12:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN+Ea4Z9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796472078;
	b=pQktbBKc0Llr80Ul8nCDbN8iXr1dfUuP8B5uXXKqqKhk2P7jxaZUM2dffegzQWmDQ87L
	 4WXWxiTkPQdBne0JjmcTgkGdyWLjivJZS06PnjPjxdZbS5nA8R/bc+L15iZvIgjj7XTo9
	 3J1kG2gLnt02dh0Sj80LjTcbHxPp1JnmW875EDRY9ITej26KS23qHcS8UnSQtRV+SC6ka
	 uQrhL6DXCsezYyWACRjBrbmre9fSh/5Qjjaz324/KAnrEKcp9v+1wQAYc/gW0F/fUvMfL
	 RCbEsH4vbdyPN1d46aJC0B8zI4OgmCirxpiATJg/gS3n4HEV9mcXw8rM26Y2UaA1+JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796472078;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XdYwsD+h94BQrhympttLenJ69zCCRKU6TzoyC3b+gio=;
	b=VzhoqRQ1AFeYHNKlP1Kb+HVtAFk1+2q1XBlYZaHUsqkn0sLHWfL0RTm/VxLlUYayUeyF
	 GhTUeVF8V4fKtHPCPIvi1hHr5M/snMR9m9mO+nzCmWkTEZfECPfQm3ioAwA5KOylMTml5
	 qNl0FTr5mcGDpKR/1FH+uLYvOLwf6w418rYKunbCwJiTkvmuqWb3f86NzFGSMvuZGQOoV
	 IggHOvPvQaw1n6j4ThLlBYSPnzDUoZouRixoEt9DNHxh19zlKCSWMNjkTUciA23uXFGsT
	 T6+wonlIPvlNbT7pGDxrg1EURJ7aJApeHKv0/6aKsnmxUBj0erl6Gm4zsaHwf/2qujA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF2281F0092B;
	Sat,  5 Dec 2026 12:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796472078;
	bh=XdYwsD+h94BQrhympttLenJ69zCCRKU6TzoyC3b+gio=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=FN+Ea4Z91QKmQduNyuo18n0PB31kyFYaBod+f5HLYo6Ami6fz4fhAfXTG36bZNtH/
	 uRd6pjEQaraQ0cie9RBjwUTa9IEneyVdDLk/pO8lZ1zJyatNmLWfpMCndFCMomMiW7
	 mtV6BhgPfUXwODb1SEKA9mjhm1gPoLpYj1sCScU/Ts0NQBTplaRP/4IDReiOnd8pJW
	 V5y7VD5BrrA08DWcM8rLc6DbMYQGTF39BwnSM/zxG1bOq7Wx0Q8CFK7A/RhO3hhbyk
	 QY8GGWoQfodxH6y4aEMavx9VYDQBTpktS/mjphsYLq3wfV40Uf268114itYUPBYTQM
	 JkbkWgRV2a5OA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 440B4502FC;
	Sat,  5 Dec 2026 12:01:17 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.18.y 0/2] ipv6: flowlabel: enforce the flowlabel budget
 per network namespace
Date: Sat, 05 Dec 2026 11:58:20 +0000
Message-Id: <20261205-flowlabel-618b-v1-0-d81e833c0c60@certik.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFz8E2sC/1WNyw7CIBREf6W5a6lcYpH4K40LHrcWQ8BAfaXpv
 wu6cjknM2dWKJQ9FTh1K2R6+OJTrAF3HdhZxwsx72oGwYVEwQc2hfQM2lBgEpVh/IjCHaQa0Am
 oo1umyb++whFkj6p/w/nHy91cyS7N1ppGF2Im62jnhgpFt6QUWOP7/xfYtg+vwSC8qQAAAA==
X-Change-ID: 20261205-flowlabel-618b-0712d46851d2
In-Reply-To: <2026051901-actress-ambition-70c4@gregkh>
References: <2026051901-actress-ambition-70c4@gregkh>
To: stable@vger.kernel.org
Cc: maoyi.xie@ntu.edu.sg, kuba@kernel.org, willemb@google.com, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796471900; l=1392;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=QjvD3HMPyudrgX31vWdodRP62ey/DRQ4JRneOqlpRhg=;
 b=XLSE2GFcn/Tx/B+7HJXpa8yuvyCfhAV1IccpLeZaTR2knHtaMCzRikyL0lFAW9M0J0DsYZ64D
 tXEN8OoA1OrCzew1JEPm2jqQXClxgtfG6Tkq5UJxaezXnhaMciMtIe9
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

These two fixes failed to apply to 6.18.y. 7.3.y has both.

Patch 1 is a clean pick and the prerequisite for patch 2. It moves
ip6_fl_lock out of fl_intern() so mem_check() runs under the same lock.
Patch 2 keeps 6.18.y's ipmr_seq declaration in netns_ipv6 next to the
new flowlabel_count; the code changes match upstream.

Tested on v6.18.66:
- x86_64 allmodconfig W=1 builds of net/ipv6/ip6_flowlabel.o and
  net/ipv6/ip6mr.o, base vs patched, no new warnings
- base and patched kernels under QEMU/KVM: the six cases in
  tools/testing/selftests/net/ipv6_flowlabel.sh pass on both, including
  the ping-socket cases. The new per-netns limit and concurrent
  allocation were checked in the source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Maoyi Xie (2):
      ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern
      ipv6: flowlabel: enforce per-netns limit for unprivileged callers

 include/net/netns/ipv6.h |  1 +
 net/ipv6/ip6_flowlabel.c | 46 +++++++++++++++++++++++++++++++---------------
 2 files changed, 32 insertions(+), 15 deletions(-)
---
base-commit: 2c7bb1d0212c23234a9f85123eb7a36eecc76776
change-id: 20261205-flowlabel-618b-0712d46851d2

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


