Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007424;
	b=r8JA4heVoEOZo5Tgqx7VKezSc9MryDvXUyPQytD+5TJCGXOVOuHmu3CgCXqIV5CIrF0X
	 f17jlGSAycgUpDIYZkcAJa1ysYjXB1Mn2Y9/GbO1pT6b5SFQqbgWi2ag4HGpaAKGS4arY
	 nD35bXqNVaQ6AgltJL3oVWhZKI5sH0q9Srl2YvYFC3PHvQ20k7bObI9ScOwD1PiIuBRsI
	 axi5V3mU13tO0dDjOwtUnd/6fdThN6BEe528qncvUbbdgQU73q9twg9+EIDanW4xQlCVm
	 6rkXVEqc6mx14+0ae1N2+mUtJoG2VAZHEdhMuV0sLe086tdA5e427cgFqA9LJmbW+aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kCjA1gpHlLI+7jbWLzVITzbfRdNG3lU/RFe4UxoByUw=;
	b=3WwU84GVpT3+br6IR6mUhiu+0utvex2m+8p0r0QPWykHsQeeLNWBkVhvUsSRjr/fge1v
	 uO8YbL0yWqxJCLWsieBWsrRxLCaHvEXvLxrTMoUiWFCFai0aE5XNvbg2s90lew2vPA7Pc
	 ZPvDIAQBSJ+GzhWo+ydwyi8LPKyE87C5TjC9NolJSQ/gWi5F5fC4vYD4nQ93Mk9gh20g1
	 8pHOEqU7FCESX04318mxdFW7SUk8KgkiQ4Y2viZkpYiZlvfSo3UJMKJmAOYJb18R0esHL
	 Jwwknx6QMpfGeeP1e+Awfa9DRledXtJZw/osiqKFchU9iGECStlx/hGftPEwBs0eN1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji6A5Dym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DE1606A327;
	Fri, 11 Dec 2026 16:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji6A5Dym
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797007423;
	b=fluxijsZNTrj9iMHB65/93dgG0sRV56sVk6oLh6VaH4G31ZsvXFNR69yK6lvuvQX8I4X
	 0DolLJMO8eCOkBTUi85/Kk9KCQ1MvjSjkfwqOgDrKkrHwXkiDNVkhzsEqbNlpbd7dgCVD
	 NZuEaFSmiwKrWkp3Lc/xZB4QGlYSNBGfNrouF9JkDzsycvVewzfXTicbFPCDdgqc+iyWe
	 EbuO34O5jA2MamrddbgpbsEadG/RjvvubODOFzlIzdIhQe5rkjlvWMjiuVL/UANmsK5Ey
	 6KJgNRuIt0i+YnKvMU54RhdEx/fRewAL5pzFbztew/jn7ICZUBZpbW1eu/tUd6zVmCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797007423;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kCjA1gpHlLI+7jbWLzVITzbfRdNG3lU/RFe4UxoByUw=;
	b=j9QOB5uGHGQz8PGHA7XD2D4zgUMap6bfQ0NJHwG1apDSmFbASuOX7NsgB23MM4kOpw+f
	 QzrCKfLeu5BUWyS7GkcXbjb26GJ0eweRiEuzgf4MWWGIJiweQ8gWTQSJHd2uosdEw+aj6
	 TO1GWmRvaPwZpwJ1Ue0nRLlkDL23ExBBJtbOGbWsjzcO8YBWrAma/5isqcoBwM13cOinW
	 576H+kj2+ZOfH31FtplkhNubFVgC2h82+L1T7enHHcxvd+idbwudXsP9ctySnanzjNWsn
	 caQhujLd2IU4zlz2TfcTBzSftcSNcMN8ZLkFRzOuumgAM0vwsjZeoF+6r1FphBB6UKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34E9F1F01567;
	Fri, 11 Dec 2026 16:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007423;
	bh=kCjA1gpHlLI+7jbWLzVITzbfRdNG3lU/RFe4UxoByUw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ji6A5Dym8dsx/GDFQtzwYedkU9JTbGsEp45R5RSyp/LphMeUNZIYN7vBtSIUym4ls
	 TOAGSZyVI1DYC4wZR4AQ3fclHBJiSHiw6a7TsfA8LUKWoF+BVKjDIMDaqVpt10VwzW
	 Laq4GlRAPP16zB/NYqNom2/hbGFPawiD1U9f6O9C+22pbSdznaUAebzrCzCOdaS2fZ
	 hhOaKcYiDpuVRIcfM/3f7+B4EjbdBK7w42WtKwlxw77z/IC5EGLgOIsWhgD+oKaeTP
	 6nSzsK5ZKpGxhPmHxQv5ACyf1d7D5d3OfC84BcZkgsYMboRCp9PMiV8+dnwssEcQ13
	 zMwS9D0HUA0AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5DD8528F1;
	Fri, 11 Dec 2026 16:43:42 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 16:37:34 +0000
