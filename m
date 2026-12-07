Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623654;
	b=blb16CBbM8/a7kAT2RiJI3HSbFXRgZLVLiahLMGtv3eMEWHGcBnD3+wmvUuMkA6KjhTv
	 MihYP5OErX+obhxThwmebsfKBz2Ap+fVVR6t5dvWfzAERVSkK6do1tJwaTIa49LZu+a0b
	 7AeHXC5OftK6H0rsfxSGM76YoBssKSn5pTV2f4qJrK53PgKtBATOZ/iw0FpeqIi2L3ifs
	 dX9cZefk2pVuDKqaYVC9abLs68LoJwyWuqH/6tdhUh9Ampczkm2z9yoDXUkg2oeYRhEjf
	 09sGixXqnLf4k6kSzTpIe56HMrx9am292bfdOpPZ8ZSLj7eDMsdWGmaxVTzkFEuaCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=;
	b=2msIcCASHcpYC3RgF9lO4ejLmVNVQQrN/KEsPEZ7A/Cg5fydSgIPwgilp8wra0S7QTPP
	 gfSsWgalaNdR/TJW6tgWccOItBveteI99ESqBOodu0zuxc+U/xxYbLVWzgy0N5EGiiqGq
	 WjcvMox94ElTPI1ghE7wNAnKkqTLVi1uTeiMlVDpVhXgVDbztIIcw3u43Xvv2ufc4TxFH
	 UK0K3egDD4QzULlor8eWPNVYZb39/xHtgP0ur7Av1WrBqmZFBLjtHUo4Ro+YowUABRop1
	 mW01bnje8B3ZBJzRO69w80xD8fJ6yY+X9csJzL1/0Y07ltmSz07Vfe+2P2pkXTeVVfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuhMM1Mx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCbJ5VtV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7DD606A324
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 06:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7DD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuhMM1Mx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCbJ5VtV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746BOh2016621
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 06:07:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=; b=fuhMM1MxooJfhthf
	kwxrEpSzLHQ2zHRVpGg/wbuKC0OorlUzEJgzrf/dn16NfLbpq3PPO6tzqGPIwSvb
	HGHZKAEOdtXXpmQkBLpQQ5XecnmiGpvOWohWmTJWAhq64EwnsJolUsyytDVhqwIN
	o2TUC+Hj2HTG4H0RkjaFsd8b8x1OWVQyf6XICQS9GyqTCo67M3phEsyn2yDIcbo1
	LCFYlIupl9KkLeko2kfUKEXhriUsw6su8cJ1lP31jiSu9DwKfnMc77/7XqIMS78E
	gnDkC1mjJVjY8GmK5miaBh07u3Yrxy3M/mqmOwVF17L0QHmM4n+nlAmOCQyyZid5
	1jWIFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj5rh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:07:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4472711a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 22:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623651; x=1797228451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=;
        b=BCbJ5VtVYFlu4R0qLoH1AZVQCvUMn1eOoWyssO1gIZPCmI+GqtmoZowddfEbZiP0Ef
         YLU0Mlks6UWty5/YJPjSh3dw+A4OBiAiteVNtmniW6t5E8uu8KMVVpID4paTaZ4Vtujm
         UfASR+yXCtPzkMHq5XgacOtgBYN4nre78yK1sQCOLM4EXo2fhBQKBVeG0bHDn5xVtWVv
         3XzQbAGO01hp+UQ9PBTbxstRePMm1wj5Pmj66nTaskfhr69iLEr+a/fEKcBw0JMIuNUG
         91hH6ClkyrrOLihNcliVZtRG1Yt5wWipReRt4EQCnDOXPzG2QY3GraVubZpKQThuMAHA
         ZoRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623651; x=1797228451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9xfa2slzZu/7lcyU/SYH3M3JGhuIXEa4ee1ZrKGjok=;
        b=j+eEexMRDHx/6LXwVKf1VXD75vRW8jJuCdS80wkKEjpYu8Y3eGE3TMkOmyivpxDc3v
         gtdk9MIbypbNqYKXs9d61WJGjkeWFdsNOedsv2t9Tc1EE5KUoy4swXcj7W40REoOlris
         /Sb6Jgka+EDygAf9sa6HGf1bJEq+BOGRu0xi2Z+GiAxjTcIeUVjSr5R3BQT2JF91XHi8
         a0fXVFRPIept/xeJLmrz12JgHhFnIT0oxbYbjR5Yfh4DRm7mTlegxy0aNdqUea8t+Q/0
         Sm2jTjs/4TkUtqU3C0WH+K5AHzE5j4zht211YprSgOtjmZY6mxTteYd3gNPEPxKeq/x1
         xihQ==
