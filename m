Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213682;
	b=0anqFWGLiw/rfNlX0zvHSVg2sKPBijiuOsV8q/9RzV87bp2XjmwuKX774Lz6uLtLAJrL
	 fKgOpM0SI46LgfsfKc0rvTFcw5EVbaoS1s14964TytHDwixzl+4ITB7no4c53hlJMKIq7
	 TOAYbgYxVQzRnvhdvc9SOtOWFwWjWd4o77G9tEHWUQYggKzbFb9q885aP7jcTouN0yw2j
	 v6taqkf8u0idY38Q3I1bfbiS89V4WNDMRb0PWvAgj0Q9+RaqkC9jqYgPylLcQFWrsGRBv
	 +x9tRCj8Pi/6AZe5iMtxV4bNw0UkaDUa0L5PZC2EQCijdhHkp8q1rHMuPnfREhxQvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IiioCnSHAw2y5JRvavaviOXE2rjsB6ridpWoa6y0oPQ=;
	b=SNt8FiW6bm5C33c76XGRoUMGEnmYlrijITtPEYWHGcrBts/JHEwN4gyhDnsgvZ6RQdpm
	 8Kn25fVT41CrmWP12kC82OPvB5jqueFVBST4FR5XQvhQE7QRCoEd8Dmd6Xwxbvai6y9vQ
	 MdvuTN3rIHldXOEep6Zmt8WoYfNe6GuT4A/rPr6RClc42TfcKoOKxlyQybZd/69OdGJ/h
	 ZxBhkBMEglQrFHb8LCVedLAXi+MN7ipOCsYUevaFSD6nc2BxP+ZxLnj7xsunmsq3vFcrx
	 G/6XfCLt2MzUaa2plT4LCjzBFU6wIOLZJtdTMTUPF/qs7V/PIHyVvpJcG5Bp9I8+27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yr52kV2A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvz3OL6s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5907606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5907606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yr52kV2A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvz3OL6s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BxjC82201528
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:14:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IiioCnSHAw2y5JRvavaviOXE2rjsB6ridpWoa6y0oPQ=; b=Yr52kV2AEkvSnxhd
	146l6OjHQun9erFU5F2sbbCIJThQr9wqguecBG/2izKvSkbj+QWXk8Kc/MFkhTq+
	ShyZlTLE42oxxoBdfwXlS45i2wQ/lMLgLBXGhb8M/gjPH55gCOaJS9h71rH0peCf
	1UGOCgVBrU2GjlPS12DOVLW04DXSTRj1u5LGdXtSXxgRSdXJuZcW2qEzgyg5T+zY
	UJYI7P3xHs6R5LD6fZbRcp8QJWyPbJI/Igszr43TPVlzLpI9MlJ/wPbUZ79YRZ4r
	3VBVwRhbt7D0vacMC65tzfMa0SaJrKjrAVBWX0F6G6QwIcvR+94UE8dZQgb2ixj2
	Jk6qMw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jrg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:14:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso11529685a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213679; x=1796818479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IiioCnSHAw2y5JRvavaviOXE2rjsB6ridpWoa6y0oPQ=;
        b=Mvz3OL6sVA7NQAAbR/DtDnzEANfnjTzxwpEnxuvqld587XaGFs5ktDlRdz8NO59uzc
         tGI+Mu/HoZdB0B6qMYsuatGkAJiMtWjz6/dZEYZaIaGw/wtI8AGk7ql8WCHJj5g0JjqN
         XdyeNLX3/J+v9/tm9TtqkERxuPXQytIvDJkE8ZEsIy+gw0+xwqj8rHlYUAUkmjM54HyM
         iE1gREFYJqRzakkZh3+agyo4er7wDdydYLU+iSgb5CDCI0vrFnn9iE3TfTdoz10gClki
         n17wTtRWwh8YLzrxTb+v2aM5aVrRhLqHNV0jpQxAUOL/ejpl8VyS9n0LSUtX83jGkGZN
         1IYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213679; x=1796818479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IiioCnSHAw2y5JRvavaviOXE2rjsB6ridpWoa6y0oPQ=;
        b=yWjr0BfER0uHqyAAOrGBp202BwpA7OO1uOXZCDypoXnqK1rVlXNpwJjYQfu4/ZMLMs
         m/uZ5FH6WZ1v2pHvZiMkbywGNmIoNbo2/pyU2P58D3NcCfwJ81HFZZi/nBTAo0fT28jy
         AOoNn+H4O44ZSj3lDjGSX871wsEy9PBYX+htsq4NWm0aGcd5GGq2PSGIc6E+kbRo4/BF
         zZrb7G6vwJhVFw1fgAzorurKXtXCFVtrGY6t46sHTQF75Y+5W+aPSQChcFOYw2m3YJ9Z
         nFOaxgcA1M4WxBNzAxORiKZ3p/ZaoXDVnmHvP4WIRHupOQgYQjrrvltBp8ixVr7lxaTq
         dhbQ==
