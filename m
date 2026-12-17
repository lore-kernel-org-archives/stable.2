Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474960;
	b=AQATpyUlQAr1ZwXulLtDA/gWutK3FbvCeEaLAN0uUBKrh5B2Q21Z4duP/J9/7EkqQK3x
	 ZDex41/fANvtlCdayAXeRC0fDksjtCIat3RFfoQudAHjjPEcVtsePeQJ8TbCc0KTqV+W+
	 9B+Oza55eIoppY6GNcdk2z/6bhsacuv8cMQuzRiGlvwUdDNkENiwMFclbVMGb0/DgDsea
	 rIbQFOrr53SlnL9v7S1wRKW13pySp/JP3D4ZuaYAWWOclIDl/R3f66E3fFv81pT4QZ8J4
	 SPssqODpx4YGSioXSfscIH0bZoX1OOR7/rH7RJdGAUZ4r16pCACh3UnfmHOGefuhTAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=y8SzTpwI3Ttp3H9B5WGiSFmTeCPvZ7PbthrgwLJjSGLJbPvCdeP1scCZV7zyzmsZLzKf
	 aqsOQio49DHyK3BxQItW1dh1w4DvwKGewB6MPOwrnwT3zwtIyXBZ0a5coH/jkTCziPO1M
	 y8aWUs93NtIwjMTI2OjVWgjyRHcOZFUkQBcY/A79SDsvdocoUqWlRpn4QdOhOcA2hySm4
	 fPKdx912hTwAldK+NlcMo6luI5tCJ4HkpSptbRvER97ovBYjHegwDRH8PYM7xiKPnCsY+
	 1uZulpOUE0z1rbkJEsdNMKJejtS9vrM2LN2vJzU2a4jDA0fLRGwJsGUpN90wBp5ZAZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2904A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2904A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so331388c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474959; cv=none;
        d=google.com; s=arc-20260327;
        b=g/RrStp5WwdBBkfq/8dB4BWJbN8xCHQgkpPNwfS3dJ+Qk8/6moyV+VhBspcLsUoAFk
         BtkbALBJrYB0SWPzvtzWGS3NxIbg0i46jx2Q1N5QWO9cAksMvSWGHlx+9FmIq6xgrxLb
         RDAAcsvUn06KdbxeyUaMqxTCbFQAhxrAT9AyoZxj/VLmtGwOky6XYQizhzOpr+8Cj+TR
         nL9EtPGHuogimdbTyLWmynyOeQVvEsXrj5J3M+H3A3bv+ON+0cwlLAjW5+9i+SbHTH+G
         jD0g8woWsHTE+slorNAsmp6MAu7ERgoOZjCStbxeqQED4ft5IAKlJfu56Ihe9aASHpFs
         P7bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=msf0UN3+Zm8b7rzDJYgkyKWAfdsMZSu2G4bU+8hr+Ik=;
        b=USvmxROElpEOGOIp68fZuKnSP7kWcWVrcaTbr4TMtVciS7GCONqfdL1ziqIBYVKKhD
         2s3adSF2puffE6jQtVNjWYR8xn+9bqbQIOeoU8Lrzz87kHMNe9f9IRHa5kNnmgzqTGaI
         SAQcIn0QmjS6GCBPdJrgE8HizqujOtymFiqO3BDPw4IR/NNxUFx4F0/lRjLw8Aznw7rf
         H5cIpmqwhyb1XqEruNtyqW1t4ffF3suWtDt3Tcwn++V4iVvskfsNnT8kyM2M/Ecch2Yu
         Qx1KLPdSDS68HDXcR5WJppSxtJUJNZJXxmn0+QfW6HD4mbictBdzy/WVffIRhEG8ouBO
         MivA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474959; x=1798079759; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=qiKGkGKLrucBkaglybgh9IhEpbcwPiFeUC3AF3h5xBwqYHWQgSwwnWnzB7GuglxEMQ
         N+gn6It96aL5TWdrVN7CCnf8jkxHIgYISmufZ9zeC7BCmlIcs7sU8SsizEAzC5E0kGPa
         ++EM3Ei/iHJ//iCyohLXW8+gkkrUwtuMz+cYY+6OjtddkOGyanaKUQqjJ0HE/aSmFSWk
         cI2tVRwSYz17dNgvJ9OP8Uza/ipuJoFE5OONVy/pOLwDZHWaqpJy3RPWrnBU24LmRAPO
         c+BSmPoJL9LqIbnJXLCH33IV/yG2+1WspcwIy52OhT8FQQpZrz1ypNPYJW4tezLnYPlC
         jJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474959; x=1798079759;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=ZSGKfxnD2KKRTU1QJiZ2mSoYlkxOT+0doSC+va32rTmdUviFSKOrX3g2uHb77FE3WJ
         A/ngWeESBUlKVbUvPos1el1nDxA7GuoInJ2fc3/gchNJYDzEsIj4NfL2J8rdeBskYRyX
         gS5OpS51v597JEPj4oDOZnRehoPDPGefsy1TbpGuP1htErchORsj60TZJSLDxZmc3GAp
         Sxt40fF5498fqClmFL4FywMr9tHaDHBL/zQazJDyJLYnYlh/Ol4TCnodliddHbHL/mMz
         ewExS2deR9V3N9/jyD23SvuzaDid8EnUqfCZax79I9mrmx1CAslKm5u389joPPv7Scvb
         1/Cw==
X-Forwarded-Encrypted: i=1; AL+hErFoFa3q/FzyaHA9WZ6NEG4zUoW89baQUF9/zfpsVH05hkqNWTE+sU/MwR/NXge0yw21YuQWNN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkJB8/CFlBp5fn4+O7vEtYywwce/+sYDZQ4hlsgcChnxZ/8o+y
	q4EmCgvaQuAnbDvj/zZZ1fhna5WiocqAXNU3ChaivBlgEcjmogXiZS7tITjINI6aWSmrM4VzEJQ
	e9PMwPRS0u7bS7cq0u7/fFwzNjHyt2gM=
X-Gm-Gg: AZFdTZf8cVoPG4EQvKxGaqOBqjbHe/A32lguk0LZFiLdRCH7K/xbtUxBp0pjl22PcK0
	u+jSa+C+l9giUAzpLdI+mBovzUKqxxpYwjMiuudlf+6BxvqpoC6+6ClZFMztqNTFhoxvDcsq6yz
	eiPnsfF+A5WQWdAKQM8L9aogWHZKtt4pW6aF/SxdiSS9QSHTY+CWUpkja8IsxGX8KN6OF3LcyDH
	BpiYFVqg1j/rZTJx3ux/Dfzsbay3bv30jeP6mrOBwqbcG5SqSviRkdfbZlOrwfWMbr0uTBCeNs4
	6RLZvLthdUl/6sTYkaTxfHgd1tom+v+b5O4/SRtl0/O/AEyH+bizVh5sGMPMpY5MpyXVIQwUo2I
	60L7TITY10R5l37NruKdb6aX7jD7yvw2GPdmXJ8e8O/IU3SPp+/yZNuw6iDzPcpP3NGltYSGz2O
	cw2R8g
X-Received: by 2002:a05:7022:b151:10b0:1b5:e104:d0e0 with SMTP id
 a92af1059eb24-1bc0bc408d6mr305886c88.28.1797474959092; Wed, 16 Dec 2026
 18:35:59 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 20:35:58 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:35:58 -0600
X-Gm-Features: Aa3M54rspExrVy6CMt51nmIft3hdfFdeKRNFuaHXhhSXuvWJqxJHlM85BjsziUc
Message-ID: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
