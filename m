Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901854;
	b=Hlec/UqKrvcm/xBffdQvXJXjnNok646ufdqyZQsWRamfoByuFeauoss1CcKq1Gz56o3B
	 ozYbeFWbrK0kTaZpGLOqSl2Vx3ZlS6T5r1aBY44tdNSZW58qPnSqQ8CaDsSV2v5ev6e0b
	 uc2TvbkuovKGrHTQVUBuybQPwv+2+UwzTZ+kA+a59G4MO2/meoWDeD3nZ8KJ5VjiBOjlo
	 4suHbgYA10IneN+UQNP/vPes1d+Zy6AjprDIYsznSQlogDsokc6L6fE/SLEHwLzMW6aPR
	 Tv8fJyAD3lMCEd5N5qXRJOgCMkpWOCzlkILTatVa0EsRKbzCiisKA+t7VomJFjvJYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901854;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yx2aoH61jw5PErfl2eKDK/U0FBKr9nP7kZjM4S3Q7VI=;
	b=fFa1a4SAxmF7vGmdcJ0BQ9axfnGd8apycXDK/3T2mByqlzq3YCHJHqW29gvzqQhRNW0Z
	 HHcQO0KV/kBvIh5ylRcP3uCtsPzMgnrZ8Ghi/nG36HvtUgHNFBOoVB2k41oQiAbjp9kMY
	 +Mfed+Ni/H5SuywcYOPymiSCs03siUznwvUMglNQEGCvt5cLRVCFfEc+dm3YifbMtih4z
	 pRrkCeqFdpWKL2zkMC9XdShk2unDoGav+QynZZNf2BsdN5Qb2ukN/c6SH6No7tSkVnmub
	 2hKc4dsLxgEhA2HzPbImNnCVV4OBb+eoEwiJRu6Rk90O7NsZJHqJ+Nx0cALyBvdC3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tmP0w4co;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1640C606A31D;
	Thu, 10 Dec 2026 11:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1640C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tmP0w4co
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796901851; bh=yx2aoH61jw5PErfl2eKDK/U0FBKr9nP7kZjM4S3Q7VI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tmP0w4couvdhclhGlxIgpA7aF8nsj2MdiWtUzU1FbLlOqeAh0WFDVEo5hK5/o13Jf
	 SKad14MwFfIT/1Zobyu0mS25Rpq2JPs0DpuedESBZx7VU3bTlUpmXJZeMHUyHuz6y9
	 chmfsIu6olKCypfG16aGahf/SXLaU75uK9gvf6uk=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 5FB29207; Thu, 10 Dec 2026 19:23:59 +0800
X-QQ-mid: xmsmtpt1796901839ti04oba6x
Message-ID: <tencent_2F8A35A114780134D896975323F7375DBE07@qq.com>
X-QQ-XMAILINFO: OATpkVjS499upab813E5qm0BML5hj2EFEhk1Khr/Ocvy4G4cTVlAUq7F5FYyzQ
	 UA5DFHYBRZjbKsQOEKEZXy2PyBS36ZlUHjUjyKGfvp7hTXiwgQL7UBLnyZRy5eIvTGLvn9LYHl7J
	 d7/WVjVemneLcl8xRUySdQhW5Ev9s4F2SzVyAa76PYTmtIJkTEAdno5V76zXylr4hRf2jnyCnfA5
	 f1mAClNFXJRTbMt8yPVlJI1VZI1IUFBgTKSDgcDsVfMovRlHMHGOOC1v5SuI+gbiuFxv+XFO8ciZ
	 oxUA/xvjbiu8a4a+BnThe54mMeo5fGzlL2Oisym8e6gpdnvnxPMDOhLByi1h4lCmsgRZwuTgOTSB
	 6fH902YSUkt+XpWGsovJWJFbLokwcDfLMzoxxIqP4UowQTJyAzHFIDdtlctwX4gS7WAWT6gXmaR4
	 oS9eFExRvZib72kpjYIQu33fXQ3huj8cIEACZDbf9A8w4Weoep++xIijpDuUnDal//PiKDCDGEI9
	 KI+NBmumEzutDwAcqchuyyHVBMXxKJieQpESnGPQowJdpnjZ8CmjSTp7sF1bJmGwYTxliQ+9RiPa
	 l371CvB2kBnHiw1NtgTA0RuML27RHhTAb5k+isgktB39w3zj6GELMj7dfAdGZHyGyqzqbt1hPneM
	 GZc+RaQXZQWWUOSAYbXbzzLXD6R3B0r/cjCnWa6JDce3m3r1yHhAuTK4f/awyPLxcruQEpy6ut4B
	 ygxizFVg6J99JWudvJ/sElrId+Jib46mi9t4dXRrt8aZssQuLo2L+9G2ouWfEOml6V9GwHk6oK0t
	 hp23fNa+6G3i5UR0YwHuNI08ys2uYLiVFabW3maCucShmd/eVSyn1qKHwYbwSkd6gGfHj/XmDZfE
	 8cNE5N/lLpU8Ta26WwrN3vmjqjJUcVOCFqQGEZX2Zn3IDTOKMPBXfQkuiNg6zZDzDILIYUrSvdip
	 kuWNwD3EHHdEzxVSiMAjbRmZNtj1fADYLK/2zeyW9ioWDlaP8WhkdwqPQho9r7hAFpECZz0xK0To
	 uVf60gbf3YMA+r92wEJbVLHb3oF3NheVf/QBOLStTaOd69MeMO
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Richard Cochran <richardcochran@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in lan8841_rxtstamp()
Date: Thu, 10 Dec 2026 19:23:57 +0800
X-OQ-MSGID: <20261210112357.417-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179673288126.3307.9618638140150927789@kernel.org>
References: <179673288126.3307.9618638140150927789@kernel.org>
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

On Tue, 8 Dec 2026 12:28:01 +0000, netdev-bot+sinfo@kernel.org wrote:
> This series looks like a fix, but its commit messages seem to be missing
> some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

This issue was discovered by a research static analysis tool scan for
32-bit unsigned mask negation (~GENMASK(...)) applied to 64-bit values,
followed by manual code inspection and verification on QEMU ARM32.

Thanks,
Jingyi

