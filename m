Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012231;
	b=rlds9VDRCc5m/gFz6LmYTGo2v6dMavOj/bZgWh3uF2GkpuwhLypNC0FhKelZgLYbciMY
	 aygvgRRLkLV1daQ+c6mi2rAzjCcjJttsVbyhqAtR2LJkm+k7+1R0yuODidoBurMOq34Dv
	 CQNZ1JeNBFLYwqE5ZzsWBt0czZpNgSoL3+Bi0Qk0Ko88T3ePVDs/toQ13pRqC6sI6vixz
	 NPfyYWKEg0x6lcYKdfxgEdBijyEmfMrCas3EVlKzBUvIPATV+c2eQnXU/Nl0hFSjszX53
	 Sd+1Y9WAmdbecf8DLWf1YsjWiOr4jbAT7vP8RLeXnDErY1srjwR5/qeujdbq52qMtrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012231;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LfO0qs3G42KMwgCJKQIwPcU0BBgYJ1ToV2pHrOt/G64=;
	b=Z0J4br4HCBckoWFXRv3cn7XlTpiE1txI+eK33J+G5LBKb6t+5DpwkA7KCQjByKXq/Wq6
	 zUO5UFALzrc/rpGS1F3lhIW9hOBgrGoMXfUt1hzAN7/fu7cBhOBDfi06EvzXAIV1cUnIY
	 EA6zCXN8b6pCrSlpB7Hu+uP1DFRsxqBHqwW5JpPg0nS+EcBRCEJDnsPUcepG5Exp0Ul3R
	 Ep88kNYZlLmvVQ+v6y9h7tXyHbBA3PZo4GBHlonhLBO1aYFk5CtC60oHN4nNheOazPOGm
	 OnBiQINoX1T4y8wbGVEjJfp7NCvZlnIXBhZMHIIMltg4ZJRU1Va+2fG6QVnYQPg6KDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r2Mq240A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013050.outbound.protection.outlook.com [52.101.83.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C79606A325;
	Fri, 11 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C79606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r2Mq240A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x6NzHwkbBRnF8UP77SazqfrMZXhOLnC73UJXX945Et5g2byslBbjh4pj9Ei7cKbmsXOVJij/S/CVuXLJk6a6UKBULGvqsGZclcpxTqm9EAXs2m2l9QDh/Jg3Je+5jnM36J9Prik22t34lOIXkFzU9MQ/Rp5s0akiGbKGsO/Qy1WY/bTJ9R0iDTuGQboygbm4B8FOPde6qW3NuIrb8g7P5AyIxCy68L1AXhS8hQed8q2Zk0n7S0zCUaFktAAAuKGcHslV4YA7oIdTBCZmv+e/Ttx/tTAWoH9OS9VhGYUN75h4pp2Hdn+6eEwwU5ujeK4E37XGb/+DOJXIL/ovpnHb/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LfO0qs3G42KMwgCJKQIwPcU0BBgYJ1ToV2pHrOt/G64=;
 b=h2zb8f/6M1QVBQFSxF8Cssdg2VGRubjmkYsDaNbU2ENIkD9cAaLOk+nepNCIM5sKyi2VCJYqEoLtVd/Y3hK69/R+AGanvuW0ioVfnCjoSlYYWgpFhfQR1IhynIDd5rwbuLmXDEIIVVEHgFM3wL4dFPUAKhl5OSzVTu1I1KWk6QQQAuwTqGkX2yck98uvT9UIgMQw4GtYw8Khq38nYk6gX/+tWI88OCAfi9g2CawFgh5rMIKbgoHPXFhS1Pu0JqWK1YfugOpxouIUawSKhvZrZOpA4bKUPrcjtBEjXTbIjHf0+r9YGjRqGVxrn1jbGJj+0H879thcEHOy5fLzqt/bsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LfO0qs3G42KMwgCJKQIwPcU0BBgYJ1ToV2pHrOt/G64=;
 b=r2Mq240AzcqklzKNceJfB3lQeah8UNtjnnrTgcf0oIMhuVsQuyvpoMuZMCbkirfOL+NSlNANqN5TX6RT2dnKSx6L0bDsFSucD65yXX4XqN0dxkGkJAbcI5Wb/Rl0qfSqzFKDUPrsy3vhOEskY9htp7/IM6aNqSDD0bhEm1vSEF8+rjw7VDwfQTSD8Jwh3B7RvkwWSayILF23BFzJ4b19AjvbbAKmhpjiwgEexT6pALLcFb6bKc2+LdvmGkzemNnRIxTZa6klE4yLwZtAV4B7LbPCD/wk5M54Y1Gk/CQqZCiKhvPwf3yjj+aizwM7FlzpKksgHHagpVe+EKJ4rW587Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB191767.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 18:03:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:03:45 +0000
Date: Fri, 11 Dec 2026 12:03:38 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 10/10] dmaengine: idxd: test a queue under its lock
 before quiescing it
