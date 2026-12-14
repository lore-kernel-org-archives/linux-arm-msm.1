Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250628;
	b=FGOClfcXyh7ts1JwIbKt1sN4M8kzICIt04R3ljA+vXeJtBZdNwcLRcXJo1nHcxjc0KBo
	 4fFbGEPUaWFGop4/dJPr9NrFeDi4n9lkaPVqgGcpRkqjtt3RykjfBtxs31w5TRL9UkEqn
	 cBbpfs5FYbfhegL7/vLAXdDlnlZjoPfIZymGMMgYsh9YlsXYsmIFDpuKQmKZ5IkhTrVUN
	 UP4vQfsfFHZely1Eyc5kMxHmBqzHYLD7Pzr3RqaLJPE5y0RBcU7wkEv8ZbhoXCj9IDMDi
	 zlJKn51gZ2j1AOUZvtaKpzbYlV2CDMVjaC5R7YF3XT6YL1iGlQdaPJD4pBBEo2o/vPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
	b=fvAWPmh5fgkPJvSjadyQUccgjEPRAWolKlIRtCGJlifajZJ2JqDHa1kjjg4OxIDGSFCX
	 4Iz3AXjSyrm1kd9a7KeNpxGQaFubCewGWBzLhOE4kMjlJAMqGsZ+s9heITdOrLv/lbsgl
	 DJPHftOeyftVK5DYL5XFTARaMsH7GNhAXLYfkfDpYsErEJr6Hrhgso88sWg7T+bvc2dax
	 5GDSdzvvJswvlmZYZtXKcZEru5BSWnils4z8hDkkIE/aLPQpjNDJhfVg9xOME0Sr+fwoE
	 x5Tm2I/80k+docjMQ/ZkAac28pwdLMBpJpCQDsP63LHkLpmyGsQH7g+Z83eitjRv0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F92606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F92606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHSwU3307803
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=; b=ZiADF0LsI5pzFqQF
	iv/lx5xhNwdZlfkhuNhDT2mGJVfThZunWFO7zuw8V8h52NbtgECubKPbMqAawqhJ
	OoKQziJlVelGAJju1pDVAzoPwmyFAzgzeKRSN7Vx49Iqd1AKwL8jSPWjgg3+K3Cs
	sdteWfVtQva0xwo8ChVeEjNAT8LThhkrUOKii30aFt5WOY+B6zKOeOmfSRAWdSIy
	uD1uxMknP6TjSo4Cngm/gH/r2gtiHEm7YJl78ICGjLzJ8ieSJQNjBdjSP1Uqlf3a
	N6ez8EhhYI88oXjRV4CWSmVn1Yjap5tGJpp1qB2Q4P4+oU2Qw8MwAcV8sj1es0jL
	uGRVYg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98r15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so108129137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250626; x=1797855426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=CknlKlV+0E+WP3gRijJ65V6a2cue32xpvSdzNJuSha0f6i7HCoIaxg+KugQIr1E6j0
         lTXhlMc2E/p+QxaPjV7hWWw7Ps7nDEjYAxNtYu+CI9NjdarBTZdgdmaFnss8m2pL/WIr
         FYg/cltD6DdfUOlL3HMWikQq8NKVQgPfl6QWVPLEHUn2KaCXbcJnC1A1kRQRRosvZge+
         EuHA3hAge9GkuHOgsGnKtGem7sJLrwpp0sRL57jR2AgtO5G7N8IlVDYBSN/+VLipBkJn
         KGianAptbVcloi3m1kKVySuSUka0wBGwlrZ182MYLlyEoKFuaWMd/+Xzj2+U7X3/MJ8R
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250626; x=1797855426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=eYkuCmFmjKKIUfcEDO2Jj7xJVOnYSR3KMmIqo7goqpVU2LTg6aW42S9XYEw7I2D53G
         /LbzGlKCD8tvJGnGtmh0NEqkMeRmjMB1RAzGaUkO+V2xFegw+Ooj1zlXhoS8rs4rhRGZ
         ZMHKO+/DW7Pasaybr+9E/a2CtEWaX6raHNN5Jp0ktmGzhnmHMdTGT6z+YOgZChIHF6/R
         O4f0IrUT//tWRSO2xT8S8fS7XMaRqKpUEs1HrmsucR6SVOytMxnFVYzSAoAWRvGtqruT
         w39OxlOcDX1htEJh0mhRVVhM/YfxbIS0IMIk9o0rTOgf2S9oa+dhNuVO4Mob4DQrb3Qi
         9spA==
