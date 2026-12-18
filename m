Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597642;
	b=S+uOEIqmhiqzvdqZoGGk/7J6G8qIt1EKosTKJLUaLGszNFDnOcSRDQtkFC9sIOdSh+8B
	 7J+Wx0GogHqHIWoKl8HDQgL8rY0kM48nKV3/cTliSulnZET3q4OX21hRd2j0QMhTgWrtl
	 Jb4xJXwqJ1svThGgEOL1ShuhEg7zM5AzzWGowvj+0LbxM8jyQ71nV/RM9eyKcCVDZSdIR
	 cnM7Mz8/HPuhbDIzEdlrh/rn6vQna0dSMAgG4CltdQP5FOq0b1raDdiqRHlWrzKjITbrX
	 4WR+R46NAuPbF5IhsuxEzYx6bMTkqw8xrkUYEmoFLcWOi64JcLSNMX8LVmK/m+Qpzxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
	b=PKmQmY4qPYhkUAdLTijHc33GM/0dRBIF093uDOJJLcDUJ/LwIc0a5uVx2ch80mwUOdFw
	 MoZNQj+2CWxBLw3RuoLmxL8V3I8DZhMS2OIDawjk9uVQpO1UcmqMd27o7zQ3ybQIo3TkF
	 gprfc0s2sUnTEll6Svmhbgm4FqqtiNyLv1/mHoA7gpzZowHhqt0+n4HBOqJ0myq0ND6z/
	 WlGlprAM4S4oFwDuW9UW9ZZ/R7M7I67h2fyCX+0OHpDC4ZTSOwsbg84x4injRXnyYoHGU
	 sLT2U5yv5SLpQn8NDMjb43bsNtdwOgrbWP0Npqi43HQkmRRl1jd9aRaa1C5o+nHBjXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442A1606A6A5
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442A1606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdPM471305
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=; b=P0seG2WGcCicZHU3
	vmDly1H+f5cOPGfO2UYiRGhSiLtcTS3CqprywxBeEmhje2iuOKF/ZCbQeXbBn2nP
	bkG4oYyDu44aJJwl0mtZvflWVTU4ZUReGecY53sgPNJdJbFRJO+mjPU1Kvprqs6x
	Vc/6jg5+Lvs97+pON5Sm5rPqkB2V8TvPjDip9C/8Ek47Ih8SiwExqrHRbp04Wrko
	qqg7Mvl3aZR+noxNdSH0zI2U3KSYgj3BAaq6BwanMzde+CvbcYQKh8jUe1Aw1L7q
	ncVeMlAabsGdeko0DTnKY+z+EYfnkDJYxy0chg7X5l4btdO3+/IOJv7joC2DMheU
	EV1Qag==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa0bc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso46708785a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597640; x=1798202440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=jo36h6+7/KmAnCsy26Aj8whJ718osQXV2F+Tirzd1TzHYkbIkcWP6HLs9bLtFQZp6J
         /XvLMjHhuQHsAaoyzbQhmggX7NH6lnvvByizN020LQd4k87jR0RrH0BC5cTzeEZzmoQG
         TANACSV37u80NAILMINa5sHvmLH4HM6YkM4E+yFoswX+O+vefspdE9ePUzAdt/+se1nP
         10hQz3xFfbLcVwu/Ttgb8nP/G0euZEOVqG0ICtQZoDnaHjxihZJn20FPNL5X8/06yCRw
         1f2g8EOJqie+/nVbC2SAkyXL0iAW+UH2vcA0otqYh4W83FA9sj4xozorj9vMMoeS6on8
         aB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597640; x=1798202440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=UqeERZ6H6mJnbugqxymp19Gc9Q5SVHPXzklsS93GnZI1bqv5XMrRZ77f6bUrvxmqnn
         vQ/c2c+ro2pX3BxMiGduonXeVenhNpXqYiyfZqND0DkcHvIo+XR9pAR/NOpSCNmlmYXG
         Iaj2MVkPTnMkymcFvuB99nSMhMlQ3QWT17aK48byyLYhiT1c6GmiKK/3Z0zf+pUwE/hO
         DxfVSR5LLZjwoJHvyuJ8sMTDE6twAS5vlXnswMyW3hgN5+bhl2Jk+VAtdsqgtMK+66Ia
         FKAtxvhEdeB626D77YVbvA2dVKQdRPEwhycfK2qs8ciY+1byD+fYqsfHQGf6FFntrGfE
         jZZQ==
