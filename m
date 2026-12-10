Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885614;
	b=JWOtVEd7y/lEw1p5JiamPR4yxz9YZQcGHjsZBSKSL0ZDXnwuVaqJEv3wqnUHTl47Wx3a
	 PgVFBGzBa2dlxgJ3ab5KcWXCcKeKSdq7ta1jobVo4ha4ufnLY2ZW7BVTx7tgF1PyoFAhu
	 o+SFQmhkLK1NAsm5f2ZVTa45LQXrJXjZzPqXSFc/EHClGFLKjAX7A9U3d/YGuf/xWRpPu
	 vFpjjJzenS47o5Kn5Xb1kIfdTXkFfMPExwL+DQA3/IoMKjcyY/iu8L2POapz1pMM9TGx4
	 4c1FWAT0vB9VVpYoRfXjT40uY1anE7hV3EVPM0faGGcFeBoiF9J5IasaS6xS09nClFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
	b=UrUemRKmTicj00LA5rF+GROUirkk1DsSTTD5dkgwyAYfrcuplB/4FiN06vYIBOxyyIS3
	 Cw5EJEWTx5nVDg19MUVoqsifj99j8gd5xOiaKyxV84XEZy4JvFbXRHnxNkfFRQSkFd3RO
	 lYeJVnkq5El29Ke6o1ftbUadho8cBqZWySJCwMtVxGL5VJ5kGuQm2fmB94NUPkjUjjWMq
	 DgakPp/dexLIbwY+R7T7D2DSFaB246s+PUOaH23nRqYOg94gABqOPYJyH4WGzXt5MTSEZ
	 Oq9cgERDWpUS2e6TObQJYT4w2MMyeTzgCGmdlvdtA1Eif0/pcx63Xw3uGqtZjtg26gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B4C606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B4C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2jKdG1658948
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=; b=LLoJUViUsdeTADAX
	vUrFB2B+HPQCIVWsdPtyYRw4AARBRlo/KLInvNau3Q6jH0Z9f82VHWXaDRS0DxjO
	UZl2hx0TFSN+Ukp3qzCtdG3iWYhGoTRIjjo69ZOXtD9wzqIwhd9Z/ur1Gstdydtt
	auNhaNQXF4QiYaPW3f7iRwvjdPSq7IZYX8XY5poQX2KjO9NDeEepIEYELef/3EAd
	mjI8cUHrR+OIEwV+fquh3wapAHaLWU7QHgwdlCX3KoyGRGmhzblp7oP5pvrgIcMr
	K97kn8ts+8PNLburs5JtUyKZ59dKLBQjgfVw8UdKrqcLjQconOu1jfKD3pI2n7oY
	5U5V9w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvbnjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so22837985ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 22:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885612; x=1797490412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=ZbzJOOpvPH2LhtH/aqVmBMOY1s0BeRQTEXiA/yRI8WZzT5ydyL8qrR2v76O7ab+jJY
         ExE+U7f5jUBf60//rVLrt3XEz0+fIpphC3M2D0BB+5+XPQWAQY61sjpgx730nJT7noqN
         ypnoKCMZ/NjIZqJMWB3j2aXgi/tsS8dm0+rknoMbwV4w+Q4wIebuy7LVw1qM5ahlaNiC
         sZ2A5yNGKr3dq0NgRmKGlKXu6QZSRR6jdKCn5TyfInD8uyIstFi8lliu1NUHgMfA7GUE
         4etAO06OYGxmsWkKA5x//bA878/TVXkMGAS+TScp2kBFDYEEOCwDUrvj+TjK2XtsSCSx
         hxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885612; x=1797490412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=rvx9lIQNTssiAh+8sqfx1fyDUs5oFrJpg8ttHDWJ0ENulCcVV0IqK6nK+SgF6+MQOD
         h8gM+QMz5vTENXhttWxot8kKzT7DdGBUTGfUE3kQwHH1yWaDhmBJexrdz67rq8FDJljI
         /MBgtvBU8OILkPq71PQf4cAAcYv26hy/YAVPDeiE2/6UaKcgOHewadhF3jGn8U+TC1Rr
         5QlHbFesCj0fKJ30ZcdpQa4uQJFKioivcTcHD0FtiFXUR7E7JyM+0fURgnVOFTIBM9ZY
         YqYvHOdKWULNj+9IHBPvTZoLeJX/3/7MLVr0e8WM0PwJRqncpUB3xgh7nLWoFgOzV0db
         Rgpw==
