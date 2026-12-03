Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334934;
	b=ssasRkktNZrpR8TakP47wBDvPvLfBjw/FtlA4oLK/SYBMKmEjbm/W3KbKuGv6DEaZzsv
	 8NK3rEevJamEAyolmo1F4FypePM0I02uDP8CVavmyRYDeZ+FSOF9gmi7U7AiLaWji6DNb
	 umFaOe4HrCSjuvcz2jRVgGb0vZs1B/on4xY64ai10pM1Nu49fdzVLjzDu7nCCY7MDTqSW
	 lAQWtUiVXdqFF31ZT5iNxbrUq9dncE1cY+uBQNEU4buXldphZsF77BcuUX0AdpOp6W9Rr
	 BBGTd/qNDYrCOUxr5YRHZkMiXFJeq/tQam/U1mFMC12iDqINH5CCJooBYw8tbjI+j4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
	b=NkPmSCWvZGhTVIPB9D3V45zEPY7TrHRcW1MM2Pz4Xsmmp5ZWJdGmRL31kCUDgSU0+CPA
	 Sdtgqj8++t8ijr9AVxeJ/xc8BtGukqC+3ZxIMUNipwCwfH06dAmRq0RJZ8RI9ZWmNSil3
	 SutI6aozQT0ogzOFzoKGzqV2M9v0WLG+1MGfZJrYjZJYHxDoORI8Y1pQVkrojPT7/L1BU
	 sHlL7/klx0HzFcNpGh3rXwqpIwCyV0Pl2AqKafcImD0F/IfE7wJ4dvk9QwMeacFxS7/Rp
	 tADsvBmDcDMNJvLpS/WelyyJ7cONQWJk6Gs1AQujWWirwPXp/xJxfRwlqTaeBOFk45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63036606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 21:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63036606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6CLU3345485
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 21:55:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=; b=EptJaxs3IOaNYbze
	oCUMPe/YFvawgOvp+EnCJ2H4p+hsPkwIL0a1hKM1tz5xBVMZWgqmQt5Zk3EE5dEm
	DhyEbA3MqtlkqaHO4cupI0XVYHhVy1UZp74xMDUIWHdQkBsOPfa+x2Bt/BKmA0Qx
	O0B4qCFNj8vGQFWQJrH42KwAtvngozINgzx4hDfafor4PihZZnD8rhihl14xZrcJ
	Qp82GFKg9G2bDOJR/Ugm+Ng85nvvTVfmZ0FQoPuCKubqffoQ6T0AenYI7/Dgxu3I
	GpumtyGJUefWLEh1nr7pgwp6TCdj1FWWOCeJmxaZvJRG8JStqBEftn8/hqCI2j8w
	rxjlIA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20850e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:55:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so68736a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796334933; x=1796939733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=BDVvRcyL/w5HL/bWaVwa8b2Br57G/x4obU2TGaTbSOevTLpjU0LUtD4kqdBgf3Rxg1
         fSWZoJUak86BR6bja3OO1QXm+VaF+zfdPnZTDBgZqgay4wE2Pi0ieuGeobdue79c95ZW
         NRS7/jY2wtSyVWdStIurnRBhFOdeud03UurrOZ7PsIzcTIaQouDkyV73TYJ6qDuH2hTj
         t865VGYKNBl5/0dDr4PXg1jsS8ll6gtABH6avECJ7l9ZAfycHcI7zhokP+Pvwqhy+nh1
         ee+zNms/HrAduQGLF+aofG6DryoIBiTfm7P1JmDW9PqwMBE1t2QyU4tJZgmxXjQBwfsB
         UByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334933; x=1796939733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=bl923qE/Rbg+IBGZHxXMm6E89Sn3iVLsl6qx4AUOaItdy3VK16KqYLr1kAtpVy7jYU
         REy6ZvKRw5yFfw2qrC5cp4leLf1paqRxGuiGcWxp9TP6Kh5TNzYT4Q8fWdzOdxoVH6rh
         l0lg6tzQs+qeFlJ5HTcwE7RVPaHv0dCa/rfuVQhZlBYsYlJxlQUFBbl3mGaUAcRonf72
         710n1gd3QBCnPwJNVW7LPDwJ0vYUEcsSS8BJZwX24x9gDduZlIcNmNinEGWbGJ61LYVo
         1JNNTVhnqX/SqEGDqrfUgLADZW8w/0+hjdCQf5dkGUJOSQwLyhFxA9TQqRaSfYXgUjhN
         WXrg==
