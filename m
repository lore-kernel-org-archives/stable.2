Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636635;
	b=5kn+iGLJdHXNP5FxxZdTZF3tb09V+98ZrdYvmeTRLtNm3jC6QYap1zrlzgiv/gRvUdgI
	 2GYIXXZc/UX8mFiswiS9unPbAEaxyG0yAXZUTfRY+jWWMAgpNTy4gFWP/TV6H7nQwDQnZ
	 03+WYO7EnpzPWb5Q1XLn9ZcZaucBxv/be78xrFTX5IYfnVYrzDEIGQhtmFP9lxb7IWDZt
	 YQDz2NAZIxXRdHC4K/qU8XQgXg03RiV4D9io+QL2AnQTcLVnpHVQPtOhu3chIvr5kNjEZ
	 8Q7mJBypP1a1At9sOi0wNqyNiYlfiHPFv9WdYZiumAhNUrub2sDK2/fVVOsheJR8mww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
	b=o9VDCdf7perw7EvQjH62+tqKgkE8qgDcUzQDNAOzPsHAvNsQgQg3IOvDJtAIzldtoZe4
	 CREgnEhbh7Sv+wx/UNfJxetDWCjvz/fTZc+uf59NJxSu0EyvnRqcWBeEgva8EfCzvgPMh
	 gsaauA9919wrHpzi7+IUjXtllMr164+nLK7B8r5odt7CGd2EC+nd2ngpNFTOYFv5Wfyhi
	 MB9DOp9eVg/KnIqwIdY8516zVkyBSQELA0C22ubfc4oGXA5X1TxP4q0c0NGmBL/kBjyyM
	 IANWHrTMRpYlcc5bhtouiZ7kzhYtZxBU0CDWn09I4bJyFocCyyF9pfzjo4drit+pK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E393606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E393606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1078956a91.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636634; x=1799241434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=ExmWCQEBXh0ezbwGgwG79+f0yKMpO65ECsEgLg1CX2T0B57fTU1pJtWKi6mQTfZehu
         m6oG8eEMX1Lt4vbHIbK1l/jx36SLhnbrDj+NAy9gd/KA/m1uPPCqOGS25iS/Bh2IFjJ3
         8EuEvWMCIjKH1XkgFrCypuqQje2CVdLaCrpZPlPPxE7qJ5tGH8FaNwg5iAaQQ9ZZmAiV
         WOSe8HzlfEBgNYCKpqfrvNtivcnQ6nNXWLLmSgf9DSxl5N6p6wQSK1U5umZQz0RFEt7B
         sb710ZM+EplFm0Ku5KFaEdhlpC11fq/ToTl67Bj5GjWE7YZsnGGTiMh50rm0+4TUQ4eI
         nuig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636634; x=1799241434;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=HCBHsMl117EN+fXzRwVBe2cBj2CQ2JrC6ZTPXP98XVv1sR57YWkBI5ysYKpwmKd3Dt
         bf0MMnYeNn8canmDpPN4DUB/ScEvzScnmDFsudC0kXSevr/uXIWLrHnzgK7gALTTRvg6
         gGirdMd1atXPDn9ES4RTNdbaMSeFzhbbeOdzu2wMz/2gSrpSUAYViWDvbRfM3rh5jueF
         BsUomX3EOWISUyNt91HW2kA4F80o4ILv2LS19lqHQSbdSBIVE6VV89gbSAXLlNmVioam
         EkfE2WUWGMavCVzDPqnYOetxp/v/39upno5S7XXc2prHfRwL1e8bjjV8pTVqMbXrpjbU
         4Cfg==
X-Forwarded-Encrypted: i=1; AL+hErE5iDgQKKHWKJPcvZsgX1mlXILKM+5+4Tr9zTEB8S08byT1Em8RCEuyRxkksuOMFnApdU9V46I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGesi6po3QaUZhFGngTmaHEZZ+eD0Mmq+7E/IJxccVFeP37bRyn
	TjFd4zfaGQUQarAumUVwgZC/KHAo/1QBq6x9ALCWyigvoIMQYDAFPxv7
