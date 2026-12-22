Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938903;
	b=ihRpm9MNs/G/I1NxRyemztKwbH8ItA31tmLHU18sDSVWCZYYYr3K0QKrnYykm9+FEM8B
	 ZFo5qfHma8TsljW173yN5PEwlUmG0Fua0hrfD4IttGAGS2fekiRnK+fCyg37Agfthlo5l
	 lKI7SLc4Rc3AoQSS9N5bnnVZeb1e1HtJFFbj1RvFHKBOIcTvrVDIwlMVKPC1W3kMGlw4h
	 GS4GJ3FK1Ba1oEiCHsGYRvFsior5yTZoKeKfBYgCQcAN8KLzlIGS1+kEquNilI9BExI6n
	 SqzzbbhIKWoTXwDjmaCs6YBos98aB1BDt695oPX/VRt3RrONnArudNNY7Aaa9Fwck1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938903;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fNVxgnI12uD34yvyJGUfxrjdXp4an41fd8KiaQipJak=;
	b=j+Ye/4Qgs8VQNpkkN1DKafGH/U0KGOtC5MskkBKjgf3kj1eglVduUSF3wdnb+RVu3q2Q
	 +CfRdYoLRzBNMDy2oOOi5XmyfckJtGR4v+FM50nQVFarg6qQplTp6sgltBH330MjuX65K
	 863Gemf5KArSDdmcm7zr9QxTZhXA4LJzMfSw7nr7mkMwhuz3kWdO+/A62gMeTsUtQQzL5
	 YvUXf2/CPYXb0dcdvAfoL1yTEU725jKFw0ltlTO80ar2kjDLwocszzB9nspNXpc28VSfY
	 NbiwZ/28MHjRLF8q5yzz6ayBF72lZVA+QAdl1t5bNDgBCCqwg5YcCqCEiZtjJSdiTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tXDAJ2uo;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30904606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30904606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tXDAJ2uo
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fNVxgnI12uD34yvyJGUfxrjdXp4an41fd8KiaQipJak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797938900; v=1; x=1798543700;
 b=tXDAJ2uo+wLVTslv4R8WEp/CzY8AoTYo869dE1YS7ealp3HWQx+wCiCEOkBmLmNPIY4kHUTc
 Kal81LbqMAyg0ZaZltWGaNRmgBHwLGy2XW/bKB2bbWlyPUdtq+mRTNkQeByZYk7pLpiL19zBnbR
 TAR4270w296ba+ZDoP5JBljE=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d93e256899edeb4a;
	Tue, 22 Dec 2026 11:28:20 +0000
X-Mizu-Trace-ID: d93e256899edeb4a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:28:15 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Jeremy Fareau <jeremy.fareau@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v3=5D_wifi=3A_rtw88=3A_restore_the_?=
 =?US-ASCII?Q?control_frame_filter_after_restart_in_monitor_mode?=
In-Reply-To: <20261222071128.40670-1-jeremy.fareau@gmail.com>
References: <20261222071128.40670-1-jeremy.fareau@gmail.com>
Message-ID: <79AC9291-7366-4ABE-9B06-516A91B2692E@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 22, 2026 8:11:28 AM GMT+01:00, Jeremy Fareau
<jeremy.fareau@gmail.com> wrote:
>In monitor mode, after an interface down/up cycle, the card does not
>receive any control frame anymore: no RTS, no CTS and no ACK.
>
>This happens because REG_RXFLTMAP1, the register that filters these
>frames, is reset to the chip default when the chip is powered back on.
>mac80211 does not call configure_filter() again, because from its point
>of view nothing has changed.
>
>Remember in configure_filter() whether control frames were requested.
>Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
>were requested, to let all control frames through, and set it back to
>the normal value otherwise. Skip the write when the chip is powered off.
>
>Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
>cards receive control frames again.
>
>Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in monitor mode")
>Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore channel when leaving idle in monitor mode
>Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
