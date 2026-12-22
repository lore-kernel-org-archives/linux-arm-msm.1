Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939160;
	b=TeIH5loODGfg8vxkZyWC8HN8JB6HfdtkW54s0eibBNKp53D/tD0uXTbXd0pCG3IyX+qt
	 DK1q+bxq7wQ+VEQVKOxXrgB69IOBzefWvUvR+MYzX/S1tKO/wwpWF/YBWqul8dqWlRmki
	 351kNkpMwr81bncUnD5Oe7ZpD+/1zYhYsKrLNCVJpJoRaPKkFM9hG3JydzqwiDxdyEGpX
	 4U6UZabiYPc8AYzK4iy7ucBZ9cljBLBdK5OC9+zgpJkTZJ51QiXN+CEl+DN7+WXSzwZDZ
	 YNO/X3EFVdGyYgPYO14E7HctC7xOfdYGFEFq09wO10nCQIqEUBNctvaRsnc+WCUAQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
	b=NUwFQDgpsym360mDOLmtQinB7lpFEH1YkidTQ6ebnsiw+CnB1ODOPFxO/HWi0Y4GWO9D
	 vO2ekEw26kx01z08kUZUWVBzmur+y2c3EoFJKpHY47nPoaZOOwd0ZLmzQapN0UmodlsVS
	 XdwUqQ7J+kh/5QbtzPFJIHHKX9BwKSVacC4ge+VyDAWI23ZTpebxyY1lyUIyZ3ajw9GcA
	 nskev8iv7AJiMwwfSRw4KI3SsH7OQZcPqWxucLMGjt1KKTRrgnZnEU17/8h1CWnfTQxXt
	 87ucB84EAShxVVhPEhOFCkAmE3cbT1b6NvHa+So8JVwZtZhVCwkP/xnzW2Jg1FsDdFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XPDFVw/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrxsCZAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5925E606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5925E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPDFVw/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrxsCZAs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMtM1077807
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=; b=XPDFVw/MdauYGy8Z
	UM0UVNvi4avAapDENhBZOh7Ay46fDECMJQl270qzeOApPzBym+Yc0xvtX2/hxjV1
	TiJ5Oll78qF5zs3+9rU8d1x5ZtvZxj8z6IbjhXAjUY/inWj55iVHWrjbx2UaZRNR
	84BH5MBXmEfNLJHLuGOpYTp38Ba1yLMtJKNXwR+zxibhKsnDetVyeyDHW8HGFqK8
	kcvAvZxd5xSWEfRGzsR4XiYUxYAWHa7zi4wVpO1xWsQp1BXW1tPrMD51u87WFW1N
	32Nawu8VZ31xtgQlAyYMXjMIjL0BvW/MCwAuL3lxwEXJfVKBH9txzcLnwPa4FSdF
	NZ9REw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub2yk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:32:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so608426a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939159; x=1798543959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
        b=HrxsCZAsN5PtuZd0xUh/wKog4MG9zg/Fav1T2DyvmuE3mYJGuhq6BRCn4EOdJksT+c
         iabyXMEVvVcWc/894wwGoYVCtcD5eCoczfBXCJT7pLQLRoNPeu11mpmFkGQzZep8sjZ3
         Do/ubv5DE5eQaJQXavtPKsxzhHbW6juDZFnw1An0wZ6DogRpSykBIZUDJLEoesf4JJDI
         WxRlXCAszVt9r/2pEf7JvxIVu/Qq+BcRyKmGewExiiawfF+eiX1gZmjFANK3xO+H0WVC
         yLGVQThgdIiJJ58GVzsQm2Rtusdhi8AMjXFtSmxAdoS01lGUwzcu6m+7ex5BGryOOstU
         0wUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939159; x=1798543959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
        b=Psy9oEZvE7l1mi12PIq3WYgeStOmabANxNn6UlK3ib/asQODQMzjZyGsZrPJQ1a9vr
         yeU6ntVU/IGLx+KM5wNh7eWyHxBEHS15BVILmQKpHsfQkSTKPxenYCdEbq8z2Y4yXlhq
         koZQyZr7+ggdlwmC10f3H5g070jlq5pySLuaTpP5q9wWOLP/rtTxEK61mOs4YOZDyVQT
         mPa/2/qDdmvq1s5EkGVf+Xsd6pmBnEbFJSlmsgkcpSJiBN9qOf3e2ghi52LXZVEuKDH5
         X78Dh7G7GBm4z2MKPb7DtEKbSPi6R2wbxNKZB7L0Bww5rI8/OxJ+nkAFEiOFfl9FwvIP
         zscw==
