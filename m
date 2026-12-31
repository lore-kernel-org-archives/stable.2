Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711639;
	b=NamzkFqYqazTgA1wf7T9Cp/WFxN4/Atmanpw+4OOERJPhvCGzp1EP55FOav+qi7fBwNH
	 5D2BAmVaK3PM9MxEqdnKx3seC2AXjLMLQ01m1hUyhEBWtweZMx0/WBJxpwL8XL/m0wyk4
	 voSBioqxPSa7nVax1YPLorefP8XjlKOA610k+jZf7uZMGLv5Op7DElN1NXp9BBLhZdXQz
	 87p0wERFQKgG9pqtEmVwiDjCNON5WJ9ttbjbKHVf4TGyV7zLvyslo054m3VD6omYq6PGi
	 Cy4nWjHAkoJaeuuybEVADfLuBaEJDNkBE71m8c4dwMCBTh/rwDBc240hjbKNGCH7X9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
	b=KvpmeU9alaTC/uf4oEhTmACZqSuxmMYBWbnCOS/eRAmAsZzk6pshZ/38YtYe+qZBi7Ko
	 Td9fGSssRpggJ9zrNmaeHhMBF4vWTgThfjAQ8FFeOH93zOq1WL4soT3lMcD6yOHLzirIM
	 dXa+1V0wE+o0vTbBQ1k6+wOdeYI1nP0jgfFCYl1pjjNM5/g25LR63zwzSo2e8tMHZ37XX
	 N0XACl1t3FVN4m//Gx4POYgKGc0nFSRStBuAquAVdtrAMkuGp3Bb0iHx/0Cu+CfwLg3ms
	 Ms+5aLqgABj7L153vB0A6avt/v38JaIinzFWaqXMABtMCLCc2O2WGV4um32gVGZ+NxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXh5SdQS;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A89606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A89606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXh5SdQS
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so4741193a91.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798711638; x=1799316438; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
        b=WXh5SdQShCCuAmBGxN5EapELJuVnRPqTaJOHR1ZZaBzsPkSH7ZYJeAdcOaqOcRB0Zd
         YkmKfDSpCl5zdCMVWBPZ3sOrwSLeVbNCmpYlm8tPrwhXEWsdIx8Wpboyzp4q12EgcvxN
         xy/QjHRuIRvAmrrzMNyjdWjpE9lBgJ8WKz4jtZvof9T6sve1xFT8jRG6p2eTTR2fay92
         /to6NVIcVpFxl1YC97cqb17N6xH3l3zYACCaBq5qKiyITh5o89N5mHdG/3v5DZE+zvqQ
         O8RL2mpcrWlUWCRdy47P3/2fyQvLoSTu7+W/VLKjTdlO32T2ucoJ5dsJN+8KC5fKkQpx
         hY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711638; x=1799316438;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
        b=goHxxPFXZZElscnB1AuV+HuclRwYeFvlkNpykkFYPBHaqf2lAahkCZJGdj0AaTtAE7
         QknDCEhvtqHmYORXWVg0xgSEGDNXPSpLusfoKfWIh+jI+ZttfzztZ/2U3d8J3QIuaRjd
         vlMgBspQ2279VHzOIXtcUqKaU+4mnp53en46NCBwBBjiBUcywqR2LCoYsb+QgJzYm+vX
         adzMU5/jSwfHdGukHwlR5lDG9zq6729xQwtILTi86hQk18QN2bhRKqmu/P31Md3Tjfvk
         DzKTw+F8MSGoV/v1JAwsDCwcAo/yjm6z7xDFZbe49HRSgTDLpRJfc3NEmmR6gjMF8ewA
         o2sg==
X-Forwarded-Encrypted: i=1; AL+hErELbs7PZ65WwljdvvXAUZfCVfSMfX39s6KcgGhWhslLxW+LUEjwUQJylcnVMoslpTDWNejD+bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKuvch9cL3i8ib7RG8gvRMvaspLY92vgWu65PiNIPbPnkJehm+
	qM385x62UiS4DkaoYeknNdmXWQfEFxuDkRV6JYP75RBqyg7OE/cuC7bv