X-Gm-Message-State: APuU4Z+YggYNhLPbjR0i1vDTVRhaEa9xRvT5JJ5n3DEHXx4iv/o5pIYg
	/JprEhIs1GkgXUvoLi4i8PsHIS6ahIcGPi1kOC7dtiLIxLDVwx1ek4SVD/8lM/+oEU7Plt/a5ce
	Q6FIBiW5wqMpIOIK5nSOaMryQ3nlNJmqJ5iTBT9dLN2UxBIKWqLUml0HW90yrsPHABbiaP4SRYI
	CR
X-Gm-Gg: AZFdTZcDZxEQvJ3LQHPGPCChshuii3KJO5hgj06CMq68qZx5E4NIUGwtggyF6cqzlYv
	75UC7rZEz9vjPvDoNDmNbGfYWa4p4Wg8ZwIEMQEFZxmFZe3UcHGtqMl7uCoLIYsIsuqa/joXfn5
	cuehrclUopsePZPJnwA6nO33L/e4jSj232j6OA9sp/xlteC/aFtPQj0b2aJonflRN9gQnVgC76z
	/0xQse5BA6Redzxijc4+GN3uzwTcWYKLkRjKkkgPyzSCYAdkF8eWBVjimf5f+UsH5XMS+rZE4B7
	Gp24WhpKuVy8+KnIM3Pk8WvBS7RQ2nD8nHXtQvjcQ8ntEuYkipHbcVCTOKqGt55MMXNDCRAwo7S
	YpW6jCu/XrALnhkCam448aoGAgk8u+f43iG7szU6gfM8uLKe7jWlJFMxGQADTEe+n7AdUw78IXY
	zQDy4tH2UkPdxNdLO9IYx4wUCMxQhmOIrMSJDUq0g=
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801528a91.58.1796334932846;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801501a91.58.1796334932335;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
Received: from [192.168.1.8] ([122.177.245.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeeec18sm2539a91.4.2026.12.03.13.55.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:55:31 -0800 (PST)
Message-ID: <7c9ef6d6-3014-4d9b-a676-01c58df291b0@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 03:25:25 +0530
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
 for USB GDSCs
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11e555 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=+ByU4qXqoMMfN2DNRaUv8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18noLn4LTzFGT4vU5qIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 6FAetya87bo_umbSXVFvwjCzZAp6N3aD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyAEeDM2m7Atk
 OlhXt1eB42hszOFQqWLalnsRAhEmq5mPVmTgqtunFEEtalmO8Y7ldYYgYRLEcuWSwZxdcQ4hPez
 mj4yLkgtlNEqpYKDxV9LVvowGZDaJt8=
X-Proofpoint-GUID: 6FAetya87bo_umbSXVFvwjCzZAp6N3aD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6E/7cD9B/Ff3
 Aueu+wyODOArziYJxHTNMLx0w+hO8bbaGYLBrGwDKb8uVxs0Y5sjTLaHsnJAwwwYHpnxHBGC3Zv
 oYPQokz4qnO2EeRf8aWzg08OtsPPFy/kPQ1D4T0GQmH1Z6y6An8gZqovr3l7ZvtDKLkZHNsnvlE
 j/dpa5FP9XoL7gqdexpfoTP/uMLjgmotKKxhDHgKWxX0ckKCqG4FzqtZXV6yB/fmz2hGeCK8rnE
 /NPtkr2dQHRXvZ9lXCLCwW+DksB50bAR3IUJzzqDg63udS/H6MRp5Lrl+vNFgfN9LaG1pG0NPm1
 +o0P8fFdlNd8PsiWbzgQum2hCNhIpDvH77FL8HDdOVHzp3e4YRASIkRbX9s4LoJO14/SUwvOqC0
 i5ivdMrhSgtpetmdOuU1NTHexPdQSZE9rJJN3PfMNtmHSI8fHNdwBEgVN4qMtOG3RP5IQcuUT0P
 w8sne1bICa7V+4+w8Wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087



On 12/4/2026 3:21 AM, Krishna Kurapati wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

My bad. The patch header is incorrect (its nord and not shikra). Please 
ignore this patch. I will send a v2.

Sorry for the noise on mail.

Regards,
Krishna,

> ---
> Following up on [1], this patch has only been compile tested.
> 
> [1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
> ---
>   drivers/clk/qcom/negcc-nord.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
> index 68ce4d6278ba..8f6a8cc8edc7 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_sec_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_sec_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> 
> ---
> base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
> change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
> prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> 
> Best regards,
> --
> Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

