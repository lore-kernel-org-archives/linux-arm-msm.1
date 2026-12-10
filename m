Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901242;
	b=wJqYmQ1kSz7QLqxKfDmTS64+sTXxaAgxyZAOesfCoEUnFPeIjdrbcIgqASTQBUcltLxu
	 OcVjOjdOoVhx4CELCN3aPo5IFMS1VVLzL7yvqeH5FiS2oRgkcCsmG61ohqh4mQojkJVv5
	 0bGFMHfgIWkV5WyoYk8dmSH7jp7OFZOk2uNtSYXiYTBIo6p+nYrMO4iVNfjLAjwO03BbP
	 NinI24T9537HzqDSO8meNXuqGheuO0sz8Mpzbrv7F/Wb1LSW4zXp3CinqPans8dmWBKqa
	 gTHcVs+eD260U9R7UO9Libp131pnstdk45e8rN6qhMbzQfsJDvWogWxEldcIUSHf8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
	b=ZGf40/AWCkBs0ihbx3vBz367bG92dneOx8WFFTB1be0xZzqEWUR2gA3hF/DDE7kMZcRD
	 ZSUyRQZkehCYA2tfnI7ZKv2YYqw6ADW1vPcDLeK3iIuHpGqTXQp+ynPDFRYrjTTRyPtgg
	 vTAOLjVgfwEsK/vH3V9o9zzNUmZ+Z7GKgU2At6hjkdgBPpxxGH2na/in5LoDj598RGTd/
	 3ebpfw71SeYvdSheNEnubT2+FXG3yDFLjlfaPBwVy5wMJjBiEZNq/jNN73yer44Blb0ax
	 slwD0NCDrRivsYy/bVrRd7C37oMyFH2gDd2eZN0p5jZTPk1XPnA5ACstbOu460p/jXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLnlCRqc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KX/8hFy9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C080606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C080606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLnlCRqc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KX/8hFy9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9aM3178419
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:14:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=; b=ZLnlCRqcr6vG0mz4
	WuBOygdMphD/RZKaqhUp/7xESepiorYwf1V/MH/4zxkpriFa17tYiYsPuJc+Vax/
	PSM+IoMoN8bnQcZ5kKj4obEMmI/wbdBYmr9vn+hYc3yWhiAeG/jN52tFWE8ExZtc
	vJ8XVFq4YQZPxBRY2NTWssTo2xQb3ihiPcooDnD8WcnndsIs5IchlUY50hBLj0kG
	IAKRDojp/yi9zrcabQEnHHeBPQsdpDFXVaqMP1xSeJD+dKNYwgjhNMqIIXWY9+nG
	70eURttE08kP5fmBFLrSNILGrqFWizgoBRhfRekROcYfpC0RWskzzbj1wrq2HfdI
	OPjcfw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8guj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:14:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so3974421cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901239; x=1797506039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
        b=KX/8hFy9Xe/YqYOwoUd70R5feR0y/TkBJDVF+sJK8RbXQZXRCErBeJ93+mvy3DK+QJ
         /DVlG+lbDtW5oD16cv3xI4cERMW7Fw6dT1mHnOd2BE6bE+Ov77FpiQaBDXnRimilu2r0
         gVcL0xABLq5JxjXIX+KvH2Os6kJOb5qcWN27qfwININpjl0Y3iK5jtbdieWOpFf4KHGn
         YB6h+OyMD8RHopLZDB4MOCt7klTcEjI8uBTw1nmqHiOIurfCIp4B564RAYxEP8nlhZuP
         o7eO0kpt7GpzRIO9igTYxONO0RMoaUnePeCxeLmV2I5rXFSteiPW94/sf/ut9UjoMa6c
         En6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901239; x=1797506039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
        b=EtpsEWlRjJrPWSGovWL9TYIwJaBFZHJVYcKTeXWYfpuzKwITSjLk1Mt5NitTXTU2FK
         0ytyD2lwChiEwTqJiyhMUPYzBXlKro+q5heozbzL01G8SaMBYF9W29Fxt+mVlSqKx3QT
         flf7uo1lEyBYWETQwD/Q2DfjFjdSiLkgPJbcmchV8E5Hw1pBaeOT3LgjPYC8VNiSOV8m
         fqWidYGmWwOIPDaRuIFFxFBOMnekOXyjJn4E6tHBpS/YQSwFGdVQUkE93e56tBO9J0Sa
         p7MJAdzToxll5570AO5RHgAaYu0DJVHwS+nH8jsW+fLX0xIoFBWT1q8dPmC/++OoxZxc
         2qXw==
X-Gm-Message-State: APuU4Z++Djm0Mu2l7LMSzJvdzSkhdG9tqrp418OAlu1yENtRTfHW1WK/
	yRmKBHWLNfKzGjTRlBIkCeL0Qb9ycLbzw4Rh1P2kNQKfumfyiJb6CwDEcWctin+JfGKBvqyiRx0
	RjJ4boCjdwER6FFgI4wUEaLPu+IHozjNLUwNH7xXx1DJm866Jxntop0xbsfianMNkJoNh
