Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987166;
	b=wlVDdSJSNjp9OdM/SN25uY1HpCg01s+occgrVCCKJ+yx2snlSV0hXNpVU67CelB/UfJY
	 Y4Jua/11ENC2zIl0fm2tKZZ9I32N1YIxeM8P/0wpjDS7txcrV1s8+eLNkOaZ5JgWnX1tG
	 NsJTCkCxNjQdam7yK1WjmfQ3IQTT5JjRJ0wSHdNn2YB83rJs+i+t3StMZcRxX1Z1P80lg
	 k20IlzYIPtFmYADCRMZGwzs/i1APznsdAj4U6A3Mw5IwgqVgtSGcbB1r9hNig/gHGVdYI
	 yGAJG+mKyfoNjVA81D6Lwuhg6nirl1jvcMd6FPOzn7NX6SteU57deLRmaUQctf3QjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
	b=FbuDpXO/LnELG0jan7X8zzIpu0XByqkhxxWFrf4g7hjaZK+dcIO7VTPYV9eJXoXzPa0a
	 wBFFhBW7fERVyLKKuxWaZbToEYVyuurN6v9YJ+07Z1nQ+PlOTJwIQ1OcIyysNwqlyiON4
	 1kAbGYUCZFhRMgcGRq3K5sD5APn5nj9s617omTw+OuNcaD/txJDXQkJbjdeFmKBoxR+T2
	 VSW5PJMeB3D4BPDLbfy57Ofkx3UMrNgs9KYjp4nFoA72T1v8gglwIrN8XXJyKhX55Rowq
	 toHaMud1FP1YLSRecqOlJ/JqXTcPbyjnRKqHIRyVu0A9cNg0tfBdr5LdUMDCFpK7i+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AaHva3RE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D486B606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D486B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AaHva3RE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGdD1484056
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=; b=CZPVUaq4Z8ll13yW
	A9hSEx3NZ27194AokziP4viNM2ACZGPfBpXXnZ0peY8oRu1PhJmRjdXmWFALCy5s
	w69TEJn2sS4OZkctpEkXLMXv8FN5jEenvaRviiP3iGqhoT7HOFVp07fPx0C8ykZc
	wCw6Yszs+r8Zgkt79i624IfBA6fNHDnRjhyYK+PgHd6KORuUmYndhzS8SoCRX0uW
	WnAWkb9KGgYJejt14HHBv3mp3DKjbLDH509E7T7NzggsB+vQWa9Ne6WTruZhboo9
	Iw4M112Kdp8TzrGkDpNwPpTKxHMGkmtqhHZH4Ui/zstTZdc/RVqw3NB8WyFSNBHd
	rpBRsA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh0ec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:06:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so11659241.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987164; x=1797591964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=AaHva3REyfAG9NkxCdh2Zz70a0zzUufcEByJetTfzhgmFpKSL/j6wNYRmkKC93hCbM
         1ZC2h7TZM3rChGSGxfwlBfYw7BGEXIPHM9AuOrAokx4rpRS/GeVe+T6Y/XArNi3hiDdJ
         eVYqW1Yik4i2wYegqT/5M2BppZz3WQQqmXqB4HPlwwdSq8XMl60uCMHjLHSsvRDqMDTg
         QrxRcQf+pSf5Lch0J70wN567PNYlOo3elUIZ9HCsDF3UBCBywoRBEtmcp12Fi3pZs+Wm
         w4qwg73d0H4JD3tJ0bugcfViCIOBV+QeJJTU6FeTVCfbUI3KGXVHLypnoHXgeWhTOjR+
         9kig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987164; x=1797591964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=psTMUq5oab0sErrRRhohfwLXSGI6QCzOYRGilzAtkuJxoK3PYGT6sRR1DQl684WTXC
         Qzxd08MEn6Zm1yyRu2QR5eJ5JAEKHF6Q8L7+px/11l+NHeacQ2ON3d6NNdH1xiDWqygd
         bLaPO3lhJwoEDyR1Of0oMnHmpitfGtb2B3d2kZOzOClOxsHEZx9JcsFLrqYA3CJvcAf6
         klkJucn3JZ9vncnybApA0P7vBK3M4F+xYWk4IYK9Et+yNz5tdBeKodyP7/L9qL25Jbn/
         /cFIsPQiahY7TqQHzOU+/oU84sI4ft9iYcFSPiQ6O1PtHVweurjixantrb/xV+tjXYsg
         om6Q==
