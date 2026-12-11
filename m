Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012049;
	b=Fn6cpKFqNhUQZmsA1H8VnlszoVjds6qYhNUTCTECs3QMlMxnbgC2oNS7QoEBC/n7xNyE
	 UcYXbJX7ESGp03DyCxO1REgWaSD1yBxLANAILEgNmRA6VU2lb/JuvOqltpnWVNCjWp9tf
	 4FvmmxLbyVm8NHCogO45cxqpDa6aS77l+cJH2MYZf5IyF17Jf2Iarq+cLPpl1+FF7dUmK
	 SGUQwffMdxefOr1XVDYCFJKr01v70tbojtOktz+vaEBCXbyhn7pwtKWrPYv4wZ43PfAbh
	 uDBbA8DE7BwqWda2AK4p1E+tLSgF+laaOLGgSdzbiOc8zhf7jzHqpxbOL0FhMXcjn8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012049;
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
	bh=ZcIuFlkAKNw2x70c4qrE1k1Xid6pEictSCIpqrSZ1VM=;
	b=nTaefrFmcsOuqV+9LIIG8nkYyARfjWsjxrCX9dGPBgZJk14iCOnqbh5Xt5uqh9l/XtmL
	 /ylCPtz2iZ1miSFykK4G78V5HJgzDSnZpVWuNPJz5/skikjh8aZWFZRUf3QJoDLa5dbeg
	 c/LTHwlveZazaf0KCjC3cWF3rgLj4p2c/FiOFeC1iytfKhpwDcbowmF/O8lsmmC0HMppi
	 5hwQzjCfDdrmPdK2zvBQjeK4K9Vc8ULjpBlW3UOyBVMOX8xuceptsFN6aJkokJu00GFmA
	 /G4Ws7DwXlZsrGziDQd0aSLEFQcsbS2fTSSh4K2l5jtXmAZalYo07wYXqp9WNv4MFpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NvyqbA2b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010058.outbound.protection.outlook.com [52.101.84.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE20606A325;
	Fri, 11 Dec 2026 18:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE20606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NvyqbA2b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=giMKRk35Gyifxz4/HeWiz95FB9yj19LZDNIDJ9clR35Tk6hDpqdvzGBPJDKOdEAqkRZ16TTfyPqxX5ciNzNHV+NpKN0l9YKH4/BUTHjXnPE2WLJWaog5lu5IBvxNyqVl4vvUHD/E4tTNgZAFmE+FTKGwKU/6LVT79SOdVG0W+6ohu9hrA1rLJr0hm0gUzvbnETsOMK1IgUn4O566aTqVpfl2QABIBpSZK4Fl5ucWrk/jSdiefwS+Byt3xUE700dlPTYdvoy9pIDj7/G/QLGlCFOg1sjPkEbYp/Vftg0SbwxMylpp6lC1Y7UU+QILbmKAFn7P66ddOD7eZAKykl8xRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZcIuFlkAKNw2x70c4qrE1k1Xid6pEictSCIpqrSZ1VM=;
 b=anQMM7t3vqeN4RXkHzaF49bx/ahs8D14f+BRYs+Rr2UORcohJ3RiiMYaUKdWXLAnxarhOsi4Fnt9I8ctGOP/xip6Kbn/OOEq8nbhckJs4Pr2rbAspYtTMKtdSqKli67Bwqm2VQYofEJryZFEzhhe4fKpMbJH5JKyNqcUL9J2iSO1ooxtY0Vt6kimZzpWV6nKaIy2w+CDVFYJEHD74k2ly14kb7aXgTJrfTTq9Qro2KIGk6VqPMKmwyH9/POhe9Q3nvtzWPmbVCHOLnJUX7YFq9CR1nq7G8YGlkQz50g71Wl7O3L+7mFNGUdRxLlXWuwPtXkk1BPeYx8uu1EX+3uTww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZcIuFlkAKNw2x70c4qrE1k1Xid6pEictSCIpqrSZ1VM=;
 b=NvyqbA2bNuNuG7UdeBsuJScuuz4BiJIN3I987Jj25Wu0vdnwObmD088z3+rt/1yaA/e2sotdvQHONKwxNdJ9RSqMlpBSlv5rWR1v7OY9xi5bmJnf7GWsNHjQVeMzDnAGNEs5VA4RdegF/dx+6IAdamj7oTM4TkKi5ofc8+lvznD1SIM7jMsCOhcib2/n+lJLNUw7KtTqd69H90Gg5tU4NluibQzWG6ipG8Gf7y9AEKk6ey+01D9IcW1mFYJwwqUvYiLtTWif/owBcavO17VKfcjGZo8SO2kNNESQ/+V5hQRg6akDuqXOymY5+8l7lclAzDkNsU5z8bKwKBz7l2f0Ww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB9125.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 18:00:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:00:45 +0000
Date: Fri, 11 Dec 2026 12:00:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 09/10] dmaengine: idxd: free the queue interrupt when
 the percpu_ref setup fails
