Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900702;
	b=F4TpdG+slvJkKHLG+wi2wGAfaOQ6LOMs1oy7WiZ50Solc8g6GRZd7E66aYoiZwyY/O1+
	 OK0z5AXlsHL123UZiCdeV7ystHquLUiZm8JryHu3ZdoaAZN2578+LB5ZMVNfhy46PJNup
	 vGFckFcaedBAEUiEJsa7K5oU0l+eFV4GwbMQk1xDAX93U/8lLXO3BP4AG1OSjoJpHqhW/
	 xAMFvcr2PvYAslwXaGczBC98OB8mcOt0MCHL6bKcJ0CPiLZ/i/ecL2m/9IblKpKKIROyd
	 J94EnzxaaJ1ek3hcFxUb7fDaESeKmbCevxn385ebDxj1EzIBgzawqr4XJNyZJ66eC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
	b=tE5PPsNjmJJkMe3Yh5ZL9Ijg0mKVjFyBj3MX4yc73FE2g1RLIsfMbMIWzn1Dafxy/NDE
	 QtwfPYBvIazpZzrNsDGvr5GNecXp0z6LfuTjv2hJ7jcnKeb9wGa9/Zp/QNcsMcgBrkn2g
	 NSPRq69X35vccfDempxbmqvn0QQmfqKN8GWlTfJ7CCoR1LyFUZEwlT4ovrHHLDeFNR/p1
	 xNqmbALqqlXOlz7DJoSj5n+qljeutZvDYdZUAEYtpu+fV3AAPq4Re04JYeAzDUqImi7Ds
	 TOmSnilg64SNA0+C6GmIpqZZYz3ddjfbSJI2rJWSs+R9KvufiNKtcQxwGJKH5C+FSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SCSmPr0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzUxCBl1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB9B606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SCSmPr0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzUxCBl1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6W44i3135467
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=; b=SCSmPr0OU8W4eJ7s
	eka7gEurZVkp9RPfeNb1a92V/xu78LF2khs5/I3LCkvpZsnIFE7pTI9IFV6UQh+2
	w9iATHYk1KARRLM4kZi1mUi4ceZrM/pWsyMlptzHTOx+zIBqgd1jSH1DZIRHgj/G
	XBKRW2WHIh/nFUa6op/OyvQZa+2MLgr1175a3d0/IKZ/VIvydVKeUBC7nhs6jPPY
	ffunL1A92kWndtYGR5jIzKQUyuMWUO7WMP/BLfzvPRv/B71UA6x36sD3kiuir24y
	DuSG3f4RPbVfF8AEnXJSt2lQg1iDiNUr9KATM5ApQgjnvkjh8EXmOKKXUHN/DM68
	p+ahEg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523txq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:00 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so2296162a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900700; x=1797505500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
        b=DzUxCBl1F9i2U2Se48Hpcr0+XJuN/iiBA2Jjehao83LaywscqKr7MCSQWXVF5V3pmk
         VM797h95wLWIlSkQORw/rQ0DkPzKLgxIbetztrx+7NVjLc8GL537ozjRBl7eW1huK/tt
         yDw+fFdzF4fX0cJUdy8BurmgoObVN8MSbFwBnqzJ8PqpQs2TIs1T+aC+NCdywOhDKrWC
         QUBUr5nKP+bBG0lGNdSAvaDH/tlLpmktQiUZfKBKjpl1tt42JPkhGTU6gKCJTVJgq69s
         yEgDsaIgnVvsogU3eHCW8QZxFmQkZuHYE6EGlf6ibvJ8WAM9GfncwLKvCsi1OBXJgU5l
         4A2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900700; x=1797505500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
        b=2VQGmHdZXiKLyc1+CrLjvLOor3tkm4aW3VS4thWat3zt/0MS30avAvlM7Xvg/EUSAA
         otRnbnDpaEqBU2NBEuJTUPuDYiR1Gcd8IBggWbjWzG7jKEHDaVTmtEh7HEdANbpob/Es
         IyMJFcOZhqRgnIgt7JmdurLyWvHt5xcmPcjMj+BYTAKrb5gIAUyd+cpIttQ0QXvXuGo9
         pBS5Ac/d+yyVK/9x5pZ29wvLT2J6B35iJE+47QiBPcvb8P3i//AVqR9UipPJMxS3WkU8
         fbUIC6tEWRFaPVRB/FTQC4pxmM9x1bFzovag9M9K/WGYLob9urqkt+is1e+1AkgPJJZ6
         iS8Q==
X-Gm-Message-State: AB4q+uHBRSHXPh38s4wDlc+u9U+yPrI2udqILzsVVULgI2V07ih6b5Dt
	OzbOHY9qlmcn11kHr/7YGdfV8V/pxKMTKepUhoXyKwMI813rFruK8Tr2/YM/Q6mkW7zlsTcr57l
	FkWErb5qUzDCC0DQaI6kYeU9F5CS6P6xD8nvDMKpF3j/gACqFhjxagT+rA8RlVZhC8y2n