X-Gm-Message-State: AB4q+uFzm0Lra4VTRfjH0f/PSJd0mX7+qUv5DFuYT7i76uf8v0r4r3fR
	RN0/8jX1CDdk5cfsyG31l5IxRB103B0O6mjagZRnyLp14/hiJHqfJ8GvatJ27BQyN7kW8/EFfwZ
	WwosxjtfC0SupCjLZTMcSix7oMSWyg73ogg3h8sPQtKOs3A1OvxrOY3VwRrHjGr6kovps
X-Gm-Gg: AZFdTZcpPYBfyyfenHp77ePJY9K7FdRQOd2n85xjCn6NSPjIoIWypbB51gxLS7mHvaT
	O28zFaC2OkCuQW+iZUeN2jpM61Gv7UsL9XZpoydT8UpjU+1GkXhHeF7Idlc6vwigKoYRfQrEhYZ
	v4gpVaslVjhzL6ef/OOAOsvMC1jumKzSg647QT7KI1EUjfVionMtpZmsl3F6VVLnAHVaml4VUPQ
	J7UIbK26MQbpE57vFJnmBMDuLH3775BRO2mkyLg5SZ+b4E6ZRVHkmTfr0gokqK3L7qab1D1qmZ9
	hUkEOfqNI2nHZs/nNF+vICSx8Q89L57owiG0Ss449j3a2ytiTNlSjMOoPlX5oZMeW58sR4WPQnw
	+868lc2O3pbd1q6sirA0UhvTMPguph5vnsJZQvHG6UO8GFMflN/vNXDM7iI753nfWgljLAXRJec
	u9Rk0k9r5xpHi7pMI=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr1317440a91.51.1797939158755;
        Tue, 22 Dec 2026 03:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr1317426a91.51.1797939158285;
        Tue, 22 Dec 2026 03:32:38 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm378382a91.13.2026.12.22.03.32.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:32:37 -0800 (PST)
Message-ID: <dc293d5d-d207-44be-9011-2aac05e0a889@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 17:02:33 +0530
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
Subject: Re: [PATCH v4] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
 <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ca79Tzm_aLBylIBM6cAB-hEheL3-eFH9
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a5fd7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6HRt1J4Gfu1Z1apnpU0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX+gAE/33HPONf
 Op+/hQ0NWFS9qnMmu+/ZrRYWP3+OUJCWswhECrpVsI2E55ap/SVEFUtHeliQMrtWxMpmermPWYx
 1ydyemmcSQWDOQ8aoVV8t8RF08AYQjs=
X-Proofpoint-GUID: ca79Tzm_aLBylIBM6cAB-hEheL3-eFH9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfXxuWiBRB5SLbi
 F6BkFagvaJn9uzjXzTosLa6joWaU9ocfZMQnkfttfkFakZGup1dJ/U/FgNEIVlEbVeLYqsyxvIJ
 OzhRC/Xtr8Eg7BGMMQo7U74lXA2hqlVtVucegILMV80pRNUZ0XMRmNoTcObrQUN+ysKCP0TQYgV
 PTu8jJorEXitn/xgp9xx70LpjLWEpuQJYVzzuPILebo9ibkr29Fg3NNis84FZPxOKHvb8LYktyF
 P/2YfKyHgfCemqMzBKILvERg30S3I2mLdvwVEpLEckTOvmaRr1a+uhbsx3pHtCYHSludk/mDW/F
 BUDpPVUY68lbWxqwdaO9ji9wNv23vsw1wIUOW0mnW4GDBkKglmSRpJ7dRy6DGLRtTqOKTrMgWFo
 xU4zEesvayA1J2obDopq0ytsDDxb/nfzAxFaKzT1MUR9y9eKk6XSYYDPADUQDLqcjBxpQ3TFmwp
 kBE9I18HP3QvjrhDQjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220029



On 12/15/2026 2:38 PM, Konrad Dybcio wrote:
> On 12/10/26 1:45 PM, Anurag Pateriya wrote:
>> For relocatable Qualcomm firmware images, the loader places the image at
>> a runtime physical address that may differ from the ELF-linked base.
>> Coredump segments are registered using ELF-linked addresses, which the
>> coredump framework writes verbatim into the output ELF's p_paddr and
>> p_vaddr fields.
> 
> [...]
> 
> 
>> -	offset = da - adsp->mem_reloc;
>> +	offset = da - adsp->mem_phys;
> 
> Sashiko suggests we can now get rid of (dtb_)mem_reloc altogether
> 
> Konrad

correct. I will send the next version removing the unused fields i.e. 
dtb_mem_reloc and mem_reloc.

Thanks,
Anurag
