Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558524;
	b=EU9I9DQ3xE8/24EFG6Ji0O67XpqPPIjHzbeeTNtaKsbJi3ews69WlSO1p+hsMupLjSA5
	 qYwrowl3ZB3MsEt4LvAnRULJ44t/sL2zl00CD5aNUxuGWNe/ypZZOLdQAVvq+JxOan899
	 h4gpm80l6NcDQMYSX0cbX3sFZn0GTqCBZsfEoN9rTg+ndiNnBW2H2SR2u5+XsThI5R3cM
	 5TJP1LPMwH8aR8hdAl4cCKY4sDz0AzuzekvGkU3QFg92V0qtDyVgWBNbW7Pa95/U2AnXH
	 ygQixObP3UIHxY5HatQEs8lC1ZAuqIjsvnengV98HvL1XEn9Uycj/pffGJ4Rc/zHwpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=P7vAsoWWWybHoTRuP6kUHg+mbZdjmhmp9Gha9xW8Vw54QcoLpk4x36DMEzfbXPpw1Hib
	 3V47d2hOfkdoReoVDc5jMDj9w5pflXrigVit1GzHhSRIQsVtIs7+wIe4nFGsVZpEVxMrG
	 1we0/kNV5It4sjP91R03H1A/jfbKSss61GujvDyao/a2Ry4niohvDTD0/fAaE6q99YhNr
	 pLMa12sWLNWlCVAnBU+daWATa23t75Xuq8aLylQNN+I/q4eUel/JaO1KQH3pyqdTkCeqH
	 r0W83m00/PKC003aqOujNf2h5pwFIr0/WYUxhRtEI0xfSD8Mac60lDn++hFHMBCHBIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B649606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B649606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV4on3194513
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sbak5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f76ab717d9so62364665ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=KM9kV2YSktt1r3keCjih1GiqIFj0dsWoWMkeuBa9eRg7lmjegFSNT/Fpo6caUAzZH8
         qQ152PFR2v6FzD9wijMSns/6h6Ju1bwmcD8uE3p3t81yCcTYcjRuj3uXsliav6VpC47s
         m53zp/J2ExtAHYgolE4O/R1YJDsmrnBPSb52ooRs9R4CyKza44FxS69gk5eHyBTcL02O
         mKXfSyEtHqKFk2OUjTFiyx+jRybZs0T84QE/EWHNYjBMBjOBNck8Xv/uKcYsgeEikz26
         Akom8pJ+G/jDugk1G+VFdK+B95itRbPYMLVTuRe2U7WCvvhPkjFo1m3/VQrvqWVv5K/N
         7JxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=GmuQ2H2EFmngJc9YX+Xd17IR/J7V8KP9VCyc9Yz24ww=;
        b=Qa8X8sFcN2v2Q7Ba8rm5q59yZIiux7JC/wa5jcBGbJEgLIkQmSWVDnVOn54Q7Qi5Id
         QxEWU6i9ZG6ICFEJ+OzafzGFgJMWNQF6SlTG/k0QM19K+XIQODaytlaOucrYmxP5EofG
         5EIbP807rNrXzr4Pe6pJW1eOuFIL3a2yIBnaILnk2cYhamHkgkyB4a+H6AjaY8vO4qPE
         1kIiBqDAjUcb5zrezHQHndeT35jn1OX9m+HSMdOxjFo+IeM4hVz1jdx3n63rFAWEU2vv
         pPjoBmjST/VaCrkYdnFwTpwpbeAFM/vAEdgWMVPLiE/FG656VUOGqn7GFpQsVMa6sgfs
         uRlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=aNdRlXcdSmPhL+R31n2gFOdIXVp0MOAaj9+uWSU5zoybuADIYW1/WydoFyFC5W1909
         ZuFw4B6fZ4S0hDvAPX4Pf+4ct7cRqmzxTdkkINTmoYBI9QnPggdIbFISZPBxxTo1D9Qv
         lPJYXPwPsmblgovlikSn/OCBGeJ0+l04tBXw5nzahHEyu2EJJwTiZzu5d6MXBJlp64ji
         jDsCe8sz2ks045sEuJjvSTBQfqov/SKDUBBE2OhwvzWky9q4GyhbY9XB0tQ2ErU8iYFe
         5kdCeSX5eSiJAD+p3FnnTQ5N0IJm4Z5+kGrT9cbZrDbal3VslOZPrEDqonN24I/oz+qv
         j+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=Dc6v9udlPAIaJFOYVh1NA1FEAUd2GcZ0bwhY16pP1yWsyWeEznOsmlsBPgZWjRMK7F
         /hQMkqYRYHkevyLiK8M7ena3ADUTs2mMpbFDSHQetCeGojtHSRIq2VLKaghOLzZpVh3o
         OBRbYLoQk/Oeie0CeSpme9yw6BWR/20UEXEMKIvUMawo3lc4F23CzCmRZ5J0F+d99b2m
         CFyluMNVWk2J3lE8zHiDvmjl1c1I4NCBqxyy2lUGbDGbdrd6G3sSKMOGVsMLx+o3hF5l
         2R6ww6g4wO1TmnA2ZzdtjancxZMoFhE14qWky3y4sTb8uqY7/eufYgiI2X7oqCryD573
         CzGA==
