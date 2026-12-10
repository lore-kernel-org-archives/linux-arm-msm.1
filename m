Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891275;
	b=MbHd5f4zLOePedllHEM33eirhcPbK69gAKSJdtZUqydcxHmoUXJ5dqFNbWK/xQtwrM2A
	 o4za8X2X2DvcXsNPEZpxgpv1R9eynmOGEUL+SbykkfFiay3T4WtzPf9BBH1cH4KMB87h3
	 BK3xEVqfGX0UK3jm74xiPk8QOH5F0E+5ZNF9186MB4ysWFIzYjtmQ23JXfg8t/b/sKv8L
	 9StdDNMzKmyu+ktFhk0+fcHkNaifSsnHjgwok3yYbgaDzI6sJmsb1y2z7Ko/1s5mk70oI
	 iWkTluzAv7G4qMVEqVr7IDKRs32dMy/dP76wcTOENc3zjXUEGEfenX20MBELinc5NqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
	b=btti04ta3LNfa/X+JAV5p6DC1YL2qrayRXmB3+h1F4yyBf897/lqEEGmc4Tjc7ZMf7dH
	 9ytOx2a7lr0cuuuRCY53mtGh1+f+5o9AHT8Fi9e6BPAdlh2soT/NY9nWpsyYFrqL67sUz
	 LHSHeVFIyiaoqOo0NHWN1TWh7NHXQ0fxht2q0oRWWG/NvEEnPvBzRIGrmBeErPfY/i8Rk
	 OhQCWL7Q8FJso9VrXmCTx0VIvNSJsLgY7cTmrcGf5gL9KHVtz4Cu/Fl78L4EUsNEZKoQZ
	 hYP3YrLHkW65FzNJvycGz0xMlMn6Ap3e4H61DXRaQM9FUqnCr8bxi+X5H6kMQMcrRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7348C606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7348C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2kKxS008384
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=; b=nWLTRrEoCSCnESoj
	+oxhXs44jt0O0O42SRJNe86ZeOKlkG6QcE8HCx8f6VPndFf5MIJ19wS5NMNi8VTw
	tmUoNCoZ+4sc5K+LHOs7QpnLb66hrD/QG72ZHDsTe41fEgAuNCTKmKj+kr4FCoDn
	o7UoESBuUm3umVHGhP2pfVB9hbDppqi5M3+gua3fbhFWfxp3KWEo6izWSdhC5M/2
	GVMCYci1tfn88y6RimIPCGLeJgYO+Jk7tMnUhiNVu8t4JIxPDwIZhgkdgn08Jv9U
	SJosF5GslcU+kEWU8gfmEdZ3D4X4k8xPrexs4Po9UgtPnkSzEqHxtp30vcQhcr6+
	WAs+xg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg02mn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:27:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so666296a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891272; x=1797496072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=fE7xY6cjmPqoukOy/p9DFnfow/5MEEZqw2qxQwopfp8ozEydszUQorqf2g0T+XQqqq
         fqNnavXu7c5HWMYyk8EX0lEH2bb/c+4lw0aDB6McKbhKQvLbS6i3iSROPEFJUFmhqUfv
         8pItAYvxlaohVeaQYeZZPhm1MjNiMJUJp7swlL4+TbZdQAidxPD5s2rHEORUg6rqTKO9
         T4ufqQnDK49vWcdyejuhFp4nAf23PcWuaDQkY8GM3DooSrYq0Z7zjsmphCocXAl3Hmuj
         i0w4fLqxEuhp/cPLPpEeL5Pq9emNchovR/6AkuBe6cdLc4RYgVGqwfpkqGpABIyMF/71
         6k8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891272; x=1797496072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=IUTYtkuFrjzLn/UuilFl9572FeS9V/QV0avdPdrSJvE3MKyAefT9Cx2spaovN+Hp99
         f2Gr2HfWDw1Lek/aRSqYeGQCWdowGXSV+75Kv9dISpaLQvLcw5wStO196G2ZXkdNe2Cm
         CXuDB8gC7ZnDvDYbFSmW3fcjacRGefStjFS6mFZdpQoY+UMk2GU7t7aCv/GgRzqlxBGQ
         fzwVSja2kzz1iwHQkgj8UxEOldfsCD+Vj8ikX7j99mUCJl9t5CR2CXOeSDvMb4fcsnOh
         L1/owhdLVEZis1+OgBf/gmIWkXlBHKgS0dhu3VSriEySuBtyjw+kIkSpAD/ekiXa/l+S
         YNrA==
