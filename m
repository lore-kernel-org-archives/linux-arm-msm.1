Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036303;
	b=bGwUqp1p+dEGAiZchaYhneHF4Sdnh8aKrNQqemQSleTDJXmG4QGkXG6GZ201xsnt6uPK
	 WmOOdJ1Jltf+g+xWkHe9qmGr5HD11WWDCgq8XWpmnGxkLaJdKR7YHidCUDaS/hs8S6fKf
	 XVfOduNNis3/qXJUeTkDxMOBm8pux2ktbRmGJ1q1nVaAXXiGBqUT46DIJXOVLKPMXcpUV
	 bUufwMbavMSKSaNqc25BYvt746iIIkzpwgciWeeNyzXwRbAHCumxOA9n+ohFL8XdkwXWN
	 AF+v5TuAxJkBLpysh7Y3U3k5EJt0TN1Bry4xBvVZCKH4OW1inJ1D8imT5YNGJdDI3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
	b=t4DD4S85a5tuXLPG1nTctYqFKIw08s8t2HUDE68lASC0zsOEalhDhdELFK8W61FgtFvX
	 cUsdqEf3yjXTul9CCrkFLVIbFmguD5yxkxJcPelUjj7wP1cdW3zM8zMI6F5iG5ObIoVHn
	 OPJbkuliEwcnJGf6scwpfv7YNbmIBYqdZ9ZnnuGZHAQl3DqdkwBzmUHteS6HtYsJn0Yeo
	 rzT8dqElXbtaXJGKmHBLFh+DW1XwKMa5ZWlivYbABjSddFiCHWSvO1PNHX+lfmciQeZ92
	 um9piJE4boYVUNR0Ck9Y/7Z85fNblYtY4kokcala9GjM3yMuz+zEadORNmXqt0T/SEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PReOmHST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BnGAehEu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3770C606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3770C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PReOmHST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BnGAehEu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UtgL2612640
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=; b=PReOmHSTDn30+us1
	JK/UULDkaaVSmb/3CyPDnI8wrGqLTyyF0n513Ij6yep9+275Pn0psVDuZS8Q5H9z
	SV/LIkrLB6WI0OSuvk7/HIqesZh4ua4ENEnUuTGeoPOYe8i8drzYp5ntIq+d9QNY
	X6ef6PsLuZsfjUbXMKyQOzYYSQGSgLhncmtO6DFSOdzbJfldAojDyc7ej0iyI6bD
	l+/+cGLkH29lqtLdObwHpyLpnIbyEJa1QqLWDWsPBxM2Him4e2rZA4Z6lSpFyTHh
	s3CczyVRimYjk1F+0u0IZ8Sh2rX59/IfLLTZ7roMk1JbpeSTFx+cmhcOEevpZgrn
	Q+gEZA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qusatg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:58:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso29718711cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036300; x=1796641100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
        b=BnGAehEuiHfrIQab16o7BQyK/mWcVaOImy5woPIE7sAEWI97dAjrnI8OXbuFJb3P4o
         /FPUydRojfjuCT0gHHXf9pgqXWczdGgvqBvri6f3gcEZh1dLtGAcm1iXLAIvvID+7nJl
         H0eWP0liwvX7orSnKbmjdnb/2gOaIP7c0st7se3ZcyRTEijlgadz2oEytuy/EHhP2bX5
         RjQoxVKsX8jhXLGR2kj+A2TIRXoFKZiTBSuKWTKMkz5ykE5xDJAZDBpHAXVvpG7GwSCK
         n7QXMbWAtbvmHMjwOFZ+2nsB5qaegYbDbg5FWu7hgTlE17T3IwBYSL9ctRnBfwW106pb
         fWsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036300; x=1796641100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0W6wgQEiBpM994RSPgW1RLTp3fh9e6iorfCOuHiwH4=;
        b=XI1j+1K85BgR1lHZiALSEyjPSySYl1PYr7sY6Ya2w5fwKAyYhrHO9dLgTIeCojPgCg
         1s8qqVlXuyK0jNzXC+dlR69K/B72uUrJB4ITRmJHljUWZiR91KsFRdbwudIcxMwtAQgb
         jqRTKhWpgg4GxvNlEnYbyWSAEv/xv2uMVd6z6yh6fUHLVYDRyQmg3Fx2ebdqQOriBnqV
         trvAFruXYEHUodRA4qIE8nB7inKIxkikJW33xRk57fqYFpfOYSCs4L/hRmoqjuop0+uT
         QTkm0WNgCL0oDKG2Ec//v4awmqNqy2hpW2dx/Qci1VYgbLHh2exDrFhGCG/Rv65lSh/X
         nItw==
X-Forwarded-Encrypted: i=1; AL+hErFaKhChzwIwsrzrya+l5d0hIiMYSpGLeTNGAMuev9pCPvxkaEt49KgJMw1taIoybz3zUwtSQWNEXMVGKyRH@vger.kernel.org
X-Gm-Message-State: APuU4Z8xNCpBXQ1+XLKQAOvZE4wdDKk0+nblqWndrpHmr7CZzsS5EF+i
	ZjT/WEe9MEyfK17sh6abdXO3z+KYOAIx1QQE6HodPu0STXNJ6De0t/k5QfUuPgwZTM+Y9l0moPe
	Rf0eKYVHAzoJENwLrdBWrvpEYKcbSSQqog8WCQPG8MNe1r8xsaAxZk0OPl0lBjs3TlpZYVObrR3
	a/