X-Gm-Gg: AZFdTZdikdqsChgQFpod0sHHQMjo0mmrLIZsq/R8UT38MTg4xKziR7VxxmM0ZFEOt+/
	A4Lia2B1GhR+V1go3mEygVS++tOSWSz8MHoUPNFD4Gowp7Qe6fWsPqHvQKgPpsSl6MwgkDxSPAb
	cFu9pt3zQiXMMMOqoYDUbhAm7GRCTaPcu1Eg57js749guSnUfz44PoLxg22o0ukqrKGNnFPamHn
	Q3LDlmjLyRUWkKooYJKDgELkoLT33nUoVShcKolUTD2wK7kKFXcn4rlXlALJT83q3vrVrmZwIQZ
	fhZN0oz2ZHRnAojhqAssqoY+R5wtm+8IzDUissdPEtnvAbUVbGzttSAf10BCegQGxf9QTmPdeOr
	Hbd7daAkC9ptgfw69nBPbvAMKUVi7otryjzHDTABnXqQpUylwfcT+ghXP0aEKNQ35r7YVeFszxl
	gas3VZ5NDpt19GVZHEpc4qDwNkPTX9RYFA8Y03hIHqzHXFNoPpeHHqKXJB+3TkPfx21GYcsHKgI
	BenCfjhgjRbnDsMQRt2ABz0+dBbXdMb+/YZDUdLoKjVgaUBt4w7Ie+lDrrNiIYPkRcgXOod7lot
	9G5kE2k82zQoFQ3U36FQB6/A9PMsycWUGcw1ml7MkMAh/RoVSbeS4w74Ql9+WW9maK+ln4jSdXn
	uWum9Xbg5
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr23324954a91.51.1798636634502;
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
Received: from localhost ([47.82.70.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm25879573a91.0.2026.12.30.05.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: marek.vasut@mailbox.org
Cc: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s-vadapalli@ti.com,
	Frank.Li@nxp.com,
	cassel@kernel.org,
	dbgh9129@gmail.com,
	kishon@kernel.org,
	den@valinux.co.jp,
	nm@ti.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] PCI: keystone: deinitialize endpoint on remove
Date: Wed, 30 Dec 2026 21:16:58 +0800
Message-ID: <20261230131658.1745182-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
References: <20260916080030.2960608-1-lgs201920130244@gmail.com> <736ff398-98fa-43bc-9771-1b0d4c2a591c@mailbox.org> <CANUHTR_AAKH13fRAwLY5wzMjhWuzwET=-359ZMNh0VU4tULrKg@mail.gmail.com> <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Marek,

On Mon, Sep 21, 2026 at 04:46:44PM +0200, Marek Vasut wrote:
> >> Could you maybe cache the mode in struct keystone_pcie {} instead ?
> >>
> >>> +     if (data->mode == DW_PCIE_EP_TYPE) {
> >>> +             pci_epc_deinit_notify(pci->ep.epc);
> >>> +             dw_pcie_ep_deinit(&pci->ep);
> >>
> >> Would it make sense to make dw_pcie_ep_deinit() call
> >> pci_epc_deinit_notify() , to avoid duplication in controller drivers ?

While checking all callers of dw_pcie_ep_deinit() for v2, I found two
issues with moving pci_epc_deinit_notify() inside dw_pcie_ep_deinit():

1. dw_pcie_ep_deinit() is called on probe error paths (such as
   err_ep_init in pci-keystone) before pci_epc_init_notify() runs, and
   on PERST#-driven controllers (such as pcie-tegra194) where
   pci_epc_init_notify() is deferred until PERST# deassertion, whereas
   pci_epc_deinit_notify() invokes epc_deinit unconditionally without
   checking epc->init_complete.
2. pcie-qcom-ep and pcie-stm32-ep already call pci_epc_deinit_notify()
   explicitly before dw_pcie_ep_deinit(), so calling it inside
   dw_pcie_ep_deinit() as well would notify EPF drivers twice.

For v2 I cached mode in struct keystone_pcie as suggested and kept the
explicit pci_epc_deinit_notify() call in ks_pcie_remove() to match
pcie-qcom-ep and pcie-stm32-ep.

Thanks,
Guangshuo