X-Forwarded-Encrypted: i=1; AL+hErEB0HVkgWIR7ROcE+JnpeE62mIZ8l2t+QbB0omMl6sZ7zppQd257Gpc16pD/XquLtjonLBXr6FW+sz8EF4v@vger.kernel.org
X-Gm-Message-State: APuU4Z8lCDmpxfsorx5MnCCbzsUwCauznumZf/pxqiCIf0poZdMsEWOL
	4AfGyN+ryUwN6QioECb2/PbBIHcFdElu0Ji+wj2XbJtBz4nxG7+zu5NftoqfnAsl3XVASSdCBc0
	04UaOrxkV5ileeBCG0sgBKiXSwCk1q6+Z3KyjxNU3B7difyEuq0zpgzovMVZskCy3jLAY
X-Gm-Gg: AZFdTZcQe4vZBy5mlz1ZdNizaHxoGaW8wIldjOSxgxLcTNuOPNvNAb1pB5dNxNCYD7Q
	CWahyCjouHThQs8QLapgBsupUMc0fzId/HJBR6AQOlJsG+K0uONjjc2MaXtE50vz5wj+0CsEPb9
	6+EEhXZYnt3Ietg6ZToN8K0nZqs9f9A+GF55aMvDdJP5O1srKPCVkEfRH9h1QfxKXaeTUPOsT9v
	Pid0sKHKmg43tYUqKMSftt+KthswVFF8zkYzkHmHdfJvWoSleDbag8DeIkhY1Uocxxeu5Uwb4/q
	pRZf6XynyPF4y6iLSx4p1v7shRExlfatIiOp3cZUXTVm00ixzItN+hCESYCyEzOBAfdXwJmKvci
	4HQhsGu5R4sVWdY/IS5tCIQxDtsG9CGoC9h727e0sAQAoTklquwAOpJnE0z/fnnWeqw8rkSnmoc
	O6Zd8=
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr39101353a91.19.1796213679563;
        Wed, 02 Dec 2026 04:14:39 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr39101325a91.19.1796213679102;
        Wed, 02 Dec 2026 04:14:39 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm49707150a91.0.2026.12.02.04.14.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:14:38 -0800 (PST)
Message-ID: <b6e70073-4124-4da8-b85d-a08e136916ff@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:44:34 +0530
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
 <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b100bb0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=MqYs4V06TrQKU2qfM3kA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: gH6F3CDcvXgISjfCfr6rrJpNRPgCtXJ0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXxnZNrMvc8LAt
 H882V90hm/ijE0qlsamWvc/x5hpsUcEd9wIiN68gTeR3VUyY4S1Ext00VSpZRV0hV3zqmGygH0G
 ckm8T91MSLeCGO3uehxdv2SlRLc8xvU=
X-Proofpoint-ORIG-GUID: gH6F3CDcvXgISjfCfr6rrJpNRPgCtXJ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX1F8Jd6ohsYTS
 1bEGZkYVQxT9Gy1H8uvSWGc12eZul5sPKKBTIlDbe6z1foi8n5F91yBgfIScvOkXLifucSeE2xG
 NKuu6ZYcxx8+Obxti5SdUN9TVG66K0KQ48ZHlJAbSaoJ0Yz9fI0PaocAl4KwcfL4nW31qWrTDrI
 zKWMXzdp8WPPN/MCrk2EtzXO8yzKicKES26q6e/a9xvfWgV2yKZIvn4qcTlX70QPtMJa78sLjiP
 8ksZRMxljM6lWwFr9SpLzqvaMtH+Z69jI8kEKO79tlCavdLsrAEqLHB/Cy4yg7t1Z4ZO0heoapJ
 jq/Z1cQFKco2t1LzUE51dXpGVb9rYhdrVzYylRZUFO8sjyIL6i5yzNRZGVPz3BwN8PCCkH9eqC7
 +d32CpEfvLDEgX2lNXo4Vf9OC6iwyfKorCOIjt5KJ2Z6VoqZ5sidcaxtZLlEuJ9lruEyj39pr+K
 qMWzFNtVa/QV+P9yoQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 02-12-2026 14:40, Konrad Dybcio wrote:
> On 12/1/26 11:33 PM, Kuldeep Singh wrote:
>> Define an interface to basically map TZ diag ocimem physical address as
>> per soc family and ioremap further to map region for userspace access.
>> The ocimem address is roughly same over targets(few possible values
>> only) and hence, maintaining machine compatible list and size for target
>> family.
>>
>> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
>> +	{
>> +		.compatibles = qcom_secure_log_c125720,
>> +		.imem_phys = 0x0c125720,
> 
> We already define IMEM in the dt - just grab a reference to a subnode
> of it (or better, bind the driver to it)

Ahh, I see base imem addr is mentioned and need to add subnode for
tz-diag base ptr for all targets. I can understand what's needed here.
Let me update. Thanks!!

Btw, can you please take a look at overall design mentioned in cover letter?
I'll incorporate this piece.

-- 
Regards
Kuldeep