Subject: [PATCH 6.1.y] xfrm: xfrm_alloc_spi shouldn't use 0 as SPI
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
Message-Id: <20261211-xfrm-spi-61-v1-1-5aa993f62c1c@certik.com>
X-B4-Tracking: v=1; b=H4sIAM0mHGsC/02NwQ6CMBBEf4Xs2UVbTUV+xXhol0VqtCVdNBjCv
 9vqxeO8zLxZQDh5FmirBRK/vPgYclCbCmiw4crou5xB77RRWimc+/RAGT0aheZwbE6GLNG+gbw
 YE/d+/trOYGpVv+Hyw/J0N6apmErRWWF0yQYaChIO3RTjHQvf/j3Aun4A+cjxsqIAAAA=
X-Change-ID: 20261211-xfrm-spi-61-647896cacc38
To: stable@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>, 
 Steffen Klassert <steffen.klassert@secunet.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007053; l=2489;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=tYKkNrqOyPLoh4Dy55os9IK3patlQhABzbj1KOthdQ8=;
 b=o5EzGgvSfsVFeBy4z/1JHpelugFmhCkVDfqyYJaCnUjQg/baf6AztGMxrvGyRGjsH6UcxNykh
 gVWKxK8vYXsAG9QNAjygCH/8lwzn4dnC/t0oFG0bBNXdNcD8OvV6Q23
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Sabrina Dubroca <sd@queasysnail.net>

commit cd8ae32e4e4652db55bce6b9c79267d8946765a9 upstream.

x->id.spi == 0 means "no SPI assigned", but since commit
94f39804d891 ("xfrm: Duplicate SPI Handling"), we now create states
and add them to the byspi list with this value.

__xfrm_state_delete doesn't remove those states from the byspi list,
since they shouldn't be there, and this shows up as a UAF the next
time we go through the byspi list.

Reported-by: syzbot+a25ee9d20d31e483ba7b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a25ee9d20d31e483ba7b
Fixes: 94f39804d891 ("xfrm: Duplicate SPI Handling")
Signed-off-by: Sabrina Dubroca <sd@queasysnail.net>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ adapted to 6.1.y: retain the existing SPI random selection ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y still picks the candidate with prandom_u32_max(), so only the
context around the new check differs; the added lines are upstream's.

Tested on v6.1.194: x86_64 allmodconfig W=1 build of xfrm_state.o,
base vs patched, no new warnings. Under QEMU/KVM an XFRM_MSG_ALLOCSPI
request with min=max=0 returns SPI 0 on the base kernel and fails with
-ENOENT on the patched one; an IPsec regression suite passes 105/105
on both.
The PF_KEY caller was checked in the source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 6b4fa60de6d8..86775f0c43d0 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -2126,6 +2126,8 @@ int xfrm_alloc_spi(struct xfrm_state *x, u32 low, u32 high)
 
 	for (h = 0; h < range; h++) {
 		u32 spi = (low == high) ? low : low + prandom_u32_max(high - low + 1);
+		if (spi == 0)
+			goto next;
 		newspi = htonl(spi);
 
 		spin_lock_bh(&net->xfrm.xfrm_state_lock);
@@ -2141,6 +2143,7 @@ int xfrm_alloc_spi(struct xfrm_state *x, u32 low, u32 high)
 		xfrm_state_put(x0);
 		spin_unlock_bh(&net->xfrm.xfrm_state_lock);
 
+next:
 		if (signal_pending(current)) {
 			err = -ERESTARTSYS;
 			goto unlock;

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-xfrm-spi-61-647896cacc38

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