X-Gm-Gg: AZFdTZc0aSnN+HFUCGZZBYKYkF5coIDiybodqeiwy9/GMkNzswolSDt5WTWYMgVe2A0
	wSQ2nhZoM0JHapVWs2MjYabv4I2egzqdPdIuML25L+mErcyQimEIFa3QAP4J69CYlWHip52RPXz
	fAKfwOW+XKyztoWUY+dINaOSw3D6yUefqI88lh5RX2WyGSq6zh4+oxolXID6WJd+sHldOCiJCm6
	LIoF4fZdrgVjMfrC7joVdxXHB94a2dO7mbQGb0R9cGe2BziP97W9hQ/SimCOf/DRbqDYgfIxfvR
	/YKyO+mQq6FiebfmijnODiuLMtqioj2e4gNjtwDb5XWDJSG4moXc+m+MpvtCxccmI2yyXSMXXW0
	/L46unNJEzICq0a/58Ftmv4iGzTyBvHTUPpRsCozM7roB4N0mibfUJF81udVP58R5BQjmaiw=
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr652460685a.2.1796901239469;
        Thu, 10 Dec 2026 03:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr652456885a.2.1796901238902;
        Thu, 10 Dec 2026 03:13:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66675a7dsm1654404a12.34.2026.12.10.03.13.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:13:57 -0800 (PST)
Message-ID: <85f45c2a-28b9-40b8-b3b1-909eba901329@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:13:54 +0100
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
Subject: Re: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
 <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
 <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8978 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=cNlE_ZmZKWmDex90s8gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: ipfjdncEIHixAgAO9VHvUI88iWQTmW21
X-Proofpoint-ORIG-GUID: ipfjdncEIHixAgAO9VHvUI88iWQTmW21
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX5UcOrwQAoy87
 DqJi6OmnEynOQUYaNvsVbbpHy+knVD073WuLIN4QLPMBOFVKtepSOf3MHzCjIX1Rnh6F/mnVK6l
 XyFlTlrA4p9z7zcGXHlvoLuIIPi6O1jKdGSmxH2FJfNAwQFbd/UMdRgtPwoNfoTTPBi334yJKQB
 2oJN02O1brLLA4+EZtFqvhzKu05o3Nr/m6Cuz4qVIEUzH+DGzUkvc5oFw0sXAhIMWibjX/uYkmN
 sv+lu+XXjlv/0tfTO5Xo6LsUPX1i0ZFAHKJeJEUTDCZ3q2CZnKs2kowvRK9xstOCgsGnwPP39GX
 BdkanZcZp+dJVDb1ahPSHq5ptyE+DkL8aP6jfPJFYKvNOsM7MAlSfu93ImvV1Y7B6iuPTTQobTg
 +xxpZoViLgCizmVovOCqkXbn+taNj1b/rN2lSukmb4ashGyZjWS+T6yYqPWsE3tQj9IMW3vn9nV
 c6yHANM9CuaVJ7TO1sA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX81MHe3OTEuXk
 HjQ27dSCui6z09urPiEIUjpKOqLmRBLbq4HLRfJ9MeVdbktDk6sIw8W/gOxCEWQQhXlADbkJvUM
 V0CNOtSsbSbZ2MjoddziGjtyyP0x76Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 12/10/26 12:04 PM, Anurag Pateriya wrote:
> 
> 
> On 12/10/2026 4:29 PM, Konrad Dybcio wrote:
>> On 12/10/26 11:58 AM, Anurag Pateriya wrote:
>>> For relocatable Qualcomm firmware images, the loader places the image at
>>> a runtime physical address that may differ from the ELF-linked base.
>>> Coredump segments are registered using ELF-linked addresses, which the
>>> coredump framework writes verbatim into the output ELF's p_paddr and
>>> p_vaddr fields.
>>>
>>> Debuggers rely on these fields to correlate segment data with symbols for
>>> stack unwinding and variable inspection. With a relocated image the
>>> coredump carries stale link-time addresses, making post-mortem analysis
>>> produce wrong symbol lookups or fail entirely.
>>>
>>> Register each coredump segment at its actual runtime physical address.
>>> Update da_to_va() in all affected drivers to match the new segment base.
>>> Apply the same correction to the MSS driver, which open-codes the same
>>> pattern independently.
>>>
>>> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
>>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>>> ---
>>> Changes in v3:
>>> - Fixed incorrect rebase of the earlier version.
>>
>> The FROMLIST: prefix needs to go, too
>>
>> Konrad
> 
> Thanks. I will send the same version with RESEND removing the FROMLIST.

Please wait for Sashiko to finish reviewing and address any comments
if they come up.

https://sashiko.dev/#/patchset/20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8%40oss.qualcomm.com

Konrad