Message-ID: <axw6RX6zfmii7h4S@SMW015318>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-10-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152113.597556-10-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPH1EPF0000054F.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::659) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB9125:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3624035a-7912-4d7f-9632-2435b98befee
request-id: 593d8d37-9ca7-4a2e-0f59-08df57b0ad8a
X-MS-Office365-Filtering-Correlation-Id: 593d8d37-9ca7-4a2e-0f59-08df57b0ad8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|56012099006|261021123027099003|261026121527099003|261026140227099003|261021121427099003|10067099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	kCKHWgAEzLC/fLIgLLbQwA5DIcXSTExpTkXcd+il2GB06Jbp8UXPFprs4NDBgHAcUw05USyOLkBSQuNF/mgjUHFbFqnU++dLaF0HWt8a9DqZTI4tLW7i2+p6Wf0US6IJnlbwACIPfI+oZVDs79nqnIJFe5pg+mdDKFkxIoKmecKc3nQ4URRk3ZEo8ryG7fJ9OSoizJRA9qse6LGRDRoqePx3WBrUyZlFzL3pw9RRxGvHa1olnqfTjT9pzxNWbLBxeW5W/j9aTXdwMvlOdnY3xiMbamOOGcjDDdMhd51l1sPAYnnl+F3kTmS8hso9GirTcXZGtOVJ+jnrAbB+FiwLGv+wz9Smzq4GlAo+YYE1OKsMkJZCIOljp5+2SdS0pZ16gQwaqXf93TaCJdcrocGCVH8nDqOjmOCQgS0JBOB3Z5grF8sUFDIC/73faALId84grZKDJ4S20M88PZowpNiNxWmSiJC5u8kOTfQfPMm6gdsmTU0QzrOl/uaYJX6zymF8b8K71Qsj9bFie3bLEF6Y3p53K8gyp/3NcCAUzVUEnf6Ur34uzXWthZ3R1NIfLId9BFc+JYFUdOWOyNH34HlaXhTjNjPVo9UVmDVLB++Wmm+L0pNzmtGLDANFUTg7E95VGuzOWEg+2DuEztsbrvTIX51iEJ7w00jjpxb/dhq4Sgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(56012099006)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?b/PshRxqh0m105qp83RpFvGmENIQRoNPyCdVL1bp8zGAMC9IhkJyVNoqMU2S?=
 =?us-ascii?Q?jxead0a/GtE6YcarbPmd4xlR7FWYu6sjc808cYpNpoazkqls1SaSQVJVYUCY?=
 =?us-ascii?Q?0Hm7a4hKLmZcNEPECLtHxY5nV8q9ozKOo0A12NRofdfRK9lsW3GanDXUl5T6?=
 =?us-ascii?Q?PcbzzKJSZKS4tpXLI3MrvdUA2e6YdSvN/Fcwptg4GMX2daUtxlEakq9Y87q5?=
 =?us-ascii?Q?EtEQREs81hKKaRIciwZD6KtZkVpX2GueSlwZlcmX6TraedUL2vM6DOazG8KS?=
 =?us-ascii?Q?w18RJF1UTKQ1fXSsQtwzSoJLR7M0tgTFoX9X1CsHF8C6CxfF1OcxgL1XcORG?=
 =?us-ascii?Q?D4Uge8ux1toWHKTghPYKn6wePl0Z+0opwBNVewUoFW1N82Rp884D6nz8zPMr?=
 =?us-ascii?Q?ydGW3LhHBiJaMDhrrgiPR6uJXwVyPFTn/4qNPJ/dVBe2cRPpQZ+8VcGh+qI+?=
 =?us-ascii?Q?R59zwsSUVPaRWOSbwObmQfOkMK4/Y02rPPZ+1cbNn7bsS4zvWgwA2UX/Kk2b?=
 =?us-ascii?Q?yzZJpNckVElcg2spbws3THPC5ZgUFh8HhCuyQn93NdBHvqV/jh4tZILynC8s?=
 =?us-ascii?Q?IouGCnoHNbGnwfJJBONcbn7dsvsJdLnNnlSatryksoUCWlJgU843EyGKk2Sf?=
 =?us-ascii?Q?nImyqjF/XgjRgcZG91uPc5jupNV3Hj+OP5MoXvGG4TJhZQ8JQtjuQ3Xhc4r/?=
 =?us-ascii?Q?a4rDLvsv8r7dFqt7kQj7nre9uy3InetmEXilQgcaGsMO16y9LEFK2CAKJNfR?=
 =?us-ascii?Q?LqnQIiEuratIqfejFEZir4TQIs6rFbKCfFUzC8lvf7hqMfLASnFV/ZgX9HOf?=
 =?us-ascii?Q?4p/RmiYVKWvP1ZQiymhlo+2P6HAQf7EYdWElve/IIdyzoSU5Ivl1dsSNQ/B9?=
 =?us-ascii?Q?++FTIgllb03paHPalYVIMjVyVuEc50Uy4wSHoJPyz8NaJjjiGol//2LWrg/H?=
 =?us-ascii?Q?ac+zZtTY/d+4Y51fA1UfIB4Zwv1FyGAVWrKzATOwBUInilgfg8Aroy4ousu2?=
 =?us-ascii?Q?TapIJ/8/Q6q7WT+CyepCkXBIWTJBD8sYaVSqIz80p8LlLUXjYJchD9safwIN?=
 =?us-ascii?Q?WcOKzlMlH2OqvKcwXJPeyg6y4HW8/9+qjFWlGpL7Vp9+C9JxqE46vPGnN6qP?=
 =?us-ascii?Q?i3rMPmraomx3WBkpiLixvT7cZkonDxZh9dKMvyDreyKgkeD8XE4s8VYA6M4t?=
 =?us-ascii?Q?J8xy74GPCjIJtgDCPCyg0Ouu8R26tvsf0XMYyL5noEChh5GxF5xeFHGawaM0?=
 =?us-ascii?Q?0vNUWwKf1wj+vhGp1AJmZ+DaXaEjthmbk6gr/2PiZplUkVQqUBtL2pxV23+c?=
 =?us-ascii?Q?NoxEQDVJsBWXy0bbNmnkuqrNnSI5SUZ0TGrhH44WNnoTjiGKAGT1+5TOYzmg?=
 =?us-ascii?Q?15NHRcoCNqWNaDoFcAUtUiqlpKktNPruICUaFcWScbIhsnuat0t5+g4mNOSP?=
 =?us-ascii?Q?Pree4rWL2xWJS63n2e622/ONj8PFWSDH9N+f93+jBxWTFQpDAAloQNJguphN?=
 =?us-ascii?Q?HEbKh3dIGXoXqJPZrtB/qXF7SxiQJ103X/xOp3UB0PBfZHpnjaeVb9v/jRAr?=
 =?us-ascii?Q?9ND8K3MuPjAprvVshBTu2ixeLG8X9FFp7mHq93/h0Otvw+iIuQtQVMp2NK/r?=
 =?us-ascii?Q?zgV9eO98ucyYMXtip3OO9G4wSr0o+uwS21u98n779hmZp0X3TD29QqV/bSk0?=
 =?us-ascii?Q?1P7nAgoYeNG3pewptkT+XeMh4LK6Uf927T7hz2Uv9CgmCS1PrkMB/4gZ5JpW?=
 =?us-ascii?Q?LB2zG/ACWEyjig5kLq/nxEgyo1GIg4r8Kvy+KDJuzuu9Vl2/S1hT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 593d8d37-9ca7-4a2e-0f59-08df57b0ad8a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:00:44.9583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f28SS1vLLvS04R3xRAiwlfSXuScJCCjN8HRjebE+mQbk8LL5QIkGle9r6kMvX7mBPzs6sw7e6IedJibi+0kSoBGaCYDVVwHXfJWE082bHQnTsOsIoa55myez4a1V25nf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9125

