Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425726;
	b=Oj27PNeQjWGKLoKrP9p2sjAXaKwz0NkCTXQfi/vNMfrvFOdJjP1ea2k54+eP7cUCFG66
	 g5giWWeiIV1pHUNb946qqvhq77g0hSjJCBSKc9Hnr0YrfElNwib+iUHMkbqY+XKCJ797X
	 4OjdROLkMI891mdWqPUFRaGRzRp58M/2lksbzPE4VPptWJmRPmc/V42BlqwkVrkegm4Nm
	 qZkspL2JhVF87av4kD7hoM1Bs7CuzCwr7V5ZWG1ScJCe9A4mOImyY0zOC4b64dRMYT0pH
	 /uq1oOZRtDoR6uru1tV8h9tTSc0TMlnQunRnS4oeBamSWHMtTd4N7CS5uJlbrhWah2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
	b=W29zHybaGwwZFAcyVLGpdJ31MbcDQ1V1emybiBVkZkFcAprcJXriznPb97avml0FaBN0
	 cWPYIL14sdxKCRsHqk9/S1opHkBFuxJTw1P9fin0jhZfXjE+LpJBhl1UwPqTryG+UUmqI
	 qUT3JwYnosOEg+JheqwtoK9OHXZPa+W6/1o/PM9JHFt4EEZCmPo5lKqgLb5uhbgx7LcUd
	 Rq+xS426yw5i6TrfAxWPGM+ad35tiptLLjlBtwFp7pdzOG9XgMPseHiYvmILwYgRVW0hr
	 OVjzYAkTxwboFhFIHbLhTuaPZZHNgqMkTeY7dZK7RbIr1DbUU0NzpQa+isJmh7Jo/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35234606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35234606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb20C1449656
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=; b=X6i9luzZSzQIJJEo
	rctWpSPUSJRCdBJGBUg6uXLNqkmlCxbGlXMyXvBVha1r3mG2guE0Mu9TeF0Psd0M
	5nLtBPVDzcg8YmsWD0YJGZIG1dWFF8sN6pJE/oYokztOnHDS8g67PEU/BmVm/17s
	P9YWo5t9+ZCypDj7rsnMn64w9piEkfsqHWo1mchF5aJx977gT+rNT3HpJbQ+yYEQ
	StgazcQ7MmPROt9obwS3D6+QIFXgEg1K0Wo66sQIk+qWTkCBRo4wT/aHloaJeub3
	oSOmVcYqqiaA5xxbwtNj0l0NQ0+oz/f72ZZiRoLAfN2AJtkaq9SlE4H39jOghb2a
	sgAarg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70ej7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4b82a5380so5158965ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425724; x=1798030524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=Fizrg0oQALBdEWsKJlallCcWzFedPPnoDNYXj2wn69EHC21boaaXiAUba0elRnTd3z
         UfT4OQMJ8cxZA30p/T4MTLtWaa5Yhh9HRqcoj6Y8Qe9rWiaRBjvbUPIKRp3tjdEdyczZ
         g7ycjslSMxCqSm93YQ9JmmsnN6/begGxOaKjMpUFxbjOWeJX5ieN9qH88MJb5oIBsD6j
         j5cKgRlbdxoUgcS7C7bS44hOdEhndZu/rlKN7Pqyl1oF6ZjyxI6PseVqdFmPSKUdeQWO
         WGJ8vvrhE6mC0p4OJyn8omZhlfDKNePN6lFBcnvbX2SgLjenR2r/inBzip3c3vADsMAn
         TRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425724; x=1798030524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=1WHMHZs7Wmq4jX/fYh6AYsITOSuA7ly+ET/WAWwUupgggDAStYHeF+s+sJ4e957vtk
         2NLL5LU1Nwa5KMAJoJw04t/5meu041oTRgSvuspnrGc64OoU9tl1djDgyZ0ApBXLParu
         NObb2QXMR08CSeyflCPrHpItD02g6yco2M/szCcx8ofImz29jxFTQM3KMUuO9Z0FlGBU
         7kA6HEyeGxYW43MrJaVBItkrnHLRW4BakvddQWpKMyyh28JReFpqSuxCExjjRxWuW+DY
         SJl36+uesadsnGBoXKsttZZ/a7PM8ovi/N4Ctj4Y3H90hJ0TcR095wCsJjTEyIp+tpB/
         9UOQ==
