Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114315;
	b=wUHLiWumemBYz2/WNZA5BX0liZLYuXLjjLTwGu7MYAbJafO87c1zhSTLSPFFTBgM2f2n
	 GzfH4aqZ0C1C99nKSreOZ4CRHcMP/BOPWWcw2Ynhnis0whwYVyE6hRdXsSuhHTIZtvZ7l
	 UREZsp0GmCc5wsbaa7E/28qxgeTbVyAqwiwjPjlauLuM6VcZqJP1zx7nCqmt18rd2RAXW
	 I4hi8O2myktJDkxGlMw0F25+Wmcm4O6txZ33RbbbF+OyRhwkGManehT8I1ebaDtZrFLLR
	 S5rKnon5CNkFmQiA1HKfeck9Hc17pbcGvtslH/sRHr/jLKpkVICGgBk/i91PGXG1SxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114315;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q7XGTzCe/sAanafXl4slcBOG0Z+FLD6q2DmOA7tkT5g=;
	b=I8qwMKIyqKg67Gqpd90T3DirfbFoobzZDOwY4X99ygvAjqOfSfFBU/tAg+LQlNdWcElz
	 PPylTsEoQLPgFbuYTDttz2kcKMsclR9yKZn6ApOra4A1NhZkP79i8ES8Hxh3hUD7tW4Ax
	 BDL55e8u8huw4m8Pwzg/PwyV0iiBqKL6jPbcH/BlDwS2vPn0sQuB/1BisXo1L0MZ37a0N
	 gLs/Ns07Yc2RZPegYmrhdSiOc7Z/qb1ZJvaJ6Bxn10btPO0DHbAiiVxTepJvw3wGWjd0K
	 BuOXE0A5T/45Cx20eOd0UH8/jvVv+8RhAwhj7Eqt0AYPUqGj7IEbfEecKt4hvA7+rvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53;
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8A3606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNuX0j53
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xwHGSLYDVHKtFW+IMge2kywMSK6cvpwA44Hy/FFB1q0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796114307; v=1; x=1796719107;
 b=FNuX0j53Gf67cat5wzAGLkVpS07WbzuV+KxmbCAKWdxJlxpEX/njKBwk3rERUXH01LBqIVi2
 imOwt4h+natAPjAv0B0wRz+LG67fQ+wBZpkgGVZQt7xWUvOVFLpuwp5VI+lFcspGH8aHySIDkfL
 qlz8z20L2T9t2eo6adK+cAQQ=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ec4722a64613a210;
	Tue, 01 Dec 2026 08:38:27 +0000
X-Mizu-Trace-ID: ec4722a64613a210
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 16:38:12 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sinfo@kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tonghao Zhang <tonghao@bamaicloud.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>,
	"jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
Message-ID: <aw6HdPDBQjGODHAA@fedora>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
 <179610688311.3305.7238715495391461982@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179610688311.3305.7238715495391461982@kernel.org>

On Tue, Dec 01, 2026 at 06:34:43AM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

The issue is found when I review JiangJiehua's patch. I will add this
info (and Jiehua's test by) in cover-letter if there is a new version.

Thanks
Hangbin