X-Gm-Gg: AZFdTZeJbDMXILXssMUHBn6ckZYgccJXm2UaJZt2IiBpZQSyZMsyUvl3RdOH5BZXi2N
	ncO+hU3ZM/m72A97lo/dICas63+Gs3ukPNBZhNlLtv+UPePyB+t4zuDJKsB/qgqk1BhFrXIHEuA
	c396ozM8gUnGv6MGh4VykjYGaS0abfCgNFx7MNllKYu9OPBXy8rLZj8DpssUEwN1f0bkQmZQ17d
	p1BlPgonh7OlSrvWOvfr3Vz2P4Bc6E1MlgwjfStlx9xJ4J0aOuUY2IqKo/DBS6K9TgiKyofpZvB
	D35Wsn8Xl2VGBeT/Qa3RsXpXDthvnbp5oAnDXDpW6Y6bgRk4OQ0T0BOhT0EI9LhGAbCtAX3nmLp
	k4gI+hR+5rRtRTACiKe+mLGz3nzwvsLq8UetvW4G2Tohwm3JBcMkgOOWoDeRm8DJxw4mEGi4=
X-Received: by 2002:a05:620a:a78d:b0:945:c5b3:6356 with SMTP id af79cd13be357-949ba8aecbfmr5334211385a.2.1796036300522;
        Mon, 30 Nov 2026 02:58:20 -0800 (PST)
X-Received: by 2002:a05:620a:a78d:b0:945:c5b3:6356 with SMTP id af79cd13be357-949ba8aecbfmr5334208585a.2.1796036300124;
        Mon, 30 Nov 2026 02:58:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed51asm1124105666b.76.2026.11.30.02.58.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:58:19 -0800 (PST)
Message-ID: <7f451048-a676-472d-a10d-5ef99785b2cb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:58:16 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: Configure SC8280XP Lucid 5LPE PLLs
 properly
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261125211315.1437946-1-vladimir.zapolskiy@linaro.org>
 <20261125211315.1437946-2-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125211315.1437946-2-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PuTPYD-_jfy1YxXTOZzja0F-1BR20PEZ
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d56cd cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=WDUNEcPOvHOxH1KOe34A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX3uvyVmR6UIN1
 L5pIIJOrIGRa5AMbKJ20OTs7M/w6/Re+uPFwDtNiBitTudk3JM8gbA1BO1Q8LJlSEk4syb9SxDn
 y+fGI0hOv0ZhzeKYxC0qk06KEPF76sCE8GItJ96MUY6mwPSHtuz2BS/X8KqXkGb3pYWV9OxyS4V
 yR0l8N8vV2Waa2detrnnyiNHXXqo4wyKwMTVWo56rZ+uNGGjd9vlFzGTRqca7hZXXnPOvEmX1uZ
 OtPIS7DXGdsZ2bNxYJUZEquqCzQS+TwCyJK2RPMKXoAl7BVJ1lqoZCXIdKCxMLNGq0vyYlD1xg3
 yIgmGY/+cpuqK2HEtlEpNKY8GTE5ST4aBmoCrtcs5vs0Rfa57EO/FMojHQ0LQoFugeW17dnFjiG
 JJaD09br22O71HChK9puj5cVEmXNZ3ykKLP5/4UQ42H6WdQr/ULwjCPl8FGsbuu+yKvOLeZC1vi
 7DvG1rPIbXMqozvPaTQ==
X-Proofpoint-ORIG-GUID: PuTPYD-_jfy1YxXTOZzja0F-1BR20PEZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX1JMOwrsVujPP
 UN6JxsjgcTjL76kgQxTDlNzCQlhU1T6m8LWwm1J657NiG6+h5I4ON5b1CKnkqp8wBSih5CFfRA4
 pnzK14CN9uEMNYoS6obkt5KyFvyEa5k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043

On 11/25/26 10:13 PM, Vladimir Zapolskiy wrote:
> The SC8280XP camera, display and GPU clock controller Lucid 5LPE PLLs
> are configured as Lucid PLLs, however clk_lucid_pll_configure() is
> a macro for clk_trion_pll_configure(), which sets PLL_UPDATE_BYPASS bit,
> while clk_lucid_5lpe_pll_configure() does not do it. Configure the PLLs
> by the Lucid 5LPE specific function and describe the PLLs and their post
> dividers by the Lucid 5LPE PLL type expectedly.
> 
> Suggested-by: Konrad Dybcio <konradybcio@kernel.org>
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---

[...]


> -	clk_lucid_pll_configure(&camcc_pll0, regmap, &camcc_pll0_config);
> -	clk_lucid_pll_configure(&camcc_pll1, regmap, &camcc_pll1_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll0, regmap, &camcc_pll0_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll1, regmap, &camcc_pll1_config);
>  	clk_zonda_pll_configure(&camcc_pll2, regmap, &camcc_pll2_config);
> -	clk_lucid_pll_configure(&camcc_pll3, regmap, &camcc_pll3_config);
> -	clk_lucid_pll_configure(&camcc_pll4, regmap, &camcc_pll4_config);
> -	clk_lucid_pll_configure(&camcc_pll5, regmap, &camcc_pll5_config);
> -	clk_lucid_pll_configure(&camcc_pll6, regmap, &camcc_pll6_config);
> -	clk_lucid_pll_configure(&camcc_pll7, regmap, &camcc_pll7_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll3, regmap, &camcc_pll3_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll4, regmap, &camcc_pll4_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll5, regmap, &camcc_pll5_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll6, regmap, &camcc_pll6_config);
> +	clk_lucid_5lpe_pll_configure(&camcc_pll7, regmap, &camcc_pll7_config);

Please also move this to qcom_cc_driver_data->alpha_plls

Konrad