X-Gm-Message-State: AB4q+uHYXDw/PFXOZGicWGHnfdNgaRx+WdDPzGhWq6W7l1493izNQZpI
	3bOvt/fB/AmmHp21ZrJp0bIg5rROX2xWFSEBWbGtJI9V1x7h4Jcr05WPgDfrlG1S5oxOHKIhLMW
	r9HKV2xZFCjJiZtVGMXOqrGt5FZUR0S3/xJvpuoF2iFuGmdJGKny0whURg8nb6c2bK+ok
X-Gm-Gg: AZFdTZdwiC/wl3nhtifU70OAhnnzUPDJeRZV9p4ZL8onA+KsL3KUNi2uSHUyW3wVsC+
	D86x3vkPMiIdMnQeCbmsKg2YkGYNNrhaFWwS7O04mGmFi9Fz3N1b8r78x/lic9K41PEmSYqT11m
	WM50+0q2Py/q7mBetn3Yu72tdJOHwlJN8kmGPn/eiilr7xcs24EAgcXfsGo4XMtXBcjjMPEm9hS
	DJij2ST+tNO9tLo3QeMEoa8tvBU5UQYTTJJNR3H9ovh4vC4pU8Fau5MRjREXbwNKQuAOFUXCmtv
	ofO4XyIe8yE/F+zqAOF9rYPOnGOZFo6tGzKhvaB2JlKtVll7CPFWU29Fqar+FlBXko9N8c5EicX
	lOcjktpEUJGlReJKcPslrntUu7xXRsNjRRpDQTX4wwm2Boc0M1ikpOMOsNPSjQEg4nSCTIsLii6
	tJihAm335kq84a8Llq9qDBBv2/U257hjsmlOl8/RSH
X-Received: by 2002:a17:90b:274d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b5e06629c2mr8253294a91.27.1796623650725;
        Sun, 06 Dec 2026 22:07:30 -0800 (PST)
X-Received: by 2002:a17:90b:274d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b5e06629c2mr8253270a91.27.1796623650203;
        Sun, 06 Dec 2026 22:07:30 -0800 (PST)
Received: from [10.217.219.121] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm21177179a91.15.2026.12.06.22.07.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:07:29 -0800 (PST)
Message-ID: <0f8a3856-154a-41a8-9e1e-f078dc65bd25@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:37:24 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence
 check
To: Elson Serrao <elson.serrao@oss.qualcomm.com>, vkoul@kernel.org,
        neil.armstrong@linaro.org, mani@kernel.org, abelvesa@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX7iw/d7huIRC2
 S6MT+Pl4joy/ANCFRfuOYX/4rnhUgMXEXRHBRwqhYvPG1tRebUBz0txfJ4KPV0jCg/hqS9rZsij
 gK+YVLVGYgWvfo7xy23FwhjSgicf584=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX93zXNwzTP7/8
 fVdLsn9nO/K8crty4Z46xa6N8Jklbve6h1grfrNEq9oHRzn1KSnnJfD1W8CQumvr2CO+sfEPrEE
 P7Lyz7qR4AAdXa1L8cgJD5Aj/LMEpTH/xUXYcQPbuNIoP9yVbMnhjYngmwPNLpvQoKziC3lBtRC
 KbN11tF7LmbLpucGKvXTtcbTTs41JBEOABXC58HUEe9rJvGjBbFS6xJvVMONqtXoWT6pU39FmwD
 DIyOt6oMQ0P/H1galfg4FzqPe7Ltr1GKR0Rc9U055k4lG5o93hU1zaLUKbJYjbiJubBeltsS8Yw
 fCmSstLrH9Cvv7d383Qowx3ZHw5xxJivs2TSTcwYXZzgSjdBr3C/RYyF7aO2V8RNtxhQd+MvC7Q
 f4pnJEDHbzk1ywFsa+iQg3xVTs2xoNnmfKPuFQKJH0Urj9ZCzepTu/FfUNgqp1pWqWSsgwRJE7T
 IKUJzHQovkIRbZDq8SQ==
X-Proofpoint-ORIG-GUID: CuPjW8kar01LPXOStBr-1bfncP9H0x5Y
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b164d23 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NblbIUCVYsNM4IhJhYEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: CuPjW8kar01LPXOStBr-1bfncP9H0x5Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070014



On 12/2/2026 10:18 AM, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.
> 
> Add a dedicated flag to indicate the presence of AON toggle registers and
> use it to guard the corresponding register accesses. Also rename the
> aon_toggle mapping and offsets to com_aon, as they represent the COM AON
> register space rather than a single toggle register.
> 
> Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>

