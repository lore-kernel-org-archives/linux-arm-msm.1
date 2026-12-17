Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516147;
	b=G3/iPHnIp+2PfZWqYJa2Cxzw9CJi5rVzWkWglSJVXO/ZADOzZmijIvEpsbaQjFMyK7X+
	 01jORVd0S2HQGzIDMe1zhffKECx2s16FCNTvlFJJ/p0p9dvC66SEa9A22s0tzmwFlw6b5
	 J/sXpvs2d3mDNSFnWBDd9A4JBUdCnA0UdVfPqo1VcAOV6db3ECLjnNJ0CyTanp9i5ZXxl
	 ++pbmTb3YIN3UM4QjWyuh8GvELV4NPtCYDApSviAn9pfvBf3z1srqeHA6Rbv1tFzMhJ/S
	 zs9nNLNESGEO9KiSdHfhVJGQqlpOVt54bx0UfLAfZgv45rrNOp6x4lwUnPz7zC6qFCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
	b=SnQ2x48NZg421qA450NwwNcBjb0mf88BuiET3W0jCZP0Z7Br8XU2/7Z3m5iA8ZS0Zy7C
	 6i2VeAvDNdLm7f5fkxlz6fSSoE4HI6TuGWLHX0q+0vZflsQyTcM4YBlhrE4EaLseV8+z1
	 Qd1/aE8xyhtygOU1FTPZ5PPenbB2hnZO+mDDPOpohNWLfY8VRSooAKNUw0FMCkUwT6Fvw
	 aobrNnjPK9YWOhUBZjNoJDq3xNbtT0V8QyERVELmq7BuyPawAf/Cjo98/6Qv+LeSDM3if
	 gD69HzCxbUrD8FRonGrCtx3OdtCc8bkZIFA+Sm6mhBU2poO7YHaABjCKBXvlAJKlJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB9C606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB9C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQP5e3289103
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=; b=oLegI5sEBp/QgL34
	srCqhFwdcWF2U6LFHXlzckrEpLfqnhpfG7aKrvzrh7HSFCAel0w3pYVBSy49/seJ
	ifsXfvyLyYXi768lyLckf0iDFZBBDuy740Zv5/m01UIuL2uCApfQElaWCtUgFdQt
	3YGqTUukE8LqlTsUYHmibx5oMZSibZ9l4JCr+k0/c3SFBJPqDvUFqn4vWvBPEaOu
	X4lDyuTyRw3kO0n8F+lO9bTQV4KZtFCz19cDBNdKSeQvcvoh0987i+Os6qQwJ+f0
	NlnbxE7oULs+qizLUJb++WuGPAxkv4FBWk5Jy5sEEz8Q3Naun1xUuF2ULV1PUJkH
	b1nVEw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhhbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so636243a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516145; x=1798120945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=eLVxCk4FQgqBxPJZ4EADNyEL/Q0Am7ULJQjcrnpaRnqXkKnBd6td0D6IcMsNza4Nkn
         IlVbs8WdnNQelGCvQf9kvMIQPynHXcNF6YytNXiJXkcFJmXYz2yqVd/sMwEqhY8YYf54
         CwkH+lImokQ7wbySd2XeGpy/gyTGxLT3Oz75ofiAx8TD8/05AR14h+oucpzyrEDFaunk
         re5NBbBjPFGqMrAOji7F8dge5Xb80SBSiZHLZ5LTpA3mN4GGh4AiHFIG7rrq4d9NZ5rI
         me5Qdfb30AU6+F719cvQWTpH+arLWW5D/jTIEuzh+fHz7FVOkYigbY9KgGe/pHXx531X
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516145; x=1798120945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=rW3uvvTwbYVlGxUAhHhQJAKajwUv8DxNzVI6G3Vlx/1gwTCZ6fJbadRKZXVCWQynsm
         LWpUxloOJdl0eNV0LUFMUUhD5CNIPAvOpwUCZbVVoDtm+1SxT2kvM9V502tcSqBtkqv5
         RAEFZCoXBtfnMS+eSE8b+MCqgqkKIvvu49mKX5g/wVxSQ0gJ5b4/4Fb6GyJY85gH2t4g
         /Gr/wt+SNcTQMU5A1qSZsDyNkMqscrVKQHg1Jiyl+dvOUUXErgq7Hm/nUyDaD863sDwn
         jgbudOw/BinWOYaXaT6Q+7irVIHRfp3jCFga5TLxgHSYm6s+vqrfoMxh+5uflXqCpV3X
         77Tw==