X-Gm-Gg: AZFdTZcqzBz+qK+ODimZ/VMuo9qbqbDlYA0reCjjEEeELlWcelF6/EnT+3/xy5wjJBd
	Ay8zWh1rDCK9Z6Rqr7gSRHKpGADMHlVtdAiQqk6F0vZvCJ/2aQY2kZeMc+sdANHYsYQc5WvrfBm
	rSqIhQCmlPSgq7yykyZrsibVb2Mwx0pDZ7HPXpFhhTbq07u9xTe8JCZyEvNf9f8CfHYQ2sP4Y+5
	uzRpDbEbrQsMCQYqP/M4Fr3MHWvDjs360wpASLWyX/JkWWK6/NcyJZkZz3poQwiiOEJcROy7JjV
	5JwJ0ueqYGg0wuZNHbD9spocTRJaRr3fEvAX37kJCK8Qn33ZysBN01cMNGV7xjyAN5X+Fvvsmej
	ysHXJE9eLCYGxhbbkfcP3Pg+zDS6EolgAsWVut1KnbHOcY59gUWXjkJNAAS9G3xmTybjua+BxJh
	gioRbF
X-Received: by 2002:a17:90b:5748:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b86f3b7214mr5158592a91.39.1796900699617;
        Thu, 10 Dec 2026 03:04:59 -0800 (PST)
X-Received: by 2002:a17:90b:5748:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b86f3b7214mr5158566a91.39.1796900699167;
        Thu, 10 Dec 2026 03:04:59 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1852842a91.2.2026.12.10.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:04:58 -0800 (PST)
Message-ID: <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:34:54 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
 <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ms24gAMv9wJ11ewyFlknF6cACYwMd8Pu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXytsLW9gn3FzR
 KnnO9TtLfcJWrhHUU0/jREieEueDtKrAduHr3RzuqBC1SZ27so+dmzCvjTzcA4ggl/6m8Ap4XBS
 9lklnvbvAfvO0N1OioZodQg/SLd/rpW3hnvRzUUnGuu0wALJsCUQLhbh0aML7jGfoaTJQUDLx5Q
 x+B/U6RLxh5bKCWGG//Fk2VAu9PazURXZtL70ARvdex3dhjZ9J1/HRHhD9U/7TeOB0YNko04cVP
 JHsldIsuLBrivThgVOtlSp0cnCUBBjq9PSTYvVqbUApPJ6IMcTvftda7kMsfxqlQPuwKRHtK6nz
 aUHMvoKruDJIvOGYKWG1O4xccRWR0FTjrKlIfR+sDEnzOvf/uySoDa4ZqcBtnbWMlIJ8wkO31H5
 FgFo/EjHJiYmo+TVZ5BHFw/msAzGUluH04nHlmSVUrXvz8S2nE3sggY1/z1QLZR/SunkGsTj47T
 Ckgv4hj5Ze5pEABboKg==
X-Proofpoint-ORIG-GUID: ms24gAMv9wJ11ewyFlknF6cACYwMd8Pu
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a875c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UpfhAOlAg3WJzuFZFpgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX4Ru6CXdd+wF+
 xmlbt0AegpknLaRi/1SuZGwwYetH5Pg1jNLNkQzvm5TkT5nIO2MAZ1ABthZcIcxvaWU7TsvNXyJ
 dYNFqqQmk8+B+PkvpcWBq5SNEIpIQmE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043



On 12/10/2026 4:29 PM, Konrad Dybcio wrote:
> On 12/10/26 11:58 AM, Anurag Pateriya wrote:
>> For relocatable Qualcomm firmware images, the loader places the image at
>> a runtime physical address that may differ from the ELF-linked base.
>> Coredump segments are registered using ELF-linked addresses, which the
>> coredump framework writes verbatim into the output ELF's p_paddr and
>> p_vaddr fields.
>>
>> Debuggers rely on these fields to correlate segment data with symbols for
>> stack unwinding and variable inspection. With a relocated image the
>> coredump carries stale link-time addresses, making post-mortem analysis
>> produce wrong symbol lookups or fail entirely.
>>
>> Register each coredump segment at its actual runtime physical address.
>> Update da_to_va() in all affected drivers to match the new segment base.
>> Apply the same correction to the MSS driver, which open-codes the same
>> pattern independently.
>>
>> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - Fixed incorrect rebase of the earlier version.
> 
> The FROMLIST: prefix needs to go, too
> 
> Konrad

Thanks. I will send the same version with RESEND removing the FROMLIST.

Thanks,
Anurag