X-Gm-Message-State: AB4q+uFIsvUn95Pq49aJeQLnAg8jEisuTG8ugy1Oup1rQG4QaA5mdxEG
	zDuEWIlHw/uA6yGXBj5BCqS6lKKbbNQwTNpa9DqOI82NDmv25qTeFei0F6GZriHsdajM6iCV9L+
	qFndsNZzljorOdA0iDBCN/e4K1l0XHGxrCHV0uNyXU7ROlh+EAfc0SDfw+7pHDxlG0b9I
X-Gm-Gg: AZFdTZf13PX304Ps5fUcDjpAg/5/DBjGY96F7NqLFUA1KCjfnrelCIVvxtr+dIMeyC+
	RfwobkYW28YnS2W/NHOEVtZ/sqYdvld3KEtdCovMXGgS8RPQBfyge2Z1WHrHsvz/Hq78qxy9/XM
	vOkavFMuPd/qKKPo2iSdg6V3k64QkceyGjVML/+y7YjhbxlDLUB7yDvgGS+ynUJxP++SB3J6RB1
	0us1co4IaiuKpOYlObozWkOOkUpGBjOmJk7hGLNw+S3TIDk9mvqcw3R535COLC5cpx+g1OtY143
	guwGMBDYSfmUa9JKzfMvBQFXolc9prukeFU3GX1mEzoHjw5jXUSRbqD4S/Dhd8P+0rE8bWiT+Al
	yNslMilMk/ifLvWkDd4ZZwHPsAh1d6XX4Xd6DNxP9imLk18kzpy4AE/Tj4xWhVNvegEbFzCg/Gm
	cOH6ewycywk3eRafilHaObhX6g1wRA04ZQOnDlHiwNUjxBB3K366hvB4VgnfCFpQd8hhUPkBpzl
	JA=
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43272385ad.1.1797425724056;
        Wed, 16 Dec 2026 04:55:24 -0800 (PST)
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43271915ad.1.1797425723581;
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6be83sm2562158a12.16.2026.12.16.04.55.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Message-ID: <f62ed80a-3a88-457e-bd43-4b7d62712d76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:25:18 +0530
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
Subject: Re: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible
 for Monaco SA7255P
To: Krzysztof Kozlowski <krzk@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
 <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXyeGy9fzbWifW
 WKWqS4vYgMiIcggc0i9fUSwWf3s55FRUXaRDWoecd7iOtYC04au/tWvcGvBrI1pKYpVszhrir/w
 6t8bZbC1Ev9GxDqWdlRiZqVJ0roVmzU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX5RMRzu94X2QV
 Yqjvh1I0JIgJuEfAfVAQsotCUOHbvh7Xf3AIM6QUxneMKKiYxV66wTjlJQZXWQLjwdpg6tKDA7Y
 XLd51Uox+9OBUfG7eRyBOTHbH7omf0O88QbyJMi4HGsKyby4JAQRK80mAXKbqfq9kXelOnssRtM
 0P+K8CyKrWVvMnpQ5xBaWlkok0OGY/3g0XUn8R/JfvckgfbQ0NDLYBwDOtGTXiPC9zv2m/PG2wp
 V7KI/PMeBd98dmR2EvBPvHDQHGIsdbQOx/0MMSgfN7ARevIdRlQavOBC836XYubnqdP/CYXHDqz
 gpoTQdUS5WjI+qOAL2RSOc+hO+WcF32+MH3NJ5qJW5aywFuPTVMlQua40SZ04w2Ww6jMWd+qJvh
 ylb7P9sptLzIdNeCe2US9HiE8KmZIaAkVKVnoNJtjIel6cT2p/FtgaymQePduQL4bIg/0caIJ/M
 0VM3f+gn+ZAsJ0mp2XA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228a3d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: KKA2lwNUrVmtq4hAO9czeewzr0Nl92_q
X-Proofpoint-GUID: KKA2lwNUrVmtq4hAO9czeewzr0Nl92_q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Add compatible for SA7255P QUP GENI I2C controller, which is
>> compatible with SA8255P controller.
>>
> 
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
> Best regards,
> Krzysztof