X-Forwarded-Encrypted: i=1; AL+hErEU4Q8TdqiAAEWKBYU1fr6BFBqAGXzySw+VfQkwAWEy69TzXq+UaQPW9ReE8lQkX/PF3kWCj3dBFkcsirWR@vger.kernel.org
X-Gm-Message-State: AB4q+uHu2SCGG4DjIayTkHuzS+eyZWIFDgOuLpY8hJlucAVscDD3FYN5
	Gg/lHC6Vm2MgFpGigMACv1ACKJ5cMAHnu8ZRBAjIzSENbiH6/MDtBmnn5CmubRkK8JRY+2xaP+P
	cFAoR4yLTHTIyS9lfWskfdc0dT1Ai45bwAg2KtINuRNLMiYggrJ8FgDiY9pfjAM9Ofaus
X-Gm-Gg: AZFdTZcmNykBkVuo+P+HsTec3xDAca2U0e+9RI4Cdduk9bClqfDZAOO69A7A5X45q/x
	CMjTlsPbih0pjSDb47XiOiTaOlJzsXArc+C00uz8/gOQXKxBvhJ+9nX2vKEPajlwe7rfJnCohe6
	+C4skrdGHKOD5n1smh9+TRi3El79+DmViUy8LzGbDLQdcp0aTyhNO6EN3c8JXJqEpTSFa1aGAkT
	SaYPcu8dO+ot1dCHzRQoeKeJJGhSKU2CizkL8m+TvzQrzKel1UDrhrXiXZZUaJ0J28XrnIkhqNx
	N5PNXYrqnNDXxMBOjTV35/X/yvWVfyP0JD2MwHLesGuRDqGCpuWH89+dWsFzsSg0Ouc6syjOae/
	whuJlmHz6/20VN9lsK2K2rBS6ke4bkqIuBPtJW3e4xbjWjnPd/X0vuySXcGmsFxZ/naA2i/Smel
	lZ+n+aUQ==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862399985a.6.1797597640577;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862396885a.6.1797597640210;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3944740a12.34.2026.12.18.04.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:40:38 -0800 (PST)
Message-ID: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:40:36 +0100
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1vHaf5uG9e6O
 Inb4KNF/IWCEfJ+jB+/YVbLXCes7eLKr7KQhtD6kzgtZ0ceTWZgUZXoy9i1uY2nRq+rmh1VGgO/
 JrWu/cTyxsieJ6b7TkXdIboE99yyOp8=
X-Proofpoint-GUID: y_qQSMe8786bXpeuk7D88kUQo4YxNzAY
X-Proofpoint-ORIG-GUID: y_qQSMe8786bXpeuk7D88kUQo4YxNzAY
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2529c9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1FDPRvMq4MgV5h9ZZ7oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6VWk+UrInbaP
 zlPllRLuHD6kDQsIFB2zTqz+pZ8/hUpolwpTFmFOlc0UtYsCYhwCn4Q01cDABcOYY2qogZVIZH8
 cqBvGNyAMU9m5Lp4QQkGKDsDpUJEYtEo5VcQlm/KmNgDXcCQIMfo9bZHm1fKidwp3tyR6Bg7S6V
 cRc0Unnvgg5vdw5JfXGTuMIr+h4s5e/2g8O/raRQy6JHqvfq7gPVlQsIKjYORUOQaTYRn7Wa3/H
 JOj/cLrjJymmO2uLvUYiJTfW5rvTJF7Of2RqNlYXr4BKiKFh0m2cHLBlHy7qABTCiNm+4+7RAjY
 FKeoGAiO1z18Y7MHhz9Xh/HOgduY59AJURbSfNcyiTugfm/v9xQZvm3CwZ264Ujjma26GxrpiwX
 nc6sPKu/O1lrC+Xt4VngqdcbQiW5LeyJvzydkFJ0ghVgyikop8lpkZOaOBkUuWibAYlTa0GvFF4
 Myr75rgnN8qCD2v04pA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

On 11/12/26 2:18 PM, Kuldeep Singh wrote:
> sdhci-msm currently exposes MMC crypto profile and sets MMC_CAP2_CRYPTO
> before enabling ICE. This leaves a window where blk-crypto can issue
> keyslot programming calls before sdhci-msm has explicitly enabled ICE.
> 
> Enable ICE during the sdhci-msm crypto early init path which ensures ICE
> is ready before blk-crypto can issue key programming calls.
> 
> Remove ICE enable call from CQE path, since ICE is now enabled
> during SDHCI crypto initialization only.
> 
> Fixes: c7eed31e235c ("mmc: sdhci-msm: Switch to the new ICE API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]




>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>  {
> -	struct sdhci_host *host = mmc_priv(mmc);
> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -
>  	sdhci_cqe_enable(mmc);
> -	sdhci_msm_ice_enable(msm_host);
>  }

We can now just set .enable = sdhci_cqe_enable

Konrad
