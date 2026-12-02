Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191143;
	b=L5brDUBSV9LX8/fm0anUguBch/LZY8XhY9+b/HR816jIPPcCec0B7leqTvTYJehXEq2a
	 iVaraPQ4IU69bJEKlmAxIOtuPCT7iSPNWsej11PRuWQR+1tpCaXk3EshCpOnOH5BO6tEz
	 Lr6g1n+PU1bz2KiEufwjyNLY8rwq2bA1SBlc4+cHfMzYasX9nwWCfYA5NccBhnh5dW6/4
	 jYFDbFDIfNoKbmxhKybKfq4rvcT2oH1MFIWEInUmt943bh1kATDBCY0Woi5z2sPDzP7Wy
	 tzsTWaF+IFevnW3jWnshfcqfVDLW/1je7jdqKtDUIXiNQ/ACahGgM1DKxZJEDWs30iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191143;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=USGyCfijgxHa2+Y5uQwzanSoIoVGO/La7blhk7tJ0ek=;
	b=0vGbkIU1iLXD7NjjQFhtL8pLroDiUtL+dQiMcaAhj9P7+Ted7GGkWZ9PYJHNCbEsKW2l
	 fEvvIzqvONFIFA5FHWE/jmAJs8rrNArD9dZJr3zLwmCVr5tLqDJQDCpbsjZrOD5/zHNjm
	 Up3xfvBoJR3KpOrPDFY5Aq4DqSlthE5LV32sZ7YuUuN2/efalb8IMe2I5lSpPfpD2T+Xp
	 6HZNSuVxMACNlXZr/ZL4QW7RGklMwFaNNRwRPb8We08Toi97jVzFGf1p6LZ+5rdrpcs8l
	 iUShTE3MP8spOrzaUmqpY/9/cAbB5GBEhMMYXP24FSsIaoCl1wcD/qaimXRstebOzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=aI7o39TP;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4FA606A31A;
	Wed,  2 Dec 2026 05:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=aI7o39TP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796191131;
	bh=USGyCfijgxHa2+Y5uQwzanSoIoVGO/La7blhk7tJ0ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aI7o39TPUBsSYwlAx5UH+WX8tLIaiwI5lxKdNjLmTOe/Zl9d+W2rzEojwcgE9s0IJ
	 j1xPuKiNAAPXEdV9zdKxgBbL0r77s+mjd0JN1sCVY0g/ZdkxcB/ZOSpLLyp9URMEEs
	 J0q+aY0WRzTJSuvSv0S9Y5jjlRpM9bUGHqB5oE7I=
Received: from localhost.localdomain ([240e:3bb:3028:2d91:2d7a:5181:58b9:7d5f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EB137205; Wed, 02 Dec 2026 13:58:49 +0800
X-QQ-mid: xmsmtpt1796191129tos4dmf0u
Message-ID: <tencent_DEB9952182C21BE865DA5DC9671D616B6F05@qq.com>
X-QQ-XMAILINFO: MKUhwZFKNyqxm2EEeDgqx9nDCMNQA06xTaAJfCwuWb7yXpKlEmgFycJaAsj0Ny
	 fjtgNhsnGe+a00ZJal3f1O945LgJlfymr4q3g89h3hSULbjNxbBUIhTGDLVmpKzppsSWEaxFxuIS
	 49Ijcl7ieG2wIBA90ca6tW5wcCGZRv0aVpmRt7Y5U/oy49kxJ5NPtSUuar4twgqHSlELn/B0a9fa
	 NBtz0yc2LBI/Y5zz7dC0fOQvvbwLUEtsoR6SetQIVptb6ktls49jKDorzhW+tGScosfurlTlKe+H
	 5Msthz+ptVSAFjmu3Wwxp5U5iy0nmQIn1GDVNoOaFUyxFk+nGHT7nZ30goPnZmjMxaDQuko1Nl5t
	 zf/FJwZJBLOAG9I8hFFblvM1EvoaV8zXKWTtCnMf4g6sOVYCunDTQvSTNmvrwIQnTndAkjY/FbeB
	 mvJzZS+mr0bIgDhsF9bpHnasTeGNNY2etJwnT/DCr0zlfFNz5/VDqnmIasq34ksjtAPu6cFSCeBe
	 s66ra+aWYAZPPbymDFq2WHo02or1Vw9T8K4SCB1hDDSRT8C+seni8PSBGM4bKZFE9DYw1Fq0w3tz
	 Jy+3p17GjCFZipnTxHp4zGXLzXTiUjmoOBnWSFbDle+dbw/UAE9qCudVEXbuDJKQ07257Jro2bBF
	 yBSZ9BVpulvW/m4HcReRaAZc5DhnNvARmHu2mlrOsrT5sM+Pdv+twbDqZmNzTtBj7/iI9w4BlIbN
	 UrbqPkX755y99o4ezi6k9LqEPGNrx060nhUUSLzTRzMObFyb0OMJNxQBZsj2RTcRF1sZyTjb1d4V
	 NOQzRm0SxtSD8P4aXrW5lMsdbmkurTyKiNe4xS7x/4oLI0IpWSQ2nLj1WYwM67LIOcpKk8VRn3lE
	 jcScqT5aYEDKRC+yYgX+bNT0eVP/UmcrDKkyc6xuFwh4ngSc3FWp99HVbxpDoV+enYuf0v17RL/6
	 VZoGakoNMILnOkm9jwR7YGTEd/BzrLfbUX5iGmuiRMfHts5A/7F2D/A/NAfdxNFxcoeUMg4b6vWV
	 rpBQgfztOdqcHKKrrd
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: memoriaru@foxmail.com
To: gregkh@linuxfoundation.org
Cc: heikki.krogerus@linux.intel.com,
	linux-usb@vger.kernel.org,
	badhri@google.com,
	stable@vger.kernel.org
Subject: Re: [PATCH usb v4] usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check
Date: Wed,  2 Dec 2026 13:58:48 +0800
X-OQ-MSGID: <1796159100.followup2.tcpm-v4@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261128073710.6b6f2f42gregkh@linuxfoundation.org>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com> <awBIRnc9lBkdVhEK@black.igk.intel.com> <1795204201.patch.tcpm-v4@foxmail.com> <20261128073710.6b6f2f42gregkh@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

From: Zhang Hewei <memoriaru@foxmail.com>

On Sat, Nov 28, 2026 at 08:37:10AM +0100, Greg KH wrote:
> There is no context here at all, please properly quote emails as many of
> us get 1000+ a day.

Fair point, noted -- will properly quote going forward.

For the context that should have been inline: this was a gentle ping on
the v4 series ("usb: typec: tcpm: exempt Soft Reset from the SOP'
MessageID duplicate check", sent 11-21), which fixes the SOP' duplicate
check dropping a second Soft_Reset on the cable channel. Heikki hasn't
commented yet; the open question (from the cover letter) is whether the
responder-side SOP' Soft Reset mis-handling (ACCEPT hardcoded to
TCPC_TX_SOP and the prime counters never reset in the SOFT_RESET case)
should be fixed fully by threading the SOP* type through
tcpm_pd_handle_msg(), or minimally. No action needed from you unless
the stable backport matters for the decision.

Thanks,
memoriaru