X-Gm-Message-State: AB4q+uG7GmuaAcX5PSkW5NTGLypuLfuHuCplf04vL+1ZxG0ZrSAjGu8k
	iV6cGiwMLZLRuXtmcZrWVwS3WN2PerDNksUS/m7wjRVzu00K8ACEovUyJZWN5bKo9//QeT5S880
	yQR5dbqE2lfIaeMJy/03as40c+XdoXNEeeUMAhldwHawvXMqAnMdUKQT17yb76/NbmEOK
X-Gm-Gg: AZFdTZeMXbelvuLpN0Es+C3YvPwl3tUxz72kDl+rnEZB+eoln5bJzf57to9aQW7KytW
	SKXG7x8LKAUaGYYBPGFLRlgaizRtrMVBXa7GWbox2Vq8hXJv55aIVtNFOafK73xCHpLp6P3YIgb
	kLDNoxUmiTPk2Qz+nk/lHiHwPYEwYOLbxr8+vyFoCkkcmF8at2rOICAARl5GEfhy2XldoZy8HT8
	nY5Xk3B5ysAJZ2KmSA39u9u6l+RzL11CRYg0JCtgmCe0T9vqYonCb64atoOyrMR+NGAASy+9sWL
	Gin7p0OWOOpWf58rDYjAyCqh6Lp0gYdCdJF1d6kDouZ6ZMEa5A0dnhRIjBz0zuIA40ssHYfoj76
	liwzgts8kJdguL0lmPLZg9IFF/R/pTRUbiMw2j2sXh9tQzci/xKkB4PvQJ7ku6S5phsQKoU+/Hu
	vvwAaM25RNi4BKgRqL
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203223637.4.1797516144787;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203186637.4.1797516144312;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.31.121] ([152.57.111.100])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm962238a12.25.2026.12.17.06.02.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <ad7ba810-1993-4d85-8b1d-1124785cc943@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:32:16 +0530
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
 <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23eb71 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=gWsHx7cjBfqgOSqaTAx20g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=QIGa_nkvD0U5bojFYRkA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX7/YDG1ekxUDO
 n/6pZ+3Yg/V4SICXNRa2XGhjiT0yOTvi3xofD/SVrFhQKHAeHjTgDk6JkjwTKKIyxE1KQoU34K8
 tnFwAJg02d++n9GQZP2s/Wg1TqjFGL8=
X-Proofpoint-ORIG-GUID: XHybIBJtKa0kLDtUBAOllnLCGv98Fa1M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX3W6zSHQD3vNY
 GfLWQ3Lwihbm7GopGWGGLs0GpadHSmCVV7Om/etZ0AXHSN7Z47rImzDw81jKTpV0Kwhr57qRYEY
 gTAbBH11ch2iG+fQOM4Z4jUfudF4KFJ0ODdL4gQSxYqSlS95HFJ39qDi3juoLn+TluNH0HPvl/f
 wF/6ER5AAaFVtM3QK/q+7kSrvF/Vm1Tju6o1kpXWZI2Cq7VqS863gGk3NJ0rOdO4qs1ulJuSYyP
 u2+4wXfbDpgT46BynhG9X9P5a9SB/siEWyFkTaApZmZTYch++IdopZ3GjUOAcX/go2UstX99PTx
 jmQg5eLxNVWuv126NQgOZGedXfmqGUCFtd62num9j5MfsLG7op1XFptYW2mu9XJk9QK6G97jOCf
 mn4u860MwsIgXOyrMnUpaLxr3UBHxdpPct4gFjEoKtiIeQIRUjVj3GuvYVjYI07P57ezEVRnATc
 U4+MmNOGEs5imvuQ1Cg==
X-Proofpoint-GUID: XHybIBJtKa0kLDtUBAOllnLCGv98Fa1M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055



On 12/16/2026 9:15 PM, Konrad Dybcio wrote:
> On 12/7/26 11:35 AM, Anvesh Jain P wrote:
>> Add a helper that registers a GLink subdevice from a named child node,
>> while keeping the existing glink-edge lookup unchanged. This allows a
>> remoteproc to register an additional GLink edge alongside the default and
>> have both edges follow the normal subdevice lifecycle, including cleanup
>> on probe failure and removal.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
> 
> Sashiko has good feedback (the second comment)
> 
> https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com
> 
> Konrad

Thanks, Konrad. I will address this in v2.

-- 
Best Regards,
Anvesh