X-Gm-Message-State: AB4q+uF6Gid3E2HEDYDS6L+Tc2g8V80OhUWI24+PAZJj3lU7wqKd4DwY
	xdawH1pa0RaPj74sQMf1E08GD26wImaQXfn2AkZCcLcK0HA2qKTUXzm5r34w/k/BJ5Z3Ovdfg67
	tMGf5zkbsPPo20EUdKNv1x94pmGoGhfNs56qcdBWgDDlFbdYeGViI28VlbART/GO6fxw=
X-Gm-Gg: AZFdTZfugGFHTxlwhYVZzxfhAQddR5AD+wkWvct+IKYnrt4pal40lpdIaGtUBZkYp3a
	dki7f42hfDyVUUyuAYe4sK+ajgmFO35T+i+go4L8tGUX80vOzcHBI4Kia+zReALqC0JlJxPoOEc
	t2emzCiEwf8vChVysHf7jF1KFTTlLsscWLARjRYtK5ZmfSLLazTnocN4HrhXmjeJN7VpTgyfnXw
	uniAzzKU8dPb9Ov8vqGUqTRuHHs0tlgGs5MfRpfihlZKlOnPr+9TeEoBD/ODXMN7+mmewXu/nRM
	NVwhWqtuUExHpQtKfXl7Zv6RBEXYGum5IC9DLDhRUV6MhBrkNUDMha6TW9RwoDX9QgjDQGZw2GM
	fsTkGeckBHO3KelTcE4+GhZUQA7IUD3xlJKu0PPVO51WT92UdV/1VR5rjSJxhFGOrc9Bu+Lvuq5
	xQdGQ=
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159325ad.18.1796885611542;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159075ad.18.1796885611054;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33199esm32610165ad.7.2026.12.09.22.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:53:30 -0800 (PST)
Message-ID: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:23 +0530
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX/dc4ukSeK8P2
 XLifjCn7ZgG7dOvjViw7Jpq0YmSF9QVxjCCunTb+XdN2tFxtpUCrzeXfiI4S/PUj7WgZeOW3J3J
 jyMrNfwfEhAInV5zZxClBIvkV1lUe6E=
X-Proofpoint-ORIG-GUID: glJrUDmJpz3ou9uimYd9DD4WWLN0lrEq
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a4c6c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=u3qdr05LTWe_eKFuegAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: glJrUDmJpz3ou9uimYd9DD4WWLN0lrEq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXyd4AWD+Hd2XZ
 JSgMs9l7oapzSlAU+I8ZU1ok6btkvbFUgnyiJh8h0hc+bUoZZyDL1/66u86eyCA5SVQmaYJiM1E
 ly5KLnwooHfgzWuR40jT+Km9nbC9YrDxIjwxRmP0uOAIGNZdHAnIBny6/zxJ3rtICzUO2rRhmXS
 /+QWBaPJ/1cQx/vENjfj+KE+kaqqxai1xciW3E8NWcOntXc2qqOR41nq+sBgPHmQN5dZhM9tdiX
 ebTYbgUpXMfL+xOKt8QuuKTtrMQY7lV/XXQuubCExNQgnm6/fzv38BZYwrmOItc0g0KzRixXkV4
 O/kLNzuBFnZtX+7cCn2tVC11t3rKH0Npvww1wasEv+pWxbiAq1b6PXIS2njANBLZ35VlmUsbj5n
 vFZ/oJKPFhTAqd7yTcFyeVhCI7VooSJcUaVmjtBeIJvZTQ2V+5NykprJqKM8a2l3pGjZqyYfFps
 KJpLGifuSUuEoqRVqYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027

Hi Konrad,

On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>> boards.
>>
>> The initial SoM device tree includes basic support for:
>>
>>   - RPMH regulators for two PMM8654AU PMICs
>>   - QUP firmware paths (qupv3_id_0/1)
>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>   - eMMC storage
>>   - UFS storage
>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>     with HS PHY
> 
> Why does the SoM DTSI limit the mode to peripheral? And what happened
> to USB0?

Thanks for the review.

There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
(usb@a400000, high-speed only) — both defined in the SoC dtsi
(monaco.dtsi), with the numbering starting at 1 as on the existing
qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
controllers the SoC exposes, nothing was dropped.


Thanks
Faruque Asnari


