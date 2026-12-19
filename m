Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.47.108.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706057;
	b=qvllZoVfjAimv3UeO0ZkmY5CbQ6Kwh/yuJ2vAFPXMYY333eTAjkutkaltcE+tutCeSSf
	 zVUpRODaK10WTIofIYNd4hCkV2KWKYi1DfnVacwFG5wteWqi3ajgcn3O0eZS78V0T6i0i
	 6hgCysmCM1YmMVwdYVvqB8EPWWK1wZ0Gmt0j/ofTV3shsMUjlqthy5X+/F2Fu2IjAnXw8
	 GTcpnJqlVbBUU6j+LlxWzBCfW8ifSM+kMt+uz/SrTPx+fq0O6qEgh7U2tdIOUtBVWhk39
	 DY+brluitzyxe+fAzJxRMmXkkEq0rTT/i3Q1X3A+By1w3U+4/bW3FK3WTfyfLWT5psQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706057;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Disposition-Notification-To:Content-Type:Content-Transfer-Encoding;
	bh=kyLrCJblseiZsy29RcyDl3GEe/xlgAHqIDfWLXwHxo4=;
	b=Sdu6hekgxRCAgmg6A6DK+RogmP1axKnfEvKiK8oHjnSemaNQ2x/Yn9JF1gcWuwXxba9z
	 QEXNaOGC/jN816EDHSg68i6n+K7gUEjVinAHysIjl/hxcXyrwejnbfUmbuqKO3AeFcTpk
	 CkyjHjaoYYm4Nb8zPeAb7s1vp5IIyLnQHHpTP0FnpKZ1LFufu+IrGUwA/u/mpkTaWQMdt
	 eQhkSVUqq+cGG9iOgBO62uPdjeOr20oEVZi1k36zTp03W4WkGE06Kt0uN9Y95EMlz5qCo
	 nF3I9UlaZZLyvpG6/piTmuQY8RRKpRfEBK+UEmTkidxK1qAdyNaaTsvLCjUm4bjOQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=danysek.cz;
	spf=pass smtp.mailfrom=danysek.cz;
	dkim=pass header.d=danysek.cz header.i=@danysek.cz header.a=rsa-sha256 header.s=mdr header.b=AflNsjHM;
	dkim=pass header.d=danysek.cz header.i=@danysek.cz header.a=ed25519-sha256 header.s=mde header.b=1NMp8Eef;
	arc=none smtp.remote-ip=31.47.108.27
Received: from mail.danysek.cz (mail.danysek.cz [31.47.108.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X448 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D10606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D10606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=danysek.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=danysek.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danysek.cz header.i=@danysek.cz header.a=rsa-sha256 header.s=mdr header.b=AflNsjHM;
	dkim=pass header.d=danysek.cz header.i=@danysek.cz header.a=ed25519-sha256 header.s=mde header.b=1NMp8Eef
Received: from mail.danysek.cz (mail.danysek.cz [IPv6:fe80::dead:beef])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	(Authenticated sender: danny@danysek.cz)
	by mail.danysek.cz (Postfix) with ESMTPSA id 4jsD635gCjz25hCX;
	Sat, 19 Dec 2026 19:47:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=danysek.cz; s=mdr;
	t=1797706043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kyLrCJblseiZsy29RcyDl3GEe/xlgAHqIDfWLXwHxo4=;
	b=AflNsjHMrnbbzmsF3Szvrn6CpOjgd4pelVtQhPdQ4XJ1Pa9fAhphvxwTvfkIgfw4RBM/bS
	+9FJ77ChfjbmUpemgteIoIr8WjNT8VvYFawdWHDFi/LbUfgHZ43LgywPim2pHsq83CS+MF
	SoJ0fBAmCDGspeFaUQvILT+bRMkqreeHvzEnRn0974w+xsQHaAVXTY+SK5rU5LAKwxDG9D
	gskOB0CvDII9rWwnC7EX84/5sAEK0XOkNvJjQwGK0964XEU+1/WUi+3uePPYhkBMAKZzK7
	trPVCho7eiAFsPzRNvKnLobyRKDbutGyNOovQxRNVK47I4OBudO11NchFreFdQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=danysek.cz;
	s=mde; t=1797706043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kyLrCJblseiZsy29RcyDl3GEe/xlgAHqIDfWLXwHxo4=;
	b=1NMp8EefNFZRv7n6so7oykYQ4pMyxCWD9ILsZjP79uc198Wls4AdGVXVSVRiSABcQDqZoX
	ej7lWgk2C7EJjRAw==
Message-ID: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
Date: Sat, 19 Dec 2026 19:47:23 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
From: Daniel Suchy <danny@danysek.cz>
Subject: [REGRESSION] Linux 6.18.69: ICMP/ICMPv6 RAW socket receive broken
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

I found a regression in the Linux 6.18.69 stable update which breaks 
ICMP and ICMPv6 reception through RAW sockets.

**Affected version:**
- Linux 6.18.69

**Last known working version:**
- Linux 6.18.68

**Symptoms:**

ICMP and ICMPv6 packets are visible in packet captures, and the kernel 
ICMP statistics indicate that Echo Requests and Replies are processed. 
However, applications using RAW ICMP sockets do not receive the packets.

For example, `ping 127.0.0.1` fails:
- `SOCK_DGRAM/IPPROTO_ICMP` socket creation fails with EACCES, so ping 
falls back to SOCK_RAW.
- Sending ICMP Echo Request succeeds.
- Receiving the Echo Reply fails with repeated EAGAIN from recvmsg().
- The corresponding RAW socket has an empty receive queue and zero drops.

UDP traffic is unaffected.

The problem disappears when reverting to Linux 6.18.68.

**Identified cause:**

The regression is probably caused by a missing prerequisite commit in 
the stable backport sequence:

734ea7e324ad – net: always set reason in sk_filter_trim_cap()

This commit initializes the drop reason on successful filter evaluation. 
Without it, the subsequent change which makes `sk_filter_reason()` 
return the reason by value can return an uninitialized value, causing 
packets to be incorrectly dropped.

I manually backported commit 734ea7e324ad to 6.18.69 and confirmed that 
this fixes the problem for me.

Could you please consider including the missing prerequisite commit in 
the stable series?

Best regards
Daniel