X-Gm-Message-State: AB4q+uH0C+9CF5I1h81S4XfenM2LpqW1a/xe94cU+ywwRoK/MR5pj7KE
	vCfUyeJWvgYBID1dDY8OMVovJz9QLB6EucT1lHHJKmOJt8OcheWjV3ZQ8KRCPHvf3YVtui0w+DJ
	mifdFTXB2yXcGG+TijEsGd8D+Ngp4mJicc+8ulMhe/pVpolauf8ijr/W9zeq1G1ID7/sr
X-Gm-Gg: AZFdTZeIgiLygbgegOHqcjEVA8exvzGn9kpyvDrTcvY15a4e5qcpImyPI6Bo+Mu6XvA
	SHfv+L7Yq9DsCABBmPISDJgPbee4YtMbsN/4ddn7sBq0WTT+tz7HEWPZuKBbiqkw7pf7qxZU1np
	4ESYAImRY/ABTmoVM1GzlWHZP6/Q8zaSELEAi1SiqdcOAwgz4nkYVNesV3NahjpZwLSfPCCniL5
	2uw9mMPCiDOeC/pWtWjcCpta70y6xHDYMsiiMIUrqInKdhX9SwFX0btqJN0Kli07cKHuMirnPSZ
	uV9mnfdVDB+oVCMFnAnnpg5GMKsdGfprduaVOQ8/Z6fe0AHCks9fp7irkZ+Md0XtWeBM86llmiz
	wNWYMUGNZFvvrLZ/7GKyFwL8XefXhqfJoc1FAkmInxq3sbcWhDmIC+mbTGCL9r/lLLYqbvkg=
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824290e0c.2.1797250626117;
        Mon, 14 Dec 2026 04:17:06 -0800 (PST)
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824279e0c.2.1797250625719;
        Mon, 14 Dec 2026 04:17:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm168906466b.15.2026.12.14.04.17.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:17:04 -0800 (PST)
Message-ID: <03d21142-4ea3-466f-9e58-f1b802da25b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:17:02 +0100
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
Subject: Re: [PATCH] soc: qcom: wcnss: Validate message header size
To: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fde43 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=w93Mik5ssRCYYmtL2oIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: W1PG86aTkNUHwqLbtIAeaQNEMh6o0gmg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX5Jv6P+VAFG1R
 4IH8/vdO4LMLLNyDZu+Ous/fS1TYGR+kdcuILjljW513cqURWLyjPsBzoS9zGemNcSrV/EC6ZqB
 xo6ZY/3nCuOPmv3qBS1j/rlytq78cl5xcpi5rE9Zszdf/nElQ/Vu5Iey/eybIRo/FT/gjIslACW
 UPMxyPGyDch5+0NeMbDOK/TY6pqcDnAq9wR923gNshrjE0z1jj2moy9eoNVb7pX9Uxs2VwsMAXW
 jvdNugBXMV6qkLFxWc/yDCGfmzkNE7FGptL/jm6Im6xm1aaklqlMrItmSnNefj91k48AwbFHIrn
 zdAAJaisDIJ0yrLU2oC6PR3VgSxQbpGGxsfD6nEjGHYxGM3G22Q22nt8xaAMLfdzRRihqWkzJhU
 muqE1hPkiCCidNM8GDDLx4eQJYahp5EKc+I6jMd0T6D1nH8N22ufCdH7gOUAJYfMKhurrvUwJTz
 EUpQEn4hQ3FZy/hXsXA==
X-Proofpoint-ORIG-GUID: W1PG86aTkNUHwqLbtIAeaQNEMh6o0gmg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXysBV85dTufOr
 siFaTdPdKcvkALlOVDhL357Agf5BPk6h0SytZbYFQaP/Nl+rQwNry4cTsWjRqbmZ/pGN103v0AM
 kceMn7aNPxUYrxYAkXKLDZf08i/AicY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140048

On 12/8/26 11:03 AM, Kusuma Harish Etamsetti wrote:
> wcnss_ctrl_smd_callback() reads the message type before verifying that
> the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
> deliver nonzero payloads shorter than the header, so a malformed message
> causes an out-of-bounds read.
> 
> Validate the minimum message size before accessing the header.  Return
> success after rejecting it so that the SMD transport consumes the malformed
> packet instead of leaving the channel wedged.
> 
> Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
