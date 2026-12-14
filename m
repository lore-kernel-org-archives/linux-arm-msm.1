Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263167;
	b=lwBUNVslurp2Xk3UljB2nD9bNkpb2trFGwblJi+N6Ss2dMrATtW2wCr9S3Bfp5An57El
	 l7LPTT+W6a9SQMS7fi2g6nNxwrzT6BGByi1iY/pVtTsH2xBst5G3STa8MLZmZBBUBDXEd
	 CSY7XtndMZH9xvwFjWRvnhMOAC1cOWNemyFCGYQwu+aqj49zXoSlueZn54DAwtaEOrRuy
	 jMlZ2oguc23bS2iVjma2UxXTh0CSzMJJxC77dhr1Pljah6h1aIhwPZfkehPxZfGAyvV3n
	 WWoFVfsiLDXLjdUU9alOi5xUpHman2kAYV56IagiyeacKhjlX+WRGeUgor13OZKh1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ANEv2TTWU+XkScGSBx5UySSLz88ClmSvy3s4snyIFB8=;
	b=V120catpZSJQa04WPB6+PnoIae7mUx2ttXIeejiifNrXe1qrURgtBw7X7J8vwf8uc0PY
	 0jEdMqC0ZBx2MdHVzFRI4xtu5Dzr/22bIu/wCwfuyHIvS9BL9wW/o+j2YMGuc3lFfkiuf
	 M03SZvC0XsoiRoLfv7OHQCelAXmNsVhidxmWieWGiGEoQUGpHHUKY6S50gP8kgrI0Hlg7
	 suEcoLZSYtFlh5+ix4VrQg/LXJ1jF5vFl5DDs51m3ulmo2Z4RtjCvUkFyw1Prj3J+in+K
	 sL0ozdc5iS4Ioy2pOmzRcXDhgY8MFYbDCGExiPi5hk2Grp1JOiNd59qlkqI/BtGAqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQbr7Mhw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOUEw42R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B8F606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQbr7Mhw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOUEw42R
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk3sT963780
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANEv2TTWU+XkScGSBx5UySSLz88ClmSvy3s4snyIFB8=; b=eQbr7MhwQWOg6xhE
	/h3XZLvd+ijot4xQlji1VsRqVej74KL7CSjti/e78m5ufhMF/DE3I+i9JlydKDGF
	p0DhGgY/AIW6KNZ0NajHtu4INrd9nkE4rl2DfLZ5dgsFK53tPa+xT9nAzAbWaKBK
	d5EWilROmPFNQaZ7VyKgVWUDSzyEtxVWOyhizUjUWTMFgFEpaYgNg/Da3Tb6jEeF
	P1P9VZe2rmYniMTm5uuG+aCgqbPIJLkZB7Du0fP8yGVqp+O6CCh4YKRLnQdOqhb8
	+YkIINzNfUOSkKXHLX+efsC1o1ClhOfZTOX4aBOltJaw4HSQARwRjVydHpmntNyi
	GZwpUg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsk09e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:46:05 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so159719e0c.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263165; x=1797867965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANEv2TTWU+XkScGSBx5UySSLz88ClmSvy3s4snyIFB8=;
        b=XOUEw42Rg8fQ4E9XHh3iYsBWxdAgSGpRYu8nSerXXEVTyboAve+q4rUckhJlY9yJhm
         Sez6SsQhkc/NgQW3U+3bWJSzP5UDr/qm7DQ8WluSbaRvxvgv4bYEmTRswNBSP5IUu2Sx
         QZn2UblWkQtrYh++5qRWnRv7/5fuYdnx86sKVjli9dhjisSvcT9a1DlJ2B7CJ3lzkDoP
         YMdOxCUdHjaHuwI4IiRccL0TM9RQn5klsb4lM1S3M4u+d5lUyWYyCEzIlFeBfekjSG+j
         KIacje8ADaGqYwiqBnjrZS/dT1lB6cX/gNRtE4I72zkF52UVtOBmTmX+o5UWBzFqOAUR
         DASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263165; x=1797867965;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANEv2TTWU+XkScGSBx5UySSLz88ClmSvy3s4snyIFB8=;
        b=uujTCucSH/OXZNW++4fsOIS+KsoD+3SDHl0PuSdKf70f2hOnDCYZb9cPBgEmAt43+m
         4RObLXetVYM6hpkxusmIYzIY2s7Xa3zJEugbHdGqsZdYHdWQ3Z5HvS+/PbMDtmZ1Gq+K
         cQJGBcXbnIBI9svfg02v276NqN33N5f/Q83BHryV196iQDTsNDnUjoDly5LvK5YOhcHF
         XtByHMsJzjZNxCk+NegUHOuAA4zy1YqgR+4XhG9987MIKTg0s9OR1jrxcTx+m1cyMu3n
         x5Wunruxsydx2RCbqUOrHhTVCFZjb6qdXbF0fpC2CMUw7DM85V1v8tM7dByct9OANvWN
         kd5g==