On Fri, Dec 11, 2026 at 07:21:12AM -0800, Daniel Byrne wrote:
> When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
> through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
> commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
> reset") the first clears the queue's type, and the second returns at
> once for a queue whose type is not kernel. The interrupt stays
> requested with the queue's interrupt entry as its cookie, and on a
> device that uses interrupt handles the handle is not released. The next
> enable of the queue fails to request the vector.
>
> Allocate the resources before the interrupt is requested. The unwind
> then frees the interrupt first and the resources after it, in the order
> of idxd_drv_disable_wq(), and runs straight through its labels. The two
> steps do not depend on each other. A failed interrupt request now goes
> through idxd_wq_free_resources() as well, which clears the queue's
> type. The dmaengine and iaa_crypto probes clear it themselves after
> any failed enable, so nothing changes for them.
>
> Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
> Cc: stable@vger.kernel.org # 7.0+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>


> v3: no goto between the error labels (Frank Li). The resources are
> allocated before the interrupt is requested, and the unwind runs
> straight through. The error path was run with fail_function at each of
> its three steps, see the cover letter.
>
> New in v2.
>
>  drivers/dma/idxd/device.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index c187ef12a5e9..d56a4671635b 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1508,13 +1508,6 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>
>  	wq->client_count = 0;
>
> -	rc = idxd_wq_request_irq(wq);
> -	if (rc < 0) {
> -		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> -		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> -		goto err_irq;
> -	}
> -
>  	rc = idxd_wq_alloc_resources(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_WQ_RES_ALLOC_ERR;
> @@ -1522,6 +1515,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  		goto err_res_alloc;
>  	}
>
> +	rc = idxd_wq_request_irq(wq);
> +	if (rc < 0) {
> +		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> +		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> +		goto err_irq;
> +	}
> +
>  	rc = idxd_wq_init_percpu_ref(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_PERCPU_ERR;
> @@ -1532,10 +1532,14 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  	return 0;
>
>  err_ref:
> -	idxd_wq_free_resources(wq);
> -err_res_alloc:
> +	/*
> +	 * Free the interrupt before the resources. idxd_wq_free_irq() returns
> +	 * at once for a queue whose type idxd_wq_free_resources() has cleared.
> +	 */
>  	idxd_wq_free_irq(wq);
>  err_irq:
> +	idxd_wq_free_resources(wq);
> +err_res_alloc:
>  	idxd_wq_unmap_portal(wq);
>  err_map_portal:
>  	if (idxd_wq_disable(wq, false))
> --
> 2.43.0
>
