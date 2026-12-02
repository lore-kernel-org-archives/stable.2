Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249195;
	b=YHPw/n9bFZBEDCKEq+YdcKHYhcraNYVb8Bkn/ope4UlY8Ru6CBYSqkUwuqTeYgzknODX
	 wqxG1IJrgyrE+1qVcFp0aCeQRwbCFH2+Raux0sJCzKXPamwzYfcgwHwlhedTc0lyD7+BY
	 7bwdYjH4BwfY/hd/BEEr3gr9BMZ5uMT/YsytU/HjbZunNvWahoCgTbQaEMBTJoYfW0bBk
	 nwrdqucO6i4Rh5GJHPqg9nAiWwsVEoswEF/sE+D8XSkFFZEOOJ28ulAKNAcCxAEPrTXdz
	 vSRPv1lzILFMRjmxdQs0OcE8a98U9sPorWddjKeOn7JEi2Lnn9GeKfVo+L1AHvSLr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249195;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Q5oL9ycLk7sa7tt1JjAkVn6QMvPkDUnE7l/8otVHzow=;
	b=3a9bZNLWW0nmTsKTSidNkI/ckpgBTX1hFyoMh8Jwvj4+aXUyCLjJOjdd8bvnEYrxDTIb
	 0N3emWA/j0MPam748xE7MkDpXU8tAVivGzzbdrDuh60k+tT3damEeoIUd2NUYwgbfw8j+
	 B3kS+AnLp1V+mWwM1HBd2TPivQygtoRkvEbk5hnx6UUZOxQc8EXnV4xdcPj4NWMrV2OjK
	 mwuREgAhqUZ0S84lyj23rsN9d8zrMPsMdy5l3pxiNmfClB+BkYjWBxdztYWs9EtPCDYJC
	 +eI6Oc6HI0kIM1CJCt/+s1r918CxeO5VFJnI5MdkIwQGz6Dgd4GDHYgCuDHjZOdt0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yxxV4AAr;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C08606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yxxV4AAr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B6FCC1A18F6;
	Wed,  2 Dec 2026 22:06:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8AE956075F;
	Wed,  2 Dec 2026 22:06:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5094411EA1DFD;
	Wed, 02 Dec 2026 23:06:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249193; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Q5oL9ycLk7sa7tt1JjAkVn6QMvPkDUnE7l/8otVHzow=;
	b=yxxV4AArGnVsQfBACQoOJ3LPMmFQoSAZsa2GmhomdcAUrnPexqZhioEvedfCXGJrrKhpwk
	jBafOfmbRADonw+4SHN4ar0n9Y+OImkQqVseZaNjJVFTTo/39gW9Dt1w3UQ/Kbqxf4sCBP
	NQqZIW9RuBPRx1A/7tIXX7uhhsB2TVFp8quMcoONAn728UevFQywxPfVrmOyvHqj5ot1mb
	VVxz78QnJyqWknMZIe6/fstUCX4PJ03c+VcZASN0s2fc2SbHmOYVw2VRDbD2LXjbhEEzYW
	/5FmxXFHhG859btRy8iU+4wAogqhw0ws5UevQ3QZBVd6Nedc+QV97NX1Tzh7/w==
Date: Wed, 2 Dec 2026 23:06:31 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Jeremy Kerr <jk@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] i3c: dw: check the response TID against the
 command count
Message-ID: <179624918060.688448.11470270430537557357.b4-ty@b4>
References: <20261124081839.3890375-1-maoyixie.tju@gmail.com>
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
In-Reply-To: <20261124081839.3890375-1-maoyixie.tju@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 16:18:38 +0800, Maoyi Xie wrote:
> dw_i3c_master_end_xfer_locked() uses the 4-bit TID of each response as
> an index into xfer->cmds[] without a check. For a TID at or above
> xfer->ncmds, the stores to cmd->rx_len and cmd->error write past the
> array. If that response has data and no error, the driver copies the
> FIFO data to a cmd->rx_buf pointer that it reads from past the array.
> The error scan runs to nresp, the number of responses that the
> controller reports. It reads past the array when nresp is above ncmds.
> 
> [...]

Applied, thanks!

[1/2] i3c: dw: check the response TID against the command count
      https://git.kernel.org/i3c/c/c117307d6000
[2/2] i3c: dw: check the response data length against the receive buffer
      https://git.kernel.org/i3c/c/054cf01295ea

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