X-Gm-Message-State: AB4q+uGjh8GeZ2ojQ2vcisQIobWboFcFkxCyOG56WfRyL0Nfk5h8o6iZ
	umimEVSARe2tEqFtLPQWD2Pctk6CODu2jm0tD25wWXINZDJxa//S0Cmf110a+YYghwCVbs4lq7l
	46a8NZKEHXZNF1mpbrwQskLy6lR1qn+bceQee07DThGVVj5zIdJ8wgUruIye9qTBoQLk7
X-Gm-Gg: AZFdTZdi2Mh7a/f2CqgqUXCDehiuQ5abhcb2WiSENgCaKk7LV0ZsLmVi+9/Jaxh3b4Z
	T5lsm36LN7ghCmqZk/2IfuRBuye+vtNy40f5RjiNU2r+gQ6MH7qGyjcnolGGaCAlSJDzeysQ9vS
	rQA6skZJEZwNPMZjPbha55Mk49/cPvPJj3AJ4V6eQR4UjxcgdDITcPcNkVBed9E4TfO9p3LUcrs
	j6EBTitU1DMJfNvL33PtjqVHRWVjxYdJvlTezG6PoWOmVKfPeWsRV2EEwBhQYOi41O6KWK917Ov
	mYtvRlv4A+zR6kKLzvkWcN1LelMl0/uKy32HzbwYeY2MJ0jd67B1f7SZA8AIgek/MxkQ+FPGpm9
	bOnyyu4VjPijM2g8yheA5I4PfUTwHlPdIhG1HwftHUEJmMyEYDNpQliUQl42jYcxfo36lhAM=
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5256109e0c.1.1797263164688;
        Mon, 14 Dec 2026 07:46:04 -0800 (PST)
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5256031e0c.1.1797263163847;
        Mon, 14 Dec 2026 07:46:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168142fsm196574866b.1.2026.12.14.07.46.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:46:03 -0800 (PST)
Message-ID: <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:46:01 +0100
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add support for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
References: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXw1SqS3x2jrO2
 HJydLvuVhIFvZnf09I69UVxxR67VdW3RBo9pwpzQjotPLX25v536cKtcm4oacgZMxjF7J3jqHeF
 F5IEHP5uR1kxIs7SOAzfqL0Xuz+iPF4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9k09DEyCltb2
 EQg4aS2jQ7ndT/Nd55UkfT6uo24z8m+DBrJ9wymKDnw3W9SSf7mX/waDiyabq3/YherjPCH2H8a
 +CuIMLGc48R3s2ZiH2GGx7iFbyYuV8IVwsRHOjqwUa+6T1qmUNes/L9c1pAMvgNd+m9zlqD83mI
 AcCXKfmhGcsAxuL0UgWZ0Rq0ypYXvhn7cVo+NWkPLAyfp/BtCQzBoMYXzy74Ka8ZrZnK/iqWjk2
 A0eGlROz3kNkh1ljZy7HU0lUkAJjcpr6upvs+P4yIwid54pL2gky5zzor827yHQFqo9l52un2VS
 tF656oSAHUwrHVIOM3IHjg4x56IW3y0hnsTwRaxH+WxySlBoZTjri0qvdpWJcBVYKp0Aggn9cPk
 9NHVoH2hL17MEVKPaxiE9Ps756uEmLgjrWxsqmeTfK/rHZ/uLlmSupq1U0+kiOwJkYMOLB187tq
 ojXZx6AXvqegTjVUsdA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200f3d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XZVk_FM2k_sRIF7Rx1kA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: SrWKseNt8_ifw3FX0dXW-xeAFbLDcrTa
X-Proofpoint-GUID: SrWKseNt8_ifw3FX0dXW-xeAFbLDcrTa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

On 12/14/26 4:43 PM, Bartosz Golaszewski wrote:
> List the domains published by the Seca DSP firmware. Unlike on Nord,
> the second ADSP also exposes an audio_pd.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.

"your cousin Nord can do so many TOPS.."

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> ---
>  drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
> index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
> --- a/drivers/soc/qcom/qcom_pd_mapper.c
> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
> @@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
>  	.services = { NULL },
>  };
>  
> +static const struct qcom_pdm_domain_data adsp1_audio_pd = {
> +	.domain = "msm/adsp1/audio_pd",

P.S. doesn't nord need this too, for all of its ADSPs?

Konrad