X-Forwarded-Encrypted: i=1; AL+hErHGsg7yLeVHCcHgXVxVF0FgQN8dO88JwMXaDDZAj6rCx1fVWJiFlumLxrUdNRWCQLN1yc++zgPfgm9eNVn+@vger.kernel.org
X-Gm-Message-State: AB4q+uGecFu5qChssJBClWCoh/YrNCK28iUAtBpZfT/Bl2FvDv5LRhX5
	+arNe5xp7DsNVmW9ssZqot0MZ8yFNLhOs97XX7dTOVoy1Vp1AiuetJT/mTl+JWNFWy3mnxBF+TX
	adNV+Sqm2ilHt9/S0J2rTsI22jOrYA7GzHsBQC20Xr75OvUIWe795Rblc4v+jEpill1+5pMorKr
	TwObnLDxTLJ/zPi+BxQgUS/7EPHEw2sH7tchccKmErQsg=
X-Gm-Gg: AZFdTZf7NL1RTZuUwSpBW2+TwxXGS9SEdV0d8ZRC5cpSo2RIzPc4iBj4XsYa+ChxAjC
	ghMb1u54zocL/wI1L5LynKOe2DSn2sNcY8VFvRXlcV9UojA1AjPgtaM8GPhOK7u3Uqbw0B7LO1n
	+0JDiOZFPzsAfdJXJF+IKCEggpMWu/UH+1cvmoF5lJMi1wOqSJdRDvxkFVqUDGQ3lvef9T
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132151a91.43.1798558521477;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXytznlLReTj2K
 aNHRqCvH5vh9O0BxQnkZfGp5hV4hDLlN3pgAP3NR4glD5eSvFWUGCxj3k4okeq/F3ra17FkocdC
 rTSA9CZhDSMN/RDBuTwnD2MMxWsoD2E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX66jj/VFDxF4y
 ygP90VtYpA/7wGW4rUgnZCybAelY0FRlfOdyTEl7kkm/MMxBGofhXm9n2VUFwYaPWPRqgLA0Qro
 f78mb1hfiPXHEaPlI/pNCZkIDoSwOnDuJ/Y+7sCyv7AUwQO8du38xHDHpwzKldpU1zhjGNNnreN
 Bv8HgbR2EMsA6B7I+iAY/STu4nh3Xd8Qi80qVFW88rufGr/YGNBDJ2rNaCtaDAAd5lg1R2dzX1s
 IB/pk/29TOE5qPlRGa5JXoM4sblM8busm5ku9NpCOsymcxp6UAOHbUUJpnjlydxM0ZHjrRvkofr
 qvorz6oAV15Y7WdN5el0SKoZ6rEoM3SunOoqj7gXUK0auXWFO1Bq7tAPJEUMJF6+YOhKd0Igvt2
 yFdi5PrCL4pN0rM2aElAOUmoJjDGEZhIIlxgL3IO9shpG70OZ9+t0M2olL0DbuQrD7wZRasAGgx
 U/nvWD+gI2oga2v+bpQ==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: nPpthyDRAIHQZuAOqruOF6w9v6FQbSx8
X-Proofpoint-ORIG-GUID: nPpthyDRAIHQZuAOqruOF6w9v6FQbSx8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