Message-ID: <axw6-s6OLzfHJDZH@SMW015318>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-11-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152113.597556-11-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPCP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB191767:EE_
X-MS-PublicTrafficType: Email
client-request-id: 06b8fc4a-e619-4345-b9b4-c8f5cf36e68c
request-id: 6799cceb-9963-4d5e-d874-08df57b11935
X-MS-Office365-Filtering-Correlation-Id: 6799cceb-9963-4d5e-d874-08df57b11935
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|22082099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261028144727099003|10067099003|56012099006|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XFjkcOagHuOOI1TQFzmcwIDD/cun7lmAFpGVR5S6NoIgHY8IpHg6uS4qfJVwgtec0A/oTh/0nm8TPen5j931t7YnEw9QMT4S/hTmVC/alMaXv96cL24Lxqtf6FSU4e+BM+I3epIxXZD1CcY6ciKCZHTgZkc/x/6GRyMO1/XoGdjPdtk2OXEswVGKrlnzNM4aPlk4oNxFJlhyhVI8q5ApruIjvhT0nd0xN8nEFVBu4os5ycU65FYpjhaM3zhwTC9kmYFuREoZ06sfgY+fbnUFg/0ZMept5YDGmv09qrU7KAw14bhUa4d10iHEJ8zwNxO60go509RTGNMe0FYhpEbzQjEfhuuSMSMjgzV3KcOtnGYiU1Z26L37+4QUZHK3pVQjjPnPlnVTrIgIG/XHAl+ZDFyG7wx86wcVK1c4ENtgQAM2P6zJyHF+qaJRo56TcrNp+7gs8GvyasDC6kVx1/MEfU9UWUfGwuR1Q9rGdAfxZT3urHfdD+8AOCHDczDiZsk925JNRRtUSIEw7BUupzNqBpfAJyoz3EDNTxgMpZGrVcrdK2Hh2dkeVH9nwZVzwBeMPYBslwT5jmNcKk70tXtCeIbrt322o48goMaxoMr2EvLpMYPHS1Epb/QRgv0v+C8ag10MQFVakpDM2kypkOUruDu3svNPBuMPT9oGCjGWOow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(10067099003)(56012099006)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xH81N1HdPdT4CunVlKdrkowUFojcLd6Nt6qkneRQrzD+KmiZScO4PDLZaccH?=
 =?us-ascii?Q?1MMud+jE8WEw+lXz308ff9GKhWq9uqIc/sxONru3/Ueo0r+6zYAQxPpz+n6k?=
 =?us-ascii?Q?TPNQUNQCM60EqLukfEDTE19SFoaAKXAUxG3J2nh+SJyR97Qluk91fS/BG1ne?=
 =?us-ascii?Q?3EE6XSi8lH+iQI4riH9+Pzac0OR/84YXC8XVTnJ/DYA1XBhOrvDjWQFGGnKE?=
 =?us-ascii?Q?LDzr+GmQBzz2zbh25ZdFmvzW3UgT9BQhFlAgrefB/6ctVez4fSNO9mlv1OGS?=
 =?us-ascii?Q?2IxDDaO+/WfHRxU8y4FZXP3n9lU3Lbm1QNSyhPXvZB9jrAP2oYHkG9w+nlzc?=
 =?us-ascii?Q?+6ibJqBcRX+8FCYRg0+bo6vkiAq/vmsR1/wm6JYKyiUYCoiSM1RUOjkOUPZ7?=
 =?us-ascii?Q?tlYrQgQ4E4j4BaOuS3AApOCT2S4UzdyKRyS8CRdBkzU2K4aQwCgje8cYgtq4?=
 =?us-ascii?Q?msIwiz+N05vCYbD8JO9qI8Mza+IClzAOUkRnlJyCLqSqV655nyy3vwBal6FK?=
 =?us-ascii?Q?dBbbcX/vvZvLoOP4ARnopztURJYYRMnCti8cwZktmIDEEbYTQHm23aUr3VTo?=
 =?us-ascii?Q?MquwiYtTSsGnFJzbv6NPoo3JQHiqs7N55W3qfiRCH2HP7EQH/upa9jU6jSrv?=
 =?us-ascii?Q?HKD35TYVm5O0C8SDRDxeSNuqOnBIOiH0siiZKn/JjUu83/hKRnkODvdCpb3i?=
 =?us-ascii?Q?Si+DoSFAmtqW3IXvlTXD4QDGfmtbAtFley2oZvsCLLJBzzIgpUDR6tHKGTlx?=
 =?us-ascii?Q?dvxi5+7gpwzATH2xcVKa7v/VzBJ0GHEdO7HL+uGZs+wGG7itjxkbqXLQUphb?=
 =?us-ascii?Q?kn6Qc5V78gzrqCoslBpTYT6dcpO1wgOSk8vJzlT+BJxjxziPR5TFAqXMwptP?=
 =?us-ascii?Q?CJbyqU8s5kpC/OA+bKP2UjPNu2NQCH3s7SuoVNRMxTz5hgiQ8lGZJIY+KRI+?=
 =?us-ascii?Q?uRRdXF1x9YaDOHBogTVzRHgaYnntcfaK4k9zVjjx4f0Ps+uUeiTblGbV9Uwx?=
 =?us-ascii?Q?729RObVY1X0J522oZBd3fNiQD4Nsn4Yn2phgm7LPEYtYSs7Ce6ITVO/fOEf3?=
 =?us-ascii?Q?RlvCwREMMUzM2bAn1WdUHqNyu7MgzYvaP2GhaNCkCtM9+BUMeScOIQ7hoej+?=
 =?us-ascii?Q?n+IpTKD+hnejwf/wCxsPMbvOgFrUWvZLyHNhncIZAE7w6SFjYg6/ZJQKYX3f?=
 =?us-ascii?Q?GpVxvLao9Kif+G2XagIYm/QBXm1ZE/lr4BswwjU5nGoujER8zM4ayxWqrCi/?=
 =?us-ascii?Q?p21FsEbmdUWIkobdFVwhgh7yvmPMD8dIUBxqmMwnbsx628GNKq+s1wNyEQcH?=
 =?us-ascii?Q?k9AqgnF/att+ZIG3QGb3NreKzn1roY02kSWftSKLidZY7sCBVtdTuusOOTxn?=
 =?us-ascii?Q?GdikvJ2Yw9eZmkvaekJD5PJC/8uyFnhhayJank3DVd7a8Y2/GBMsaJfs97GM?=
 =?us-ascii?Q?ACO8Cu62zBYpWzae/KkaYIrnxRdnxFKB1e2G7huTuzgSn1CTtHo0k2EhJTCM?=
 =?us-ascii?Q?X9KOS+tRw3SGYDqvEd9Cln48UqEPqBx8fAM97i+RJdEDmaj19+P/jRUbHxfr?=
 =?us-ascii?Q?qsCGihdXOBnd7I0MPD0Ec7wIaCBCV/vB90r8cgHG9A4saS2Qc+TaCd1Y/+wM?=
 =?us-ascii?Q?PHuUvTbqqQWN4Nv3GtEY2s6GxNnfApahZJpPoofUGg8Sv9PpOjypMkwcCTz9?=
 =?us-ascii?Q?j6kEBBIVNaNjf0YQyqp5Jp5a6CaANp4NCiS8tt/NAZSenP9uhZbOrGnY3G5S?=
 =?us-ascii?Q?TTKd3AUSqNW9oO9RF1H+5UcL4pMEALBlbEG63esr2GbxZQCWICUx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6799cceb-9963-4d5e-d874-08df57b11935
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:03:45.5865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2qfD4vl3fKNjDXoeu7GdhMDlascl20fv+jrOBm4+BGrMTCA4aOv4UwzZiW4GiK0CchP4SIUdLKaJL0kyYU5x2dZFBMam+Z+T3+OdSvYx9JNfRwglTNnFVySd9ApFMmUV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB191767

