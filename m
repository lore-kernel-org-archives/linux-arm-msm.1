Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706919;
	b=lIWOfjo+OTorlwz/lKXdbxexRa8gnRii4XKr7BSKG9yHq1O+63b8892BsGxvzZ0H8YLu
	 9XaMjrwW4HqkrEqC4grsaoukXYBEzUlP1PuuPLNu5kNLJl7R9pM1urLl7U1RA4mMWarWs
	 oMV2SofERbGC35kfXz9L5PpryGhpFyxPxBDbyBQeHSPd1KGqcaF1ShKvp5bJTpXNi4zoR
	 GnBbVsGIM+I55FMbJJOmeoNKVD56woFxAwyY9NhtSNzHzd6Og6XD42vPo08KaO4I1pPFy
	 owSOttiKSBZcr4ioWXmdnn9cNApdqFRsKvxYimZGE7eSw/XehAnV9iG51u/aUye6TSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
	b=nhtEFMRPOEJxjevRZClsutRQIhx1h9eO2ioKuDy4fpfGTMJD5f57VgRxkgGBG5YQSH+y
	 Wpl9cj/x6hIPjQ/+JCSBYUn6MZvTuvmhufQuQW4lQoNOzoIBytMp+8So5f+/26zCwAZBJ
	 qKlYmZlqHaGLFvki7Xhg1AX8mRp18BI4fyeammhzUhhi+vp2V2xFPnQR5VmRUh2CuGO6P
	 z3RD0R9LW9jKw5/XzGL74HxYrA5tXEpACItq6C7wxWyYMRV0hDqSIA1uisHITRlaRx3KF
	 NxA0E1WzceAJRw/miy0BZlACBAue4sRs4fHdH1xfh9vmmQdBhr9wM0yBKS6tmjrjYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B95606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 05:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJem1775830
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 05:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=; b=pO8d7jSRHAqaQ6ij
	uKtavI+IEC1CbsOD3ccvqDFUaWgOPt8JKm9nt6J5ivxrWp//KlrNVGZj2UST5mvp
	HVQfNM+tPIkMXJz+cHL7h77ctNL+An8dphoDvO2iAV1Dn1VvpCdA2jVgtzXTRl5j
	wwqWweIGASjIv40vjh+/k5TdeKjlPxefMiD9snTDbcw9y9bYtPo5rZRPfOZZCWAV
	aXFCr1CXXHJYQJpY0OZyA5Zj3lSSerYjYaTjjgZm9dM+zGuiY6PDld0rikFsbtCJ
	vVI6rHKiZvrQcaMkWLBwmkGZfKLL9Q3Aep7yb5vxs1L0nPXgPc69eA/gtbwdMQUW
	MXoy+g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm9hq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:15:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso4490666a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 21:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706918; x=1797311718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=gnfOGBDnu6VGIJZN+qPMsCA+OTfkd245gYxv7+p2QXxQdvhph8av7OxHtn/VBOoRVc
         H1XgBGn7ydyBMz0RTBp3ql3TsAUiVSC75yJCPS01BIyVtWUGaaqhHRduLLkxG1/qqQTm
         xiZvd1L6JZfn18Cyq5qVsnB0HkRvEn5JgpYa/A79aSV+DcXlpCTAtLhIkrbzAvpXv//B
         5E+L/t+W7nX8S5am0kyMRyKFjFnasJ38/x1EzBWVqb4GmRQBjFw4jMHizvtsSem1KxfO
         +kQG3wAUaDAbkBH0WdzDpprWNmkRgmEMKOzJTiIh0fCMd2aAYy5hRJmX8b0CGWUG8MCf
         +hZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706918; x=1797311718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=RcGJZJBjU/5YtaKi/TMcP/qo9ZtUOi/OUBJMzr8hmavN2QzitGb+Zs7Yv9YPpn1mPQ
         hqkvdSShWc0vhU83kHrte20ZH4CAodkYtLoEMPYyZ0BD6XbagoEOLaiOSGc+fPw0aTto
         aHOiC2R3Ns7ZJWyTQpkgJ6gFWlQlwZChLWAqhzNjf9IhJZI0mu1tKkHSBCr2T9ylpUul
         HUx6aexwW19TUXwctu3iS1lSs9I7hkc3MQvlnDFbejhGZ1V8/Ef5rs9pFK1GpdZ138GV
         DrW3XV7FAszrzalHfn7Rgnd01nEAOcDrFt2hw9ntCCr1Cxx8fP2BhPTH7QJvb75BS/L0
         XE7g==