X-Gm-Gg: AZFdTZc9VmRFGNp94CtFxF7c5FI0yX0KGfuTCl7vZZiWtd1U84Plku31HbsgGH1Of8L
	qJ/irBU8FkQ2axSPWcAONnGKIt8n8bDLJ6DRVfSqnWsMPzQNDP6DUHJxYyelNx3KWYMU2jFdVSd
	wfJ3pgeqm79UH2rKnk8e6aCE/MGJHrCONFfErGYb6u1VJvbUBa4AaWvZJpHqN2HyiTQ9yQ2ewG5
	BESDSAbPHdSktvpwoCmceQ6oL6UVI6k2o2XttK/aY4PchT0LXwbe7ElBmUMniJDce7SrD/PoDUQ
	AmPn4Uf8zVhiEbPgAXYyDGe5oFvyzTzhsfJzgRmZSj/NBDodkDUsKPGQSUJEVRPzMd3K3Y8DHpc
	Q2g7N7ob6+tsphawSEliBoXW1dqGWBFUdY2EJdtHLe4EYbJ8FtzKTCEfP0QPxxM+584vMGYUaX1
	n9r699Pt9yvUp3sOpgMp2bh3+oXuliGf8wPeML+g+m991+F5UyCgGTina2GAk5UnbRFRRtHHp88
	iyzioQHeYhu7dz6yxeab/wPb3gyUXi4T6kZEfQb+vP+v3IcROMvBrBP2Hb93T59NgVB5iIE9M+t
	ABZ1jZYyxBr//x48DTqIzmGQUmehYhFLDcpojMCYCPyo21M8DZw4XvI=
X-Received: by 2002:a17:90b:2f03:b0:3bc:9b2d:df64 with SMTP id 98e67ed59e1d1-3bc9b2de12bmr8124850a91.17.1798711637816;
        Thu, 31 Dec 2026 02:07:17 -0800 (PST)
Received: from Notebook ([2406:7400:51:8808:cd27:c80a:95de:fe8a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm5517701a12.6.2026.12.31.02.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:07:17 -0800 (PST)
Date: Thu, 31 Dec 2026 15:37:10 +0530
From: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
To: Rustam Adilov <adilov@disroot.org>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rtl9300: fix lost NACK on RTL9607C
Message-ID: <azYpTpQdOx46UQI0@Notebook>
References: <20261228134134.2873864-1-dheeraj.linuxdev@gmail.com>
 <661904301541e2b59696080024b37f87@disroot.org>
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
In-Reply-To: <661904301541e2b59696080024b37f87@disroot.org>

On Tue, Dec 29, 2026 at 05:37:10PM +0000, Rustam Adilov wrote:
> Do you have to check RTL9607_I2C_IND_CMD_NACK every single time when also
> checking for BUSY status? If it is cleared right after a IND_CMD register
> read then it can be read once before into busy poll, right?
> 
> If so please instead introduce a new function like get_slave_nack which is
> called in rtl9300_i2c_do_xfer before regmap_field_read_poll_timeout and a
> new entry F_SLAVE_NACK to rtl9300_i2c_reg_fields that is going to be used
> in that get_slave_nack function. And if there was a nack then return -ENXIO
> after the regmap_field_read_poll_timeout. Or maybe before if it is never
> busy in those cases?

Reading it once was the first idea that I had as that was intuitive.
I tried the "read once" approach on the router and it did not fix the issue. 
The reads from empty address succeed and i2cdetect shows all addresses as being
present. Hence, this approach of reading it everytime.

As I understand, at the start of the transaction, the address is still
being sent so SLV_NACK is not set yet and the first read shows SLV_NACK as 0.
It gets set later at some point and the busy poll clear it.

-Dheeraj