On Fri, Dec 11, 2026 at 07:21:13AM -0800, Daniel Byrne wrote:
> idxd_wqs_quiesce() tests a queue's state and type without wq_lock and
> takes the lock only for the quiesce itself. The enable and the disable
> of a queue run under that lock from end to end, so the test can pass
> while one of them is under way, and the quiesce then runs once it is
> through. An enable that failed after it had stored the queue enabled
> never initialized wq_active, and a disable has released it by then.
> Either way percpu_ref_kill() works on a reference that has no data and
> dereferences NULL.
>
> The halt handler calls this for a halt that a system reset recovers
> from, and the interrupt thread calls it when it cannot allocate the
> work item for a revoked interrupt handle.
>
> Test the queue again once the lock is held. A queue that reads enabled
> there has its reference. The test without the lock stays, as a filter.
> It keeps the thread off the lock of a queue that it would not quiesce
> anyway. Both callers run in the interrupt thread that also completes
> the device commands, and a queue's lock is held across such commands.
> The enable command of a kernel queue and the commands of a cdev open
> are issued under the lock of a queue that does not read as an enabled
> kernel queue, so the filter skips that queue and the thread does not
> wait for its lock. Taking every queue's lock here would let the thread
> and such a waiter wait for each other.
>
> The filter does not help against a command that is issued under the
> lock of a queue which does read as an enabled kernel queue. Among those
> are the commands of an unbind, the ones that the enable of a kernel
> queue issues after its enable command, for the interrupt handle and on
> its error path, and the interrupt handle release of a terminate_all.
> The thread waits behind them, as it did before. This change does not
> alter the set of queues whose lock the thread takes.
>
> Fixes: 5b0c68c473a1 ("dmaengine: idxd: support reporting of halt interrupt")
> Cc: stable@vger.kernel.org # 5.13+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v3: the comment in idxd_wqs_quiesce() and the changelog are corrected
> after the sashiko.dev review of v2. They said that the enable of a
> kernel queue stays off the queue's lock. That holds for its enable
> command only. The code is unchanged.
>
> New in v2.
>
>  drivers/dma/idxd/init.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 592651a96515..844a8d401894 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -1251,8 +1251,29 @@ void idxd_wqs_quiesce(struct idxd_device *idxd)
>
>  	for (i = 0; i < idxd->max_wqs; i++) {
>  		wq = idxd->wqs[i];
> +		/*
> +		 * Skip a queue that does not read as an enabled kernel
> +		 * queue without taking its lock. This runs in the thread
> +		 * that completes the device commands. The enable command
> +		 * of a kernel queue and the commands of a cdev open are
> +		 * issued under the lock of such a queue, and this stays
> +		 * off it. A command issued under the lock of a queue that
> +		 * does read as one still makes this wait behind it. Among
> +		 * those are the commands of an unbind and the ones that
> +		 * the enable of a kernel queue issues after its enable
> +		 * command, for the interrupt handle and on its error path.
> +		 */
> +		if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
> +			continue;
> +		/*
> +		 * Test again under the lock. The enable and the disable of
> +		 * a queue hold it from end to end, so a queue that reads
> +		 * enabled here has its reference.
> +		 */
> +		mutex_lock(&wq->wq_lock);
>  		if (wq->state == IDXD_WQ_ENABLED && wq->type == IDXD_WQT_KERNEL)
> -			idxd_wq_quiesce(wq);
> +			__idxd_wq_quiesce(wq);
> +		mutex_unlock(&wq->wq_lock);
>  	}
>  }
>
> --
> 2.43.0
>
