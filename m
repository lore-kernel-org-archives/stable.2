Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628762;
	b=z0yLbynA4niUdlOhWbeDDPUZXvF2FdrdZhb9Vp5KqNEs/63Wv9IYn9tFNb0dNyj7Zj/8
	 z1XltK0wJjtZFR9ELH/DdnitBaHjfeCQkEE3ptnkCMIBi+ukA9tIxjSvY6Z1yl2g+70Pr
	 I+XcGLoTRefAgJzTWYrz1Xf9KlbMPMnxJNB8rCQlmEOJmAmAQL0CRiI1AQWc8Y3jpVFeu
	 2GUlaqmTV32+1eP3uVVOn9jdPrPPksK+gaHdaqnhd3Pbf6/YqZysVCTXcMvjurPGrvaSA
	 lymtfwCbZhhXdEWlOyyiNhFKTWBoJcWxaih1IlYBdrryJpONS/gLsej5CAsjIdg7y2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628762;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1wXn5YToBgcpWJiWMAWkuZyhShHcNGCQGeVD0R9801I=;
	b=4BG0mOHMe+2OIGLxiTYFTt6tPPeXEfq1tONXo+r0Rm6e9iykE8g+d2EI6hMmXPm9TBSA
	 RydGj7TfZjU7FJ9UQedxwic7vaCCQqd+31h2mz2vakOmUiKY+2IBZaRfHA+H6rWowx4Jh
	 cKJNG/EvNpJIlcMKqxTIrKhSIhJl1z1ZYGK1E8r1bRrcHjH5zkuNE4mOnX9ghPB9akgCz
	 avHdI7Gys9MYub8wYmGzsxcJRPd97cnIVucWe/tQM87GYN8BYNuaHt0NnotdKzNY1PHV4
	 y/o0eN/AJlD8C+8aGUktatNcpmfiM63s1TiNxR4j0uoqspetmjvMSiLID1hpoPgtZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="gDkuV4/3";
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD5A606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gDkuV4/3
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tbI9Xdt31bLQauOV3LsVyE4exzW3uYTtGvv6GKDaOF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628759; v=1; x=1797233559;
 b=gDkuV4/3BO6oOsU5WVPkeorAvDYs1dQ/NNkZFajvLazDBVD0o9OTZ7fso5+W5tmYTtBjMMiT
 R+KnNk0Wj4Kj8LR4cNoB2nIXkJHsGjmm3XVZ59V4wT6hfFw7n48p63h8eUnymywJS49YTLSLlkg
 gndk/5vj2bsb+esMOlW+/Sk4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3267bf5bf0df176c;
	Mon, 07 Dec 2026 07:32:39 +0000
X-Mizu-Trace-ID: 3267bf5bf0df176c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 07 Dec 2026 08:32:33 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 =?ISO-8859-1?Q?Pablo_Mart=EDnez_R=EDos?= <pabloriosmartinez@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_fix_co?=
 =?US-ASCII?Q?existence_setup_for_5_GHz_authentication?=
In-Reply-To: <c55a5937d06e4d5390e65a6f5bbb722b@realtek.com>
References: <a373bc703fcf4ffab74861176117cd4e@realtek.com> <20261206094821.143089-1-luka.gejak@linux.dev> <c55a5937d06e4d5390e65a6f5bbb722b@realtek.com>
Message-ID: <9A3FECA0-B4C0-476D-A80C-6EE88805DE1D@linux.dev>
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

On December 7, 2026 2:41:50 AM GMT+01:00, Ping-Ke Shih <pkshih@realtek.com>
wrote:
>Luka Gejak <luka.gejak@linux.dev> wrote:
>> Hi Ping-Ke,
>> 
>> On December 6, 2026 2:57:42 AM GMT+00:00, Ping-Ke Shih
>> <pkshih@realtek.com> wrote:
>> 
>> > For the FINISH case, should it add COEX_ASSOCIATE_5G_FINISH?
>> 
>> I don't think so. COEX_ASSOCIATE_FINISH passes COEX_RSN_2GCONFINISH
>> to rtw_coex_run_coex(), which checks the current band for that reason.
>> So on 5 GHz the existing finish case already selects the 5 GHz antenna
>> path. Since it also clears the connection flags, I'd keep the patch
>> as posted.
>
>Okay. Can you add the description to commit message? I think it'd help
>people who see the enum in the future (weirdly). 
>

Sure.

Best regards,
Luka Gejak