X-Forwarded-Encrypted: i=1; AL+hErEG42pstVgyT1QDQWwxkBN5kb97vRy2qLSTOyvmM5DjUFfBja87cp/2gJaWAsrIPXnJiyt/5nNAbLrdyaOl@vger.kernel.org
X-Gm-Message-State: AB4q+uFTr3xruqyGaFX1VL1k8ezJP4HtABFCZ9FDpHCHqAaRGP38iIvm
	u8wRVbroYQLGgD0tyo4Ks8+heu2Ap8HuynsmqWqLl7y3TTFfrjvPOekUXd1H9As4EGCIetB7B23
	asjOSXLPlTLaix4i7lliKsLb92yMMyv7cdCs+BaUpHjdSnI+gDYtvar42QBU5L9yBL1vq
X-Gm-Gg: AZFdTZeM8XRLTDxHG64Vr5cHCaitJLPWwAB3PUBYWbVFuNWhnCpWWxsmb/qmaU8X1YN
	yLEIGmRWFukPce+XgE9LpVGHlIrNM4ygk686C+GtL3QJ6CAZ/vKwDj52NERspORNkZPZz6TNKy7
	iMz+He7ijABInz3C3WJeq3jFajh9RXVSzeWgEDEOQlQbhnSfDXwDKcdM8gcHZTqkqMEf+t5Cy9s
	uGtQdVXQ8ov0JtFoz8r5fY9MMH+P71tS531HTmFZrFCQZ5eQcak7RgCsHh9vDRpFNTQTP1T6Bye
	E36xlMCrVDYhuyv9YrOOoXkDOWbzzkHUvhbgmttp5AX2ys/Zh4jbKbBkgKQs34F3glfRoJ74UlP
	moGL3+X97f3Sc1mmndASHa+SEUsH79pFUHan+C0fyfDHlW3UW38GkXCuNMCmeLsE0pEDE7bE=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586367e0c.5.1796987163973;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586310e0c.5.1796987163429;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm68878066b.72.2026.12.11.03.05.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:06:02 -0800 (PST)
Message-ID: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:05:58 +0100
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
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5TGt7Pwg2elHKsruU38P0s_IPVJKjpMx
X-Proofpoint-ORIG-GUID: 5TGt7Pwg2elHKsruU38P0s_IPVJKjpMx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX+3Kgxq6Qk4Ss
 g3usyqs9JnEUOpVQHzA4na+T9YrmwQ5F8UTKXseo5au/yszMRFYy/nyO0R5/VGo0HiSVX7UGvDy
 VwtYtlZvfhDa3oHVx096yr6ZmT+w0rU4wAqx1EVcva0J9lIMRwJEql7kp53BJepdIlYJfU/oRQd
 +oLgqfGg+CS0FlM0mqpq9JUUbSsK4UJQuXQxXdvx9AjYn5ZIh5k1Na4g5S98trF0Br5NQHmroHb
 0OkeONt8jOoP7mtEmm3obWYCWFUJJjpjHxml20JFR6Al4arAxcgtAQtxlLx7o9qbNMu5BgEfUap
 gzoDmZbb4urrPYZvjRb1mKLncPQkkrUjWlflDnHBXAesnaq4hEz0MlF9iZYCrdzB5JsXy21pBwz
 vAEq8lo1w6reEIlZ9AeKpQYYf3n7ipCyyZWq8yr9N5B/aJD1VZDyF3l87275WQb8wBJwGdIcESq
 yNWF1ir6UoynaSAAaUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1vBJ7ibF9yH5
 jnls2uH/HjEJFdszDvi4yqFU4fCZf9FHjB+KR/pLCjwW77roJgWeXr/tqpqRhMK+0p53Vlx4ena
 8Ms2QvROrIhbmGM7ijm8lT6xinHgZy0=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd91c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ReDZFTIDzEE4zWO0opkA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

On 12/11/26 11:53 AM, Nabige Aala wrote:
> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
> MDSS revisions used by Nord.
> 
> This adds:
> - INTF_9 and INTF_10 to enum dpu_intf
> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
> 
> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
> which matches how MDP_INTFn_INTR(intf) derives the index.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> index 5b7cd5241f45..c9c297ca080c 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {

But DPU7.0/SM8350 only goes up to INTF5..

DPU8-12 go up to INTF8

Only MDSS13 gets INTF9/10

Konrad
