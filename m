Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255657;
	b=5o1dVtF2h5vYYaS6Cefkzh+mnb9wmfsDgzebxsKCmxO/WJOImDHAyuO5V6rZXRWp981X
	 LZ6mefebp6F5fX2AnadnQJOAaMOEXugtG8mG79ZXtsQwl59PWXuqLSjpgV0CPHXswKEwy
	 tZn3cq+rTQBFSbRWMFvK3XvTkIq7yeTB1NPyLDEby8/EkzO9gM+uH1HMTTqzhrXTsaOEW
	 VoyswPXiHW+vhEZ4GM0RX1RBpq4vDhhgYXyRmUGYJ2/tVaFEEB6FqBxu3PBb+6hlEpWq7
	 77RFrkrlnoHEc32U8mdJStGHsE9X4IPZGXh9pDjcZhTRD0Iit/K2pWmNZ0xPsjQxAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
	b=M3OidPRc4X6BeAu1H2Zr1I7S8K8DKyEa1B/Mr2NPiF2ZREpSML63ER4sGoOnq3E2PalE
	 qc7PRMb6Y2tRozNoNmdfgnhgCJ+6aTqW/3eJouwSCdomWiwLg0TFmmTau6EhPj/5MXKw6
	 Q2+DF1hYaFOtZEHkO63ePALSedtm0m1JlWj7AXVLJEDhV5OEeSvU7o2Ydop/MhKH23v0X
	 HyVhEFrkUGd37M6tWxNX2aI0kCgHYzRNmISzf7H6fuzhMbm72AfrDxm0pPTsDWygJXIYE
	 mi9d5Ve3HMGKu3d6LqTLQuf5l1grJZmayEVZlWCNQyCB6Ix2eP9Gon1n05ITH8U3ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/LjflBA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAA3606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/LjflBA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLeG3307670
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=; b=C+EGLfwkaY1eu+CU
	nFn8S0ayNtuAJ26+zWrf/nMZIso01n8yyVi58papGzBgPmTSOl8p9TefdKmg9nmx
	o6913hsYbRTq5b3v64iWuYR7mtCUlys4e5ivhV1B5EwLNQf+tNVzVOXtnhMY7coP
	NBGuBDaUo6PpEUXC0zKp7KCUXDdHJetz3TP9rULtYl67KoCe2An6W3gAY2NeIggc
	4B3FuuOX+DIOTtwVp3sMudPGYv9guWumYKPnzYP3PgcxOyEV8wAPT7/my5jEumTs
	kDDJzDSWvjqLFNWJ6zAIGzOB2ccHaOkQP3qfpZ/0PYYbhFXp3pi2sg6Evn2lNLRo
	zy1pSg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9916f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:40:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so55564241.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255655; x=1797860455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=A/LjflBAT+dns5ebeflZz7z+41yOSNQd0WC9pcSEbGk6l6tIaWjnEHs8cw5BinKtgm
         Ohq19QQsqco6+IZD1/FP0MILsJrj72asMnuaEMhmR/fodrE9O8JdfFKZrjxHV+oNj5Do
         4WVFUzebwv/a2DwUPnTT26NwJfPb3rVjQBBQVUVkBHHja+/YJiDQOlZqe75Dy7O9eWu7
         Bhf2Rv6Cc5WwqK6dKI/s0K0AWrt9K1jdGSfrbSSQL1jslNMn9LQy7XG47Ch3zzVw8W7g
         1dq8r05DC4w0TvjZ4F9/k/4Fn/4gMQy6uWyZ05cQfglpN1OE3rF9eynqrHANsMjrDxTQ
         0CmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255655; x=1797860455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
        b=EgqzUINHNVovTdyY0kD4GfRTXBMCehvlm8MuHhQ1EoD02Cev7iHYRWQiHZMMruMGlP
         0puX1ITcl5LPrrYwR8ywnMt8su9zc2wdgVxnhY9YWolsi/CBdbs8fRSuplhDpfs/MW7S
         7x129vHhKsPKrGGDWfJofiQ29e/vmlh6GWSv+jRJecLw4eSh/zvi9Tp8zfvxMnCACdnM
         S/lJglNFSTZ1WiKyTI6HEWF2XkkbiAC1puZxV2/iZGR5dW91yVRG+H2CRdfN9n2N95bn
         n8q2UasigSe9yjkNAjc4YONXZWB04lHtNaGEwYwHMyy3n7z2aORzHvY+Ix/QdaWrY1yE
         TkVA==