X-Forwarded-Encrypted: i=1; AL+hErEu3flcMuRKXtCDP5zwMiaEkPD/UtSk+u3WZ0z29vwuG+mulpeVSE98Q3509lMnPksUL1Ef7sjLsGVd7c6+@vger.kernel.org
X-Gm-Message-State: AB4q+uEVa/jxeNJmy4hlqCgfH0RXPgw2mYVc4X6zPrcgZ6tvVfx3C4/g
	LtUY9a/x6RVQXWzp/IqS6LUh0BWV6HjItL4q575TtZFpiMwWZtcGqD0SWIUligTaZA9m/gPnud1
	gJNNEWTYDNfPGHRmOqUZbtWgB9r110Vp6NLP7xVyxEvfaMSzPhyB/XekcJvp0eHgpXJSEtEFiNr
	6Z
X-Gm-Gg: AZFdTZckCOere79UpefCgkcSOpjtj789dqwbHGicc9zbvuYNWnUrZB3KTHsEkggtbc7
	70MmsxTIza+CwRKo9AVATYjt685xSPTJ7oFzccMuGhBO8vjA1umFuMA+7EIM/EtiBv9SJNi2y5E
	IlkSMr+dMg1RcBRgi9Zu/vyWqe2coKQE2mb1xgXkQvwgttAReIBLD5KD14rCFE9233l97UobRoB
	+dj4gPtsoxeGlQCoponZV1pb47ckoz3uZ3mGF9QLTlvmJCG4Pbix1S/8m8rzfQj8Hv2Wy5AoC1z
	DcEyOrEXlpa9MelKcx8sO9yvutBvMWnzJcCTEd2h+/H/M3ZhECdUW2dgOlFNKyjZCe1QNmGb87s
	jjZ6DqEsV2KtQCfZVFr4QNUXY533SCyFuqpMpPQUsyWeEWzOYh/V9n1IMV5jJSAQ1Lf5TVTg9SG
	GkRLs=
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35805a91.8.1796891272016;
        Thu, 10 Dec 2026 00:27:52 -0800 (PST)
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35778a91.8.1796891271520;
        Thu, 10 Dec 2026 00:27:51 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2888227a91.13.2026.12.10.00.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:27:50 -0800 (PST)
Message-ID: <f0dce641-b990-4cbb-8ee9-b848fcdd09be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:27:44 +0800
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
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
 <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TBm3ffwTpSDV3TI-dsvYx2408FnHsKeo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX6ZOCFCcv2PQW
 57m6yzN0/IibJJA+6RNshoAYxQjTWSUZvXAYwrjzA3tul0ZcZ08fHLsV2SNmosgqD3rsIZ+KFnm
 s81YL4Qdsf06RXwxhqAO1/zkN8CXPouD/dIkcFMBXkviwCOLPTM2iy20pYvyXCj+l92fSp2peSc
 oAjoXytZc0xKlyMWuU6uYVCzS+ddpnobiP60AgpCcb3bvOC4WvXsziQa0zeOhaZLDzDbAypYUb3
 HkjWz5rOI7CD9Rrstx8UIbl92uM/95b15R23AGoZWlfvjOmXjdtOnKPYROniiZnbmy3MKwvzOu0
 kYa3P8U9zRFSjzrTfjCCT7rWeVC1beA1hFmG0aepMSSLSjnzLKm3gjYbvE7npKUn951DYI9yNur
 aEfIliFWXPMZSYlDrL9vo865IpOMEgi2SKeD9Zo7sabM80+sgf7ID9yfhpmHRh2UYIgh0duL+d2
 ZmzTWyaFUFsPGCKqN2A==
X-Proofpoint-ORIG-GUID: TBm3ffwTpSDV3TI-dsvYx2408FnHsKeo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX3g22V2/wK9/Q
 C0MTVt4GEMl12n4e5TLKQ6WNdBqhO/3HI82RrsipXL+FlBZ9BuRjD1thWPp/JgwJbgfFRTh8RiI
 vw0Njx8WE21BHBAojnA/i/cBNXwYfy4=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a6289 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ZDCVP6VgcaMs57-pd70A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100033


On 12/9/2026 6:55 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add driver to support device TGU (Trigger Generation Unit).
>> TGU is a Data Engine which can be utilized to sense a plurality of
>> signals and create a trigger into the CTI or generate interrupts to
>> processors. Add probe/enable/disable functions for tgu.
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>
> ...
>
>> +
>> +static const struct amba_id tgu_ids[] = {
>> +    {
>> +        .id = 0x000f0e00,
>> +        .mask = 0x000fffff,
>> +    },
>
> AI review complains about this :
>
> " [P1] TGU can bind to TPDM devices — 
> drivers/hwtracing/qcom/tgu.c:821, introduced by 0463370b7707.
>      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
> 0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
> wrong register programming interface. AMBA does not use the DT 
> compatible to disambiguate. Preserve bits 23:20 in the mask."
>
> Please could you fix this ?
Fixed with ".mask = 0x00ffffff"
>
> Suzuki
