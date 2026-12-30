Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620007;
	b=bC83CgQ0xb4m73Rf9B13FDHxMWva85RYe5makf0ZbTWKad5tc755xtJt1B249MoG4CYQ
	 Ewwp/OFKkOE8i0GThwj/ZDJTXxmX/IfiBUv31oPWCNlCii5xFeof9PPD2b6fKuLBUkXUS
	 PKjbJPA4QVVC/jqhDqN5flZ+COzcDKb0tKWJnDCHVb3lABSbSOMKSWRTxbZGp6nrqHjTe
	 O9xxp42iVjeZxJjmhuPk52q0ICieM6XLb/eRvgLrLJkVA3bp0IOVZsDlSZFj8CDlqLyeD
	 V0PSFtd+cdxAsmhv2r1iVdXXxMNVgiswQa9QyordzkmBW0lh8FYl3Nwps/whLvShtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
	b=Z8CzHdw/zipuBqHnPrXYOyk71HhOvOJPmNxSRWpHEOOn1GZCWBW7hqZc5q7uFchVxouM
	 1K1aOPl9oD2rp6Kbg5MguGLCFZ1zKGomOv/c4KS1EUoRSZUJp9MPbYbF2PT3753vCZ1KV
	 XST4RGPMVX4iBUnPnB795KkJtEMqnd/yN2YnvLM9UZHy6CfxIKzhzJmB5U3j1AFsTPY4d
	 3V1T5ZYinwpP0DQLpkSoqfaR019zj5TAP1yopm8xI9Dhzv9AQFc1/MK3mKAmJdZ7yDI5V
	 a8DXPxiJtYXeMS5ai6kiFPZnU7dtKvJYQiB2uiS6PXPd+TrGRzdunyG4xcSiHbNQ4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IuLMT/vP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CA8606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CA8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuLMT/vP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ZxLt973992
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=; b=IuLMT/vPaOQBBYys
	TJvRfAz9ocwxWUMNr5dnYaXIq5oTfDhXMwUEYF4sJyoPowyP/QsgkANMp9niRUKn
	JfvPtR7fDg1jl4reUwUVu9vMP1HuH8AYqL6aoNmKz3HYU68bUtpL2j8bE8xuP6HM
	vdHV4qZSXp/GqiuzsfqkOQUQelFEgK/XSwSAoghghNPaMjp3ndBgawVbTVorPqu+
	ruSNljMMf9hifgopOOgZ1o8iwJhXm4hxNkxRtKRmxSWpufqvOagAVoKOhEHEyr0A
	uUtiQ247erSI47aWCg08VN5Lsr0Acpd9euSp3zkcAwwCCYqxmj0TPDB0g/NWVXGs
	OU0Xfw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrp8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:40:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7354468a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798620005; x=1799224805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=N5CovrhdURudIdggtMmTwf3etyURTDGXm5QpILefn6rAp/Y7QkMcxx1+s/MLaPH2OB
         QlVeFP/xke7zrrSIWlMElDdgdpNh2icnUZa3bX4KezCRLEjx3TJ1LQcJ+hSj5qUpZVK2
         wP7GZ0zqPXArXBY4tt5huKEJuiOEx+5EpTIM1pjd/h7tnZMWHedbnuh+XWvnaVtEWL+x
         zN3t3Xa+HxTZ/cKsjm7btUB8WIYy6f+hA4HdYFlEVt2mSj96uHn1FRjvYHpyrC8shr4C
         WRalgp12K7XNsmlew9eZep/Ca3LKPZziF6mV4UooyV6iA/58VTjfujNkCzjfhjeo0aIZ
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620005; x=1799224805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=uXGXl8AbBccUNO/0skyp+13lvG/ErlhPO0E/3BmqrRl31iMNWuvSiyTaPUV1LygieZ
         8diPtwLT004t5+1ujk0bhituHDnTuO0A073orPd0X8jwWLpAliW3q76aC/nBTD7e0xsl
         ews3vzfGUh58TmnUqhWb2ItoGlCzpJfAwU5MwdT3e7s4LJ5BKIi5E0HEs6T111gElRDr
         AL9t80yxb7Y8bppNOKgHR068RrypH3asd7mSpuB54g9ssY+yQdbXHdQdtmJiUs4fG6gG
         ZXTJFzJGJUQLv6RySK50r/G/ipN268MKJ/rbREw8Q8/g4n1whdjBQpOb+0921up5M+ML
         K7Ag==
