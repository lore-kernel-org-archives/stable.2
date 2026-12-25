Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233777;
	b=uZCBB9EjSmuY1B4WuzhzTzVTACYCO+x+jZifATJKsB5S95XWkupSEalTqjXuVqk6d2wV
	 +ajYVfOfzloQ0+dXCztXlOM9OIVmgeSvuEE7EpYZJwYztALH41CtKnKIiZ/wxj7mssjca
	 QM/jc6bEz6ezn1jYGkusUA0JnQ3K1su5+2vsKfpX54UC4nt8Kw7vLrMSBANOZ4KRUS/YG
	 fsulrvzNj3ka1SEVGZSSYiVuBgBZNZS+1GlT54FgNS2sBrGPE3HEs1QYKn3N53B7Amoio
	 lhlZloIhVRJkbxY/INDKDuNs3MpgKCceLtgg6CYeNpeeOH27dVwN2ZXqHzwohGp5a/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=fQF14MbuHu90XJk3rBnh86JIysSCo4YuOLYhROMnBMw=;
	b=sc5s4buwka1RfZHw7/AQ/XT+qMyo+rYi193c1RY2rt0SOMRujyYkJI5PPPe66OY+pZ8e
	 SoZ73VQqDwxjuCdsFg4sGckSPTT8dhMWT/QZ/qwQqAUnRYNQSXhJzjxktyNfR/LgokCD+
	 yAvL6yNatVJKRdvKEOqVGMA0EHu7BBN0uiIPRUHNrLr52/HD58JWpNPAodXgSNqOwKWHC
	 Ix3nhw3zaEJSu3mGMIQ7/Nsbq7kl7PDSUXCUVSsUlMH9WG6kyn9zeQnlM/r4jY8p0eVZi
	 G2bjfCRdnSIqLR0PdmKj3bIXOMpKXL6pGSKcsTtwjneRkLpHngZkb6iW7kFevQuJF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=MO6UylkN;
	arc=none smtp.remote-ip=46.232.182.222
Received: from out13.tophost.ch (out13.tophost.ch [46.232.182.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FE1606A31A;
	Fri, 25 Dec 2026 21:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=MO6UylkN
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCkR-0068n2-0e; Fri, 25 Dec 2026 22:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=fQF14MbuHu90XJk3rBnh86JIysSCo4YuOLYhROMnBMw=; b=MO6UylkNmh1i
	nxOxGrIoyU+/XTomAAcysRmJvffhx+f9XDhhGLLc/+gqHDGzYUP0avtMe8V3MwWJ1Plx2OMMM9usx
	VsOfZKWvpcCA3LJfTgn6UkCRZ9lmdgJ/4da5l3VUJIsuzAC0MaHA0QjCsNehr4p/TL5jb4fJYgDNi
	m36Dhsc4oQANZabiV6oT3pM+yB4Pvw59H7dtyis0t0aQqYDylrhP0Hm5pI2VDFbwcjtF+CbY+tA7c
	IdiplSltnEHTb3ixkMsmWv1FK0hxjhOPvCF+dMGKCvvjc0NXHvbIqwGPGOmtZDQ9Y436Ejf6YGykJ
	Er2J+QPjNVmKKisQ7eIbVA==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:43992 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCkS-00000002QwG-01jV;
	Fri, 25 Dec 2026 22:22:46 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH can v2 1/2] can: vxcan: set can_iif and reset the hop counter only across namespaces
Date: Fri, 25 Dec 2026 22:22:46 +0100
Message-ID: <20261225212246.1576536-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6ba70ccd-af89-4726-979d-b8a31796de6a@hartkopp.net>
References: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch> <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch> <6ba70ccd-af89-4726-979d-b8a31796de6a@hartkopp.net>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: Combined (0.04)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuW+YQrkze0P4mwlCn1bd5az1i8uKfUqqfMt
 tDnBxF1dTiu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMWQYSpAzWbohh7Gjg1ccnrOBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2Hj0TvULrjrcF24gWPBh5YK22jtumxu
 Wd2gDNwtl2L2CrXqm+xza7GH9uhVXdPzQBlOxk0kSvbQRBrw+NMG0eiM0tg9OMo7ofRjQlRaV/Qk
 x32QgmpamQdvoSGtf4pAUPIjvWgaTiQNwdq+J6ZoZjK3beQq1sla1DX+IAwhb/ZBgzdgXRkNeFX+
 g84bmAMKPUAdppT9lvbvmoHXGpx+nFAzZppIg2vYc2CN6NUiczeswTuYxgT/sBDqzMEgHxyGJzSL
 p+XRDDsDmUAtr8Vr+5isu5DIV961Kv1hpp39Vrf9krWRzFWfr830RQxlvNSk494oCvD+tej8H3dW
 rLEkoWdKhbzeZfaM0hKhky3jt5kC/B5d63mio6dSoQrTh2sEKbzOF/lwaO/p9Ng1bs2Vnmv2W5mq
 K9obFq4fuN8zeQ2H570AK1cJMppyQJCC87n0X1S8dOLVhyRdguXxeaoUkq51tUEjjvRXgm/xqKYO
 577QzrYTRHBs1Paoep3Rbn1cnhnOJbxwO69rhRGHc1DNx7DQe2dg4Yy0PN1DiIjNMv2Jt6hp5kaY
 MFYwNjCgwiqHcbYUhH4tiQb5A165jBSXZaNUphcTCvdJJYQVno/GslnR2JgiRRwCjb+yWbdV1nRQ
 EmbF8pKw8kiIsld7oy+lP1p4nQuc7t9dmLLuHJXXaNZSooHVXX2c3K4MaYFWbIT+z+LK1OuI6Zd6
 3cnDCBoVR+GrPAlbDjazCbhs7qBpykynMiLsM+WN0JrULLKBZdm8LeC5esphf8RwsDjvG6VmdEbT
 LuWTYj2ZZy75hO3btEBbK7ZHY2y1MOy8mxPmvgUUnZx2tFGbPgzNM5LffnlwEEl8Sr7wYEgdVtup
 uZ50KpkTGOcRZyxWdNAnMbNdN41SpD7eErDcHwytAAuO6yn2QXacehqubiNZgBiZwsBhWL5Lng==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hi Oliver,

On 25.12.26 15:32, Oliver Hartkopp wrote:
> This commit message has become very long.
> Better concentrate on documenting the problem and how it is fixed.
> The reproducer can be omitted IMO as you can reference your new selftest.

Agreed. v3 has a short description of the problem and the fix, drops the
reproducer and refers to the selftest of patch 2.

Best regards,
Benjamin