With this change, I see super-speed plus working on top of linux next.

Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Regards,
Krishna,

> ---
>   drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 27 +++++++++++++----------
>   1 file changed, 15 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index 3acf28c7d7b2..35fcf8681c62 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -2513,7 +2513,7 @@ struct qmp_combo_offsets {
>   	u16 dp_txa;
>   	u16 dp_txb;
>   	u16 dp_dp_phy;
> -	u16 aon_toggle;
> +	u16 com_aon;
>   	u16 usb4_serdes;
>   	u16 usb4_pcs;
>   };
> @@ -2592,6 +2592,7 @@ struct qmp_phy_cfg {
>   	unsigned int pcs_usb_offset;
>   
>   	bool invert_cc_polarity;
> +	bool has_aon_toggle;
>   };
>   
>   struct qmp_combo {
> @@ -2600,7 +2601,7 @@ struct qmp_combo {
>   	const struct qmp_phy_cfg *cfg;
>   
>   	void __iomem *com;
> -	void __iomem *aon_toggle;
> +	void __iomem *com_aon;
>   
>   	void __iomem *serdes;
>   	void __iomem *tx;
> @@ -2749,7 +2750,7 @@ static const struct qmp_combo_offsets qmp_combo_offsets_v8 = {
>   
>   static const struct qmp_combo_offsets qmp_combo_offsets_v10 = {
>   	.com		= 0x0000,
> -	.aon_toggle	= 0x0400,
> +	.com_aon	= 0x0400,
>   	.txa		= 0x1400,
>   	.rxa		= 0x1600,
>   	.txb		= 0x1800,
> @@ -3065,6 +3066,7 @@ static const struct qmp_phy_cfg hawi_usb3dpphy_cfg = {
>   	.pcs_usb_tbl_num	= ARRAY_SIZE(hawi_usb3_pcs_usb_tbl),
>   
>   	.regs			= qmp_v10_usb3phy_regs_layout,
> +	.has_aon_toggle		= true,
>   	.reset_list		= msm8996_usb3phy_reset_l,
>   	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>   	.vreg_list		= qmp_phy_vreg_l,
> @@ -3428,6 +3430,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>   	.configure_dp_phy	= qmp_v8_configure_dp_phy,
>   
>   	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
> +	.has_aon_toggle		= true,
>   	.reset_list		= msm8996_usb3phy_reset_l,
>   	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>   	.vreg_list		= qmp_phy_vreg_refgen,
> @@ -4095,17 +4098,17 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
>   	void __iomem *pcs_aon = qmp->pcs_aon;
>   	void __iomem *pcs = qmp->pcs;
>   	void __iomem *com = qmp->com;
> -	void __iomem *aon_toggle;
> +	void __iomem *aon_base;
>   	int ret;
>   	u32 val;
>   
>   	if (!force && qmp->init_count++)
>   		return 0;
>   
> -	if (qmp->aon_toggle)
> -		aon_toggle = qmp->aon_toggle;
> +	if (qmp->com_aon)
> +		aon_base = qmp->com_aon;
>   	else
> -		aon_toggle = qmp->pcs_aon;
> +		aon_base = qmp->pcs_aon;
>   
>   	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
>   		pcs = qmp->usb4_pcs;
> @@ -4155,9 +4158,9 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
>   			SW_USB4PHY_RESET_MUX | SW_USB4PHY_RESET);
>   
>   	/* override hardware control for reset of qmp phy */
> -	if (aon_toggle && cfg->regs[QPHY_AON_TOGGLE_ENABLE]) {
> -		qphy_clrbits(aon_toggle, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
> -		qphy_clrbits(aon_toggle, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
> +	if (aon_base && cfg->has_aon_toggle) {
> +		qphy_clrbits(aon_base, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
> +		qphy_clrbits(aon_base, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
>   	}
>   
>   	/* Use software based port select and switch on typec orientation */
> @@ -5386,8 +5389,8 @@ static int qmp_combo_parse_dt(struct qmp_combo *qmp)
>   	}
>   	qmp->dp_dp_phy = base + offs->dp_dp_phy;
>   
> -	if (offs->aon_toggle)
> -		qmp->aon_toggle = base + offs->aon_toggle;
> +	if (offs->com_aon)
> +		qmp->com_aon = base + offs->com_aon;
>   
>   	qmp->usb4_serdes = base + offs->usb4_serdes;
>   	qmp->usb4_pcs = base + offs->usb4_pcs;