X-Forwarded-Encrypted: i=1; AL+hErFla6Z+c52Sf+lVy3Ov0aTe4XNAeMb71NXE3BZ1TvmpXMcVQTUh4koqX98y5QYtUdaRugVMLI1pc7wEybor@vger.kernel.org
X-Gm-Message-State: AB4q+uH+NGr9TmjUE9aFiZQm1vvx7clVOhHypg+nh4u2gxviG9uFFt2G
	OnnenqBHvjjaGm/6GhyJ9XYWspEqaAbnApewWImG5usiLnCTYuVLf9d9YlWibdkOQbpaDm1R7qG
	H2++nG0Th1TA2T9RdB0rE6l+63vnipYNWvGvVIE/UWymnlqL8HwRO3ToE2+5aWlONmMrr
X-Gm-Gg: AZFdTZeH1TKkB1BiAt4QTXbmsZCDIityWgt7/p3XN8UB+EAqIy4J79ZsU9XqGo1pwjy
	21QW0GLA8OvjK8GrVlnxkIAMHuaErNm4icZR3UOLfGcGWthsOFt+4mvi3WNu7f3UkWdddtsLKm1
	opjGV4H/qGlCtZDlENUz71J5Uw0qWW7TvZkMyT6H3Jt5gjvxoh82pZA8lIqG+VO4S/OnN9HA/W+
	asX7pLoBUTmbqC6oLNMxUqq9BfG/NDF90BVOjYskNEag0GMG0gNKKG1BTRCvFU5uuzogUrX6QR3
	UtpRGGtBzkrUZHCOoZLmMhMcPjXoypm0AZxoG++gZKEfA3KWHMQQvikWrjfqS9GrWG+gTxOyzWL
	7WpoExY8/o/dtAKeVJt5CePvDxKiJ4wR1GIdKWXSCGDpCXLVkQ9O4l76kF3U1Iat9bXSuQcQ=
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181430e0c.1.1797255655069;
        Mon, 14 Dec 2026 05:40:55 -0800 (PST)
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f17c83eb2emr3181387e0c.1.1797255654542;
        Mon, 14 Dec 2026 05:40:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f864asm178409466b.65.2026.12.14.05.40.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:40:53 -0800 (PST)
Message-ID: <9d778a65-4e7f-4a75-877c-05147196a117@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:40:49 +0100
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
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1ff1e8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lDNFIr9-XEEE9IdrTwoA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: kFfi1LgwT7Cr21f887XjjNW-K_rM7DqP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfX07OvcLudfENY
 2OmMvUFOSxlXrahm0i9Hvaa7EHgwetfj/VPWSIxPWBAOTLfGnAxaruV9HMXz78VnjYOyOo+aU6j
 9wAAN0qZi58XA6fpvgMrP8Q9Q40wQYQD9AhcUHS/4+XBy9/zqaJmmt3qbSrDj0PzFpeAj0Ie0vl
 yYuRht3GvG7PtqdqOnFwUxZXnKGTpsCjGNIMio6XTLpp/v0o+mxyBPfAYvp2BXTXVY1b4uonk4p
 PHW4G609Z5Qx9AJMZR88Ss8rb+YHQ7/7TpTceLeo33gxCqYLXL6Oktzt2hUsF8NJdngp1VHs72L
 2YP1KH5UO9rJDvLz0aqU+5Sux3FTN4TZygeLJeghpbwGSXrnNJ+sP69/iXJoMCP66VffLW2lLqb
 2Fy60mV1Pn52kXfoBVq2drENuer0wtYSCgkZm+AyFn0bPdltJ+Xge/pmLyX8uBVsgGg7n9SAMpn
 sUz7zUBLOZQwvjuumKA==
X-Proofpoint-ORIG-GUID: kFfi1LgwT7Cr21f887XjjNW-K_rM7DqP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfXz6Xsl2To+e3A
 TPmvf81R2jr0YGApqIiCVfbUKCqM2ysW/waZkTDc7tP0Nvm/XQKW+KAW/oGLvujZAwvQIYft4Qv
 rcObdPiK+h1Z6HRtnjsQTrEUPmkJ+X4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140054

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
> additional INTR registers.  The device clocks look different comparing
> to last variant of HDMI from MSM8998.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

[...]


> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
>  		MDP_INTF_REV_7xxx_INTR_EN(8),
>  		MDP_INTF_REV_7xxx_INTR_STATUS(8)
>  	},
> +	[MDP_INTF9_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
> +		MDP_INTF_REV_7xxx_INTR_EN(9),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(9)
> +	},
> +	[MDP_INTF10_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
> +		MDP_INTF_REV_7xxx_INTR_EN(10),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(10)
> +	},
> +	[MDP_INTF11_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
> +		MDP_INTF_REV_7xxx_INTR_EN(11),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(11)
> +	},

cf. https://lore.kernel.org/linux-arm-msm/112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com/

Konrad