X-Forwarded-Encrypted: i=1; AL+hErH9nt8ztpUbpiKzctdEB8CDpZLRXielawWYPPVzhUUpcmcHFR7D2beIT6P3akXKGtlXfAbAm9/b3NxrV+7A@vger.kernel.org
X-Gm-Message-State: AB4q+uEF+++ooJjtYQvtZqJeK4DQOLrVY6SUFLe71knxk0wJ7BBXQMfN
	zV1StQyoI3aC1m7ISlcCNwAFNVgdB/xIYLPjxYk70P8dWT+f2yCz/7DYUM3AKrpKhchEWfCVjWo
	DwAHUVDjOUPW935D9f2xlxilMaNL/575iIPqA9i3cqbAK+k1HG0SdiC9jkZ4AWIptDYvk
X-Gm-Gg: AZFdTZdjlRS+fGV1UfJQE4r7TNvprF41RcUX6fL25vZEC8ms3oXMxQvIB11li4CJq3R
	p9rA940KTsFvuKpK6AHN/DTXYJ9JL2gi2r/UbueyoL4dwrL1/rDt5sl/rUb9utHIGqFqIf6UV3y
	FlbD5fLfXZVl8HS/nXfpXJTAtSKFsfyF24gP7kj93eWPSAJh35U7gVINydyZSXOWCXx2ryjyZu1
	auKfRcVuOymhD2pk6Btt89tnvLYaKQueMvJctRLV684EcT1SBjfCnzoGDka8H2rYyvRjsmz/5/d
	o8UtILpO/Gf90d/RCTwIu4fAcEfAU29IpQ5IQdeORHc6ymoVpr8raezQsRumS4lTjksuaQBN2We
	8BY1//cIp7Hb//hWBOfEwlhd/v9LOCV/cFm971D4jwAsSiqADNWZF0fowgf5kiiQmi6QZgNa8jo
	98cgL8HU3YgLW4Sog=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522533a91.60.1798620005123;
        Wed, 30 Dec 2026 00:40:05 -0800 (PST)
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522519a91.60.1798620004637;
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm28810486a91.4.2026.12.30.00.39.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Message-ID: <b23be1ed-56bd-4a0b-8175-9733da13aeca@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:09:55 +0530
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
Subject: Re: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
To: Rob Herring <robh@kernel.org>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, conor+dt@kernel.org,
        krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
 <20261229225720.GA3951628-robh@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261229225720.GA3951628-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX4TpxeWlVHmVl
 kq1Otse2wYUxZeR6/j1mkkniC58DlOyIKdSUkRfSsOVkpGFqAJjkJlVttNJO1jSG9YKYQEp8Gvc
 ouvWc7H2fhlQ4EArXMnh7N8MuUhBPDM=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34c365 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Bh36NFpEmk95YM2S5RoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: _MyEelkqFnFbn95zylxsQ2L2Zce-MK40
X-Proofpoint-ORIG-GUID: _MyEelkqFnFbn95zylxsQ2L2Zce-MK40
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX6q2vICVN0sR5
 VMzg9zXOY9URpP9VbsYQT5uEfw04kY7FgcH4GxKrn5b10tL+CNC83ubNNjFQqr7YRsAGDdGePx/
 qUcLwW4L6vW6Hbxr2XXDtWve3L3Yeu88df0CKM3xalSCoJjqKF8jYKsEbsw0LZzjGb2ycOUs+jr
 c+Lus5hbWvMeCVHEBp/KhJbxedN2p3kEbinor/dd2JGkydKR9sqSW28cOjGRdQZ1Kc1QoAPZ36H
 WstDTJehtbF/Q5GoRJ4LJMArm3xC1veL4VYnFSjCqy9bB3VGsUWvZ6Wnh+cYK1WGca3tkvhmr8f
 sZ/mW3A/I3mv0eIlmSf1etq6tPBLvdezSn6sWKQmArFr6mdV8oJhG8FyGrEXIarNlGmn+pS7RQb
 enCQfoH9Ga3/VSthHJdN/WkM6m+OL8cEVc5CrX8WPR2Dm030pVy5XFTZLq9mihTJAjWrCwPa0/x
 kd3qU4z995/1IHzi09A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

On 30-12-2026 04:27 am, Rob Herring wrote:
>> +description:
> 
> If you have paragraphs, you need '>' modifier.
> 

Thanks. I'll switch to '>' and rewrap in the v8 version.

>> +  qcom,select-utmi-as-pipe-clk:
>> +    description:
>> +      If present, disable USB3 pipe_clk requirement.
>> +      Used when dwc3 operates without SSPHY and only
>> +      HS/FS/LS modes are supported.
> 
> Wrap lines at 80 char.
> 
> Can't you just check if there is a usb3-phy entry?
> 

Yes, agreed. A controller without a usb3-phy entry is the HS-only one. 
v8 drops qcom,select-utmi-as-pipe-clk from this binding and the driver 
selects the UTMI clock when a firmware-managed controller has no 
usb3-phy in phy-names.

Thanks
Faisal