X-Gm-Message-State: AB4q+uF7F9DsUGzP/UtyxPnfN3ODxr1Cn9V40leLpKWKuE6vsLnLtl04
	keBQuS86avypZCvT8xK2zjc05YRYmi9I8ELAl3NZ+2zUewnKmHUoY9l0JVUr2z+Zti+oax0poTg
	Z17UVROrRk+HyM7QN1RHu9moZSGuGWo+oQD+TlL+F/Y4hmqlt8jDKBf8Ou0VGiVzZqm4F
X-Gm-Gg: AZFdTZf/sTeecoQCwy362B56rCQ592YxgW1ZdRSb8y+p7LAgGMRa9Hpv2Dlp1xjsYpd
	h057pGzB5nEHqt506jCINVYAdva0+I+GPAY7phpF6/l99lJlyDR/qxKgdFl9pa2vUx2Kh4wcJF6
	TbFkXNG4D5j3ASraElOJ1NbmPph9CJ90UX5FPUC3UuZOJzBN2brgFUfrjfSPDLZXhTyBGfmwSpU
	9rehUNGCI5TpUNCxbpiS0OjzEBAC7/Q5b/lIaQ1SuzRjduHAyGEcNwZvIYptmo+ARe8WiGW2CWv
	3uUPLKzuU/4DAqema2RGUwtRKLczjkcUkre5oizcPHpaqhZr49g9ErCO3zOX+sJczdD8J+bD91i
	jtp8KWHvsrJvUbtnmF3iQjMz0ih8C8y4PQToQWNloJZb5VI4ceZ6AxoPqxTTAOftJDfrhsmYLjn
	ln/G1hLQ==
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061683a91.1.1796706917634;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061665a91.1.1796706917168;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
Received: from [172.20.12.82] ([12.228.221.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm2163655a91.11.2026.12.07.21.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:15:16 -0800 (PST)
Message-ID: <442a3e1f-b651-469c-b6b0-a57fc71249cf@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:15:08 -0800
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
Subject: Re: [PATCH v1 0/2] Add initial Maili SoC support
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
References: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b179266 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=5lcXmBE+XRzl3x2Tzj9zCA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=N1ZEImUcKIJEgNbPYRYA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX2cP6nhwiZmv7
 RKeod7Ra8r24XGIeWlUPCrYvIlEj1LwoxkK6Bzjq1cm15f70oQWuDpOBLq+RsPFDHqNj5isHjtb
 vKOpv/4M3yzURJKhjMQeJtjexobgG9g=
X-Proofpoint-GUID: uiwRXjjDzqoa0ipHpf-c7Rk5hNX7sDNE
X-Proofpoint-ORIG-GUID: uiwRXjjDzqoa0ipHpf-c7Rk5hNX7sDNE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX3r9zldJIpayd
 uxZRpPo2fjRhSdRe/vnJbf8Qih9u/MIh0nbf/R+E2y1IQf8JgZ2gFIfi2/CTGjYRKs31kUZwtDC
 gd1RtSm1bQzSvt29B3w+D4SU5JSde5wbXARZjBxRScsxJv5zf0zTuWFsjfHxhiuTkqjuxjzyrks
 yHHRnUea0T955tVUVQxm8EDaelTMljig9SZdQoLMDUS8Jf6kEegOhDMpRZCGOSY8KumXanY0iab
 pFA9dvXcfRerEOU6rr56Lv87tSx4oqAqdxAo0tUDSulXofqaPyK791ttUtJbjCqZezXfjl/ips5
 lNlCvcgqYUuxQw6MqcLCSAmCaiwVaJjy/Rl8ztX6PN+NwSTrg/VODVY2SxY8sEF+2f5V6H8n9Of
 CuJvqxWfiwfAJlHwkg+oU599rtZ/SXazzrY/rt+KnrZF/k1FQD2kNeouxSnx2jcmo8UOZfzKlC1
 aklgg34pHSC0KNtMi+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020


On 8/19/2026 11:12 AM, Prasad Kumpatla wrote:
> This series introduces the Maili SoC compatible string in the DT
> bindings and adds the corresponding pd-mapper support required for the
> platform.
>
> Prasad Kumpatla (1):
>    soc: qcom: pd-mapper: Add support for Maili SoC
>
> Yijie Yang (1):
>    dt-bindings: arm: qcom: Add Maili SoC compatible


Hi,

The dependent Maili DT bindings have now been merged, and this series applies cleanly on top of linux-next.
Could you please consider picking up this series, or let me know if a resend is needed?

Thanks,
Prasad

>
>   Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
>   drivers/soc/qcom/qcom_pd_mapper.c               | 1 +
>   2 files changed, 4 insertions(+)
>
